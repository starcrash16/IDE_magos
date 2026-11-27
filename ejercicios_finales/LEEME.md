# Ejercicios Finales — Grupo 12 (Compiladores II)

Implementación de los **5 programas del Grupo 12** (páginas 14–15 de `EjericiosFinalesCompisII.pdf`), organizados en un directorio independiente por ejercicio dentro de `ejercicios_finales/grupo12/`:

## Estructura de Directorios por Ejercicio

| Ejercicio | Tipo | Directorio | Código Fuente (`.txt`) | Código Intermedio 3 Direcciones (`.ci`) | Código Ensamblador Máquina TM (`.tm`) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **1. Expresión $(A+B)^2 / 3$** | Secuencial | `grupo12/ej1_expresion_ab/` | `ej1_expresion_ab.txt` | `ej1_expresion_ab.ci` | `ej1_expresion_ab.tm` |
| **2. Expresión $P^3 + Q^4 - 2P^2 < 680$** | Selectivo 1 | `grupo12/ej2_expresion_pq/` | `ej2_expresion_pq.txt` | `ej2_expresion_pq.ci` | `ej2_expresion_pq.tm` |
| **3. Descuento de Tienda** | Selectivo 2 | `grupo12/ej3_descuento/` | `ej3_descuento.txt` | `ej3_descuento.ci` | `ej3_descuento.tm` |
| **4. Elección (4 candidatos)** | Repetitivo 1 | `grupo12/ej4_eleccion/` | `ej4_eleccion.txt` | `ej4_eleccion.ci` | `ej4_eleccion.tm` |
| **5. Estadio (5 localidades)** | Repetitivo 2 | `grupo12/ej5_estadio/` | `ej5_estadio.txt` | `ej5_estadio.ci` | `ej5_estadio.tm` |

## Verificación automática (11/11 casos de prueba)

```powershell
.\venv\Scripts\python.exe ejercicios_finales\verificar.py -v
```
