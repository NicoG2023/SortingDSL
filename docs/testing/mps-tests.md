# Pruebas nativas de MPS

## Objetivo y estado

La solución `sortingdsl.tests` complementa los harness Java y Python con pruebas ejecutadas por JetBrains MPS sobre AST reales de SortingDSL. A, B, C.1 y D están **COMPLETADOS**; C.2 está **COMPLETADO** mediante generación efectiva MPS y validación de recibos; C.3 está **COMPLETADO CON LIMITACIONES**, porque no se añadió una automatización complementaria `EditorTestCase`. La suite final ejecutó 81/81 métodos nativos, sin fallos ni omisiones.

## Arquitectura

La solución independiente `sortingdsl.tests` tiene facets Java y Tests. Sus dependencias salen hacia `sortingdsl`, `sortingdsl.reasoner`, `sortingdsl.reasoner.adapter` y la infraestructura del framework. Ningún módulo de producción depende de la solución de pruebas. Los tres modelos conservan el estereotipo `@tests`.

| Modelo | Raíces de prueba | Cobertura |
|---|---|---|
| `sortingdsl.tests.nodes@tests` | `NativeFrameworkSmokeTest`, `DuplicateAttributeDiagnosticsTest`, `SortingDSLTypeInferenceTest` | Diagnósticos de Structure/Constraints y expectativas de tipos del Typesystem nativo. |
| `sortingdsl.tests.scopes@tests` | `LocalAttributeScopeTest` | Conjuntos exactos de scopes por identidad y tipos de los campos inactivos. |
| `sortingdsl.tests.integration@tests` | `SortingSystemIntegrationTest` y la clase auxiliar `IntegrationOracle` | 18 métodos que integran AST real → adaptador → razonador, incluyen los cuatro demos, R01/R02, presupuestos parciales, destino compartido y rechazo de AST inválidos. |

Los fixtures inválidos están dentro de `sortingdsl.tests`. No se modificaron los AST del Sandbox original ni los aspectos de producción. El modelo `sortingdsl.tests.scopes@tests` declara una dependencia al modelo `sortingdsl.sandbox.demo` para que los scopes locales se prueben con otros elementos del proyecto disponibles fuera del sistema contenedor.

## Mecanismos nativos

- `NodesTestCase`, `NodeErrorCheckOperation`, `ExpectedMessageContainer`, `CheckNodeForErrorMessagesOperation` y `NodeTypeCheckOperation` de `jetbrains.mps.lang.test`.
- `ScopesTest` y `ScopesExpectedNode`, comparados por referencias persistentes a nodos, no por nombres.
- Tipos técnicos reales `SortingIntType`, `SortingBoolType` y `SortingEnumType`.
- `SimpleNodeTest` y métodos BaseLanguage existentes para integración con el adaptador y el razonador.
- Configuraciones `JUnit Tests` de MPS dirigidas a raíces o modelos `@tests`.

`SortingEnumType` se compara incluyendo su referencia persistente al `EnumAttribute` propietario. Los atributos `destination` y `priority` tienen un valor `LOCAL` homónimo; las expectativas comprueban que el tipo de enum conserva el propietario y que comparar referencias a ambos atributos se diagnostica como incompatible.

## Matriz B.1 — Structure y Constraints

`ExpectedMessageContainer` usa los textos recuperados de las checking rules reales. Los casos inválidos están aislados o tienen una anotación en cada nodo que origina el diagnóstico. Los casos válidos usan `CheckNodeForErrorMessagesOperation` para comprobar que no aparezcan errores ni advertencias inesperados.

| Caso | Fixture / expectativa | Estado y evidencia |
|---|---|---|
| Sistema válido sin diagnósticos | `CleanSystem`; comprobación sin errores ni advertencias | APROBADO, runner nativo |
| Nombre vacío de SortingSystem | `Name is required` | APROBADO, mensaje exacto |
| Nombre de SortingSystem con caracteres inválidos | `Name must match [A-Za-z_][A-Za-z0-9_]*` | APROBADO, mensaje exacto |
| Atributos duplicados | `DuplicateAttributeDiagnosticsTest`; ambos atributos requieren `Duplicate name in this scope` | APROBADO, caso previo conservado |
| Zonas duplicadas | Ambos nodos `Shared` esperan `Duplicate name in this scope` | APROBADO, mensaje exacto |
| Reglas duplicadas | Ambas reglas `R1` esperan `Duplicate name in this scope` | APROBADO, mensaje exacto |
| Valores duplicados en una enumeración | Ambos valores `LOCAL` esperan `Duplicate name in this scope` | APROBADO, mensaje exacto |
| Rango entero invertido | mínimo 9, máximo 1; `Integer minimum must not exceed maximum` | APROBADO, mensaje exacto |
| Rango entero unitario | mínimo y máximo 7 | APROBADO, sin diagnósticos |
| Enumeración vacía | `EnumAttribute.values` vacío | APROBADO, diagnóstico obligatorio comprobado |
| Referencia obligatoria `ClassificationRule.target` ausente | Fixture aislado y operación de error sobre la regla | APROBADO, error en el nodo/caso aislado |
| Referencia obligatoria `AttributeReference.attribute` ausente | Fixture aislado y operación de error sobre `AttributeReference` | APROBADO, error en el nodo/caso aislado |
| Hijo obligatorio `ClassificationRule.condition` ausente | Fixture aislado y operación de error sobre la regla | APROBADO, error en el nodo/caso aislado |
| Sistema sin reglas | `NoRulesValid` | APROBADO, sin diagnósticos |
| Nombre igual en categorías distintas | atributo y zona `Shared` del mismo sistema | APROBADO, sin diagnósticos |
| Nombre igual en ámbitos de sistemas distintos | atributo `Shared` de dos SortingSystem con nombres distintos | APROBADO, sin diagnóstico global |
| Nombre vacío en declaración | Atributo vacío: `Name is required` | APROBADO, mensaje exacto |
| Nombre inválido en declaración | Atributo entero, zona, regla y valor enum con nombre inválido | APROBADO, mensaje exacto en cada nodo |
| Literal `ENUM` sin valor | `Enum literal requires a value` | APROBADO, mensaje exacto de `CheckEnumLiteralValue` |

Los roles obligatorios ausentes se anotan en la regla o referencia responsable. No se añadieron restricciones globales para atributos, reglas, zonas o valores fuera de los ámbitos realmente comprobados por SortingDSL.

## Matriz B.2 — Typesystem

Las expectativas usan `NodeTypeCheckOperation` y `NodeErrorCheckOperation` del runner de MPS. No se emplea el evaluador del razonador para sustituir inferencias.

| Caso | Oráculo nativo | Estado |
|---|---|---|
| Literal entero | `SortingIntType` | APROBADO |
| Referencia a atributo entero | `SortingIntType`; comparación `<` válida produce `SortingBoolType` | APROBADO |
| Literal booleano | `SortingBoolType` | APROBADO |
| Referencia a atributo booleano | `SortingBoolType` | APROBADO |
| Referencia a atributo enum | `SortingEnumType` ligado al `EnumAttribute` persistente `destination` | APROBADO |
| Literal enum | `SortingEnumType` ligado al `EnumAttribute` persistente propietario | APROBADO |
| Comparación de orden entre enteros | resultado `SortingBoolType` | APROBADO |
| Igualdad y desigualdad válidas | comparación de valores de tipos compatibles | APROBADO |
| Igualdad enum válida | valores de `destination` | APROBADO |
| AND, OR y NOT | resultado booleano | APROBADO |
| Expresión lógica anidada | combinación anidada de AND/OR/NOT con resultado booleano | APROBADO |
| Comparación entero–booleano | error de incompatibilidad en los operandos reportados | APROBADO |
| Orden sobre booleanos | error de tipo en los operandos | APROBADO |
| Orden sobre enumeraciones | error de tipo en los operandos | APROBADO |
| NOT sobre entero | error de tipo | APROBADO |
| AND con operandos incompatibles | error de tipo | APROBADO |
| OR con operandos incompatibles | error de tipo | APROBADO |
| Condición de regla no booleana | error en la expresión entera de condición | APROBADO |
| Comparación de dos enumeraciones nominalmente distintas | `destination` no es subtipo fuerte de `priority` | APROBADO |
| Enumeraciones distintas con valor homónimo `LOCAL` | los propietarios siguen siendo distintos; la comparación se rechaza | APROBADO |

El runner ejecutó 24 métodos generados a partir de las operaciones de tipos y errores de `SortingDSLTypeInferenceTest`; todos terminaron sin fallos.

## Matriz B.3 — Scopes

Los `ScopesTest` comparan conjuntos de referencias persistentes. `ScopeFixture` contiene cuatro atributos, dos zonas, dos enumeraciones y los valores `destination.LOCAL` y `priority.LOCAL`. También se agrega otro SortingSystem candidato con sus propios atributos, zonas y valores; además, el modelo tiene una dependencia al Sandbox demo.

| Caso | Contrato comprobado | Estado y evidencia |
|---|---|---|
| `AttributeReference` con varios atributos locales | Conjunto esperado exacto: `fragile`, `weight`, `destination`, `priority` | APROBADO, identidad de nodos |
| Exclusión de atributos de otro SortingSystem | El conjunto exacto omite `otherFlag` y `otherMode` | APROBADO, identidad de nodos |
| `ClassificationRule.target` con varias zonas | Conjunto esperado exacto: `Standard`, `Heavy` | APROBADO, identidad de nodos |
| Exclusión de zonas de otro SortingSystem | El conjunto exacto omite `Foreign` | APROBADO, identidad de nodos |
| Exclusión de elementos del modelo demo dependiente | Ningún atributo/zona importado del modelo `sortingdsl.sandbox.demo` aparece en los conjuntos locales esperados | APROBADO, conjunto exacto y dependencia MPS declarada |
| Scope de `Literal.enumValue` activo | Incluye todos los valores enum del SortingSystem contenedor, aunque sean de declaraciones distintas | APROBADO, identidad de nodos |
| Exclusión de valores enum de otro SortingSystem | El conjunto esperado no incluye `OtherEnum.REMOTE` | APROBADO, identidad de nodos |
| Homónimos enum | `destination.LOCAL` y `priority.LOCAL` son referencias a nodos diferentes y ambos aparecen | APROBADO, identidad de nodos |
| Literal `ENUM` sin valor | Diagnóstico `Enum literal requires a value` probado en B.1 | APROBADO |
| Campos inactivos de `Literal` | INTEGER con enlace enum inactivo conserva tipo entero; BOOLEAN con enlace enum inactivo conserva tipo booleano; las anotaciones observan el enlace actual conforme al scope implementado | APROBADO, 2 checks de tipo y sus scopes |

El contrato vigente de `Literal.enumValue` para un literal activo enum ofrece los valores del sistema contenedor sin filtrar por el enum del otro operando. La compatibilidad nominal se prueba aparte en el Typesystem. Se intentó anotar un scope vacío usando un `checkingReference` sin referencia asignada; el generador de pruebas falla con `NoSuchElementException` antes de ejecutar. El caso no se presenta como prueba de scope aprobada. La ausencia de valor sí se comprueba mediante su diagnóstico nativo.

## Resultados efectivos del runner

Después de Make exitoso de `sortingdsl.tests`, se ejecutaron las raíces nativas:

| Modelo / raíz ejecutada | Métodos ejecutados | Aprobados | Fallidos | Omitidos |
|---|---:|---:|---:|---:|
| `NativeFrameworkSmokeTest` | 29 | 29 | 0 | 0 |
| `DuplicateAttributeDiagnosticsTest` | 2 | 2 | 0 | 0 |
| `SortingDSLTypeInferenceTest` | 24 | 24 | 0 | 0 |
| `LocalAttributeScopeTest` | 8 | 8 | 0 | 0 |
| `SortingSystemIntegrationTest` | 18 | 18 | 0 | 0 |
| **Total** | **81** | **81** | **0** | **0** |

Se ejecutaron cinco raíces de prueba en tres modelos y una raíz helper BaseLanguage. La evidencia son los marcadores `START_TEST`/`FINISH_TEST` y el exit code 0 de cada runner. El run completo de nodos registró 55/55 métodos; scopes 8/8; integración 18/18. No se contabilizan aserciones por separado porque el runner no expone ese total. Los nueve métodos de infraestructura inicial continúan incluidos y aprobados.

Se comprobó la sensibilidad del framework mediante fallos controlados que se restauraron: una expectativa de diagnóstico incompleta, un tipo esperado incorrecto, un conjunto de scope con un elemento equivocado y una expectativa matemática de R01 (119→118). El último runner terminó con exit code 1 y `AssertionError: R01 partition counts`; al restaurar 119, MAKE tuvo éxito y los 18 métodos de integración pasaron. No quedan expectativas deliberadamente erróneas.

## Matriz C.1 — Integración AST → adaptador → razonador

`SortingSystemIntegrationTest` conserva sus cuatro métodos originales, que llaman a `SortingSystemReasonerChecks.verifyAll`. Los cuatro métodos `*Oracle` separan oráculos que los helpers existentes no comprobaban individualmente. Los nuevos métodos consultan `SortingSystemMpsAdapter`, `SortingReasoner`, el snapshot y resultados estructurados; verifican identidades contra referencias del AST copiado y cuentan la partición completa del universo.

| Método | Fixture y oráculos individuales | Estado y evidencia |
|---|---|---|
| `testDistributionCenterR01` | `DistributionCenter_R01`: universo/exploradas 120; únicas 119, sin clasificar 0, conflictos 1; cobertura PROVEN, consistencia/determinismo REFUTED; testigo weight=10, fragile=false, destination=LOCAL, reglas y destinos del AST | APROBADO, runner 18/18 |
| `testDistributionCenterR02` | `DistributionCenter_R02`: 120; únicas 110, sin clasificar 10, conflictos 0; cobertura REFUTED, consistencia PROVEN, determinismo REFUTED; primer hueco weight=21, fragile=false, destination=INTERNATIONAL | APROBADO, runner 18/18 |
| `testDistributionCenterOracle` | Identidad de sistema/atributos/reglas/zonas desde AST; universo 120; propiedades PROVEN; distribución exclusiva Standard=10, Heavy=20, Express=30, Special=60 | APROBADO |
| `testTestSystemOracle` | Universo 2; una única y un conflicto; testigo fragile=true, reglas R1/R2, destinos Special/Standard; PROVEN/REFUTED/REFUTED | APROBADO |
| `testAttributeDemoOracle` | Universo 360, 360 sin cobertura; ninguna regla, única ni conflicto; REFUTED/PROVEN/REFUTED | APROBADO |
| `testExpressionDemoOracle` | Universo 360; 64 únicas, 296 conflictos, 0 sin clasificar; activaciones R1–R4 60/120/348/244; Standard=0, Heavy=0, Express=58, Special=6 | APROBADO |
| `testPartialZero` | Presupuesto 0 sobre DistributionCenter: universo 120, 0 exploradas, resultado incompleto, propiedades UNKNOWN | APROBADO |
| `testPartialTen` | Presupuesto 10: 10 exploradas y únicas, ningún conflicto ni hueco observado, resultado incompleto, propiedades UNKNOWN | APROBADO |
| `testFullBudget` | Presupuesto 120: 120 exploradas, COMPLETE, propiedades PROVEN | APROBADO |
| `testPartialEarlyConflict` | Fixture booleano independiente con universo 2: presupuesto 1 encuentra conflicto; análisis incompleto, consistencia/determinismo REFUTED, cobertura UNKNOWN y testigo conservado | APROBADO |
| `testSameDestinationRules` | Dos reglas simultáneas al mismo destino: ambas activadas, un destino único, clasificación única, 0 conflictos; consistencia PROVEN, solapamiento positivo y conflictos por pares vacíos | APROBADO |
| `testRejectInvalidDeclaration` | Fixture con rango invertido; `verifyAll` rechaza antes de razonar con el diagnóstico de rango esperado | APROBADO |
| `testRejectInvalidReference` | Referencia enlazada fuera del sistema contenedor; rechazo específico del adaptador/snapshot antes de análisis | APROBADO |
| `testRejectInvalidExpression` | Condición entera; diagnóstico específico de condición no booleana antes de análisis | APROBADO |

Los rechazos exigen el texto diagnóstico de la frontera pública y no aceptan cualquier excepción. El checker del modelo informa tres errores intencionales, uno por fixture inválido; el helper `IntegrationOracle` tiene cero errores y advertencias, y no hay referencias rotas. Estos diagnósticos son las entradas de los tests de rechazo, no errores inesperados de los modelos de producción.

## C.2 — TextGen y archivos JSON

La prueba de integración cubre la ruta real **AST MPS → TextGen `SortingSystem` → `AnalysisReportGenerator` → serializador → archivos JSON**: no se llama al serializador como sustituto de TextGen. En MPS se limpió `source_gen` con `#removeGenSources(#project)` y se ejecutó Make/Rebuild de `sortingdsl.sandbox.demo` y `sortingdsl.sandbox.fixtures`. Se produjeron estos seis informes desde los modelos MPS:

| Archivo | Modelo / AST | Resultado verificado |
|---|---|---|
| `demo/DistributionCenter.analysis.json` | `DistributionCenter` | Universo 120; 120 únicas; sin huecos ni conflictos; propiedades verdaderas; zonas exclusivas 10/20/30/60 |
| `demo/TestSystem.analysis.json` | `TestSystem` | Universo 2; 1 única, 1 conflicto; testigo `fragile=true`; cobertura probada y consistencia/determinismo refutados |
| `demo/AttributeDemo.analysis.json` | `AttributeDemo` | Universo 360; 360 sin cobertura; consistencia probada, cobertura/determinismo refutados |
| `demo/ExpressionDemo.analysis.json` | `ExpressionDemo` | Universo 360; 64 únicas, 296 conflictos; activaciones R1–R4 60/120/348/244; exclusivas 0/0/58/6 |
| `fixtures/DistributionCenter_R01.analysis.json` | `DistributionCenter_R01` | Universo 120; 119 únicas y 1 conflicto; testigo weight=10, fragile=false, LOCAL |
| `fixtures/DistributionCenter_R02.analysis.json` | `DistributionCenter_R02` | Universo 120; 110 únicas y 10 sin cobertura; primer hueco weight=21, fragile=false, INTERNATIONAL |

`tests/generator/verify_json_reports.py` validó cada archivo fijado por timestamp y SHA-256. El validador comprueba JSON válido, `schemaVersion=1`, sistema, universo/exploradas, partición e invariantes de conteo, propiedades y `propertyStates`, métricas, testigos, `ruleStats`, `zoneStats` y `analysis.timeout={value:10000, unit:MILLISECONDS}`. También verifica los oráculos matemáticos individuales. Se registró el recibo de generación con inicio UTC `2026-12-02T01:45:10Z`; el MAKE integral posterior no invalidó el recibo y la verificación volvió a pasar.

La investigación acotada de `jetbrains.mps.lang.test` en MPS 2026.2 encontró pruebas nativas para artefactos de lenguaje y `GeneratorTest` para resultados de transformación modelo-a-modelo. No hay una aserción nativa disponible en los mecanismos inspeccionados que lea y compare el archivo final que produce TextGen directo. No se creó un Generator artificial ni se duplicó el serializador. La generación real por MPS más el validador con recibo es la prueba reproducible de extremo a extremo; la aserción directa de archivo no se presenta como prueba nativa.

Para los AST inválidos se ejecutó Make/Rebuild de `sortingdsl.sandbox.invalid`. MPS rechazó los tres casos con `STATIC_INVALID`: rango invertido, referencia de atributo de otro sistema y expresión int/bool incompatible. Los archivos TextGen resultaron de cero bytes, no JSON exitosos; el recibo de intento inválido y `verify_json_reports.py --check-invalid` confirmaron el rechazo. El checker conserva los 13 diagnósticos intencionales del Sandbox original.

## C.3 — Evaluación de `EditorTestCase`

MPS incluye `EditorTestCase`, pero esta suite no lo implementa. El editor de reglas proyecta varias celdas y referencias sobre la estructura de SortingDSL; una prueba de edición fiable necesita preparar los árboles `before`/`result`, seleccionar un caret/celda estable, resolver la referencia objetivo y luego validar la salida. No había un fixture de editor existente ni una interacción grabada que permitiera confirmar esos identificadores y el flujo completo con el runner actual. Se mantuvieron las comprobaciones visuales/manuales existentes y no se usaron coordenadas de pantalla. Esta tarea es complementaria y no bloquea el cierre; no se cuenta como prueba automatizada aprobada.

## Ejecución desde MPS

1. Abrir el proyecto desde `SortingDSL/` con JetBrains MPS 2026.2 y esperar a que termine la compilación.
2. Hacer Make de la solución `sortingdsl.tests` tras editar los modelos `@tests`.
3. Ejecutar las raíces de `sortingdsl.tests.nodes@tests`: `NativeFrameworkSmokeTest`, `DuplicateAttributeDiagnosticsTest` y `SortingDSLTypeInferenceTest`.
4. Ejecutar `LocalAttributeScopeTest` desde `sortingdsl.tests.scopes@tests` y `SortingSystemIntegrationTest` desde `sortingdsl.tests.integration@tests`.
6. Verificar exit code 0 y que cada `START_TEST` tenga su correspondiente `FINISH_TEST`. Make o checker exitosos no sustituyen la ejecución del runner.

Las configuraciones de una raíz son snapshots locales. Después de cambiar raíces o métodos, recrearlas antes de ejecutar. Para la verificación definitiva se recrearon cinco configuraciones `JUnit Tests` nativas dirigidas a cada raíz; cada una terminó con exit code 0.

## D — Regresión integral y resultados finales

| Comprobación | Resultado efectivo |
|---|---|
| Suite MPS nativa | 5 raíces, 81 métodos ejecutados y aprobados, 0 fallidos, 0 omitidos; 29 + 2 + 24 + 8 + 18 |
| Java | `bash tests/reasoner/run.sh`: 150 aprobadas, 0 fallidas (subconjuntos 21/31/35/37/26) |
| Python | `bash tests/generator/run.sh`: 9 pruebas negativas aprobadas |
| Informes y rechazo | Seis informes validados por recibo y oráculos; tres salidas inválidas rechazadas y `--check-invalid` aprobado |
| Checker de producción | `sortingdsl` 53 raíces, núcleo 20, adaptador 4, UI/plugin 4: 0 errores y 0 advertencias. Sandbox demo/fixtures 0 errores; Sandbox inválido conserva 13 intencionales |
| Checker de pruebas | 6 raíces: errores intencionales asociados a fixtures negativos anotados; sin advertencias y sin referencias rotas inesperadas. Scopes y raíz helper sin diagnósticos |
| MAKE integral | `wholeProject=true`, `rebuild=true`: `Make successful`, `runtimeReady=true`, `migrationsPending=0`. Los mensajes TextGen de los tres AST inválidos son rechazos intencionales y fueron validados por recibo |
| Grafo | Acíclico; ninguna dependencia de producción hacia `sortingdsl.tests` |
| Git | Lenguaje, razonador, adaptador, UI y fixtures inválidos sin diferencias semánticas respecto a `sprint-5`; `git diff --check` aprobado |

Los fallos controlados previos cubrieron diagnósticos estáticos, inferencia de tipos, scopes e integración matemática; cada expectativa fue restaurada y la última ejecución final volvió a pasar. La comparación temporal de R01 (119 esperado frente a 118) produjo fallo de aserción y exit code 1, y con 119 restaurado pasó la raíz completa. La recuperación Sprint 5 también fue aceptada visualmente por el usuario: la pestaña Zonas presenta cantidades y porcentajes fuera de las barras con contraste adecuado.

**Nota del cierre:** el MAKE integral dejó un cambio de serialización aislado en `sortingdsl.sandbox.demo.mps`: el ID persistente de un `Literal` INTEGER cuyo valor sigue siendo `10` cambió. La impresión semántica MPS conserva el mismo nodo/contenido y el checker, Make, informes y suites pasan; no se alteró la regla ni el AST semántico. Aun así, el archivo queda modificado localmente y debe excluirse del commit. No se intentó reparar ese ID mediante XML ni Git; los mecanismos MCP expuestos no permiten restablecer un ID de persistencia individual.

## Relación con las suites existentes

Las pruebas nativas ejercitan reglas, scopes y la integración entre AST MPS y runtime. Las suites Java/Python cubren el núcleo del razonador y validación JSON; se conservaron sin duplicar sus algoritmos. En esta verificación final, las 150 pruebas Java y las nueve pruebas negativas Python se ejecutaron y aprobaron.
