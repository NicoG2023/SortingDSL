# SortingDSL

Proyecto académico para construir en JetBrains MPS un lenguaje de clasificación logística y un razonador formal. La especificación funcional y formal se mantiene en [SortingDSL.md](SortingDSL.md).

## Estado de los sprints

- **Sprint 0 — preparación:** repositorio, documentación de trabajo y entorno MPS preparados.
- **Sprint 1 — diseño formal:** propuesta del Hito 1 y especificación del lenguaje y del razonador documentadas.
- **Sprint 2 — Structure + Editor:** metamodelo de 14 conceptos del dominio, editor proyectivo y cuatro raíces válidas en `sortingdsl.sandbox.demo`.
- **Sprint 3 — Constraints + Typesystem:** validaciones declarativas, scoping contextual e inferencia estática implementados. El incremento 3.4 cierra el Sandbox y audita el Hito 2. MAKE de `sortingdsl` y MAKE de todo el proyecto tuvieron éxito en MPS 2026.2 build `262.11879.701`.
- **Incremento 4.1 — núcleo semántico y adaptador:** núcleo inmutable y sin dependencias MPS; adaptador separado extrae snapshots desde el AST.
- **Incremento 4.2 — enumeración y clasificación individual:** asignaciones validadas, enumerador perezoso, evaluador recursivo y clasificador individual implementados en el núcleo.
- **Incremento 4.3 — análisis formal y estadísticas:** `SortingReasoner` explora una sola vez el universo, aplica presupuestos `BigInteger`, conserva contadores exactos y un número acotado de testigos, distingue resultados `PROVEN`/`REFUTED`/`UNKNOWN`, y recopila estadísticas de reglas, zonas, redundancia individual, solapamientos y conflictos por pares. El adaptador contiene comprobaciones ejecutables contra los cuatro AST válidos y los tres inválidos originales.
- **Incremento 4.4 — integración visual:** la acción nativa **Analizar sistema de clasificación** abre una ventana Swing con Resumen, Contraejemplos, Reglas, Zonas, Solapamientos y Simulación. La solución `sortingdsl.reasoner.ui` depende del adaptador y del núcleo; ambos siguen independientes de la interfaz. La UI presenta tablas con encabezados y tooltips de identidad, una matriz de pares, distribución exclusiva por zona y simulación que invalida el resultado al editar o pegar entradas. En el cierre del incremento 6.1 el usuario confirmó visualmente que las etiquetas de cantidades y porcentajes de Zonas están fuera de las barras y tienen contraste adecuado.
- **Sprint 5 — Generator/TextGen e informes JSON:** `ReportSerializer`, `AnalysisReportGenerator` y TextGen sobre `SortingSystem` generan `<SystemName>.analysis.json` desde AST reales. El grafo MPS es acíclico: el adaptador reconoce conceptos por metadatos y no depende del módulo del lenguaje. El contrato v1 incluye el timeout efectivo. El procedimiento de generación y validación con recibo está en [generación de informes JSON](docs/generator/README.md).
- **Incremento 6.1 — pruebas nativas MPS:** bloques A, B, C.1 y D **COMPLETADOS**; C.2 **COMPLETADO** mediante generación real de MPS y validación por recibos; C.3 **COMPLETADO CON LIMITACIONES**: no se automatizó `EditorTestCase` para la edición proyectiva, que queda como cobertura manual complementaria. La suite nativa ejecutó 81/81 métodos; las regresiones Java (150/150), Python (9/9), los seis informes JSON y el rechazo de los tres sistemas inválidos pasaron. Consulta la [matriz y ejecución de pruebas MPS](docs/testing/mps-tests.md) y el [informe del incremento 6.1](INCREMENTO_6_1.md).
- **Incremento 6.2 — evaluación y auditoría:** benchmarks reproducibles, trazabilidad R00–R14 y auditoría técnica completados. Se ejecutaron cinco repeticiones por configuración: universo hasta 10.000.000 completo, reglas 4–64 con pares ON/OFF, presupuestos, cancelación y timeout. Java pasó 156/156 y Python 9/9; recibos de los seis informes validados. La clonación limpia en el mismo computador se comprobó a nivel Git/archivos; apertura, Make y aceptación visual del clon quedan pendientes de operación manual en MPS. No se probó en un segundo computador. Consulta [evaluación experimental](docs/evaluation/benchmark.md), [casos R00–R14](docs/evaluation/reference-cases.md), [portabilidad](docs/evaluation/portability.md) y [auditoría técnica](docs/evaluation/technical-audit.md). El informe local `INCREMENTO_6_2.md` no debe añadirse al commit.

La validez estructural y de tipos no demuestra las propiedades lógicas de un sistema de clasificación. Las cifras efectivas de los cuatro AST están documentadas en [arquitectura del razonador](docs/reasoner/architecture.md).

## Semántica estática

Constraints comprueba rangos enteros, unicidad de nombres de declaraciones y valores enum, y ubicación válida de los nodos. Las referencias de atributo, zona y valor enumerado se restringen al `SortingSystem` que las contiene. Los destinos que no pertenecen a ese ámbito producen diagnósticos de scope incluso si la referencia está enlazada a un nodo existente de otro sistema.

El Typesystem nativo de MPS infiere `Int`, `Bool` y `Enum(A)`. `Enum(A)` conserva la identidad de la declaración `A`; dos atributos enum distintos tienen tipos incompatibles aunque compartan nombres de valores. Se validan compatibilidad de comparaciones, operadores lógicos y condiciones booleanas. `LiteralKind` selecciona qué campo del literal se interpreta; puede cambiarse mediante el Inspector. MPS puede seguir reportando una referencia enum inactiva que está rota, porque el resolvedor de referencias revisa el enlace aunque el campo no participe en la inferencia.

## Sandbox

Abre el proyecto MPS desde la carpeta `SortingDSL/`.

- `sortingdsl.sandbox.demo`: raíces originales `TestSystem`, `AttributeDemo`, `ExpressionDemo` y `DistributionCenter`. MCP comprobó cero errores y advertencias en las cuatro.
- `sortingdsl.sandbox.invalid`: raíces intencionalmente inválidas `InvalidDeclarations`, `InvalidReferences` e `InvalidExpressions`. Sus errores se conservan para inspección; no representan fallos de compilación del lenguaje.

En el árbol de MPS, expande la solución `sortingdsl.sandbox`, abre el modelo `sortingdsl.sandbox.demo` para los ejemplos válidos o `sortingdsl.sandbox.invalid` para los inválidos y luego abre la raíz deseada. La comprobación semántica se ejecuta sobre el modelo o sobre cada raíz. No se repitió una prueba visual manual del editor durante el incremento 3.4.

| Raíz | Propósito |
|---|---|
| `TestSystem` | Reglas booleanas básicas. |
| `AttributeDemo` | Atributos enteros, booleanos, enum y zonas. |
| `ExpressionDemo` | Comparaciones, lógica y referencias enum. |
| `DistributionCenter` | Caso logístico de referencia. |
| `InvalidDeclarations` | Rango invertido, nombres repetidos y valores enum repetidos. |
| `InvalidReferences` | Referencias enlazadas a atributo, zona y valor enum reales de otro `SortingSystem`. |
| `InvalidExpressions` | Comparación Int/Bool, `NOT` de Int, comparación de enums distintos y condición no booleana. |

Diagnósticos observados en MCP: `InvalidDeclarations` tiene 1 error de rango y 4 emisiones del error de nombre duplicado (incluye ambos atributos y ambos valores `ON`); `InvalidReferences` tiene 1 error para cada referencia fuera de scope (el error enum se emite sobre los dos operandos); `InvalidExpressions` tiene tres reportes `SortingIntType` no es subtipo fuerte de `SortingBoolType` y uno `destinationLocal` no es subtipo fuerte de `priorityHigh`. Los detalles están en [validación del Hito 2](docs/hito2/validacion.md).

## Abrir, compilar y comprobar

Requisitos comprobados para este checkout: JetBrains MPS 2026.2 build `262.11879.701`, Git y servidor MPS MCP con Projectional Agent Toolkit. Abre `SortingDSL/`, compila el módulo de lenguaje `sortingdsl` mediante **Make** y, para comprobar compilación general, ejecuta Make del proyecto. La comprobación exhaustiva del Sandbox se obtiene sobre los modelos `sortingdsl.sandbox.demo` y `sortingdsl.sandbox.invalid` desde el checker de MPS/MCP. Espera diagnósticos en el segundo; el MAKE del lenguaje y de todo el proyecto fueron exitosos aunque ese modelo los tenga.

La biblioteca vendorizada se encuentra en `SortingDSL/lib/mps-extensions`, enlazada con `$PROJECT_DIR$/lib/mps-extensions`; contiene Cell Layout y Hacks de MPS Extensions `2026.1.27018.609296e` bajo Apache 2.0. Las dependencias de la biblioteca son módulos de MPS y el JDK, por lo que la ruta es relativa al proyecto. La compatibilidad de este subconjunto con MPS 2026.2 es experimental, no una garantía oficial; la distribución completa de MPS Extensions no se incluye.

### Abrir el razonador

Con `SortingDSL/` abierto en MPS, selecciona una raíz `SortingSystem` o uno de sus nodos descendientes en el editor proyectivo o el árbol del proyecto. Abre el menú contextual y elige **Analizar sistema de clasificación**. Consulta [la guía del razonador](docs/reasoner/user-guide.md) para presupuestos, resultados y simulación. La ventana admite maximización/restauración nativas; los resultados se refieren a la instantánea tomada al pulsar **Analizar**.

Para ejecutar las regresiones del núcleo desde la raíz del repositorio (después de Make de `sortingdsl.reasoner` en MPS):

```bash
./tests/reasoner/run.sh
```

El script compila con `javac --release 21` en un directorio temporal y ejecuta 21 pruebas de dominios, 31 de snapshots, 35 de enumeración/evaluación/clasificación, 37 del incremento 4.3 y 32 de serialización (156 en total). Seis comprobaciones de casos R00–R14 se añadieron en 6.2. Los harness usan las clases compiladas desde modelos MPS. La prueba integral sobre AST reales requiere MPS abierto y se repite mediante `SortingSystemReasonerChecks` en Console; los pasos están en [arquitectura del razonador](docs/reasoner/architecture.md).

### Ejecutar el benchmark del razonador

Después de hacer Make de `sortingdsl.reasoner` en MPS:

```bash
bash ./tests/benchmark/run.sh --csv /tmp/sortingdsl-benchmark.csv
```

El script necesita runtime Java 21 y un `javac` compatible con `--release 21`. Compila el harness a un directorio temporal, invoca el núcleo compilado real, limita cada análisis a 10 s y el conjunto a 600 s. Cada ejecución requiere un destino CSV nuevo; no sobrescribe evidencia existente por defecto. Consulta las [instrucciones del harness](tests/benchmark/README.md) para ajustar tamaños, repeticiones y presupuestos.

### Generar y comprobar informes JSON

Con `SortingDSL/` abierto en MPS, prepara una generación nueva desde la ventana MPS Console ejecutando `#removeGenSources(<project>)`. Luego captura el inicio UTC y ejecuta **Make** sobre `sortingdsl.sandbox.demo` y `sortingdsl.sandbox.fixtures` (o **Make whole project**). Esta preparación usa el mecanismo de MPS para quitar los outputs administrados; es necesaria porque MPS puede conservar el `mtime` de un archivo cuyo contenido no cambió. Los archivos `<SystemName>.analysis.json` se generan en `SortingDSL/solutions/sortingdsl.sandbox/source_gen/sortingdsl/sandbox/<modelo>/`.

Antes de **Generate Model**, captura el inicio de la ejecución en UTC. Después de generar `sortingdsl.sandbox.demo` y `sortingdsl.sandbox.fixtures` en MPS, registra y valida los archivos recién producidos:

```bash
python3 ./tests/generator/verify_json_reports.py --record-generation --started-at '2026-12-01T21:52:51Z'
python3 ./tests/generator/verify_json_reports.py
```

Sustituye la fecha ilustrativa por la hora real capturada después de `#removeGenSources` e inmediatamente antes de **Make**. El recibo guarda `mtime` y SHA-256; una validación posterior falla si falta un informe, el JSON es inválido, los datos no coinciden con los oráculos o el archivo cambió. Ejecuta además las pruebas negativas del validador:

```bash
bash ./tests/generator/run.sh
```


### Limitaciones conocidas

- MPS informa como error las referencias enum rotas incluso en el campo inactivo de un literal; `LiteralKind` solo gobierna el tipo inferido. No se suprimen estos diagnósticos.
- La edición de filas y completion del editor proyectivo no se automatizaron con `EditorTestCase` en el incremento 6.1; la estructura estática existente se conserva y esa interacción requiere comprobación manual en el IDE.
- El editor usa `de.itemis.mps.editor.celllayout` y conserva celdas horizontales/verticales y `GridLayoutFlattenStyle`; esto verifica la dependencia y la estructura proyectiva mediante MCP, no una interacción visual. Los conceptos candidatos `CellModel_Table`/`QueryFunction_TableModel` aparecen en el registro de MPS, pero no tienen instancias en `sortingdsl.editor`, y MCP marca el runtime de `jetbrains.mps.lang.editor.table` como desactualizado.
- El usuario confirmó manualmente la visualización de la gráfica de Zonas tras el rebuild. No se evaluaron aquí de forma independiente todos los temas, escalados, tamaños de pantalla ni controles de la ventana.
- No hay SAT/SMT, equivalencia lógica general ni generación Java. Las estadísticas porcentuales de un análisis incompleto usan como denominador únicamente las asignaciones exploradas y se identifican como parciales.
- La generación TextGen se verifica ejecutando Make de MPS y el validador Python con recibos; no existe una aserción nativa de `jetbrains.mps.lang.test` sobre el archivo final. No se demostró clonación limpia en otro equipo.
- En 6.2, el clon limpio `/tmp/sortingdsl-6.2-portability-3ba31c2` no se abrió en MPS porque esta sesión no puede controlar la apertura del proyecto en la instancia conectada. La apertura, bootstrap, Make, 81 pruebas nativas y aceptación visual están identificadas como pendientes; el clon se conserva para esa revisión.
- El enunciado académico original y sus capturas no están versionados aquí. La auditoría queda limitada a los requisitos registrados en `SortingDSL.md` y en la propuesta del Hito 1.

Consulta [docs/typesystem-sprint-3.md](docs/typesystem-sprint-3.md) para la evidencia del Typesystem y [docs/hito2/validacion.md](docs/hito2/validacion.md) para la matriz de requisitos, los resultados de MCP y las limitaciones.

### Primera compilación desde una clonación limpia

Al abrir SortingDSL por primera vez, MPS puede mostrar errores como `concept is not found`, `Can't find language: sortingdsl` o `No runtime information for language sortingdsl`, debido a que el runtime del lenguaje todavía no ha sido generado.

Para inicializar el lenguaje:

1. Abrir el proyecto `SortingDSL` en JetBrains MPS 2026.2.
2. Acceder a **File → Settings → Build, Execution, Deployment → Generator**.
3. Desactivar temporalmente **Check models for errors before generation**.
4. Seleccionar el módulo de lenguaje `sortingdsl` y ejecutar **Rebuild Language**.
5. Una vez generado correctamente el lenguaje, reactivar la opción de validación previa.
6. Verificar los ejemplos de Sandbox.

Los ejemplos de `sortingdsl.sandbox.invalid` contienen errores semánticos intencionales y se utilizan para demostrar las capacidades de validación del lenguaje.

No es necesario instalar bibliotecas externas adicionales, ya que las dependencias de Cell Layout están incluidas en el repositorio.
