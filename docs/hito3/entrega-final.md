# Entrega final — Hito 3 de SortingDSL

Este documento consolida el diseño, la implementación, la verificación y la evaluación de SortingDSL. Separa las evidencias de cada suite y conserva las limitaciones observadas; no atribuye al proyecto resultados que no hayan sido ejecutados.

## 1. Información general

| Campo | Información |
|---|---|
| Proyecto | SortingDSL: diseño e implementación de un lenguaje de dominio específico para la verificación formal de sistemas de clasificación logística mediante JetBrains MPS |
| Integrantes | Nicolás Guevara Herrán; Daniel Felipe Sanchez Garcia |
| Universidad | Universidad Distrital Francisco José de Caldas |
| Asignatura | Ciencias de la Computación III |
| Profesor | Helio Henry Ramirez Arevalo |

Los datos anteriores provienen de la propuesta del Hito 1, [propuesta.tex](../hito1/propuesta.tex). No se registra una calificación ni una URL de repositorio o de video, porque esos datos no están versionados en el proyecto.

## 2. Problema y pregunta de investigación

Un sistema de clasificación logística aplica condiciones a atributos de paquetes para asignarlos a zonas. Una regla incompleta puede dejar paquetes sin destino; reglas simultáneas con destinos distintos pueden producir conflictos. Probar unos cuantos ejemplos no permite concluir que todos los paquetes representables estén cubiertos y clasificados de forma consistente.

SortingDSL expresa la política mediante atributos de dominio finito, zonas y reglas booleanas. El razonador verifica el conjunto completo de asignaciones cuando termina la exploración y entrega contraejemplos concretos si encuentra faltas de cobertura o conflictos. El alcance es el modelo lógico declarado; el proyecto no controla un centro de distribución real.

La pregunta de investigación de la especificación es:

> ¿Cómo puede un lenguaje de dominio específico, basado en lógica formal y dominios finitos, verificar automáticamente la cobertura, consistencia y determinismo de sistemas de clasificación logística, generando contraejemplos ante posibles inconsistencias?

## 3. Objetivos y resultados alcanzados

| Objetivo definido | Resultado alcanzado |
|---|---|
| Definir metamodelo y gramática abstracta para atributos, zonas, reglas y expresiones | Lenguaje MPS con 14 conceptos de dominio y composición/referencias que representan esa gramática. |
| Construir un editor proyectivo con proyección tabular editable | Editor no puramente textual sobre AST MPS, con edición tabular de reglas y referencias navegables; aceptación visual registrada en el cierre de 6.1. |
| Validar estructura, alcance, integridad y tipos | Constraints, scopes locales y Typesystem para enteros, booleanos y enumeraciones nominales; tres sistemas inválidos producen diagnósticos estáticos. |
| Verificar propiedades sobre dominios finitos y producir contraejemplos | Núcleo Java con enumeración perezosa, evaluación y clasificación; cobertura, consistencia, determinismo, testigos y resultados parciales. |
| Generar informes y validar con ejemplos y pruebas | TextGen produce seis informes JSON; pruebas nativas MPS, Java y Python documentadas por suite. |
| Analizar corrección, terminación, complejidad y límites | Especificación formal, auditoría técnica y evaluación experimental con datos brutos versionados. |

La matriz completa de auditoría académica y sus estados está en [technical-audit.md](../evaluation/technical-audit.md).

## 4. Fundamentación matemática

Sea un sistema con `k ≥ 1` atributos cuyos dominios finitos no vacíos son `D₁, …, Dₖ`, zonas `Z` y reglas `rᵢ = (φᵢ, zᵢ)`. El universo de paquetes es el producto cartesiano:

`U = D₁ × ⋯ × Dₖ`, `N = |U| = ∏ⱼ₌₁ᵏ |Dⱼ|`.

Para cada asignación `x ∈ U`, la expresión `φᵢ` se evalúa recursivamente: los literales denotan sus valores, las referencias leen el atributo correspondiente y los operadores comparativos y lógicos combinan resultados. El conjunto de destinos distintos activados es:

`F(x) = { zᵢ | 1 ≤ i ≤ r, ⟦φᵢ⟧ₓ = true }`.

Las propiedades se definen así:

- **Cobertura:** `∀x ∈ U: |F(x)| ≥ 1`.
- **Consistencia:** `∀x ∈ U: |F(x)| ≤ 1`.
- **Determinismo total:** `∀x ∈ U: |F(x)| = 1`.

Las reglas no tienen prioridad. Varias reglas pueden coincidir sin conflicto si todas asignan el mismo destino. Un contraejemplo de cobertura tiene `|F(x)| = 0`; un contraejemplo de consistencia tiene `|F(x)| > 1`, y el informe identifica reglas y zonas involucradas. El determinismo total es la conjunción de cobertura y consistencia.

La cardinalidad se calcula exactamente. El enumerador visita el producto de forma perezosa, sin materializar `U`. La evaluación recorre árboles finitos y tipados. En una ejecución completa se visitan las `N` asignaciones y la ausencia de contraejemplos demuestra las propiedades universales para ese sistema. Si se agota un presupuesto, vence el timeout o se solicita cancelación, el resultado puede ser parcial; la falta de un contraejemplo observado no prueba una propiedad universal y su estado queda `UNKNOWN`. Un contraejemplo encontrado sí puede refutar la propiedad correspondiente aun en una ejecución parcial.

La exposición formal, incluidos los argumentos de terminación y corrección, permanece en [SortingDSL.md](../../SortingDSL.md), §§ 5–8.

## 5. Relación con Teoría de la Computación

- **Gramática abstracta y AST:** los conceptos y sus relaciones definen árboles con aridad, contención y referencias. El modelo se edita directamente como AST de MPS.
- **Sistema de tipos:** los juicios de tipos aceptan expresiones `Int`, `Bool` y `Enum(A)`. La identidad de `A` forma parte del tipo; dos enumeraciones distintas no se vuelven compatibles por compartir etiquetas.
- **Lógica proposicional:** las condiciones combinan comparaciones con `AND`, `OR` y `NOT`. La función `F(x)` y las propiedades universales relacionan las reglas con la clasificación.
- **Interpretación de expresiones:** `ExpressionEvaluator` asigna a cada expresión un valor para una asignación dada; el clasificador reúne los destinos de las reglas verdaderas.
- **Decidibilidad:** para un sistema estáticamente válido, con dominio finito y el fragmento finito de expresiones definido, la enumeración exhaustiva termina y decide las propiedades del modelo. Esta conclusión no se extiende a dominios infinitos ni a programas arbitrarios.
- **Complejidad:** el número de tuplas es `N = ∏ |Dⱼ|`, que puede crecer exponencialmente con atributos y tamaños de dominio. El costo por tupla depende de atributos y expresión; las estadísticas por pares y ciertas operaciones de contribución única pueden añadir trabajo cuadrático respecto de `r`, el número de reglas.

El proyecto no implementa un parser textual tradicional, autómatas como motor del razonamiento ni solucionadores SAT/SMT. La relación con Teoría de la Computación se fundamenta en árboles sintácticos, sistemas de tipos, semántica de expresiones, lógica y decisión exhaustiva finita.

## 6. Implementación en JetBrains MPS

El metamodelo tiene **14 conceptos del dominio**: `SortingSystem`, `Attribute`, `IntegerAttribute`, `BooleanAttribute`, `EnumAttribute`, `EnumValue`, `SortingZone`, `ClassificationRule`, `Expression`, `ComparisonExpression`, `LogicalExpression`, `NotExpression`, `AttributeReference` y `Literal`. `Attribute` y `Expression` son conceptos abstractos con subtipos. Los hijos de sistema, regla y expresión expresan composición; las referencias enlazan reglas con zonas, referencias con atributos y literales con valores enum. Entre las multiplicidades centrales se encuentran atributos y zonas `1..n`, reglas `0..n`, condición y destino obligatorios por regla y operandos obligatorios por expresión binaria.

La estructura también contiene tres enumeraciones (`LiteralKind`, `ComparisonOperator`, `LogicalOperator`) y tres conceptos técnicos de tipo (`SortingIntType`, `SortingBoolType`, `SortingEnumType`). No se cuentan como conceptos de dominio. La evidencia del modelo está resumida en la sección de metamodelo de [la auditoría](../evaluation/technical-audit.md).

El editor proyectivo presenta el sistema y sus reglas como una representación estructurada y tabular editable; sus celdas conservan los nodos expresión y referencias editables. Constraints comprueba nombres, rangos, obligatoriedad y contexto. Los scopes restringen atributos, zonas y valores enum al sistema y declaración correspondientes. El Typesystem infiere `Int`, `Bool` y `Enum(A)`, valida operadores y requiere una condición booleana por regla.

## 7. Arquitectura del razonador

1. **`SortingSystemMpsAdapter`:** lee el AST dentro de una acción de lectura de MPS, valida la entrada estática y extrae atributos, dominios, zonas, reglas y expresiones.
2. **`SortingSystemSnapshot`:** representa la entrada validada como datos inmutables, sin retener nodos `SNode`.
3. **`DomainEnumerator`:** calcula el producto y recorre las asignaciones perezosamente, sin guardar el universo completo.
4. **`ExpressionEvaluator`:** interpreta recursivamente los nodos de expresión para una asignación.
5. **`AssignmentClassifier`:** evalúa las reglas y determina el conjunto de destinos distintos de un paquete.
6. **`SortingReasoner`:** agrega particiones y propiedades, conserva testigos acotados, calcula métricas y estadísticas, y aplica presupuesto, plazo y cancelación cooperativa.
7. **Interfaz gráfica:** la acción **Analizar sistema de clasificación** obtiene un snapshot, ejecuta el núcleo en un hilo de trabajo y presenta resumen, contraejemplos, reglas, zonas, solapamientos y simulación.

El flujo principal es `AST MPS → adaptador → snapshot inmutable → enumerador/evaluador/clasificador → resultado`. La UI y la generación reutilizan el núcleo; el núcleo no depende de MPS, del lenguaje ni de Swing. El grafo de módulos documentado es acíclico. Los detalles de implementación están en [architecture.md](../reasoner/architecture.md).

## 8. Generación de resultados

TextGen directo sobre `SortingSystem` llama a `AnalysisReportGenerator`. El generador adapta el AST, rechaza modelos estáticamente inválidos antes del razonamiento, invoca el núcleo una vez y delega la serialización a `ReportSerializer`. Los archivos `<Nombre>.analysis.json` son UTF-8 y usan el contrato `schemaVersion: 1`.

El informe incluye tamaño del universo, asignaciones exploradas, estado de terminación, estados formales, cobertura, consistencia y determinismo, contadores, estadísticas por regla y zona, estadísticas de pares cuando se solicitan, testigos y parámetros de análisis. Distingue `COMPLETE`, `LIMIT_EXCEEDED`, `CANCELLED` y `TIME_LIMIT`; en análisis incompletos preserva la parcialidad y evita convertir ausencia de evidencia en una demostración universal. El adaptador rechaza con `STATIC_INVALID` los modelos inválidos.

En el cierre 6.1 MPS generó seis informes desde los modelos válidos y el validador comprobó contrato, oráculos y recibos de timestamp/hash. En 6.2 se validaron de nuevo los seis informes y recibos vigentes. Los tres sistemas inválidos se rechazaron; no se presenta una aserción nativa directa sobre el archivo final como si existiera. Véase [generación JSON](../generator/README.md) y [pruebas MPS, sección C.2](../testing/mps-tests.md).

## 9. Pruebas automatizadas

Los resultados corresponden a tres suites y momentos de aceptación distintos:

| Suite | Resultado | Alcance y momento |
|---|---:|---|
| Métodos nativos de MPS | **81/81** | Aceptación definitiva de 6.1: estructura/diagnósticos, scopes, tipos e integración sobre AST MPS. |
| Comprobaciones Java | **156/156** | Ejecución posterior en 6.2; incluye seis comprobaciones acotadas para cerrar cobertura de casos de referencia. |
| Pruebas negativas Python | **9/9** | Ejecución posterior en 6.2; valida el verificador de informes y los casos negativos del contrato. |

La suma es **246 comprobaciones contabilizadas entre tres suites**, no una única ejecución simultánea. Los 81 son métodos ejecutados por MPS; los 156 son comprobaciones del harness Java; los 9 son pruebas Python. La suma no representa aserciones individuales ni cobertura de código. Los scripts y categorías están descritos en [mps-tests.md](../testing/mps-tests.md), [arquitectura y reproducción del razonador](../reasoner/architecture.md) y [guía del generador](../generator/README.md).

Además, seis informes JSON reales fueron validados mediante recibos actuales. Los tres sistemas estáticamente inválidos (`InvalidDeclarations`, `InvalidReferences` e `InvalidExpressions`) se rechazaron antes del análisis; sus **13 diagnósticos intencionales** se conservaron en el Sandbox. Las evidencias de casos R00–R14, con el método de verificación y su resultado, están en [reference-cases.md](../evaluation/reference-cases.md).

## 10. Evaluación experimental

La evidencia definitiva está en [benchmark-results.csv](../evaluation/benchmark-results.csv) y su interpretación en [benchmark.md](../evaluation/benchmark.md). El harness invoca el núcleo compilado real, construye snapshots por APIs públicas y mide con `System.nanoTime()`. Cada configuración tuvo dos calentamientos y cinco repeticiones medidas, salvo timeout y cancelación (una observación cada una). El límite fue 10 s por análisis y 600 s para el conjunto.

El entorno fue Ubuntu 24.04 LTS x86_64, Intel Core i5-7600K a 3,80 GHz, 4 núcleos/4 hilos, 31 GiB de RAM; runtime OpenJDK 21.0.13.1, `javac` 24.0.1 con `--release 21`, y MPS 2026.2 build `262.11879.701`. El CSV definitivo se ejecutó el **2026-12-02, 04:09:07–04:10:35 UTC**, sobre la base `3ba31c2a3c3fd9407fa277b4dc7b4f702fdb1068`.

### Tamaño del universo

| Cardinalidad `N` | Mediana de razonamiento | Rango mínimo–máximo | Exploración |
|---:|---:|---:|---|
| 120 | 1,462 ms | 0,741–1,751 ms | 120 completas |
| 1.000 | 5,957 ms | 4,887–9,346 ms | 1.000 completas |
| 10.000 | 20,829 ms | 14,204–21,856 ms | 10.000 completas |
| 100.000 | 78,141 ms | 74,120–140,208 ms | 100.000 completas |
| 1.000.000 | 733,110 ms | 718,189–750,148 ms | 1.000.000 completas |
| 10.000.000 | 7.411,756 ms | 7.401,574–7.493,797 ms | **10.000.000 completas en las cinco repeticiones** |

La familia mantuvo un atributo, cuatro reglas de forma equivalente y cuatro destinos de reglas dirigidos a una zona; para cada asignación se esperaba una única clasificación. Los resultados cumplieron esa partición. La tasa mediana de la familia de diez millones fue aproximadamente 1,35 millones de asignaciones/s. Es un resultado medido en esta configuración sintética y máquina.

### Número de reglas y pares

El universo se fijó en 10.000 asignaciones, con reglas simultáneamente activas y suficientes destinos distintos para producir conflictos. Para 64 reglas, la mediana fue **2.944,602 ms con estadísticas de pares activadas** y **43,700 ms desactivadas** (67,38× en esta configuración). Activar/desactivar la opción preservó las propiedades fundamentales y la partición del universo en las pruebas del harness. La diferencia observada es consistente con el trabajo adicional de pares, pero no estima el costo de todos los modelos posibles.

La cota documentada para la implementación con estadísticas de pares habilitadas es `O(N × (k + L + r²))`, donde `N` es el universo, `k` los atributos, `L` el tamaño de las expresiones y `r` el número de reglas. El bucle de pares agrega el término cuadrático. La búsqueda de contribuciones únicas para redundancia también puede alcanzar trabajo cuadrático, incluso con la matriz apagada, según zonas y reglas activas. Las mediciones no demuestran formalmente la cota asintótica.

### Presupuesto, timeout y cancelación

Se midieron presupuestos 0, 100, 1.000, 10.000 y 100.000 sobre `N=1.000.000`. Con presupuesto cero no se exploraron asignaciones y las propiedades quedaron `UNKNOWN`. Con presupuesto positivo se conservó el conflicto encontrado en `x=0`: consistencia y determinismo quedaron `REFUTED`, y cobertura permaneció `UNKNOWN`. El timeout configurado en 10 ms se observó a 10,011 ms y 3.842 asignaciones; la cancelación cooperativa terminó después de 11.328 asignaciones y 22,890 ms. La comprobación entre asignaciones no promete interrupción exacta al milisegundo. No se midió memoria atribuible al algoritmo.

Este benchmark experimental es pequeño, usa una máquina, ejemplos sintéticos y cinco repeticiones. JIT, GC, carga de fondo y frecuencia de CPU pueden afectar las mediciones. Las cifras no deben generalizarse como una garantía de rendimiento ni sustituir la demostración matemática.

## 11. Cumplimiento académico

La fuente de requisitos registrada es `SortingDSL.md` y las evidencias del Hito 2 y contratos del proyecto; no se afirma conocer otra rúbrica o nota del profesor. El detalle por requisito, fuente, archivo, estado y límite está en [technical-audit.md](../evaluation/technical-audit.md).

- **P0 — obligatorio:** metamodelo de 10–15 conceptos de dominio, herencia/composición/referencias, proyección proyectiva editable, Constraints y Typesystem, razonador de dominios finitos, cobertura/consistencia/determinismo, contraejemplos, integración MPS, TextGen/JSON y pruebas. La auditoría registra cumplimiento con las limitaciones de automatización descritas en este documento.
- **P1 — complementario:** reglas insatisfacibles y redundancia individual, estadísticas por regla/zona, matriz de solapamientos/conflictos y simulación de una asignación. Están implementados y documentados; se miden las estadísticas de pares como opción.
- **P2 — opcional/futuro:** equivalencia de clasificadores, optimización, razonamiento simbólico por intervalos o SAT/SMT y generación de código de clasificación. No se implementaron ni se presentan como requisitos pendientes de esta entrega.

La matriz registra además las limitaciones de `EditorTestCase`, del framework al probar scopes sin referencia asignada, y de la portabilidad. No se atribuye calificación al docente.

## 12. Limitaciones

- El producto cartesiano puede crecer exponencialmente con cantidad y tamaño de dominios; una ejecución completa puede exceder recursos disponibles.
- Las estadísticas por pares y algunas operaciones de contribución única tienen costo potencialmente cuadrático en cantidad de reglas.
- Timeout y cancelación son cooperativos y se revisan entre asignaciones; no interrumpen necesariamente una evaluación de expresión en curso.
- La compilación y edición del lenguaje dependen de JetBrains MPS y de extensiones MPS versionadas. La compatibilidad del subconjunto Cell Layout/MPS Hacks con MPS 2026.2 es experimental.
- No existe `EditorTestCase` automatizado para las interacciones visuales; estas se validaron manualmente en el cierre 6.1.
- TextGen se verificó con generación real de MPS y validación mediante recibos; no hay aserción nativa directa sobre el archivo final.
- El framework tiene una limitación localizada al probar un scope con `checkingReference` cuando el enlace está sin asignar; ese caso no se cuenta como aprobado.
- No se hizo una medición rigurosa de memoria del algoritmo.
- Se confirmó una clonación limpia en el mismo computador, con archivos versionados y sin outputs generados copiados; **no se abrió ni ejecutó en MPS**, y no hubo verificación en un segundo equipo. La verificación adicional de portabilidad se decidió no continuar.
- Las extensiones P2 están fuera de alcance y no se implementaron.

## 13. Conclusiones

SortingDSL concreta un modelo matemático de clasificación en un lenguaje proyectivo de MPS y separa la validación estática de la verificación lógica. El metamodelo y el Typesystem restringen las expresiones aceptadas; el núcleo independiente de MPS interpreta el AST convertido a snapshot y enumera el universo finito; la clasificación por asignación produce propiedades y contraejemplos; TextGen reutiliza el mismo análisis para serializar informes.

La evidencia combina pruebas sobre modelos MPS reales, comprobaciones del núcleo, pruebas negativas del validador y un benchmark reproducible. El sistema permite concluir propiedades universales cuando completa la exploración, y mantiene explícita la incertidumbre cuando se interrumpe. Sus resultados se limitan al lenguaje, los dominios finitos y el entorno especificados; no constituyen una garantía de operación industrial. El aporte principal es la correspondencia trazable entre una especificación formal, una representación editable, un algoritmo ejecutable y resultados verificables.

## 14. Trabajo futuro

Como extensiones no implementadas se podrían explorar: razonamiento simbólico; integración de SAT/SMT; optimización de estadísticas por pares y redundancia; estrategias alternativas de exploración; nuevos tipos de dominio; mayor automatización de las pruebas del editor; y verificación completa de portabilidad en otro entorno. Estas posibilidades no modifican el alcance ni los resultados de esta entrega.

## 15. Reproducción y demostración

1. Instala JetBrains MPS 2026.2 y abre la carpeta `SortingDSL/` del repositorio. En una primera apertura, aplica el procedimiento de bootstrap de [README.md](../../README.md#clonar-abrir-y-compilar); las bibliotecas requeridas están en `SortingDSL/lib/mps-extensions`.
2. Abre `sortingdsl.sandbox.demo` y la raíz `DistributionCenter`. Su análisis de referencia explora 120 asignaciones únicas.
3. Para introducir un conflicto sin alterar el modelo original, abre el fixture aislado `DistributionCenter_R01` y cambia R2 de `weight > 10` a `weight >= 10`. Analiza el sistema: el testigo esperado es `(10, LOCAL, false)`, con destinos Standard y Heavy.
4. Selecciona la raíz o un descendiente, abre el menú contextual y ejecuta **Analizar sistema de clasificación**. Revisa el resumen y los contraejemplos.
5. Para generar JSON, sigue los pasos de limpieza MPS, generación de los modelos demo/fixtures y recibos en [docs/generator/README.md](../generator/README.md). Valida los informes existentes con `python3 tests/generator/verify_json_reports.py` desde la raíz.

La [guía del razonador](../reasoner/user-guide.md), [guía de generación](../generator/README.md), [suite de pruebas MPS](../testing/mps-tests.md) y [README del benchmark](../../tests/benchmark/README.md) contienen los pasos detallados. El video técnico ya fue grabado; no se registra una ubicación en este documento. No se afirma que el clon limpio se haya ejecutado en MPS.

## Checklist de entrega académica

| Elemento | Estado | Acción necesaria |
|---|---|---|
| Repositorio definitivo | **Preparado** en `main`; el commit y publicación de `v1.0.0` no se han realizado | El usuario realiza el commit final y publica la versión si corresponde. |
| Especificación formal | **Preparada**: [SortingDSL.md](../../SortingDSL.md) | Sin acción documental adicional. |
| Modelos MPS | **Versionados** en `SortingDSL/`, junto con soluciones y Sandbox válido e inválido | Abrir en MPS según las instrucciones si se requiere demostración local. |
| Documentación técnica | **Preparada**: Hitos 1–3, arquitectura, generación, pruebas y evaluación enlazadas | Revisar la información final antes de entregar. |
| Pruebas automatizadas | **Evidencia preparada**: 81/81 métodos nativos de 6.1, 156/156 Java y 9/9 Python en verificaciones posteriores | Ejecutar desde el entorno documentado si el profesor solicita reproducirlas. |
| Resultados experimentales | **Preparados** en CSV y análisis definitivo | No presentar las cifras como una garantía para otras máquinas. |
| Video técnico | **Grabado**, según el estado reportado por el equipo | El usuario debe confirmar el archivo/ubicación que entregará; no se consigna URL aquí. |
| Instrucciones de instalación y ejecución | **Preparadas** en [README.md](../../README.md) y guías especializadas | Sin acción documental adicional. |
| Acceso del profesor al repositorio | **Pendiente de acción manual** | El usuario configura y comprueba permisos del repositorio institucional. |
| Entrega mediante el mecanismo del profesor | **Pendiente de acción manual** | El usuario entrega repositorio y video por el medio establecido por el profesor. |

La existencia de este checklist no implica que el profesor ya tenga acceso ni que se haya realizado la entrega académica.
