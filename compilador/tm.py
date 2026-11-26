"""
compilador/tm.py
Simulador de la máquina TM (Tiny Machine) — traducción a Python de tm.c (Louden).

Carga un archivo .tm (el que produce cgen.py, NO el programa fuente ni el .ci)
y ejecuta sus instrucciones.

Máquina:
    8 registros (reg[7] = pc), memoria de instrucciones iMem[1024],
    memoria de datos dMem[1024]. Al iniciar: registros en 0,
    dMem[0] = 1023 (dirección más alta) y el resto en 0.

Instrucciones (igual que tm.c):
    RO  op r,s,t   HALT  IN  OUT  ADD  SUB  MUL  DIV
    RM  op r,d(s)  LD  ST                    (m = d + reg[s] es dirección de datos)
    RA  op r,d(s)  LDA LDC JLT JLE JGT JGE JEQ JNE

Extensiones (necesarias para el lenguaje del proyecto, ver cgen.py):
    * registros y memoria guardan enteros o reales; LDC acepta constantes reales;
      DIV entre dos enteros trunca hacia cero (como C), con algún real es real.
    * IN acepta un entero o un real.
    * OUT escribe el valor sin salto de línea; OUTC r escribe el carácter chr(reg[r]).

Uso:
    python compilador/tm.py programa.tm [--traza]
"""

import sys

IADDR_SIZE = 1024
DADDR_SIZE = 1024
NO_REGS = 8
PC_REG = 7

OPS_RR = ("HALT", "IN", "OUT", "OUTC", "ADD", "SUB", "MUL", "DIV")
OPS_RM = ("LD", "ST")
OPS_RA = ("LDA", "LDC", "JLT", "JLE", "JGT", "JGE", "JEQ", "JNE")

# Resultados de un paso (stepResult de tm.c)
OKAY = "OKAY"
HALT = "HALT"
IMEM_ERR = "IMEM_ERR"
DMEM_ERR = "DMEM_ERR"
ZERODIVIDE = "ZERODIVIDE"
CANCELADO = "CANCELADO"
LIMITE = "LIMITE_PASOS"

DESCRIPCION_ESTADO = {
    HALT: "Programa terminado (HALT)",
    IMEM_ERR: "Error: dirección de instrucción fuera de rango",
    DMEM_ERR: "Error: dirección de datos fuera de rango",
    ZERODIVIDE: "Error: división entre cero",
    CANCELADO: "Ejecución detenida por el usuario",
    LIMITE: "Ejecución detenida: se alcanzó el límite de instrucciones (¿ciclo infinito?)",
}


def formatear(valor):
    """Valor tal como lo muestra OUT."""
    if isinstance(valor, float):
        if valor != valor or valor in (float("inf"), float("-inf")):
            return str(valor)
        # Hasta 6 decimales sin notación científica: 3000000.5, 13.65, 7.0
        texto = f"{valor:.6f}".rstrip("0")
        if texto.endswith("."):
            texto += "0"
        return "0.0" if texto in ("-0.0",) else texto
    return str(valor)


def _numero(texto):
    texto = texto.strip()
    try:
        return int(texto)
    except ValueError:
        return float(texto)


class ErrorCarga(Exception):
    pass


class MaquinaTM:

    def __init__(self):
        self.iMem = [("HALT", 0, 0, 0)] * IADDR_SIZE
        self.reiniciar()

    # ── Carga (readInstructions) ─────────────────────────────────────────────
    def cargar(self, texto):
        """Carga el texto de un .tm. Devuelve la lista de errores de carga."""
        self.iMem = [("HALT", 0, 0, 0)] * IADDR_SIZE
        errores = []
        for num_linea, linea in enumerate(texto.splitlines(), start=1):
            contenido = linea.strip()
            if not contenido or contenido.startswith("*"):
                continue
            try:
                self.iMem_set(self._parsear(contenido))
            except (ErrorCarga, ValueError, IndexError) as e:
                errores.append(f"Línea {num_linea}: {e}  →  {contenido}")
        self.reiniciar()
        return errores

    def iMem_set(self, entrada):
        loc, instruccion = entrada
        self.iMem[loc] = instruccion

    def _parsear(self, contenido):
        if ":" not in contenido:
            raise ErrorCarga("falta ':' después de la dirección")
        loc_txt, resto = contenido.split(":", 1)
        loc = int(loc_txt)
        if not 0 <= loc < IADDR_SIZE:
            raise ErrorCarga("dirección de instrucción fuera de rango")
        partes = resto.split(None, 1)
        if not partes:
            raise ErrorCarga("falta el código de operación")
        op = partes[0].upper()
        operandos = partes[1].split()[0] if len(partes) > 1 else ""

        if op in OPS_RR:
            r, s, t = (int(x) for x in operandos.split(","))
            self._registros_validos(r, s, t)
            return loc, (op, r, s, t)
        if op in OPS_RM or op in OPS_RA:
            r_txt, resto_rm = operandos.split(",", 1)
            d_txt, s_txt = resto_rm.split("(", 1)
            r, d, s = int(r_txt), _numero(d_txt), int(s_txt.rstrip(")"))
            self._registros_validos(r, s)
            return loc, (op, r, d, s)
        raise ErrorCarga(f"código de operación desconocido '{op}'")

    @staticmethod
    def _registros_validos(*regs):
        for r in regs:
            if not 0 <= r < NO_REGS:
                raise ErrorCarga(f"registro inválido {r}")

    # ── Estado ───────────────────────────────────────────────────────────────
    def reiniciar(self):
        self.reg = [0] * NO_REGS
        self.dMem = [0] * DADDR_SIZE
        self.dMem[0] = DADDR_SIZE - 1
        self.pasos = 0

    # ── Ejecución (stepTM) ───────────────────────────────────────────────────
    def paso(self, entrada, salida):
        """
        Ejecuta una instrucción.
        entrada(prompt) -> str | None  (None = cancelar)
        salida(texto)                  (texto a escribir en la consola)
        """
        pc = self.reg[PC_REG]
        if not 0 <= pc < IADDR_SIZE:
            return IMEM_ERR
        self.reg[PC_REG] = pc + 1
        op, r, a, b = self.iMem[pc]
        reg = self.reg
        self.pasos += 1

        if op in OPS_RR:
            s, t = a, b
            if op == "HALT":
                return HALT
            if op == "IN":
                prompt = "Valor para IN: "
                while True:
                    texto = entrada(prompt)
                    if texto is None:
                        return CANCELADO
                    try:
                        reg[r] = _numero(texto)
                        break
                    except ValueError:
                        prompt = f"'{texto}' no es un número. Valor para IN: "
            elif op == "OUT":
                salida(formatear(reg[r]))
            elif op == "OUTC":
                salida(chr(int(reg[r])))
            elif op == "ADD":
                reg[r] = reg[s] + reg[t]
            elif op == "SUB":
                reg[r] = reg[s] - reg[t]
            elif op == "MUL":
                reg[r] = reg[s] * reg[t]
            elif op == "DIV":
                if reg[t] == 0:
                    return ZERODIVIDE
                if isinstance(reg[s], int) and isinstance(reg[t], int):
                    q = abs(reg[s]) // abs(reg[t])
                    reg[r] = q if (reg[s] >= 0) == (reg[t] > 0) else -q
                else:
                    reg[r] = reg[s] / reg[t]
            return OKAY

        d, s = a, b
        m = d + reg[s]
        if op in OPS_RM:
            if not 0 <= m < DADDR_SIZE:
                return DMEM_ERR
            if op == "LD":
                reg[r] = self.dMem[m]
            else:
                self.dMem[m] = reg[r]
            return OKAY

        if op == "LDA":
            reg[r] = m
        elif op == "LDC":
            reg[r] = d
        elif op == "JLT":
            if reg[r] < 0:
                reg[PC_REG] = m
        elif op == "JLE":
            if reg[r] <= 0:
                reg[PC_REG] = m
        elif op == "JGT":
            if reg[r] > 0:
                reg[PC_REG] = m
        elif op == "JGE":
            if reg[r] >= 0:
                reg[PC_REG] = m
        elif op == "JEQ":
            if reg[r] == 0:
                reg[PC_REG] = m
        elif op == "JNE":
            if reg[r] != 0:
                reg[PC_REG] = m
        return OKAY

    def ejecutar(self, entrada, salida, max_pasos=100_000_000, traza=None,
                 progreso=None, cada=50_000):
        """
        Ejecuta desde el estado actual hasta HALT, un error o el límite de pasos.
        progreso(pasos) se llama cada 'cada' instrucciones; si devuelve False la
        ejecución se detiene (CANCELADO). Permite a la interfaz seguir respondiendo.
        """
        while True:
            if self.pasos >= max_pasos:
                return LIMITE
            if progreso is not None and self.pasos % cada == 0 and self.pasos:
                if progreso(self.pasos) is False:
                    return CANCELADO
            if traza is not None:
                pc = self.reg[PC_REG]
                if 0 <= pc < IADDR_SIZE:
                    traza(pc, self.iMem[pc])
            estado = self.paso(entrada, salida)
            if estado != OKAY:
                return estado


def texto_instruccion(instruccion):
    op, r, a, b = instruccion
    if op in OPS_RR:
        return f"{op:<5} {r},{a},{b}"
    return f"{op:<5} {r},{a}({b})"


# ── CLI ──────────────────────────────────────────────────────────────────────
if __name__ == "__main__":
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    if not args:
        print("Uso: python compilador/tm.py <archivo.tm> [--traza]")
        sys.exit(1)
    sys.stdout.reconfigure(encoding="utf-8")
    with open(args[0], encoding="utf-8") as f:
        maquina = MaquinaTM()
        errores = maquina.cargar(f.read())
    if errores:
        print("Errores al cargar el archivo TM:")
        for e in errores:
            print("  " + e)
        sys.exit(1)

    pendientes = []

    def _entrada(prompt):
        # Una línea puede traer varios valores separados por espacios.
        while not pendientes:
            try:
                pendientes.extend(input(prompt).replace(",", " ").split())
            except EOFError:
                return None
        return pendientes.pop(0)

    def _salida(texto):
        print(texto, end="", flush=True)

    def _traza(pc, ins):
        print(f"{pc:4d}: {texto_instruccion(ins)}", file=sys.stderr)

    estado = maquina.ejecutar(_entrada, _salida, traza=_traza if "--traza" in sys.argv else None)
    print(f"\n[{DESCRIPCION_ESTADO.get(estado, estado)} — {maquina.pasos} instrucciones ejecutadas]")
    sys.exit(0 if estado == HALT else 2)
