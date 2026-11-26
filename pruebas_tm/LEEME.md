# Programas de prueba de la fase final (generación TM + ejecución)

Ábrelos en el IDE y usa **Compilar → Ejecutar** (recompila, muestra el `.tm` en
"Código Intermedio" y lo ejecuta en la pestaña "Ejecución"). Desde terminal:

```
py -3.12 compilador/cgen.py pruebas_tm/p1_factorial.txt   # genera .tm y .ci
py -3.12 compilador/tm.py  pruebas_tm/p1_factorial.tm     # ejecuta en la TM
```

| Programa | Entradas | Salida esperada |
|---|---|---|
| `p1_factorial.txt` | `5` | `factorial = 120` |
| `p2_expresiones.txt` | — | `a / b = 3`, `a % b = 2`, `2 ^ 10 = 1024`, `(a + b) * 2 - 3 = 41`, `7.0 / 2 = 3.5`, `a / 2 + 0.5 = 8.5`, `1.5 ^ 2 = 2.25`, `0 - 8 / 3 = -2`, `(0 - 7) % 3 = -1` |
| `p3_condiciones.txt` | `3`, `3` | `son iguales`, `ambos no negativos`, `!(x != y) es verdadero`, `x <= y`, `0` |
| `p3_condiciones.txt` | `-1`, `4` | `y es mayor`, `alguno negativo`, `x <= y`, `0` |
| `p4_ciclos.txt` | `4` | `i = 1` … `i = 4`, `suma = 10`, `promedio = 2.5`, `i final = -2`, `5`, `4` |
| `p5_mixto.txt` | `20` | `Fibonacci:` 0 1 1 2 3 5 8 13 21 34, `x * k = 25.0`, `10 es par` |

## Construcciones soportadas por el generador

`int`, `float`, `bool`; declaraciones con valor inicial; asignación; `x++`, `x--`;
`+ - * / % ^` (exponente entero); menos unario (`-x`, `-1`); `< <= > >= == !=`;
`&& || !`; `cin >> a >> b …`; `cout << e1 << " " << e2 …` (cadenas y expresiones
en cualquier orden); `if/then/else/end`; `while … end`; `do … while cond;`;
`for (init; cond; incremento) … end`.

Los 60 programas de los 12 grupos de ejercicios finales están en `ejercicios_finales/`
(ver su `LEEME.md`) con un verificador automático.

## No soportado (no se presenta como implementado)

* `^` con exponente `float` (la TM no tiene potencia real): error de generación.
* Arreglos: el lenguaje no los tiene.
* `switch`, `case`, `return`: son palabras reservadas pero no están en la gramática.
* `true` / `false` no son palabras clave; los `bool` salen de comparaciones.
* `cout` de un `bool` imprime `1` / `0`.

## Extensiones de la TM (respecto a tm.c de Louden)

* Registros y memoria guardan enteros o reales; `LDC` acepta constantes reales.
  `DIV` entre dos enteros trunca (división entera); con algún real es real.
* La conversión int→float se emite como `LDC 1,1.0(0)` + `MUL 0,0,1`.
* `OUTC r,0,0` escribe el carácter `chr(reg[r])` (para las cadenas de `cout`).
* `OUT` escribe el valor sin salto de línea; cada `cout` termina con `OUTC` de `10`.
* `IN` acepta enteros o reales.
