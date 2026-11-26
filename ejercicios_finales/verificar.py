"""
ejercicios_finales/verificar.py
Comprueba, para cada ejercicio de los 12 grupos, que:
  1. el compilador lo procesa sin errores y genera código TM (generación),
  2. el código TM ejecutado con las entradas de prueba produce la salida
     esperada (ejecución).
Los casos (entradas y salidas esperadas) están en casos.json.

Uso:
    py -3.12 ejercicios_finales/verificar.py            # todos los grupos
    py -3.12 ejercicios_finales/verificar.py 7          # solo el grupo 7
    py -3.12 ejercicios_finales/verificar.py 7 -v       # muestra la salida de cada caso
"""

import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(AQUI, "..", "compilador"))

from cgen import generar          # noqa: E402
import tm                          # noqa: E402


def ejecutar(texto_tm, entradas):
    maquina = tm.MaquinaTM()
    errores = maquina.cargar(texto_tm)
    if errores:
        return None, "error de carga: " + "; ".join(errores)
    pendientes = list(entradas)
    salida = []

    def entrada(_prompt):
        return pendientes.pop(0) if pendientes else None

    estado = maquina.ejecutar(entrada, salida.append, max_pasos=50_000_000)
    return "".join(salida), tm.DESCRIPCION_ESTADO.get(estado, estado)


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("-")]
    detallado = "-v" in sys.argv
    sys.stdout.reconfigure(encoding="utf-8")
    with open(os.path.join(AQUI, "casos.json"), encoding="utf-8") as f:
        casos = json.load(f)

    grupos = args or sorted(casos["grupos"], key=int)
    total_ok = total = 0
    for g in grupos:
        print(f"══ Grupo {g} ══")
        for ej in casos["grupos"][str(g)]:
            ruta = os.path.join(AQUI, ej["archivo"])
            with open(ruta, encoding="utf-8") as f:
                res = generar(f.read(), os.path.basename(ruta)[:-4] + ".tm")
            if not res["generado"]:
                errores = (res["errores_lexicos"] + res["errores_sintacticos"]
                           + res["errores_semanticos"] + res["errores_generacion"])
                print(f"  ✖ {ej['archivo']}: no se generó código")
                for e in errores:
                    print(f"      L{e.get('linea')}: {e.get('descripcion')}")
                total += len(casos["ejercicios"][ej["ejercicio"]])
                continue
            n_instr = sum(1 for l in res["lineas_tm"] if l["tipo"] == "instruccion")
            for caso in casos["ejercicios"][ej["ejercicio"]]:
                total += 1
                salida, estado = ejecutar(res["tm"], caso["entradas"])
                obtenidas = [l.rstrip() for l in (salida or "").splitlines()]
                ok = estado == tm.DESCRIPCION_ESTADO[tm.HALT] and obtenidas == caso["salida"]
                total_ok += ok
                marca = "✔" if ok else "✖"
                print(f"  {marca} {ej['archivo']:<42} {n_instr:4d} instr.  entradas: {' '.join(caso['entradas'])}")
                if not ok or detallado:
                    if not ok:
                        print(f"      estado: {estado}")
                        print("      esperado: " + " | ".join(caso["salida"]))
                    print("      obtenido: " + " | ".join(obtenidas))
    print(f"\n{total_ok}/{total} casos correctos")
    return 0 if total_ok == total else 1


if __name__ == "__main__":
    sys.exit(main())
