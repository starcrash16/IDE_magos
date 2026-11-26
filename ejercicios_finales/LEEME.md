# Ejercicios finales de Compiladores II (12 grupos)

Cada carpeta `grupoNN/` tiene los 5 ejercicios del grupo: el 1 es secuencial (sin `if` ni
ciclos), el 2 y el 3 son selectivos (`if`) y el 4 y el 5 son repetitivos (`for`/`while`/`do`).

## Cómo usarlos

* **En el IDE:** abre el archivo y usa **Compilar → Ejecutar**. Se genera el `.tm`, se muestra en
  *Código Intermedio* y se ejecuta en *Ejecución*. Cuando la TM pida datos (`IN`) puedes escribir
  **todos los valores de una vez separados por espacios** (por ejemplo `1 3 1 4 2 0`).
* **Verificación automática** (compila cada ejercicio, lo ejecuta en la TM y compara la salida):

```
py -3.12 ejercicios_finales/verificar.py        # los 12 grupos
py -3.12 ejercicios_finales/verificar.py 7 -v   # solo el grupo 7, mostrando la salida
```

Los casos de prueba (entradas y salida esperada) están en `casos.json`.

## Grupo 1

| # | Archivo | Tipo | Datos (en este orden) | Ejemplo de entrada | Salida esperada |
|---|---|---|---|---|---|
| 1 | `grupo01/ej1_orden_inverso.txt` | secuencial | A B C D | `1 2 3 4` | Orden inverso: 4 3 2 1 |
| 2 | `grupo01/ej2_positivo_negativo_nulo.txt` | selectivo | N | `5` | positivo=0 |
| 3 | `grupo01/ej3_orden_creciente.txt` | selectivo | A B C | `1 2 3` | creciente=1 |
| 4 | `grupo01/ej4_fibonacci.txt` | repetitivo | N | `10` | Termino 10 de Fibonacci: 34 |
| 5 | `grupo01/ej5_lluvias.txt` | repetitivo | 12 renglones: norte centro sur (uno por mes) | `10 61 99 20 62 98 30 63 97 40 64 96 5…` | a) Promedio anual region CENTRO: 66.5 ⏎ b) Menor lluvia region SUR: mes 7 con 5.0 ⏎ c) … |

## Grupo 2

| # | Archivo | Tipo | Datos (en este orden) | Ejemplo de entrada | Salida esperada |
|---|---|---|---|---|---|
| 1 | `grupo02/ej1_promedio_alumno.txt` | secuencial | ID C1 C2 C3 C4 C5 | `12345 8.5 9 10 7 6` | Matricula: 12345 ⏎ Promedio: 8.1 |
| 2 | `grupo02/ej2_grillo.txt` | selectivo | N (sonidos por minuto) | `100` | Temperatura: 65.0 grados Fahrenheit |
| 3 | `grupo02/ej3_impuesto.txt` | selectivo | costo | `15` | Impuesto: 0.0 ⏎ Precio total: 15.0 |
| 4 | `grupo02/ej4_llamadas.txt` | repetitivo | pares tipo minutos (1=Internacional 2=Nacional 3=Local); tipo 0 termina | `1 5 2 2 3 4 2 6 0` | Llamada tipo 1, 5 min: $13.65 ⏎ Llamada tipo 2, 2 min: $1.2 ⏎ Llamada tipo 3, 4 min: $0… |
| 5 | `grupo02/ej5_vinos.txt` | repetitivo | N y luego N renglones con los litros de los tipos 1..5 | `3 10 20 30 40 50 5 25 0 10 10 1 2 3 4 5` | b) Total producido en el anio 1: 150 ⏎ b) Total producido en el anio 2: 50 ⏎ d) En el a… |

## Grupo 3

| # | Archivo | Tipo | Datos (en este orden) | Ejemplo de entrada | Salida esperada |
|---|---|---|---|---|---|
| 1 | `grupo03/ej1_rectangulo.txt` | secuencial | base altura | `3 4.5` | Perimetro: 15.0 ⏎ Area: 13.5 |
| 2 | `grupo03/ej2_descendente.txt` | selectivo | A B C (diferentes) | `3 7 5` | 7 5 3 |
| 3 | `grupo03/ej3_mayor_tres_reales.txt` | selectivo | A B C | `2.5 7.1 7.1` | El mayor es: 7.1 |
| 4 | `grupo03/ej4_serie_potencias.txt` | repetitivo | N | `4` | Suma de la serie: 288 |
| 5 | `grupo03/ej5_fabricas.txt` | repetitivo | N y por fábrica: clave y 12 producciones mensuales | `2 101 1000000 1000000 1000000 1000000…` | iii) La fabrica 101 supero los $3000000 en julio (3500000.0) ⏎ i) Total anual de la fab… |

## Grupo 4

| # | Archivo | Tipo | Datos (en este orden) | Ejemplo de entrada | Salida esperada |
|---|---|---|---|---|---|
| 1 | `grupo04/ej1_dinosaurio.txt` | secuencial | libras pies | `1000 50` | Peso: 453.592 kg ⏎ Longitud: 15.24 m |
| 2 | `grupo04/ej2_funcion_val.txt` | selectivo | NUM V | `1 5` | VAL = 500.0 |
| 3 | `grupo04/ej3_horas_extra.txt` | selectivo | categoria sueldo horas | `2 1000 10` | Total a pagar: 1380.0 |
| 4 | `grupo04/ej4_ventas.txt` | repetitivo | N y las N ventas | `5 150 200 250 399.5 500` | Ventas de $200 o menos: 2 (total $350.0) ⏎ Ventas mayores a $200 y menores a $400: 2 (t… |
| 5 | `grupo04/ej5_estadio.txt` | repetitivo | P1 P2 P3 P4 P5 y pares clave cantidad; termina con -1 -1 | `100 80 60 40 20 1 2 3 5 1 1 5 10 -1 -1` | Venta: clave 1, cantidad 2, importe $200.0 ⏎ Venta: clave 3, cantidad 5, importe $300.0… |

## Grupo 5

| # | Archivo | Tipo | Datos (en este orden) | Ejemplo de entrada | Salida esperada |
|---|---|---|---|---|---|
| 1 | `grupo05/ej1_cilindro.txt` | secuencial | radio altura | `3 2` | Area: 37.6992 ⏎ Volumen: 56.5488 |
| 2 | `grupo05/ej2_aumento_sueldo.txt` | selectivo | sueldo | `800` | Nuevo sueldo: 920.0 |
| 3 | `grupo05/ej3_facultades.txt` | selectivo | matricula carrera(1 Econ 2 Comp 3 Admin 4 Cont) semestre promedio | `1001 1 6 9.0` | Matricula: 1001  Carrera: 1  Aceptado=1 |
| 4 | `grupo05/ej4_mayor_menor.txt` | repetitivo | N y los N números | `5 4 -2 9 0 7` | Mayor: 9 ⏎ Menor: -2 |
| 5 | `grupo05/ej5_vinos.txt` | repetitivo | N y luego N renglones con los litros de los tipos 1..5 | `3 10 20 30 40 50 5 25 0 10 10 1 2 3 4 5` | b) Total producido en el anio 1: 150 ⏎ b) Total producido en el anio 2: 50 ⏎ d) En el a… |

## Grupo 6

| # | Archivo | Tipo | Datos (en este orden) | Ejemplo de entrada | Salida esperada |
|---|---|---|---|---|---|
| 1 | `grupo06/ej1_segundos_dias.txt` | secuencial | dias | `2` | 2 dias tienen 172800 segundos |
| 2 | `grupo06/ej2_aprobado.txt` | selectivo | calificacion | `8` | aprobado=1 |
| 3 | `grupo06/ej3_hospital.txt` | selectivo | tipo(1..4) edad dias | `2 18 10` | Costo total del paciente: $176.0 |
| 4 | `grupo06/ej4_serie_alternante.txt` | repetitivo | N | `4` | Resultado de la serie: 0.583333 |
| 5 | `grupo06/ej5_fabricas.txt` | repetitivo | N y por fábrica: clave y 12 producciones mensuales | `2 101 1000000 1000000 1000000 1000000…` | iii) La fabrica 101 supero los $3000000 en julio (3500000.0) ⏎ i) Total anual de la fab… |

## Grupo 7

| # | Archivo | Tipo | Datos (en este orden) | Ejemplo de entrada | Salida esperada |
|---|---|---|---|---|---|
| 1 | `grupo07/ej1_expresion_ab.txt` | secuencial | A B | `2 3` | (A + B)^2 / 3 = 8.333333 |
| 2 | `grupo07/ej2_positivo_negativo_nulo.txt` | selectivo | N | `5` | positivo=0 |
| 3 | `grupo07/ej3_creciente_imprimir.txt` | selectivo | A B C | `5 1 3` | 1 3 5 |
| 4 | `grupo07/ej4_eleccion.txt` | repetitivo | votos (1..4); 0 termina | `1 3 1 4 2 2 1 4 1 1 1 2 1 3 1 4 0` | Candidato 1: 8 votos, 50.0% ⏎ Candidato 2: 3 votos, 18.75% ⏎ Candidato 3: 2 votos, 12.5… |
| 5 | `grupo07/ej5_fabricas.txt` | repetitivo | N y por fábrica: clave y 12 producciones mensuales | `2 101 1000000 1000000 1000000 1000000…` | iii) La fabrica 101 supero los $3000000 en julio (3500000.0) ⏎ i) Total anual de la fab… |

## Grupo 8

| # | Archivo | Tipo | Datos (en este orden) | Ejemplo de entrada | Salida esperada |
|---|---|---|---|---|---|
| 1 | `grupo08/ej1_cambio.txt` | secuencial | costo pago | `37.5 50` | Cambio: $12.5 |
| 2 | `grupo08/ej2_expresion_pq.txt` | selectivo | P Q | `2 3` | P^3 + Q^4 - 2*P^2 = 81 ⏎ P y Q satisfacen la expresion |
| 3 | `grupo08/ej3_descuento.txt` | selectivo | monto | `400` | Total a pagar: $400.0 |
| 4 | `grupo08/ej4_contar_ceros.txt` | repetitivo | números; -1 termina | `5 0 3 0 0 -1` | Cantidad de ceros: 3 |
| 5 | `grupo08/ej5_vinos.txt` | repetitivo | N y luego N renglones con los litros de los tipos 1..5 | `3 10 20 30 40 50 5 25 0 10 10 1 2 3 4 5` | b) Total producido en el anio 1: 150 ⏎ b) Total producido en el anio 2: 50 ⏎ d) En el a… |

## Grupo 9

| # | Archivo | Tipo | Datos (en este orden) | Ejemplo de entrada | Salida esperada |
|---|---|---|---|---|---|
| 1 | `grupo09/ej1_cilindro.txt` | secuencial | radio altura | `3 2` | Area: 37.6992 ⏎ Volumen: 56.5488 |
| 2 | `grupo09/ej2_grillo.txt` | selectivo | N (sonidos por minuto) | `100` | Temperatura: 65.0 grados Fahrenheit |
| 3 | `grupo09/ej3_impuesto.txt` | selectivo | costo | `15` | Impuesto: 0.0 ⏎ Precio total: 15.0 |
| 4 | `grupo09/ej4_primos.txt` | repetitivo | M | `20` | 2 ⏎ 3 ⏎ 5 ⏎ 7 ⏎ 11 ⏎ 13 ⏎ 17 ⏎ 19 ⏎ Primos menores a 20: 8 |
| 5 | `grupo09/ej5_lluvias.txt` | repetitivo | 12 renglones: norte centro sur (uno por mes) | `10 61 99 20 62 98 30 63 97 40 64 96 5…` | a) Promedio anual region CENTRO: 66.5 ⏎ b) Menor lluvia region SUR: mes 7 con 5.0 ⏎ c) … |

## Grupo 10

| # | Archivo | Tipo | Datos (en este orden) | Ejemplo de entrada | Salida esperada |
|---|---|---|---|---|---|
| 1 | `grupo10/ej1_rectangulo.txt` | secuencial | base altura | `3 4.5` | Perimetro: 15.0 ⏎ Area: 13.5 |
| 2 | `grupo10/ej2_aumento_categoria.txt` | selectivo | categoria sueldo | `1 1000` | Categoria: 1  Nuevo sueldo: 1150.0 |
| 3 | `grupo10/ej3_mayor_tres_reales.txt` | selectivo | A B C | `2.5 7.1 7.1` | El mayor es: 7.1 |
| 4 | `grupo10/ej4_perfectos.txt` | repetitivo | N | `100` | 6 es perfecto ⏎ 28 es perfecto |
| 5 | `grupo10/ej5_estadio.txt` | repetitivo | P1 P2 P3 P4 P5 y pares clave cantidad; termina con -1 -1 | `100 80 60 40 20 1 2 3 5 1 1 5 10 -1 -1` | Venta: clave 1, cantidad 2, importe $200.0 ⏎ Venta: clave 3, cantidad 5, importe $300.0… |

## Grupo 11

| # | Archivo | Tipo | Datos (en este orden) | Ejemplo de entrada | Salida esperada |
|---|---|---|---|---|---|
| 1 | `grupo11/ej1_cambio.txt` | secuencial | costo pago | `37.5 50` | Cambio: $12.5 |
| 2 | `grupo11/ej2_aumento_categoria.txt` | selectivo | categoria sueldo | `1 1000` | Categoria: 1  Nuevo sueldo: 1150.0 |
| 3 | `grupo11/ej3_llamada_zona.txt` | selectivo | clave minutos | `18 10` | Costo total de la llamada: $45.0 |
| 4 | `grupo11/ej4_ulam.txt` | repetitivo | N (positivo) | `26` | 26 ⏎ 13 ⏎ 40 ⏎ 20 ⏎ 10 ⏎ 5 ⏎ 16 ⏎ 8 ⏎ 4 ⏎ 2 ⏎ 1 |
| 5 | `grupo11/ej5_lluvias.txt` | repetitivo | 12 renglones: norte centro sur (uno por mes) | `10 61 99 20 62 98 30 63 97 40 64 96 5…` | a) Promedio anual region CENTRO: 66.5 ⏎ b) Menor lluvia region SUR: mes 7 con 5.0 ⏎ c) … |

## Grupo 12

| # | Archivo | Tipo | Datos (en este orden) | Ejemplo de entrada | Salida esperada |
|---|---|---|---|---|---|
| 1 | `grupo12/ej1_expresion_ab.txt` | secuencial | A B | `2 3` | (A + B)^2 / 3 = 8.333333 |
| 2 | `grupo12/ej2_expresion_pq.txt` | selectivo | P Q | `2 3` | P^3 + Q^4 - 2*P^2 = 81 ⏎ P y Q satisfacen la expresion |
| 3 | `grupo12/ej3_descuento.txt` | selectivo | monto | `400` | Total a pagar: $400.0 |
| 4 | `grupo12/ej4_eleccion.txt` | repetitivo | votos (1..4); 0 termina | `1 3 1 4 2 2 1 4 1 1 1 2 1 3 1 4 0` | Candidato 1: 8 votos, 50.0% ⏎ Candidato 2: 3 votos, 18.75% ⏎ Candidato 3: 2 votos, 12.5… |
| 5 | `grupo12/ej5_estadio.txt` | repetitivo | P1 P2 P3 P4 P5 y pares clave cantidad; termina con -1 -1 | `100 80 60 40 20 1 2 3 5 1 1 5 10 -1 -1` | Venta: clave 1, cantidad 2, importe $200.0 ⏎ Venta: clave 3, cantidad 5, importe $300.0… |

## Supuestos que tomamos donde el enunciado no lo dice

* **Llamadas (G2-4):** el tipo se captura como número (1 Internacional, 2 Nacional, 3 Local) y el tipo 0 termina.
* **Vinos (G2/G5/G8-5) y fábricas (G3/G6/G7-5):** los años se numeran 1..N. Como el lenguaje no
  tiene arreglos, los incisos que piden listar (año sin vino tipo 3, fábricas con julio > 3,000,000)
  se imprimen al procesar cada renglón.
* **Hospital (G6-3):** además del tipo y la edad se capturan los días de internación.
* **Facultades (G5-3):** la carrera se captura como número; si no es aceptado se imprime `No aceptado=0`.
* **Función VAL (G4-2):** `100**V` se interpreta como potencia (100^V) y `100/V` como división real.
* **Vendedor (G4-4):** primero se captura N (número de ventas); además de contar se suman los importes.
* **Cilindro (G5/G9-1):** π = 3.1416.
