# SortingDSL: núcleo semántico y razonador

## Alcance y módulos

Los incrementos 4.1–4.4 implementan un núcleo Java independiente de MPS, un adaptador MPS separado, un razonador exhaustivo por enumeración finita y una interfaz gráfica nativa. Sprint 5 añade serialización y TextGen directo. Los módulos relevantes son `sortingdsl`, `sortingdsl.reasoner`, `sortingdsl.reasoner.adapter`, `sortingdsl.reasoner.ui` y `sortingdsl.sandbox`. El grafo efectivo es acíclico: `sortingdsl → adapter → reasoner`; UI también depende de adapter/reasoner; reasoner depende solo del JDK. El adaptador usa MPS OpenAPI y metadatos de runtime para identificar los conceptos y no depende del módulo `sortingdsl`. El lenguaje conserva la llamada TextGen a `AnalysisReportGenerator` del adaptador. El núcleo no importa MPS ni conserva nodos `SNode`. El adaptador extrae el AST vivo y construye un `SortingSystemSnapshot` inmutable. Sprint 5 no modificó Structure, Editor, Constraints, Typesystem, UI ni los AST originales del Sandbox.

El núcleo contiene 19 raíces: las 12 originales y siete componentes semánticos incorporados en 4.1–4.3. El adaptador tiene tres clases: `SortingSystemMpsAdapter`, `SortingSystemAdapterChecks` y `SortingSystemReasonerChecks`. El primero valida que haya acceso de lectura al repositorio, extrae dominios, atributos, zonas, reglas, destinos y árboles de expresiones y delega la validación semántica al snapshot. Las dos últimas clases son helpers ejecutables desde MPS Console; no son fixtures ni reemplazan el AST.

La integración gráfica define la acción `AnalyzeSortingSystem` (etiqueta visible **Analizar sistema de clasificación**) y el grupo `SortingSystemActions`, contribuidos al menú de nodos del árbol y al menú contextual del editor. `SortingReasonerWindow` usa un `JFrame` no modal para permitir maximización/restauración nativas, tamaño inicial limitado al área útil disponible y el ciclo de vida del proyecto MPS. Ofrece las seis pestañas descritas en [la guía de usuario](user-guide.md): tablas Swing con encabezados y tooltips para IDs internos, barras de distribución exclusiva por zona y una matriz de solapamientos indexada en ambas direcciones. La simulación construye controles desde los atributos del snapshot y un `DocumentListener` invalida resultados al editar texto. El acceso a `SNode` ocurre bajo `requiredAccess=read`: se localiza el `SortingSystem` contenedor y el adaptador captura el snapshot dentro de una acción de lectura. El análisis opera solo sobre el snapshot, en un hilo de trabajo sin retener el acceso al repositorio. La actualización de Swing vuelve al event dispatch thread. La cancelación usa el soporte cooperativo existente del razonador. Un contador de generación impide que una ejecución anterior sobrescriba una nueva; el cierre solicita cancelación y descarta las actualizaciones tardías. La cabecera de resultados identifica el snapshot capturado al iniciar.

## Componentes del núcleo

| Componente | Responsabilidad |
|---|---|
| `DomainSpec`, `ClosedIntegerDomain`, `BooleanDomain`, `EnumDomain`, `EnumValueSpec` | Dominios inmutables y cardinalidad exacta. |
| `AttributeDeclaration`, `ZoneSpec`, `RuleSpec` | Identidad persistente y declaraciones del sistema. |
| `Expression`, `ComparisonOperator`, `LogicalOperator` | Árbol tipado de literales, referencias, comparaciones, lógica y negación. |
| `SortingSystemSnapshot` | Validación, orden de declaraciones y cardinalidad del universo con `BigInteger`. |
| `AssignedValue`, `Assignment` | Valores etiquetados y tuplas completas, tipadas y dentro del dominio. |
| `DomainEnumerator` | Iterador perezoso del producto cartesiano; el último atributo varía más rápido. |
| `ExpressionEvaluator`, `AssignmentClassifier`, `ClassificationResult` | Evaluación pura y clasificación de una asignación; los destinos se deduplican por identidad. |
| `SortingReasoner` | Exploración global, estados formales, testigos, estadísticas P1, presupuestos y cancelación. |

## Generación JSON de Sprint 5

El TextGen del concepto `SortingSystem` invoca `AnalysisReportGenerator` desde MPS. Este obtiene el snapshot bajo acción de lectura, rechaza AST inválidos antes de invocar el núcleo, ejecuta `SortingReasoner` una vez y delega el JSON a `ReportSerializer`. El adaptador solo compara nombres/metadatos (`sortingdsl.structure.*`) y usa `SNode`/MPS OpenAPI; la inspección de código generado confirmó que no importa clases generadas del lenguaje. La dependencia `sortingdsl.reasoner.adapter → sortingdsl` se eliminó por MCP y MAKE confirmó que el adaptador sigue compilando. No se añadió Generator intermedio.

El bloque JSON `analysis.timeout` conserva `{ "value": n, "unit": "TIME_UNIT" }` desde las mismas `SortingReasoner.Options` usadas en el análisis. TextGen usa `{ "value": 10000, "unit": "MILLISECONDS" }`. El valor cero deshabilita el timeout; `completionReason` mantiene `TIME_LIMIT` y `statisticsPartial` no cambia. La descripción completa del contrato v1 está en [docs/generator/README.md](../generator/README.md).

La generación ocurre con **Generate Model** de MPS (o el MAKE del modelo) para `sortingdsl.sandbox.demo` y `sortingdsl.sandbox.fixtures`; no existe runner headless en este incremento. `tests/generator/verify_json_reports.py` requiere un recibo registrado después de capturar el inicio de esa ejecución. El recibo fija mtime y SHA-256 de los seis informes y rechaza outputs faltantes, modificados o anteriores al inicio registrado. Los modelos `InvalidDeclarations`, `InvalidReferences` e `InvalidExpressions` son rechazados por adaptación antes del razonamiento. MPS puede dejar outputs de cero bytes tras TextGen fallido; el validador los reconoce solo si el recibo corresponde al intento actual y no acepta un JSON exitoso antiguo.

Los IDs de atributos, zonas, reglas y valores enum son IDs persistentes, no nombres. Los enums son nominales: se conserva tanto la identidad de la declaración como la del valor. Sistemas sin reglas son snapshots válidos. Cada asignación tiene un valor por atributo; una clasificación usa el conjunto `F(x)` de destinos distintos, no el número de reglas satisfechas.

## Semántica formal implementada

Sea `U` el producto cartesiano de los dominios declarados; `N = |U|` se calcula exactamente con `BigInteger`. Para cada regla `rᵢ = (φᵢ,zᵢ)`, sea `M(x) = {i | φᵢ(x)}` y `F(x) = {zᵢ | i ∈ M(x)}`. `F(x)` es un conjunto: varias reglas satisfechas hacia la misma zona aportan una sola zona.

Sea `E ⊆ U` el conjunto de asignaciones efectivamente exploradas hasta el motivo de terminación. El análisis cuenta la partición observada:

- `E₀ = {x ∈ E : \|F(x)\| = 0}`: sin clasificación.
- `E₁ = {x ∈ E : \|F(x)\| = 1}`: clasificación única.
- `Eₘ = {x ∈ E : \|F(x)\| > 1}`: conflicto entre destinos.

Por tanto, `exploradas = |E₀| + |E₁| + |Eₘ|` y `cubiertas = |E₁| + |Eₘ|`. Estos invariantes describen la muestra explorada, incluso si `E ≠ U`; se comprueban en el harness. Las propiedades universales se definen sobre `U`:

| Propiedad | Definición | Contraejemplo |
|---|---|---|
| Cobertura | `∀x ∈ U: \|F(x)\| ≥ 1` | `F(x) = ∅` |
| Consistencia | `∀x ∈ U: \|F(x)\| ≤ 1` | Dos o más zonas distintas en `F(x)`. |
| Determinismo total | `∀x ∈ U: \|F(x)\| = 1` | Cualquier `x` sin cobertura o con conflicto. |

Cada propiedad informa `PROVEN`, `REFUTED` o `UNKNOWN`. Un testigo encontrado refuta de inmediato su propiedad aunque la búsqueda sea parcial. Solo `COMPLETE` sin testigos prueba una propiedad universal; una exploración parcial sin testigo deja el estado `UNKNOWN`. Determinismo total queda refutado si falta cobertura o hay conflicto.

## Exploración, presupuesto y terminación

`SortingReasoner.analyze(snapshot, options)` construye un iterador nuevo de `DomainEnumerator` y consume cada asignación a lo sumo una vez. Para cada tupla llama al `AssignmentClassifier` existente, agrega las propiedades y estadísticas y conserva solo las listas de testigos acotadas. No materializa `U` ni retiene todas las asignaciones. El orden deriva del orden de declaraciones y dominios; los primeros testigos son estables entre ejecuciones.

`Options` acepta un presupuesto de asignaciones `BigInteger`, un límite de testigos por tipo, activación de la matriz de pares, un `BooleanSupplier` de cancelación y un plazo explícito con unidad `TimeUnit`. El motor revisa cancelación, plazo y presupuesto antes de obtener cada tupla. Los motivos son `COMPLETE`, `ASSIGNMENT_BUDGET`, `CANCELLED` y `TIME_LIMIT`.

- Presupuesto cero: no se explora ninguna tupla; el resultado es parcial salvo que el iterador ya esté vacío. Las propiedades sin refutación quedan `UNKNOWN`.
- Presupuesto negativo: se rechaza al crear `Options` con `IllegalArgumentException`.
- Presupuesto menor que `N`: se exploran exactamente ese número de asignaciones; una refutación ya hallada se conserva, y la ausencia de testigos no prueba propiedades.
- Presupuesto igual o superior a `N`: permite completar la iteración, pero no obliga a consumirlo: la cancelación o el límite temporal pueden terminar antes. Solo una iteración exhaustiva sin interrupción produce `COMPLETE`. El motor no usa `int` ni `long` para cardinalidad o presupuesto.
- `Options.exhaustive(snapshot)`: fija el presupuesto en la cardinalidad exacta del snapshot, incluso si supera `Long.MAX_VALUE`.
- Límite de testigos cero: no almacena testigos, pero mantiene los contadores y estados. Un límite positivo guarda solo los primeros testigos en orden de enumeración.
- Límite temporal cero: deshabilita el plazo. Uno positivo requiere una unidad explícita. Cancelación y plazo producen estados incompletos distintos; la evaluación no los convierte en éxito.

Los porcentajes de cobertura y clasificación única son razones calculadas con `BigDecimal` y convertidas al final a `double`. En análisis completo su denominador es `N`; en análisis parcial es la cantidad de asignaciones exploradas y las estadísticas se identifican como parciales. Con denominador cero el porcentaje es 0. Los contadores y denominadores permanecen exactos; no se reportan tasas de muestra como tasas del universo.

## Estadísticas P1

Se contrastaron las definiciones de `SortingDSL.md` (secciones 7.2–7.4 y algoritmo de 8.3) antes de implementarlas.

- **Por regla:** `ruleMatchCounts[r]` cuenta las asignaciones exploradas que satisfacen la condición. Se permiten solapamientos entre reglas.
- **Por zona alcanzable:** `zoneReachCounts[z]` cuenta asignaciones cuyo conjunto `F(x)` contiene la zona. Una asignación conflictiva contribuye a varias zonas.
- **Por zona exclusiva:** `zoneExclusiveCounts[z]` cuenta asignaciones con `F(x) = {z}`. No se confunde con alcance.
- **Satisfacibilidad:** existe una asignación que activa la regla. Un testigo positivo prueba `PROVEN` incluso en una muestra; cero activaciones solo da `REFUTED` tras completar el universo y `UNKNOWN` si fue parcial.
- **Redundancia individual:** eliminar una regla `r` preserva `F(x)` para toda entrada del sistema original. Para cada asignación, la regla no es redundante si es la única regla satisfecha que aporta su destino. El razonador marca esa evidencia durante la única exploración, sin volver a enumerar por regla. Una evidencia única refuta redundancia aun en exploración parcial; la ausencia de esa evidencia solo prueba redundancia al completar el universo.
- **Insatisfacible frente a redundante:** son resultados separados. Una regla insatisfacible tiene satisfacibilidad `REFUTED` en análisis completo y, por la definición de la especificación, también redundancia `PROVEN`; así se distingue de una regla satisfacible redundante. En análisis parcial sin activaciones, ambas conclusiones permanecen `UNKNOWN` salvo que ya exista evidencia positiva suficiente.
- **Solapamiento:** `overlapPairCounts` tiene una entrada para cada par no ordenado de identidades de reglas distintas, incluidos ceros. Cuenta asignaciones donde ambas reglas se activan, sin importar si comparten destino.
- **Conflicto por par:** `conflictPairCounts` cuenta solo asignaciones donde ambas reglas se activan y apuntan a destinos distintos; incluye testigo por par. La identidad se preserva mediante `RulePair` con IDs estables. No se cuenta la diagonal. Los conteos de pares pueden sumar más que la cantidad de paquetes conflictivos, porque un paquete puede involucrar varios pares.

La matriz de solapamiento se puede desactivar mediante opciones; por omisión está habilitada. Los resultados y mapas son copias inmutables. En parcial, todos los contadores son de la muestra explorada, y las propiedades P1 respetan las mismas reglas de evidencia que P0.

## Complejidad y espacio

Sean `N` la cardinalidad del universo, `k` el número de atributos, `L` el total de nodos en los árboles de condición de todas las reglas, `r` el número de reglas, `z` el número de zonas, `B` el límite de testigos por tipo y `q` el número de pares de reglas con conflictos observados. Se abstraen como costo constante los accesos a mapas por ID, operaciones aritméticas sobre contadores de tamaño acotado y la comparación de un valor de dominio; las expresiones booleanas se recorren con cortocircuito, por lo que `L` es una cota por asignación y no un costo mínimo.

El iterador usa `O(k)` memoria de cursor; materializar y validar una asignación cuesta `O(k)` más las comprobaciones de pertenencia de enums. Evaluar todas las reglas cuesta como máximo `O(L+r)` por tupla, bajo las abstracciones indicadas. El agregado de contribución única por destino y la matriz de pares pueden recorrer pares de reglas en el peor caso `O(r²)` por tupla. Así, la cota temporal es `O(N·(k + L + r²))` con la matriz P1 habilitada; los límites inferiores dependen de reglas y zonas activas. Sin matriz, el recorrido de pares de conflicto desaparece, pero el cálculo de contribuciones de redundancia sigue teniendo una cota cuadrática. El producto `N` puede crecer exponencialmente con el número de atributos y cardinalidades.

El espacio adicional por encima del snapshot es `O(k + r + z + r² + B·(k+r) + q·k)`: cursor/asignación actual, contadores y acumuladores, pares de la matriz, testigos globales acotados y un testigo por par conflictivo observado. No se guarda `U` ni cada asignación. El snapshot y los árboles de expresiones ocupan espacio proporcional a sus declaraciones y nodos `L`; esa memoria de entrada no depende del recorrido.

## Resultados efectivos de los AST originales

`SortingSystemReasonerChecks.verifyAll` ejecuta el recorrido real `SNode → SortingSystemMpsAdapter → SortingSystemSnapshot → DomainEnumerator → AssignmentClassifier → SortingReasoner`. No usa JSON de MCP ni fixtures Java como sustituto. La comprobación independiente incluida en el helper contrasta `ExpressionDemo` contra un enumerador y evaluador recursivo de referencia, y valida totales, activaciones, zonas, estados y primeros testigos.

| AST | N / exploradas | Sin clasificar | Única | Conflictos | Cobertura / consistencia / total | Estadísticas observadas |
|---|---:|---:|---:|---:|---|---|
| `DistributionCenter` | 120 / 120 | 0 | 120 | 0 | PROVEN / PROVEN / PROVEN | R1–R4: 10, 20, 30, 60; zonas Standard/Heavy/Express/Special: alcance y exclusivo 10/20/30/60; pares de solapamiento 0. |
| `TestSystem` | 2 / 2 | 0 | 1 | 1 | PROVEN / REFUTED / REFUTED | R1=1, R2=2; conflicto con `fragile=true`, destinos Special y Standard. |
| `AttributeDemo` | 360 / 360 | 360 | 0 | 0 | REFUTED / PROVEN / REFUTED | Sin reglas; primera falta de cobertura `{weight=1, fragile=false, destination=LOCAL, priority=LOW}`. |
| `ExpressionDemo` | 360 / 360 | 0 | 64 | 296 | PROVEN / REFUTED / REFUTED | R1–R4: 60/120/348/244; zonas Standard/Heavy/Express/Special alcanzables 60/120/348/244 y exclusivas 0/0/58/6. |

En `TestSystem`, el único paquete conflictivo también satisface ambas reglas, que apuntan a distintas zonas. En `ExpressionDemo`, el primer conflicto es `{weight=1, fragile=false, destination=LOCAL, priority=LOW}` con Standard y Express por R1/R3. Los pares conflictivos observados son R1/R3=60, R1/R4=40, R3/R4=232, R2/R3=114 y R2/R4=82. Los solapamientos incluyen además R1/R2=0; los restantes coinciden con esos conteos de conflicto. Todas las reglas de los tres sistemas con reglas son satisfacibles; en estos AST ninguna es individualmente redundante.

Los modelos inválidos `InvalidDeclarations`, `InvalidReferences` e `InvalidExpressions` fueron rechazados por `SortingSystemMpsAdapter.adapt` antes de invocar el razonador. El checker de MPS registra respectivamente 5, 4 y 4 errores esperados; cero advertencias. Los cuatro AST válidos tienen cero errores y cero advertencias.

## Pruebas reproducibles

Desde la raíz del repositorio:

```bash
./tests/reasoner/run.sh
```


El script compila con `javac --release 21` contra `SortingDSL/solutions/sortingdsl.reasoner/classes_gen`, escribe las clases de prueba en un directorio temporal y ejecuta los cuatro harnesses: 21 pruebas de dominios, 31 de snapshots, 35 de enumeración/evaluación/clasificación y 37 de 4.3 (124), más 26 de `ReportSerializerHarness` (150 en total tras los casos de timeout). El harness del serializador verifica opciones habilitadas, timeout deshabilitado, resultados completos e incompletos y la representación `TIME_LIMIT` sin depender de una duración arbitraria en milisegundos. `bash ./tests/generator/run.sh` ejecuta nueve pruebas negativas: informes faltantes, JSON inválido, invariantes incorrectas, recibos alterados, outputs exitosos antiguos y vacíos obsoletos bajo modelos inválidos, y fallos controlados de compilación o ejecución sin éxito falso.

### Verificación integral en MPS Console

Abra `SortingDSL/` en MPS, haga Make del módulo `sortingdsl.reasoner.adapter` y del núcleo, y abra la MPS Console. Ejecute:

```text
#instances(SortingSystem).select({it => SortingSystemReasonerChecks.verifyAll(it/); })
```

El comando inspecciona todos los nodos `SortingSystem` del proyecto; adapta y analiza los cuatro válidos y comprueba el rechazo previo al análisis para los tres inválidos. `SortingSystemReasonerChecks` está en el modelo del adaptador. No requiere crear copias, raíces Sandbox temporales ni editar modelos de demostración. La última ejecución real devolvió los totales de la tabla anterior y las tres líneas `rejected before reasoning`.

## Verificación MPS registrada

Con MPS 2026.2 build `262.11879.701`, el checker reportó cero errores en el núcleo (19 raíces), el adaptador (3 raíces), la UI (1 clase Java) y el plugin UI (acción, grupo y descriptor); las 52 raíces del lenguaje también pasaron sin errores. La UI conserva siete advertencias informativas del checker Java (campos que podrían ser locales, un campo `Project` no usado, una posible nulabilidad y un método auxiliar sin uso); no impiden compilación. El Sandbox inválido conserva sus diagnósticos intencionales.

En esta sesión se hizo `rebuild=true` de núcleo, adaptador, UI y lenguaje, y después de todo el proyecto. Los cinco Make terminaron con `Make successful` y `runtimeReady=true`; los Make de lenguaje/proyecto reportaron cero migraciones pendientes. `./tests/reasoner/run.sh` pasó 124/124 pruebas. También se volvió a ejecutar en MPS Console `SortingSystemReasonerChecks.verifyAll` sobre los AST reales: los cuatro sistemas válidos reprodujeron la tabla anterior y los tres inválidos fueron rechazados antes del razonamiento. Esta comprobación cubre el adaptador y el razonador sobre los modelos reales; no constituye una prueba visual de Swing.

### Incidencia de disponibilidad de la acción (MPS 2026.2)

Durante la aceptación manual se comprobó que `Analyze Sorting System` no aparecía en los menús. Checker y Make no detectaron el problema porque la acción y su grupo sí estaban modelados y generados. Primero se corrigió mediante MCP el facet Java de `sortingdsl.reasoner.ui`, que tenía desactivada la contribución de extensiones al IDE (`ext=no`), a `ext=yes`, equivalente a **Regular MPS module contributing extensions to MPS**. El reinicio solicitado confirmó que el facet activo y el persistido eran correctos, pero la acción aún no se registraba.

La causa restante era que faltaba un root `StandalonePluginDescriptor` en `sortingdsl.reasoner.ui.plugin`. La solución funcional de MPS `jetbrains.mps.lang.structure.pluginSolution` contiene uno incluso con el nombre convencional `<solution>.plugin`; el suyo no establece propiedades. Se añadió mediante MCP con la misma configuración vacía. El modelo usa `jetbrains.mps.lang.plugin` y `jetbrains.mps.lang.plugin.standalone`; su nombre y las dependencias ya eran correctos. No se estableció `needInitConfig`: el modelo conserva la convención de nombre y el plugin de referencia tampoco configura esa propiedad.

Después de añadir el descriptor, `sortingdsl.reasoner.ui` se reconstruyó con `rebuild=true` y Reload All terminó correctamente. En la instancia reiniciada, MPS `ClassLoaderManager` cargó `AnalyzeSortingSystem_Action` y `SortingSystemActions_ActionGroup` desde el classloader específico del módulo (`MPS Module CL s.reasoner.ui…`), no mediante el classloader de contexto. `ActionManager.getAction` devolvió ambos identificadores generados. La inspección de hijos reales confirmó `SortingSystemActions` dentro del anchor `NodeActions_ActionGroupnewActions` y dentro de `EditorPopup_ActionGroupnew`; son los grupos/anchors contextuales usados por MPS 2026.2. El `EditorPopup` modelado es un grupo de plugin XML cuyo ID runtime/anchor no se obtiene simplemente consultando el nombre del root MPS.

El plugin funcional de comparación y SortingDSL tienen facet Java activo/persistido `ext=yes`. El modelo del plugin pasa checker sin errores; el Make de la UI informa `Make successful` y `runtimeReady=true`. En esta corrección, MCP volvió a confirmar `ext=yes` sin discrepancias, `StandalonePluginDescriptor` y las tres raíces del plugin; una consulta de MPS Console a `ActionManager.getAction` devolvió `true` para la acción y el grupo usando los identificadores runtime generados. La contribución a `NodeActions` y `EditorPopup` está codificada en la clase `Ui_ApplicationPlugin` generada y ya había sido comprobada como hija efectiva en la revisión runtime documentada arriba. La apertura visual de la ventana mediante clic derecho no se automatizó; no se afirma una prueba visual.

## Límites

- La verificación del adaptador y el razonador integrados es reproducible en MPS Console, pero todavía no es una suite `@tests` ejecutable sin IDE ni un job headless de CI.
- La UI no fue abierta ni ejercitada visualmente en una sesión gráfica. Pendiente comprobar manualmente menús contextual/editor y árbol, escalado, tema, redimensionamiento en pantalla pequeña, controles de simulación y cierre/cancelación en MPS. Checker y MAKE verifican los modelos y la compilación, no la disposición en pantalla.
- La ventana Swing no exporta JSON; los informes JSON se generan desde MPS mediante TextGen. No se implementaron SAT/SMT, equivalencia lógica general, generación Java ni funcionalidades P2.
- MPS y TextGen se operan desde el IDE; no se implementó automatización headless/CI del generador. La suite Python comprueba frescura mediante un recibo con timestamps y hashes, pero no inicia MPS.
- La cancelación y el plazo se comprueban entre asignaciones; una sola evaluación de una expresión grande no se interrumpe a mitad de árbol.
- La exploración es exhaustiva si tiene presupuesto suficiente, pero el producto de dominios puede ser enorme. No se ejecutó benchmark de rendimiento; la complejidad indicada es análisis asintótico del código actual, no una garantía de tiempo.
- Las advertencias `info` del checker sobre tipos string recomendados no son errores ni advertencias MPS; se conservan como información.
- Las referencias rotas almacenadas en un campo de literal inactivo pueden generar diagnóstico estructural de MPS aunque el adaptador interprete solo el campo seleccionado por `LiteralKind`.
