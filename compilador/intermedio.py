"""
compilador/intermedio.py
Código intermedio de tres direcciones (equivalente a intermedio.h + intermedio.c).

generarCodigoIntermedio(raiz) recorre el MISMO árbol validado que usa cgen.py y
produce código de tres direcciones con temporales (t1, t2, ...) y etiquetas
(L1, L2, ...). Es una salida didáctica (.ci) paralela al .tm: NO es la entrada
de la TM ni se transforma en el .tm. Los temporales son simbólicos; no
corresponden a registros ni a direcciones físicas del listado TM.

Formato de las instrucciones:
    x = y op z        t = op y          x = y
    t = (float) y     read x            write y        writeln
    goto L            if_false x goto L if_true x goto L
    L:                halt
"""

ENVOLTORIOS = {"SENT_EXPRESION", "SALIDA_EXPRESION"}
LISTAS = {"PROGRAMA", "LISTA_DECLARACION", "LISTA_SENTENCIAS", "CUERPO",
          "INICIALIZACION", "INCREMENTO"}


def _desenvolver(nodo):
    while nodo is not None and nodo.get("type") in ENVOLTORIOS and len(nodo.get("children", [])) == 1:
        nodo = nodo["children"][0]
    return nodo


class GeneradorCI:

    def __init__(self):
        self.lineas = []
        self._temporales = 0
        self._etiquetas = 0

    def _temp(self):
        self._temporales += 1
        return f"t{self._temporales}"

    def _etiqueta(self):
        self._etiquetas += 1
        return f"L{self._etiquetas}"

    def emitir(self, texto):
        self.lineas.append(f"    {texto}")

    def etiqueta(self, nombre):
        self.lineas.append(f"{nombre}:")

    # ── Expresiones: devuelven la "dirección" (nombre, constante o temporal) ─
    def exp(self, nodo):
        nodo = _desenvolver(nodo)
        tipo = nodo.get("type")
        if tipo == "NUMERO":
            lugar = str(nodo.get("value"))
        elif tipo == "COMPONENTE_ID":
            lugar = str(nodo.get("value"))
        elif tipo == "OPERACION":
            a = self.exp(nodo["children"][0])
            b = self.exp(nodo["children"][1])
            lugar = self._temp()
            self.emitir(f"{lugar} = {a} {nodo.get('value')} {b}")
        elif tipo == "COMPONENTE_UNARIO":
            a = self.exp(nodo["children"][1])
            lugar = self._temp()
            self.emitir(f"{lugar} = {nodo['children'][0].get('value')} {a}")
        else:
            lugar = str(nodo.get("value"))
        if nodo.get("atributos", {}).get("conversion") == "int→float":
            t = self._temp()
            self.emitir(f"{t} = (float) {lugar}")
            lugar = t
        return lugar

    # ── Sentencias ───────────────────────────────────────────────────────────
    def stmt(self, nodo):
        if nodo is None:
            return
        tipo = nodo.get("type")
        if tipo in LISTAS:
            for hijo in nodo.get("children", []):
                self.stmt(hijo)
            return
        metodo = getattr(self, "_s_" + str(tipo), None)
        if metodo is not None:
            metodo(nodo)

    def _s_DECLARACION_VARIABLE(self, nodo):
        hijos = nodo["children"]
        if nodo.get("value") == "=" and len(hijos) == 3:
            self.emitir(f"{hijos[1]['value']} = {self.exp(hijos[2])}")

    def _s_ASIGNACION(self, nodo):
        destino = nodo["children"][0]["value"]
        lado = nodo["children"][1] if len(nodo["children"]) > 1 else None
        if lado is None or (lado.get("type") in ENVOLTORIOS and not lado.get("children")):
            return
        self.emitir(f"{destino} = {self.exp(lado)}")

    def _s_INCREMENTO_OP(self, nodo):
        nombre = nodo["children"][0]["value"]
        op = "+" if nodo.get("value") == "++" else "-"
        t = self._temp()
        self.emitir(f"{t} = {nombre} {op} 1")
        self.emitir(f"{nombre} = {t}")

    def _s_SENT_IN(self, nodo):
        for nodo_id in nodo["children"]:
            self.emitir(f"read {nodo_id['value']}")

    def _s_SENT_OUT(self, nodo):
        for salida in nodo.get("children", []):
            self._salida(salida)
        self.emitir("writeln")

    def _salida(self, nodo):
        tipo = nodo.get("type")
        if tipo == "SALIDA_MIXTA":
            for hijo in nodo.get("children", []):
                self._salida(hijo)
        elif tipo == "SALIDA_CADENA":
            self.emitir(f"write {nodo.get('value')}")
        else:
            self.emitir(f"write {self.exp(nodo)}")

    def _s_SELECCION(self, nodo):
        hijos = nodo["children"]
        cond = self.exp(hijos[0])
        rama_else = hijos[2] if len(hijos) > 2 else None
        l_fin = self._etiqueta()
        if rama_else is None:
            self.emitir(f"if_false {cond} goto {l_fin}")
            self.stmt(hijos[1] if len(hijos) > 1 else None)
        else:
            l_else = self._etiqueta()
            self.emitir(f"if_false {cond} goto {l_else}")
            self.stmt(hijos[1])
            self.emitir(f"goto {l_fin}")
            self.etiqueta(l_else)
            self.stmt(rama_else)
        self.etiqueta(l_fin)

    def _s_ITERACION(self, nodo):
        l_inicio, l_fin = self._etiqueta(), self._etiqueta()
        self.etiqueta(l_inicio)
        cond = self.exp(nodo["children"][0])
        self.emitir(f"if_false {cond} goto {l_fin}")
        for parte in nodo["children"][1:]:
            self.stmt(parte)
        self.emitir(f"goto {l_inicio}")
        self.etiqueta(l_fin)

    def _s_REPETICION(self, nodo):
        l_inicio = self._etiqueta()
        self.etiqueta(l_inicio)
        for parte in nodo["children"][:-1]:
            self.stmt(parte)
        cond = self.exp(nodo["children"][-1])
        self.emitir(f"if_true {cond} goto {l_inicio}")

    def _s_CICLO_FOR(self, nodo):
        partes = {h.get("type"): h for h in nodo["children"]}
        self.stmt(partes.get("INICIALIZACION"))
        l_inicio, l_fin = self._etiqueta(), self._etiqueta()
        self.etiqueta(l_inicio)
        cond = self.exp(partes["CONDICION"]["children"][0])
        self.emitir(f"if_false {cond} goto {l_fin}")
        self.stmt(partes.get("CUERPO"))
        self.stmt(partes.get("INCREMENTO"))
        self.emitir(f"goto {l_inicio}")
        self.etiqueta(l_fin)


def generarCodigoIntermedio(raiz) -> str:
    """Devuelve el texto del archivo .ci para el árbol validado 'raiz'."""
    gen = GeneradorCI()
    gen.lineas.append("// Código intermedio de tres direcciones (.ci)")
    gen.lineas.append("// Salida didáctica: no es la entrada de la TM")
    gen.stmt(raiz)
    gen.emitir("halt")
    return "\n".join(gen.lineas) + "\n"
