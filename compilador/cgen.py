"""
compilador/cgen.py
Fase 4: generación de código para la máquina TM (equivalente a cgen.h + cgen.c).

Recibe el árbol YA VALIDADO por el análisis semántico (ast_anotado) y la tabla de
símbolos, lo recorre y emite instrucciones TM con las funciones de code_tm.py.
Solo genera código si NO hubo errores léxicos, sintácticos ni semánticos
(equivale a la bandera Error == FALSE del proyecto de referencia).

Correspondencia entre los nodos de nuestro árbol y los de TINY (cgen.c):

    Nuestro nodo            TINY        Instrucciones TM
    ──────────────────────  ──────────  ──────────────────────────────────────────
    LISTA_DECLARACION /     sibling     se recorren los hijos en orden
      LISTA_SENTENCIAS
    NUMERO                  ConstK      LDC ac,valor(0)
    COMPONENTE_ID           IdK         LD  ac,loc(gp)        (loc = st_lookup)
    OPERACION + - * /       OpK         ADD/SUB/MUL/DIV con temporales en mp
    OPERACION < <= > >=     OpK (<,=)   SUB + JLT/JLE/JGT/JGE/JEQ/JNE
              == !=
    OPERACION %             (nuevo)     a - (a/b)*b
    OPERACION ^             (nuevo)     ciclo de multiplicaciones
    OPERACION && ||         (nuevo)     saltos condicionales sobre 0/1
    COMPONENTE_UNARIO !     (nuevo)     JEQ (0 -> 1, otro -> 0)
    COMPONENTE_UNARIO -     (nuevo)     LDC ac1,0 ; SUB ac,ac1,ac   (0 - x)
    ASIGNACION              AssignK     <expresión> ; ST ac,loc(gp)
    DECLARACION_VARIABLE    (nuevo)     int x = e;  ->  <e> ; ST ac,loc(gp)
    INCREMENTO_OP  x++ x--  (nuevo)     LD ; LDA ac,±1(ac) ; ST
    SENT_IN   cin >> x      ReadK       IN ac ; ST ac,loc(gp)
    SENT_OUT  cout << e     WriteK      <e> ; OUT ac
    SALIDA_CADENA "texto"   (nuevo)     LDC ac,código ; OUTC ac   por carácter
    SELECCION if/else       IfK         JEQ al else, LDA pc al final (emitSkip/Backup)
    REPETICION do-while     RepeatK     JNE hacia el inicio (TINY: repeat-until usa JEQ)
    ITERACION while         (nuevo)     JEQ a la salida + LDA pc al inicio
    CICLO_FOR               (nuevo)     init ; while(cond) { cuerpo ; incremento }

Extensiones de la TM que requiere nuestro lenguaje (implementadas en tm.py):
    * Registros y memoria guardan enteros o reales (tipo float del lenguaje);
      LDC acepta constantes reales. DIV entre enteros es división entera.
    * La conversión int→float se emite como  LDC ac1,1.0(0) ; MUL ac,ac,ac1.
    * OUTC r : escribe el carácter chr(reg[r]) (cadenas de cout).
    * OUT r  : escribe el valor sin salto de línea; cada cout termina con OUTC 10.

Contrato:
    generar(codigo_fuente, nombre="programa") -> dict con todo lo del semántico +
        {"tm", "lineas_tm", "ci", "errores_generacion", "generado"}
    CLI: python compilador/cgen.py <archivo>
         escribe <archivo>.tm y <archivo>.ci junto al fuente y JSON en stdout.
"""

import sys
import os
import json

_dir = os.path.dirname(os.path.abspath(__file__))
if _dir not in sys.path:
    sys.path.insert(0, _dir)

from semantico import analizar as analizar_semantico
from code_tm import Code, pc, mp, gp, ac, ac1
from intermedio import generarCodigoIntermedio

ENVOLTORIOS = {"SENT_EXPRESION", "SALIDA_EXPRESION"}
LISTAS = {"PROGRAMA", "LISTA_DECLARACION", "LISTA_SENTENCIAS", "CUERPO",
          "INICIALIZACION", "INCREMENTO"}

SALTO_RELACIONAL = {
    "<": "JLT", "<=": "JLE", ">": "JGT", ">=": "JGE", "==": "JEQ", "!=": "JNE",
}
OPERACION_TM = {"+": "ADD", "-": "SUB", "*": "MUL", "/": "DIV"}


class ErrorGeneracion(Exception):
    def __init__(self, nodo, mensaje):
        super().__init__(mensaje)
        self.linea = (nodo or {}).get("line") or 0
        self.columna = (nodo or {}).get("column") or 0
        self.mensaje = mensaje


def _attrs(nodo):
    return nodo.get("atributos", {}) if nodo else {}


def _desenvolver(nodo):
    while nodo is not None and nodo.get("type") in ENVOLTORIOS and len(nodo.get("children", [])) == 1:
        nodo = nodo["children"][0]
    return nodo


def _texto_cadena(lexema):
    """Contenido de una CADENA del lexer ("texto" con comillas) con escapes \\n y \\t."""
    texto = str(lexema)
    if len(texto) >= 2 and texto[0] == texto[-1] == '"':
        texto = texto[1:-1]
    return texto.replace("\\n", "\n").replace("\\t", "\t")


class GeneradorTM:

    def __init__(self, tabla_simbolos, trace_code=True):
        self.code = Code(trace_code)
        self.tmpOffset = 0
        # st_lookup: nombre -> celda de memoria (desplazamiento respecto de gp)
        self._loc = {e["nombre"]: e["loc"] for e in tabla_simbolos}
        self._tipo = {e["nombre"]: e["tipo"] for e in tabla_simbolos}

    # ── Tabla de símbolos ────────────────────────────────────────────────────
    def st_lookup(self, nodo_id):
        nombre = nodo_id.get("value")
        if nombre not in self._loc:
            raise ErrorGeneracion(nodo_id, f"'{nombre}' no tiene una posición de memoria asignada")
        return self._loc[nombre]

    # ── Punto de entrada (codeGen) ───────────────────────────────────────────
    def codeGen(self, arbol, nombre_archivo):
        c = self.code
        c.emitComment("Compilación a código TM")
        c.emitComment(f"Archivo: {nombre_archivo}")
        c.emitComment("Variables (st_lookup): " + ", ".join(
            f"{n}->{l}(gp)" for n, l in sorted(self._loc.items(), key=lambda x: x[1])) if self._loc else
            "Variables: (ninguna)")
        # Preludio estándar
        c.emitComment("Standard prelude:")
        c.emitRM("LD", mp, 0, ac, "load maxaddress from location 0")
        c.emitRM("ST", ac, 0, ac, "clear location 0")
        c.emitComment("End of standard prelude.")
        self.cGen(arbol)
        c.emitComment("End of execution.")
        c.emitRO("HALT", 0, 0, 0, "")

    # ── Recorrido de sentencias (cGen / genStmt) ─────────────────────────────
    def cGen(self, nodo):
        if nodo is None:
            return
        tipo = nodo.get("type")
        if tipo in LISTAS:
            for hijo in nodo.get("children", []):
                self.cGen(hijo)
            return
        metodo = getattr(self, "_stmt_" + str(tipo), None)
        if metodo is None:
            raise ErrorGeneracion(nodo, f"construcción no soportada por el generador: {tipo}")
        metodo(nodo)

    def _stmt_ERROR_SINTACTICO(self, nodo):
        raise ErrorGeneracion(nodo, "el árbol contiene un error sintáctico")

    def _stmt_DECLARACION_VARIABLE(self, nodo):
        c = self.code
        hijos = nodo["children"]
        dtype = hijos[0].get("value")
        if nodo.get("value") == "=" and len(hijos) == 3:
            nodo_id, expresion = hijos[1], hijos[2]
            loc = self.st_lookup(nodo_id)
            c.emitComment(f"-> declaración con valor inicial: {dtype} {nodo_id['value']}")
            self.genExp(expresion)
            c.emitRM("ST", ac, loc, gp, f"inicializar: {nodo_id['value']}")
            c.emitComment("<- declaración")
        elif dtype == "float":
            # La memoria de la TM inicia en 0 (entero); un float se inicia en 0.0
            # para que las operaciones posteriores sean reales.
            for nodo_id in hijos[1:]:
                loc = self.st_lookup(nodo_id)
                c.emitRM("LDC", ac, 0.0, 0, f"float {nodo_id['value']} = 0.0")
                c.emitRM("ST", ac, loc, gp, f"inicializar: {nodo_id['value']}")

    def _stmt_ASIGNACION(self, nodo):
        c = self.code
        nodo_id = nodo["children"][0]
        lado_derecho = nodo["children"][1] if len(nodo["children"]) > 1 else None
        loc = self.st_lookup(nodo_id)
        if lado_derecho is None or _desenvolver(lado_derecho) is None or (
                lado_derecho.get("type") in ENVOLTORIOS and not lado_derecho.get("children")):
            c.emitComment(f"asignación vacía a {nodo_id['value']} (sin código)")
            return
        c.emitComment(f"-> assign: {nodo_id['value']}")
        self.genExp(lado_derecho)
        c.emitRM("ST", ac, loc, gp, f"assign: store value in {nodo_id['value']}")
        c.emitComment("<- assign")

    def _stmt_INCREMENTO_OP(self, nodo):
        c = self.code
        nodo_id = nodo["children"][0]
        loc = self.st_lookup(nodo_id)
        delta = 1 if nodo.get("value") == "++" else -1
        c.emitComment(f"-> {nodo_id['value']}{nodo.get('value')}")
        c.emitRM("LD", ac, loc, gp, f"load id value: {nodo_id['value']}")
        c.emitRM("LDA", ac, delta, ac, f"{nodo_id['value']} {'+' if delta > 0 else '-'} 1")
        c.emitRM("ST", ac, loc, gp, f"store: {nodo_id['value']}")
        c.emitComment(f"<- {nodo_id['value']}{nodo.get('value')}")

    def _stmt_SENT_IN(self, nodo):
        c = self.code
        for nodo_id in nodo["children"]:
            loc = self.st_lookup(nodo_id)
            c.emitComment(f"-> read: cin >> {nodo_id['value']}")
            c.emitRO("IN", ac, 0, 0, f"read {self._tipo.get(nodo_id['value'], '')} value")
            if self._tipo.get(nodo_id["value"]) == "float":
                self._a_float("read: valor leído como float")
            c.emitRM("ST", ac, loc, gp, f"read: store value in {nodo_id['value']}")
            c.emitComment("<- read")

    def _stmt_SENT_OUT(self, nodo):
        c = self.code
        c.emitComment("-> write: cout")
        for salida in nodo.get("children", []):
            self._salida(salida)
        c.emitRM("LDC", ac, 10, 0, "write: salto de línea")
        c.emitRO("OUTC", ac, 0, 0, "write: '\\n'")
        c.emitComment("<- write")

    def _salida(self, nodo):
        c = self.code
        tipo = nodo.get("type")
        if tipo == "SALIDA_MIXTA":
            for hijo in nodo.get("children", []):
                self._salida(hijo)
        elif tipo == "SALIDA_CADENA":
            texto = _texto_cadena(nodo.get("value"))
            c.emitComment(f"write string {nodo.get('value')}")
            for ch in texto:
                visible = {"\n": "\\n", "\t": "\\t"}.get(ch, ch)
                c.emitRM("LDC", ac, ord(ch), 0, f"char '{visible}'")
                c.emitRO("OUTC", ac, 0, 0, "write char")
        else:
            self.genExp(nodo)
            c.emitRO("OUT", ac, 0, 0, "write ac")

    def _stmt_SELECCION(self, nodo):
        c = self.code
        hijos = nodo["children"]
        condicion = hijos[0]
        rama_then = hijos[1] if len(hijos) > 1 else None
        rama_else = hijos[2] if len(hijos) > 2 else None

        c.emitComment("-> if")
        self.genExp(condicion)
        savedLoc1 = c.emitSkip(1)
        c.emitComment("if: jump to else belongs here")
        self.cGen(rama_then)
        savedLoc2 = c.emitSkip(1)
        c.emitComment("if: jump to end belongs here")
        currentLoc = c.emitSkip(0)
        c.emitBackup(savedLoc1)
        c.emitRM_Abs("JEQ", ac, currentLoc, "if: jmp to else")
        c.emitRestore()
        self.cGen(rama_else)
        currentLoc = c.emitSkip(0)
        c.emitBackup(savedLoc2)
        c.emitRM_Abs("LDA", pc, currentLoc, "jmp to end")
        c.emitRestore()
        c.emitComment("<- if")

    def _stmt_ITERACION(self, nodo):
        c = self.code
        hijos = nodo["children"]
        condicion, cuerpo = hijos[0], hijos[1:]
        c.emitComment("-> while")
        inicio = c.emitSkip(0)
        c.emitComment("while: evaluar condición")
        self.genExp(condicion)
        salida = c.emitSkip(1)
        c.emitComment("while: jump to end belongs here")
        for parte in cuerpo:
            self.cGen(parte)
        c.emitRM_Abs("LDA", pc, inicio, "while: jmp back to condition")
        fin = c.emitSkip(0)
        c.emitBackup(salida)
        c.emitRM_Abs("JEQ", ac, fin, "while: false -> jmp to end")
        c.emitRestore()
        c.emitComment("<- while")

    def _stmt_REPETICION(self, nodo):
        c = self.code
        hijos = nodo["children"]
        cuerpo, condicion = hijos[:-1], hijos[-1]
        c.emitComment("-> do-while")
        inicio = c.emitSkip(0)
        c.emitComment("do: jump after body comes back here")
        for parte in cuerpo:
            self.cGen(parte)
        self.genExp(condicion)
        c.emitRM_Abs("JNE", ac, inicio, "do-while: true -> jmp back to body")
        c.emitComment("<- do-while")

    def _stmt_CICLO_FOR(self, nodo):
        c = self.code
        partes = {h.get("type"): h for h in nodo["children"]}
        c.emitComment("-> for")
        self.cGen(partes.get("INICIALIZACION"))
        inicio = c.emitSkip(0)
        c.emitComment("for: evaluar condición")
        condicion = partes.get("CONDICION")
        self.genExp(condicion["children"][0])
        salida = c.emitSkip(1)
        c.emitComment("for: jump to end belongs here")
        self.cGen(partes.get("CUERPO"))
        c.emitComment("for: incremento")
        self.cGen(partes.get("INCREMENTO"))
        c.emitRM_Abs("LDA", pc, inicio, "for: jmp back to condition")
        fin = c.emitSkip(0)
        c.emitBackup(salida)
        c.emitRM_Abs("JEQ", ac, fin, "for: false -> jmp to end")
        c.emitRestore()
        c.emitComment("<- for")

    # ── Expresiones (genExp) ─────────────────────────────────────────────────
    def genExp(self, nodo):
        nodo = _desenvolver(nodo)
        if nodo is None:
            raise ErrorGeneracion(None, "expresión vacía")
        tipo = nodo.get("type")
        c = self.code

        if tipo == "NUMERO":
            lexema = str(nodo.get("value"))
            valor = float(lexema) if "." in lexema else int(lexema)
            c.emitRM("LDC", ac, valor, 0, f"load const {lexema}")
        elif tipo == "COMPONENTE_ID":
            loc = self.st_lookup(nodo)
            c.emitRM("LD", ac, loc, gp, f"load id value: {nodo['value']}")
        elif tipo == "OPERACION":
            self._operacion(nodo)
        elif tipo == "COMPONENTE_UNARIO":
            self._unario(nodo)
        else:
            raise ErrorGeneracion(nodo, f"expresión no soportada por el generador: {tipo}")

        if _attrs(nodo).get("conversion") == "int→float":
            self._a_float("conversión implícita int→float")

    def _a_float(self, comentario):
        self.code.emitRM("LDC", ac1, 1.0, 0, comentario)
        self.code.emitRO("MUL", ac, ac, ac1, "ac = ac * 1.0")

    def _operacion(self, nodo):
        c = self.code
        op = nodo.get("value")
        izq, der = nodo["children"][0], nodo["children"][1]

        if op == "^" and _attrs(der).get("tipo") != "int":
            raise ErrorGeneracion(nodo, "'^' con exponente float no está soportado en la TM "
                                        "(solo exponentes enteros)")
        if op not in OPERACION_TM and op not in SALTO_RELACIONAL and op not in ("%", "^", "&&", "||"):
            raise ErrorGeneracion(nodo, f"operador no soportado por el generador: {op}")

        c.emitComment(f"-> Op {op}")
        self.genExp(izq)
        c.emitRM("ST", ac, self.tmpOffset, mp, "op: push left")
        self.tmpOffset -= 1
        self.genExp(der)
        self.tmpOffset += 1
        c.emitRM("LD", ac1, self.tmpOffset, mp, "op: load left")
        t = self.tmpOffset

        if op in OPERACION_TM:
            c.emitRO(OPERACION_TM[op], ac, ac1, ac, f"op {op}")
        elif op in SALTO_RELACIONAL:
            c.emitRO("SUB", ac, ac1, ac, f"op {op}")
            c.emitRM(SALTO_RELACIONAL[op], ac, 2, pc, "br if true")
            c.emitRM("LDC", ac, 0, ac, "false case")
            c.emitRM("LDA", pc, 1, pc, "unconditional jmp")
            c.emitRM("LDC", ac, 1, ac, "true case")
        elif op == "%":
            c.emitRM("ST", ac, t - 1, mp, "op %: guardar divisor b")
            c.emitRO("DIV", ac, ac1, ac, "op %: a / b")
            c.emitRM("LD", ac1, t - 1, mp, "op %: recuperar b")
            c.emitRO("MUL", ac, ac, ac1, "op %: (a / b) * b")
            c.emitRM("LD", ac1, t, mp, "op %: recuperar a")
            c.emitRO("SUB", ac, ac1, ac, "op %: a - (a / b) * b")
        elif op == "&&":
            c.emitRM("JEQ", ac, 3, pc, "op &&: derecho falso -> false")
            c.emitRM("JEQ", ac1, 2, pc, "op &&: izquierdo falso -> false")
            c.emitRM("LDC", ac, 1, ac, "true case")
            c.emitRM("LDA", pc, 1, pc, "unconditional jmp")
            c.emitRM("LDC", ac, 0, ac, "false case")
        elif op == "||":
            c.emitRM("JNE", ac, 3, pc, "op ||: derecho verdadero -> true")
            c.emitRM("JNE", ac1, 2, pc, "op ||: izquierdo verdadero -> true")
            c.emitRM("LDC", ac, 0, ac, "false case")
            c.emitRM("LDA", pc, 1, pc, "unconditional jmp")
            c.emitRM("LDC", ac, 1, ac, "true case")
        elif op == "^":
            # base en t(mp) (ya guardada), contador en t-1, resultado en t-2
            uno = 1.0 if _attrs(nodo).get("tipo") == "float" else 1
            c.emitRM("ST", ac, t - 1, mp, "op ^: contador = exponente")
            c.emitRM("LDC", ac, uno, 0, "op ^: resultado = 1")
            c.emitRM("ST", ac, t - 2, mp, "op ^: guardar resultado")
            inicio = c.emitSkip(0)
            c.emitRM("LD", ac, t - 1, mp, "op ^: cargar contador")
            salto = c.emitSkip(1)
            c.emitRM("LD", ac, t - 2, mp, "op ^: cargar resultado")
            c.emitRM("LD", ac1, t, mp, "op ^: cargar base")
            c.emitRO("MUL", ac, ac, ac1, "op ^: resultado * base")
            c.emitRM("ST", ac, t - 2, mp, "op ^: guardar resultado")
            c.emitRM("LD", ac, t - 1, mp, "op ^: cargar contador")
            c.emitRM("LDA", ac, -1, ac, "op ^: contador - 1")
            c.emitRM("ST", ac, t - 1, mp, "op ^: guardar contador")
            c.emitRM_Abs("LDA", pc, inicio, "op ^: repetir")
            fin = c.emitSkip(0)
            c.emitBackup(salto)
            c.emitRM_Abs("JLE", ac, fin, "op ^: contador <= 0 -> fin")
            c.emitRestore()
            c.emitRM("LD", ac, t - 2, mp, "op ^: ac = resultado")
        c.emitComment(f"<- Op {op}")

    def _unario(self, nodo):
        c = self.code
        op = nodo["children"][0].get("value")
        if op == "-":
            c.emitComment("-> Op - (unario)")
            self.genExp(nodo["children"][1])
            c.emitRM("LDC", ac1, 0, 0, "op -: ac1 = 0")
            c.emitRO("SUB", ac, ac1, ac, "op -: ac = 0 - ac")
            c.emitComment("<- Op - (unario)")
            return
        if op != "!":
            raise ErrorGeneracion(nodo, f"operador unario no soportado: {op}")
        c.emitComment("-> Op !")
        self.genExp(nodo["children"][1])
        c.emitRM("JEQ", ac, 2, pc, "op !: falso -> true")
        c.emitRM("LDC", ac, 0, ac, "false case")
        c.emitRM("LDA", pc, 1, pc, "unconditional jmp")
        c.emitRM("LDC", ac, 1, ac, "true case")
        c.emitComment("<- Op !")


# ══════════════════════════════════════════════════════════════════════════════
# API pública
# ══════════════════════════════════════════════════════════════════════════════

def codeGen(arbol, tabla_simbolos, nombre_archivo, trace_code=True):
    """Genera el código TM del árbol validado. Devuelve el objeto Code."""
    generador = GeneradorTM(tabla_simbolos, trace_code)
    generador.codeGen(arbol, nombre_archivo)
    return generador.code


def generar(codigo_fuente, nombre_archivo="programa.tm") -> dict:
    resultado = analizar_semantico(codigo_fuente)
    resultado.update({"tm": None, "lineas_tm": [], "ci": None,
                      "errores_generacion": [], "generado": False})

    previos = (len(resultado["errores_lexicos"]) + len(resultado["errores_sintacticos"])
               + len(resultado["errores_semanticos"]))
    if previos or resultado.get("ast_anotado") is None:
        resultado["errores_generacion"].append({
            "linea": 0, "columna": 0,
            "descripcion": f"No se generó código TM: el programa tiene {previos} error(es) "
                           f"léxico(s)/sintáctico(s)/semántico(s).",
        })
        return resultado

    try:
        code = codeGen(resultado["ast_anotado"], resultado["tabla_simbolos"], nombre_archivo)
        resultado["ci"] = generarCodigoIntermedio(resultado["ast_anotado"])
    except ErrorGeneracion as e:
        resultado["errores_generacion"].append({
            "linea": e.linea, "columna": e.columna,
            "descripcion": f"Generación de código: {e.mensaje}",
        })
        return resultado

    resultado["tm"] = code.texto()
    resultado["lineas_tm"] = code.lineas()
    resultado["generado"] = True
    return resultado


def _resultado_vacio(descripcion):
    return {
        "ast": None, "ast_anotado": None, "tabla_simbolos": [], "traza": [],
        "errores_lexicos": [], "errores_sintacticos": [], "errores_semanticos": [],
        "tm": None, "lineas_tm": [], "ci": None, "generado": False,
        "errores_generacion": [{"linea": 0, "columna": 0, "descripcion": descripcion}],
    }


if __name__ == "__main__":
    argumentos = [a for a in sys.argv[1:] if not a.startswith("--")]
    if not argumentos:
        resultado = _resultado_vacio("Uso: python compilador/cgen.py <archivo_fuente>")
    else:
        ruta = argumentos[0]
        base = os.path.splitext(ruta)[0]
        ruta_tm, ruta_ci = base + ".tm", base + ".ci"
        try:
            with open(ruta, encoding="utf-8") as f:
                resultado = generar(f.read(), os.path.basename(ruta_tm))
        except Exception as e:
            resultado = _resultado_vacio(f"Error al leer archivo: {e}")

        if resultado.get("generado"):
            # main.c: abrir la salida, llamar a codeGen y cerrar el archivo.
            with open(ruta_tm, "w", encoding="utf-8") as f:
                f.write(resultado["tm"])
            with open(ruta_ci, "w", encoding="utf-8") as f:
                f.write(resultado["ci"])
            resultado["archivo_tm"] = os.path.abspath(ruta_tm)
            resultado["archivo_ci"] = os.path.abspath(ruta_ci)
        else:
            # Un .tm/.ci de una compilación anterior ya no corresponde al fuente.
            for viejo in (ruta_tm, ruta_ci):
                if os.path.exists(viejo):
                    try:
                        os.remove(viejo)
                    except OSError:
                        pass

    print(json.dumps(resultado, ensure_ascii=True, indent=2))
    sys.exit(0)
