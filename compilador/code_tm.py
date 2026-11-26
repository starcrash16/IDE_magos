"""
compilador/code_tm.py
Utilidades de emisión de instrucciones TM (equivalente a code.h + code.c de TINY).
(Se llama code_tm.py y no code.py para no ocultar el módulo estándar 'code' de Python.)

Responsabilidad: el FORMATO TEXTUAL de las instrucciones, su numeración y el
ajuste de saltos. cgen.py decide QUÉ emitir; este módulo lo escribe.

Convenciones de registros (code.h):
    pc  = 7   contador del programa
    mp  = 6   "memory pointer": referencia para temporales (crece hacia abajo)
    gp  = 5   "global pointer": referencia para variables globales
    ac  = 0   acumulador
    ac1 = 1   segundo acumulador

Funciones (code.c):
    emitComment(c)              comentario '* ...' (si TraceCode está activo)
    emitRO(op, r, s, t, c)      instrucción de registros:      op r,s,t
    emitRM(op, r, d, s, c)      instrucción registro-memoria:  op r,d(s)
    emitSkip(n)                 reserva n posiciones; devuelve la posición actual
    emitBackup(loc)             regresa a una posición reservada
    emitRestore()               regresa a la posición más alta emitida
    emitRM_Abs(op, r, a, c)     op r,d(pc) con d = a - (emitLoc + 1)

A diferencia de code.c (que escribe directamente en FILE *code), las líneas se
guardan indexadas por dirección, porque emitBackup puede rellenar posiciones
anteriores. texto() produce el archivo .tm completo, ordenado por dirección.
"""

# ── Registros (code.h) ───────────────────────────────────────────────────────
pc = 7
mp = 6
gp = 5
ac = 0
ac1 = 1

OPS_RO = {"HALT", "IN", "OUT", "OUTC", "ADD", "SUB", "MUL", "DIV"}
OPS_RM = {"LD", "ST", "LDA", "LDC", "JLT", "JLE", "JGT", "JGE", "JEQ", "JNE"}


def _fmt_num(d):
    """Desplazamiento/constante tal como se escribe en el .tm."""
    if isinstance(d, float):
        texto = repr(d)
        return texto
    return str(d)


class Code:
    def __init__(self, trace_code=True):
        self.trace_code = trace_code
        self.emitLoc = 0          # posición donde se escribirá la siguiente instrucción
        self.highEmitLoc = 0      # posición más alta emitida hasta ahora
        self._instrucciones = {}  # dir -> dict(op, operandos, comentario)
        self._comentarios = {}    # dir -> [comentarios que preceden a esa dirección]

    # ── Emisión ──────────────────────────────────────────────────────────────
    def emitComment(self, c):
        if self.trace_code:
            self._comentarios.setdefault(self.emitLoc, []).append(c)

    def emitRO(self, op, r, s, t, c=""):
        self._guardar(op, f"{r},{s},{t}", c)

    def emitRM(self, op, r, d, s, c=""):
        self._guardar(op, f"{r},{_fmt_num(d)}({s})", c)

    def emitRM_Abs(self, op, r, a, c=""):
        """Convierte la dirección absoluta 'a' en un desplazamiento relativo a pc."""
        self._guardar(op, f"{r},{a - (self.emitLoc + 1)}({pc})", c)

    def _guardar(self, op, operandos, comentario):
        self._instrucciones[self.emitLoc] = {
            "dir": self.emitLoc,
            "op": op,
            "operandos": operandos,
            "comentario": comentario if self.trace_code else "",
        }
        self.emitLoc += 1
        if self.highEmitLoc < self.emitLoc:
            self.highEmitLoc = self.emitLoc

    # ── Ajuste de saltos ─────────────────────────────────────────────────────
    def emitSkip(self, how_many):
        i = self.emitLoc
        self.emitLoc += how_many
        if self.highEmitLoc < self.emitLoc:
            self.highEmitLoc = self.emitLoc
        return i

    def emitBackup(self, loc):
        if loc > self.highEmitLoc:
            self.emitComment("BUG in emitBackup")
        self.emitLoc = loc

    def emitRestore(self):
        self.emitLoc = self.highEmitLoc

    # ── Salida ───────────────────────────────────────────────────────────────
    def instrucciones(self):
        """Lista ordenada de instrucciones (para la vista del IDE)."""
        return [self._instrucciones[d] for d in sorted(self._instrucciones)]

    def lineas(self):
        """Líneas del .tm en orden de dirección; los comentarios '*' van antes."""
        salida = []
        posiciones = sorted(set(self._instrucciones) | set(self._comentarios))
        for d in posiciones:
            for c in self._comentarios.get(d, []):
                salida.append({"tipo": "comentario", "texto": f"* {c}"})
            ins = self._instrucciones.get(d)
            if ins is not None:
                texto = f"{d:3d}:  {ins['op']:<5} {ins['operandos']}"
                if ins["comentario"]:
                    texto = f"{texto:<28}\t{ins['comentario']}"
                salida.append({"tipo": "instruccion", "texto": texto, **ins})
        return salida

    def texto(self):
        return "\n".join(l["texto"] for l in self.lineas()) + "\n"
