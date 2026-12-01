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
- **Incremento 4.4 — integración visual:** la acción nativa **Analizar sistema de clasificación** abre una ventana Swing con Resumen, Contraejemplos, Reglas, Zonas, Solapamientos y Simulación. La solución `sortingdsl.reasoner.ui` depende del adaptador y del núcleo; ambos siguen independientes de la interfaz. La UI presenta tablas con encabezados y tooltips de identidad, una matriz de pares, distribución exclusiva por zona y simulación que invalida el resultado al editar o pegar entradas. El checker y MAKE de MPS verifican los modelos y la compilación; la interacción visual todavía requiere comprobación manual en un IDE con ventana gráfica.
- **Sprint 5 — Generator/TextGen e informes JSON:** `ReportSerializer`, `AnalysisReportGenerator` y componente `TextGen` sobre `SortingSystem` implementados. Genera `<SystemName>.analysis.json` en UTF-8 conforme al contrato v1 a partir de una única ejecución de `SortingReasoner`, rechaza modelos estáticamente inválidos y cuenta con suite de verificación JSON (`tests/generator/verify_json_reports.py`) junto con las 124 regresiones del núcleo. Documentación en [generación de informes JSON](docs/generator/README.md).
- **Sprint 6 — validación final y cierre del Hito 3:** pruebas nativas en `sortingdsl.tests` con `StaticSemantics_Declarations` (`5/5` aprobados), trabajo en `Scopes_References@tests` y cierre documental en [validación final del Hito 3](docs/hito3/Readme.md) listo para integrar a `main`.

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
En `sortingdsl.tests` se ejecutaron y pasaron en verde `StaticSemantics_Declarations` (`5/5`), y se trabajó en `Scopes_References@tests` para pruebas de scoping.

Para ejecutar las regresiones del núcleo desde la raíz del repositorio (después de Make de `sortingdsl.reasoner` en MPS):

```bash
./tests/reasoner/run.sh
```

El script compila con `javac --release 21` en un directorio temporal y ejecuta 21 pruebas de dominios, 31 de snapshots, 35 del incremento 4.2 y 37 del incremento 4.3. Los harness usan las clases compiladas desde modelos MPS. La prueba integral sobre AST reales requiere MPS abierto y se repite mediante `SortingSystemReasonerChecks` en Console; los pasos están en [arquitectura del razonador](docs/reasoner/architecture.md).

### Generar y comprobar informes JSON

Con `SortingDSL/` abierto en MPS, ejecuta **Make** sobre `sortingdsl` y luego **Generate Model** sobre el modelo sandbox deseado (por ejemplo, `sortingdsl.sandbox.demo` o `sortingdsl.sandbox.fixtures`). Los archivos `<SystemName>.analysis.json` se generan en `SortingDSL/solutions/sortingdsl.sandbox/source_gen/sortingdsl/sandbox/<modelo>/`.

Para validar los reportes generados y los escenarios borde del serializador desde la raíz del repositorio:

python ./tests/generator/verify_json_reports.py


### Limitaciones conocidas

- MPS informa como error las referencias enum rotas incluso en el campo inactivo de un literal; `LiteralKind` solo gobierna el tipo inferido. No se suprimen estos diagnósticos.
- La interacción visual de filas, completion y alineación necesita una comprobación manual en el IDE. Las verificaciones de este incremento fueron por MCP; la inspección estática confirma que la proyección editable existente sigue en el modelo.
- El editor usa `de.itemis.mps.editor.celllayout` y conserva celdas horizontales/verticales y `GridLayoutFlattenStyle`; esto verifica la dependencia y la estructura proyectiva mediante MCP, no una interacción visual. Los conceptos candidatos `CellModel_Table`/`QueryFunction_TableModel` aparecen en el registro de MPS, pero no tienen instancias en `sortingdsl.editor`, y MCP marca el runtime de `jetbrains.mps.lang.editor.table` como desactualizado.
- La ventana Swing no ha tenido comprobación visual manual en MPS; tema, escalado, pantalla pequeña y controles quedan pendientes. No hay exportación JSON, SAT/SMT, equivalencia lógica general ni generación Java. Las estadísticas porcentuales de un análisis incompleto usan como denominador únicamente las asignaciones exploradas y se identifican como parciales.
- La integración de MPS se ejecuta desde Console; todavía no está empaquetada como una suite `@tests` automatizable sin IDE. No se demostró clonación limpia en otro equipo.
- El enunciado académico original y sus capturas no están versionados aquí. La auditoría queda limitada a los requisitos registrados en `SortingDSL.md` y en la propuesta del Hito 1.
- En la suite nativa `@tests` de `sortingdsl.tests` se priorizó la validación de semántica estática (`StaticSemantics_Declarations`) y el cierre oportuno del Sprint 6 para pasar a `main`, apoyando la verificación del razonador y del JSON en `./tests/reasoner/run.sh` y `./tests/generator/verify_json_reports.py`.

Consulta [docs/typesystem-sprint-3.md](docs/typesystem-sprint-3.md) para la evidencia del Typesystem, [docs/hito2/validacion.md](docs/hito2/validacion.md) para la matriz de requisitos, los resultados de MCP y las limitaciones, y [docs/hito3/validacion-final.md](docs/hito3/validacion-final.md) para la validación final del Hito 3 (para integrar a `main`).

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
