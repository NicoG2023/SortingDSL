# Evaluación experimental del razonador

- **Ejecución definitiva registrada en el CSV:** 2026-12-02, 04:09:07–04:10:35 UTC.
- **Commit base:** `3ba31c2a3c3fd9407fa277b4dc7b4f702fdb1068` (`main`; commit aprobado de 6.1).
- **Datos brutos:** [benchmark-results.csv](benchmark-results.csv), 107 filas de medición individual y 21 filas agregadas.
**Reproducción:** [tests/benchmark/README.md](../../tests/benchmark/README.md).

## Objetivos y alcance

Medir el tiempo de razonamiento del `SortingReasoner` compilado desde el módulo MPS, frente al tamaño del universo, el número de reglas y las opciones de pares y de ejecución parcial. El experimento utiliza snapshots construidos por las APIs públicas del núcleo y ejecuta sin ventana gráfica. No se modificó código de producción.

Es un benchmark experimental sencillo, no un estudio exhaustivo del rendimiento de la JVM. Cinco repeticiones permiten describir esta ejecución y su variación inmediata; no demuestran por sí solas una complejidad asintótica ni constituyen una caracterización general de otras máquinas.

## Método

- Harness independiente de la UI: `tests/benchmark/ReasonerBenchmark.java` llama al `SortingReasoner.analyze` real, a `ReportSerializer.serialize` y construye `SortingSystemSnapshot` con las clases del módulo `sortingdsl.reasoner`.
- El script compila solo el harness con `javac --release 21` a un directorio temporal y lo elimina con `trap`. Los `.class` del razonador proceden de `SortingDSL/solutions/sortingdsl.reasoner/classes_gen`; el script falla si no están presentes.
- Dos calentamientos por configuración y cinco mediciones completas. La matriz contiene 6 tamaños × 5, 5 cantidades de reglas × 2 opciones × 5 y 5 presupuestos × 5. Cancelación y timeout se miden una vez cada uno. Los tiempos usan `System.nanoTime()`.
- Snapshot, razonamiento y serialización se cronometran por separado. La columna principal es `reasoningNs`; la serialización usa el `ReportSerializer` de producción. El CSV conserva cada repetición, conteos, propiedades, causa, cantidad y contenido del primer testigo cuando existe; incluye mediana, mínimo, máximo y mediana de asignaciones/s en las filas resumen.
- Cada resultado comprueba `explored = uncovered + unique + conflicts`; toda ejecución completa comprueba `explored = universe`. La familia de tamaños tiene resultado conocido: cada tupla satisface cuatro reglas al mismo destino, por lo que todas deben ser únicas. La familia de reglas alterna dos destinos, de modo que todas las tuplas son conflictivas y las reglas se activan simultáneamente.
- Límite por análisis: 10 s. Límite interno del conjunto: 600 s. El proceso tiene además `timeout` de 610 s. No se desactivaron guardas del razonador.

## Entorno experimental

| Elemento | Valor observado |
|---|---|
| CPU | Intel Core i5-7600K @ 3.80 GHz |
| Recursos | 4 núcleos / 4 hilos; 31 GiB RAM total, cerca de 21 GiB disponibles antes de la prueba |
| Sistema operativo | Ubuntu 24.04 LTS, x86_64 |
| Runtime Java | OpenJDK 21.0.13.1, 64-Bit Server VM |
| `javac` | 24.0.1; compilación compatible ejecutada con `--release 21` |
| MPS | JetBrains MPS 2026.2, build `262.11879.701` |
| Commit | `3ba31c2a3c3fd9407fa277b4dc7b4f702fdb1068`; la producción no difiere del tag `sprint-5` |
| JVM del benchmark | Opciones por defecto; sin `-Xms`, `-Xmx` ni flags de GC adicionales. Heap máximo estimado por VM: 7,83 GiB |
| Calentamiento / repeticiones | 2 / 5 por configuración; cancelación y timeout, 1 observación |
| Límites | 10 s por análisis; 600 s suite; 610 s watchdog externo |

No se midió memoria atribuible al algoritmo. La RAM total no es una medida del heap ocupado y no se presenta como tal.

## Experimento 1: tamaño del universo

Un atributo entero `x` recorre `[0..N-1]`; cuatro reglas tienen la misma forma estructural `x >= 0 AND x <= N-1` y apuntan a una sola zona. El número de atributos (1), reglas (4), zonas (2 declaradas, una alcanzada) y estructura de expresiones permanece constante. En una ejecución completa se esperan `unique=N`, `uncovered=0`, `conflicts=0`.

| N exacto | Exploradas | Únicas / vacías / conflictos | Mediana razonamiento | Rango (mín.–máx.) | Mediana asignaciones/s | Estado |
|---:|---:|---:|---:|---:|---:|---|
| 120 | 120 | 120 / 0 / 0 | 1,462 ms | 0,741–1,751 ms | 82.058 | COMPLETE |
| 1.000 | 1.000 | 1.000 / 0 / 0 | 5,957 ms | 4,887–9,346 ms | 167.866 | COMPLETE |
| 10.000 | 10.000 | 10.000 / 0 / 0 | 20,829 ms | 14,204–21,856 ms | 480.097 | COMPLETE |
| 100.000 | 100.000 | 100.000 / 0 / 0 | 78,141 ms | 74,120–140,208 ms | 1.279.745 | COMPLETE |
| 1.000.000 | 1.000.000 | 1.000.000 / 0 / 0 | 733,110 ms | 718,189–750,148 ms | 1.364.053 | COMPLETE |
| 10.000.000 | 10.000.000 | 10.000.000 / 0 / 0 | 7.411,756 ms | 7.401,574–7.493,797 ms | 1.349.208 | COMPLETE |

Las cinco mediciones individuales por tamaño están en el CSV. En la mayor configuración se completó la cardinalidad exacta en las cinco repeticiones, todas bajo el límite de 10 s. La mediana entre 1 M y 10 M crece aproximadamente 10,11 veces para un universo 10 veces mayor. La tasa se estabiliza cerca de 1,35–1,36 millones de asignaciones/s en esos dos tamaños. Esto describe esta familia y esta máquina; no prueba una ley de escalamiento para cualquier AST.

La construcción de snapshot mediana quedó entre 0,13 y 1,00 ms y no creció con N porque el snapshot contiene una sola declaración de dominio; la primera configuración muestra más variación de JVM. La serialización de reporte mediana quedó entre 0,24 y 1,52 ms; ambas columnas separadas constan en el CSV.

## Experimento 2: número de reglas y matriz de pares

El universo fijo tiene 10.000 asignaciones (`x` entre 0 y 9.999). Todas las reglas son `true`, con número de expresiones y longitud por regla comparable. Los destinos alternan entre `zoneA` y `zoneB`: hay activación simultánea y un conflicto por asignación. Se comparó la opción real `collectConflictMatrix` activada/desactivada. El harness comprueba que universo, conteos fundamentales y propiedades coinciden entre ambas ejecuciones; además confirma que la matriz contiene `r(r-1)/2` solapamientos al activarse y queda vacía al desactivarse.

| Reglas | Pares | Mediana | Rango (mín.–máx.) | Mediana asignaciones/s | Razón mediana pares ON/OFF |
|---:|---|---:|---:|---:|---:|
| 4 | OFF | 10,250 ms | 9,839–10,405 ms | 975.620 | — |
| 4 | ON | 24,177 ms | 23,987–25,732 ms | 413.612 | 2,36× |
| 8 | OFF | 17,108 ms | 15,619–24,249 ms | 584.530 | — |
| 8 | ON | 72,447 ms | 44,218–89,257 ms | 138.031 | 4,24× |
| 16 | OFF | 15,575 ms | 14,549–16,242 ms | 642.070 | — |
| 16 | ON | 143,360 ms | 141,548–146,746 ms | 69.754 | 9,20× |
| 32 | OFF | 23,781 ms | 23,319–26,137 ms | 420.502 | — |
| 32 | ON | 611,959 ms | 609,042–624,077 ms | 16.341 | 25,73× |
| 64 | OFF | 43,700 ms | 43,361–46,933 ms | 228.833 | — |
| 64 | ON | 2.944,602 ms | 2.885,335–3.000,905 ms | 3.396 | 67,38× |

Las cinco mediciones individuales están en el CSV. La comparación muestra un costo creciente de la matriz, marcado a 32 y 64 reglas. La opción ON no alteró las 10.000 asignaciones conflictivas ni las propiedades: cobertura PROVEN, consistencia REFUTED y determinismo total REFUTED. En OFF se obtuvieron los mismos resultados fundamentales.

La variación de algunas filas OFF y el rango más ancho a 64 reglas ON muestran por qué se informan cinco medidas, no un único tiempo. Hay efectos de JIT, GC y carga del sistema; el rendimiento no es monótono en cada paso (por ejemplo, el mediano OFF de r=16 resulta algo menor que el de r=8).

## Experimento 3: presupuesto, cancelación y timeout

Presupuesto: universo de un millón de asignaciones, cuatro reglas siempre activas y dos destinos; la primera tupla `x=0` ya es un conflicto. Todas las mediciones parciales terminaron por `ASSIGNMENT_BUDGET`, con estado JSON equivalente `LIMIT_EXCEEDED`.

| Presupuesto | Exploradas | Conflictos | Mediana | Rango | Cobertura / consistencia / determinismo | Testigo retenido |
|---:|---:|---:|---:|---:|---|---|
| 0 | 0 | 0 | 0,012 ms | 0,010–0,017 ms | UNKNOWN / UNKNOWN / UNKNOWN | No |
| 100 | 100 | 100 | 0,524 ms | 0,471–0,534 ms | UNKNOWN / REFUTED / REFUTED | Sí |
| 1.000 | 1.000 | 1.000 | 2,123 ms | 2,031–2,914 ms | UNKNOWN / REFUTED / REFUTED | Sí |
| 10.000 | 10.000 | 10.000 | 20,853 ms | 20,739–24,665 ms | UNKNOWN / REFUTED / REFUTED | Sí |
| 100.000 | 100.000 | 100.000 | 169,662 ms | 147,290–251,152 ms | UNKNOWN / REFUTED / REFUTED | Sí |

El primer testigo de conflicto, almacenado por el CSV, es `assignment{x=0}; rules=R1|R2|R3|R4; destinations=zoneA|zoneB`. El conflicto encontrado refuta consistencia y determinismo incluso con análisis parcial. Ningún hueco fue observado; por eso cobertura permanece UNKNOWN. Con presupuesto cero no se hizo ninguna afirmación universal ni se inventó un testigo.

La cancelación se señaló desde un hilo cooperativo después de 20 ms: el motor observó la solicitud entre asignaciones, produjo `CANCELLED` con 11.328 exploradas, 22,890 ms medidos y estados UNKNOWN. El plazo de 10 ms terminó como `TIME_LIMIT` tras 3.842 exploraciones y 10,011 ms medidos. No se espera igualdad exacta con el deadline: el motor comprueba la señal antes de obtener cada siguiente asignación y completa el trabajo de la actual. Estas observaciones son experimentales y no son pruebas unitarias temporales frágiles.

## Complejidad y discusión

La documentación formal expresa `O(N × (k + L + r²))`, donde N es el número explorado (N completo si termina exhaustivamente), k atributos, L tamaño agregado de expresiones y r reglas. El término cuadrático describe, en particular, acumular solapamientos/conflictos por pares. El caso con pares ON ejercitó todos los pares simultáneamente: el tiempo mediano subió de 24 ms con 4 reglas a 3,37 s con 64 reglas.

La implementación efectiva añade una precisión a esa lectura. En `SortingReasoner` generado, para cada destino alcanzado se vuelve a recorrer la lista de reglas activas para identificar si una regla es contribuyente único. En el peor caso, si crece el número de destinos y reglas activas, esta etapa también puede llegar a O(r²) por asignación aunque la matriz de pares esté apagada. En el fixture de este experimento hay como máximo dos destinos, así que la búsqueda de contribución es O(r) y el costo OFF se aproxima más al recorrido de reglas. Con pares ON, el bucle `i < j` sobre reglas activas introduce explícitamente el término O(a²), con a reglas activas (a ≤ r). La cota documental es una cota superior adecuada, pero atribuir todo su r² exclusivamente a la matriz omite la ruta de contribución única en modelos con muchas zonas.

La enumeración es perezosa y no materializa el producto cartesiano. No se midió memoria del heap ni memoria nativa, así que no se derivan consumos de RAM de `free`, del límite de heap o del tiempo. La complejidad espacial esperada se describe en [arquitectura del razonador](../reasoner/architecture.md): depende de atributos, expresiones, reglas, zonas, testigos acotados y, cuando se activa, la matriz de pares y sus testigos; no conserva todas las asignaciones.

## Amenazas a validez y límites

- Solo se usó una máquina, un proceso y un snapshot sintético por familia. No hay comparación independiente con otro algoritmo.
- La carga de CPU, frecuencia dinámica, JIT, GC, asignaciones temporales y estado de caché afectan los tiempos. No se forzó GC entre repeticiones ni se aisló el proceso.
- La familia de tamaño mantiene un solo atributo y cuatro reglas sencillas; no representa crecimiento simultáneo de k, L o r.
- La familia de reglas mantiene dos zonas y predicados constantes siempre verdaderos. Fuerza coincidencias y conflictos, pero no modela expresiones de distinta dificultad.
- Cinco repeticiones y dos calentamientos son un protocolo pequeño. No se presenta como estudio exhaustivo de JVM ni como prueba formal de complejidad.
- El timeout y la cancelación dependen de tiempo y carga; sus conteos se registran como una sola observación y no como benchmarks estadísticos.
- La medición se hizo con `javac 24 --release 21` y runtime Java 21. No se hizo en un segundo computador.
- La vista UI y el análisis visual no se midieron. No se cambió el razonador de producción para aumentar el rendimiento.

## Conclusiones

En esta ejecución, el núcleo terminó cinco veces el universo de 10 millones en menos de 7,5 s por repetición y comprobó el resultado matemático esperado. A 10.000 asignaciones, las estadísticas por pares tuvieron costo perceptible desde 4 reglas y crecieron con fuerza hasta 64 reglas, aunque los datos no prueban una ley asintótica general. Los presupuestos detuvieron la enumeración en el límite configurado, y el motor conservó el testigo encontrado sin declarar cobertura universal. Las opciones de timeout y cancelación produjeron estados parciales UNKNOWN para propiedades no demostradas.
