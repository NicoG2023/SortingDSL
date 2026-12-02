# Auditoría técnica de SortingDSL hasta 6.2

## Alcance y criterio

La fuente de requisitos es `SortingDSL.md`, junto con el Hito 2 (`docs/hito2/validacion.md`) y los contratos técnicos versionados. No se atribuye ningún requisito a una rúbrica o calificación del profesor que no esté en esos documentos. La auditoría combina consultas de estructura y conceptos en MPS, checker de producción actual, código generado de solo lectura, pruebas registradas de 6.1 y verificaciones ejecutadas en 6.2.

Estados: **CUMPLE**, **CUMPLE CON LIMITACIONES**, **NO CUMPLE**, **PENDIENTE DE VERIFICACIÓN**, **NO APLICA**. `P0` es alcance obligatorio; `P1` es complementario; `P2` es opcional/trabajo futuro. No se implementaron P2.

## Metamodelo

| Requisito | Prioridad / fuente | Evidencia concreta | Estado | Limitaciones |
|---|---|---|---|---|
| 10–15 conceptos propios del dominio | P0, `SortingDSL.md` §1.1 y §5.1 | Consulta MCP de `sortingdsl.structure`: `SortingSystem`, `Attribute`, `IntegerAttribute`, `BooleanAttribute`, `EnumAttribute`, `EnumValue`, `SortingZone`, `ClassificationRule`, `Expression`, `ComparisonExpression`, `LogicalExpression`, `NotExpression`, `AttributeReference`, `Literal` | CUMPLE | Conteo efectivo: 14 conceptos de dominio; interfaz `INamedConcept` y enumeraciones no se suman como conceptos propios del dominio |
| Separar tipos técnicos de dominio | Decisión de `SortingDSL.md` §5.1; 6.1 | El mismo modelo tiene 20 raíces: 14 conceptos de dominio, tres enumeraciones (`LiteralKind`, `ComparisonOperator`, `LogicalOperator`) y tres conceptos técnicos (`SortingIntType`, `SortingBoolType`, `SortingEnumType`) | CUMPLE | Los tres tipos técnicos sirven al Typesystem; no aumentan el conteo académico |
| Herencia de atributos y expresiones | P0, §5.1–5.2 | MPS concept details: `Attribute` abstracto, subtipos Integer/Boolean/Enum; `Expression` abstracto, subtipos Comparison/Logical/Not/AttributeReference/Literal; los cuatro conceptos nombrados principales implementan `INamedConcept` | CUMPLE | `EnumValue` y `SortingZone` son conceptos independientes nombrados |
| Composición y multiplicidades | P0, gramática de §5.2 | En `SortingSystem`: `attributes 1..n`, `zones 1..n`, `rules 0..n`; `ClassificationRule.condition 1`, expresiones binarias `left/right 1`, `NotExpression.operand 1`, `EnumAttribute.values 1..n` | CUMPLE | MPS también expone el hijo técnico heredado `smodelAttribute 0..n` de BaseConcept; no es parte de la gramática de dominio |
| Referencias y multiplicidades | P0, §5.2 | `AttributeReference.attribute 1`; `ClassificationRule.target 1`; `Literal.enumValue 0..1`; verificados por `mps_mcp_get_concept_details` | CUMPLE | La exigencia de `enumValue` para `LiteralKind.ENUM` se valida por Constraints, porque el enlace de metamodelo es opcional para otros kinds |

MPS enumeró seis modelos de lenguaje y 53 raíces (behavior 0, constraints 3, editor 12, structure 20, TextGen 1, Typesystem 17). El checker del módulo `sortingdsl` observó seis modelos, 53 raíces, cero errores y cero advertencias. Emitió solo mensajes `info` sobre strings y editores predeterminados de los tipos técnicos.

## Editor proyectivo

| Requisito | Prioridad / fuente | Evidencia concreta | Estado | Limitaciones |
|---|---|---|---|---|
| Proyección no puramente textual | P0, `SortingDSL.md` §1.1 y §4.1 | Editor MPS versionado en `sortingdsl.editor` (12 raíces); las pruebas de 6.1 registran editor tabular editable y el usuario confirmó la presentación de Zonas en el cierre 6.1 | CUMPLE | La revisión visual del clon está pendiente |
| Tabla editable y referencias navegables | P0, §4.1 | Estructura de `SortingSystem`/`ClassificationRule`, modelo editor cargado y dependencias declaradas en MCP; `docs/testing/mps-tests.md` registra el editor como proyección real del AST | CUMPLE CON LIMITACIONES | No hay `EditorTestCase`; el proyecto lo documenta. No se volvió a operar visualmente la tabla durante 6.2 |
| Dependencias de extensiones MPS | P0, §4.1 y README | `sortingdsl.editor` usa `de.itemis.mps.editor.celllayout`; 18 JAR del subconjunto Cell Layout y MPS Hacks están versionados en `SortingDSL/lib/mps-extensions`; ruta documentada como `$PROJECT_DIR$/lib/mps-extensions` | CUMPLE CON LIMITACIONES | Extensiones `2026.1.27018.609296e` con MPS 2026.2: compatibilidad experimental. No se verificó en otro computador |

## Constraints y Typesystem

| Requisito | Prioridad / fuente | Evidencia concreta | Estado | Limitaciones |
|---|---|---|---|---|
| Nombres y rangos enteros | P0, `SortingDSL.md` §1.1, Hito 2 | `sortingdsl.constraints` (3 raíces); pruebas nativas `DuplicateAttributeDiagnosticsTest` y `SortingDSLTypeInferenceTest`; 81/81 métodos nativos registrados en 6.1 | CUMPLE | El set de pruebas nativas no se volvió a ejecutar en 6.2 porque no se modificaron modelos/aspectos |
| Scope local de atributos, zonas y enums | P0, §5.2 y Hito 2 | `LocalAttributeScopeTest` comparó candidatos por identidad persistente; integraciones de 6.1 rechazaron referencias fuera del sistema; test de scope vacío con referencia no asignada está limitado por el framework | CUMPLE CON LIMITACIONES | El caso de scope vacío de `checkingReference` no se cuenta como aprobado; está descrito en `docs/testing/mps-tests.md` |
| Tipos Int/Bool/Enum nominal | P0, §5.2 y §10.2 I01–I06 | Tipos técnicos `SortingIntType`, `SortingBoolType`, `SortingEnumType`; MPS comprobó inferencia, incompatibilidad enum con propietario distinto, operadores y condición booleana; runner nativo 81/81 | CUMPLE | Los tipos técnicos no son conceptos del dominio |
| Diagnósticos de errores estáticos | P0, §10.2 | Tres modelos inválidos de Sandbox; 13 diagnósticos intencionales registrados en 6.1; las pruebas nativas cubren nombres, rango, referencias obligatorias, enum vacío y tipos | CUMPLE | Los errores intencionales deben distinguirse de fallos de compilación; los modelos inválidos no se editaron en 6.2 |

## Razonador formal

| Requisito | Prioridad / fuente | Evidencia concreta | Estado | Limitaciones |
|---|---|---|---|---|
| Modelo finito y clasificación sin prioridades | P0, `SortingDSL.md` §7.1–7.3 | `SortingSystemSnapshot`, `DomainEnumerator`, `AssignmentClassifier`, `SortingReasoner`; sistema de referencia de 120 tuplas; pruebas de `TestSystem` mantienen ambas reglas aplicables | CUMPLE | Decidibilidad restringida a dominios finitos y el fragmento de expresiones implementado |
| Cardinalidad exacta y enumeración perezosa | P0, §7.1, §7.4 | `BigInteger` para producto; pruebas de dominio completo, límites `long`, producto mayor que `Long.MAX_VALUE`; benchmark 10 M completo cinco veces sin materializar el universo | CUMPLE | Producto cartesiano aún puede ser demasiado grande en tiempo |
| Evaluación de expresiones y tipos | P0, §5–7 | Pruebas de seis comparaciones, AND/OR/NOT anidado, short-circuit, enums nominales; Typesystem MPS y evaluador Java separados | CUMPLE | Expresión recursiva no se interrumpe en mitad de una evaluación individual; cancelación se revisa entre tuplas |
| Cobertura, consistencia, determinismo y testigos | P0, §7.2–7.4 | Invariantes en pruebas Java/MPS; R00–R04, R07–R08, R12 verificados; R01/R02 integrados con AST y reportes; el benchmark preserva el primer testigo con presupuesto | CUMPLE | Estados universales UNKNOWN en resultados incompletos; no se infiere éxito por ausencia de un testigo en muestra parcial |
| Satisfacibilidad y redundancia individual | P1, §3 P1, §7.3 | Pruebas Java R05/R06/R13/R14, conteos y estado por regla; verificaciones de redundancia basadas en contribución única | CUMPLE | Redundancia se define individualmente respecto del sistema original, no autoriza eliminar reglas simultáneamente |
| Estadísticas por zona y solapamientos | P1, §7.3 | Pruebas del serializador y matriz; benchmark compara `collectConflictMatrix` ON/OFF y exige invariancia de las propiedades fundamentales | CUMPLE | Matriz opcional tiene costo y almacenamiento O(r²); no debe confundirse con conteos de paquetes conflictivos |
| Límites, presupuesto, cancelación y timeout | P0 para resultados no concluyentes, §8.4 y R10–R11 | Pruebas deterministas de presupuesto/cancelación/deadline; benchmark real de presupuestos 0–100.000, señal cooperativa y plazo 10 ms | CUMPLE CON LIMITACIONES | Revisión antes de cada asignación; overshoot por granularidad de una tupla. Presupuesto parcial no es terminación instantánea al inicio |
| Complejidad y memoria | P0, §7.4, `docs/reasoner/architecture.md` | Documentación O(N(k+L+r²)) y complejidad espacial con enumeración perezosa; inspección de `SortingReasoner` generado confirma bucles por pares y búsqueda de contribución única por zona | CUMPLE CON LIMITACIONES | El camino de contribución única puede llegar a O(r²) aunque la matriz esté apagada en presencia de muchas zonas/reglas activas. No se midió memoria del heap |

La medición de rendimiento se describe en [benchmark experimental](benchmark.md). No se usó el benchmark como prueba de corrección ni se afirma que unas pocas mediciones demuestren complejidad asintótica.

## Generación y contrato

| Requisito | Prioridad / fuente | Evidencia concreta | Estado | Limitaciones |
|---|---|---|---|---|
| TextGen nativo y archivo JSON real | P0, `SortingDSL.md` §9 | Modelo `sortingdsl.textGen`; seis reportes de demo/fixtures registrados por Make MPS y validados mediante recibos, según 6.1; durante 6.2 el validador confirmó nuevamente el recibo actual | CUMPLE CON LIMITACIONES | No existe aserción `jetbrains.mps.lang.test` directa sobre el archivo final; se usa generación real de MPS más recibo y parser/validador |
| Contrato de JSON completo/parcial | P0, §9.2 | `ReportSerializerHarness` parsea estructura/valores; prueba `LIMIT_EXCEEDED`, `CANCELLED`, `TIME_LIMIT`, timeout serializado y testigos; benchmark también mide `ReportSerializer` | CUMPLE | No se generó un archivo por cada caso R00–R14 |
| Rechazo de modelos estáticamente inválidos | P0, §9.1 y §10.2 | Sandbox inválido con tres sistemas rechazados; tres salidas cero bytes y validación de recibo negativo registrada en 6.1 | CUMPLE | Evidencia de generación de 6.1; no se volvió a generar desde MPS en 6.2 |

## Pruebas y reproducibilidad

| Requisito | Prioridad / fuente | Evidencia concreta | Estado | Limitaciones |
|---|---|---|---|---|
| Pruebas nativas de MPS | P0, Hito 3, §10.4 | `docs/testing/mps-tests.md`: 81/81 en 5 raíces y 3 modelos `@tests`; tres modelos MPS presentes en clon limpio | CUMPLE CON LIMITACIONES | No se repitieron en 6.2; el clon requiere apertura, bootstrap y runner de IDE. Aceptación visual pendiente |
| Núcleo Java | P0, §10.4 | `bash tests/reasoner/run.sh`: 156/156 en 6.2, incluyendo seis comprobaciones nuevas de referencia | CUMPLE | Usa `classes_gen` producido por MPS; no compila el núcleo directamente desde archivos Java versionados |
| Pruebas negativas de generación | P0, §10.4 | `bash tests/generator/run.sh`: 9/9 aprobadas en 6.2 | CUMPLE | Validan CLI/recibos/JSON; no arrancan MPS |
| Integración y fallos controlados | P0, §10.4, 6.1 | 18 métodos de integración nativos, testigos, rechazo de snapshots inválidos y fallos de expectativas controlados registrados | CUMPLE CON LIMITACIONES | Evidencia de 6.1, no se volvió a ejecutar en esta sesión |
| Clonación limpia | P0, §10.5, §10.6 | Clon no local limpio en el mismo equipo, hash fijado y sin outputs personales; runner Java falla de forma explícita antes del Make porque no hay `classes_gen` | CUMPLE CON LIMITACIONES | No se abrió ni compiló el clon; requiere operación MPS manual. No es una prueba de segundo computador |

## Arquitectura y separación

| Requisito | Prioridad / fuente | Evidencia concreta | Estado | Limitaciones |
|---|---|---|---|---|
| Núcleo independiente de MPS | P0, `SortingDSL.md` §8.1 | Grafo MCP: `sortingdsl.reasoner` depende de JDK; adaptador depende de MPS OpenAPI y núcleo; paquete del runner JVM importa solo clases del núcleo | CUMPLE | El runner autónomo consume clases MPS generadas, por lo que requiere un Make previo |
| Dependencias acíclicas y pruebas aguas abajo | P0, §8.1 | Grafo cargado: núcleo → JDK; adapter → núcleo; lenguaje → adapter/núcleo; UI → lenguaje/adapter/núcleo; Sandbox → lenguaje; tests → producción/Sandbox. No hay ciclos ni aristas desde producción a tests | CUMPLE | La extensión Cell Layout es una dependencia del editor, no del núcleo |
| Separación UI / adaptador / generación | P0, §8.1 y §9 | Módulos cargados y dependencias inspeccionadas por MCP; informes TextGen consumen adaptador y serializador; UI/plugin separado | CUMPLE | La UI no fue ejecutada visualmente sobre el clon |
| Sin expansión de alcance P2 | P2, `SortingDSL.md` §3 | No hay SAT/SMT, equivalencia general, optimizador simbólico, compilador Java ni integración física | NO APLICA | Extensiones opcionales fuera del alcance implementado y de 6.2 |

## Veredicto de auditoría

Los cuatro pilares obligatorios tienen implementación y evidencia documentada. El conteo efectivo es 14 conceptos de dominio; las tres enumeraciones y tres tipos técnicos quedan separados. El checker de producción realizado en 6.2 no encontró errores ni advertencias en lenguaje, núcleo, adaptador y UI/plugin. Las limitaciones principales son cobertura visual no automatizada, bootstrap MPS requerido en clon limpio, granularidad cooperativa de timeout/cancelación y ausencia de medición de memoria. La auditoría no asigna calificación académica ni pretende sustituir la aceptación visual pendiente.
