# SortingDSL

**SortingDSL** es un lenguaje de dominio específico implementado en JetBrains MPS para describir y verificar sistemas de clasificación logística basados en reglas. El proyecto analiza todos los paquetes posibles de un dominio finito, detecta faltas de cobertura y conflictos, y produce propiedades formales y contraejemplos. Es una herramienta académica de análisis de modelos; no controla maquinaria ni ejecuta operaciones logísticas.

La especificación formal y los resultados de los tres hitos están enlazados al final de este documento.

## Contexto académico

- **Universidad:** Universidad Distrital Francisco José de Caldas.
- **Asignatura:** Ciencias de la Computación III.
- **Integrantes:** Nicolás Guevara Herrán y Daniel Felipe Sanchez Garcia.
- **Profesor:** Helio Henry Ramirez Arevalo.
- **Proyecto:** diseño e implementación de un DSL con razonador formal en JetBrains MPS.

## Problema y objetivos

Una política de clasificación puede dejar combinaciones de atributos sin destino o activar simultáneamente reglas que asignan zonas diferentes. Revisar unos pocos ejemplos no demuestra que todos los casos de un dominio estén cubiertos. SortingDSL modela atributos finitos, zonas y reglas en un AST editable y comprueba las propiedades sobre el universo completo, mientras los límites de ejecución mantienen explícitos los análisis que no alcanzan a terminar.

La pregunta de investigación es: **¿Cómo puede un lenguaje de dominio específico, basado en lógica formal y dominios finitos, verificar automáticamente la cobertura, consistencia y determinismo de sistemas de clasificación logística, generando contraejemplos ante posibles inconsistencias?**

Los objetivos alcanzados son definir el lenguaje y su editor proyectivo; validar estructura, referencias y tipos; implementar el razonador y su integración con MPS; generar informes JSON; y documentar pruebas, evaluación experimental y limitaciones.

## Características

- Modela atributos enteros acotados, booleanos y enumeraciones nominales; zonas y reglas sin prioridad.
- Edita el modelo directamente como AST en el editor proyectivo de MPS, incluida una tabla editable de reglas.
- Rechaza errores estáticos mediante Constraints, scopes y Typesystem.
- Calcula cobertura, consistencia y determinismo total; encuentra contraejemplos y estadísticas por regla y zona.
- Permite analizar parcialmente con presupuesto, timeout y cancelación cooperativa.
- Invoca el mismo núcleo desde la interfaz de análisis y desde TextGen para producir informes JSON.

## Modelo matemático

Para atributos con dominios finitos no vacíos `D₁, …, Dₖ`, el universo es `U = D₁ × … × Dₖ` y su cardinalidad exacta es `N = |U| = ∏ⱼ |Dⱼ|`. Para una asignación `x`, `F(x)` es el conjunto de destinos distintos de las reglas cuyas condiciones se evalúan como verdaderas.

- **Cobertura:** `∀x ∈ U: |F(x)| ≥ 1`.
- **Consistencia:** `∀x ∈ U: |F(x)| ≤ 1`.
- **Determinismo total:** `∀x ∈ U: |F(x)| = 1`.

El razonador enumera perezosamente el producto cartesiano, evalúa las expresiones tipadas y conserva testigos acotados. Una conclusión universal requiere exploración completa; en ejecuciones parciales, las propiedades no demostradas permanecen `UNKNOWN`. La definición completa, corrección, terminación y complejidad están en [SortingDSL.md](SortingDSL.md) y [la arquitectura](docs/reasoner/architecture.md).

## Arquitectura

| Módulo o componente | Responsabilidad |
|---|---|
| `sortingdsl` | Metamodelo, editor, Constraints, Typesystem y TextGen del lenguaje. |
| `sortingdsl.reasoner` | Núcleo Java independiente de MPS: snapshot, dominios, evaluación, clasificación y razonamiento. |
| `sortingdsl.reasoner.adapter` | Lectura del AST MPS, validación de entrada y adaptación a snapshot; integración del generador de informes. |
| `sortingdsl.reasoner.ui` | Acción de MPS y ventana interactiva para analizar y simular. |
| `sortingdsl.sandbox` | Ejemplos válidos e inválidos y fixtures de generación. |
| `sortingdsl.tests` | Modelos `@tests` ejecutados por el framework nativo de MPS. |

El grafo de módulos de producción es acíclico. El núcleo no conserva nodos MPS ni depende de MPS o Swing. Para los componentes y el contrato de informes, consulta [arquitectura del razonador](docs/reasoner/architecture.md) y [generación JSON](docs/generator/README.md).

## Requisitos del entorno

- JetBrains MPS **2026.2**, build `262.11879.701` (versión verificada para esta entrega).
- Java **21** para ejecutar las suites y el harness; `tests/reasoner/run.sh` y el benchmark compilan con `javac --release 21`. En la evaluación, el runtime fue OpenJDK 21.0.13.1 y `javac` 24.0.1.
- Git y Python 3 para las pruebas negativas y la validación de informes.
- Las 18 bibliotecas JAR requeridas del subconjunto MPS Extensions están versionadas en `SortingDSL/lib/mps-extensions`; se resuelven con una ruta relativa al proyecto. El subconjunto Cell Layout/MPS Hacks `2026.1.27018.609296e` tiene compatibilidad experimental con MPS 2026.2; no se incluye la distribución completa de MPS Extensions.

No se requieren Maven, Gradle ni dependencias externas de Java.

## Clonar, abrir y compilar

Clona con la URL oficial que usa el equipo (no hay una URL publicada en estos archivos):

```bash
git clone URL_DEL_REPOSITORIO
cd DIRECTORIO_RESULTANTE
```

Sustituye ambos marcadores por la URL y el nombre de carpeta reales. En MPS abre el directorio `SortingDSL/` dentro de esa clonación.

En una primera apertura, si MPS muestra `concept is not found`, `Can't find language: sortingdsl` o `No runtime information for language sortingdsl`, inicializa el runtime:

1. Abre **File → Settings → Build, Execution, Deployment → Generator**.
2. Desactiva temporalmente **Check models for errors before generation**.
3. Ejecuta **Rebuild Language** sobre `sortingdsl`.
4. Reactiva **Check models for errors before generation**.
5. Ejecuta Make/Rebuild siguiendo las dependencias: `sortingdsl.reasoner`, `sortingdsl.reasoner.adapter`, `sortingdsl`, `sortingdsl.reasoner.ui`, Sandbox y `sortingdsl.tests`.

No edites los XML internos de MPS. Si un módulo se agregó fuera de la sesión actual de IDE, recarga los módulos del proyecto antes de trabajar. El checker del modelo `sortingdsl.sandbox.invalid` debe mostrar diagnósticos intencionales; no son errores inesperados del lenguaje. Los detalles del bootstrap y las dependencias están en [Validación del Hito 2](docs/hito2/validacion.md) y [Pruebas nativas de MPS](docs/testing/mps-tests.md).

## Uso del lenguaje y el razonador

En el árbol de proyecto, abre `sortingdsl.sandbox.demo` y selecciona `DistributionCenter`. Su dominio tiene 120 asignaciones y las reglas de referencia producen 120 clasificaciones únicas, sin huecos ni conflictos. El editor permite navegar y cambiar referencias y condiciones de las reglas.

Para analizarlo, selecciona la raíz `SortingSystem` o un nodo descendiente, abre el menú contextual y elige **Analizar sistema de clasificación**. La acción abre las vistas de resumen, contraejemplos, reglas, zonas, solapamientos y simulación. Para observar un conflicto, usa el fixture aislado `DistributionCenter_R01`, en el que cambiar R2 de `weight > 10` a `weight >= 10` produce un conflicto en `(10, LOCAL, false)`; no hace falta modificar el Sandbox original. La [guía de usuario](docs/reasoner/user-guide.md) describe resultados, opciones y simulación.

## Informes JSON

La generación se ejecuta en MPS sobre los modelos `sortingdsl.sandbox.demo` y `sortingdsl.sandbox.fixtures` mediante **Generate Model** o Make/Rebuild. TextGen de `SortingSystem` llama a `AnalysisReportGenerator`, que obtiene un snapshot, rechaza modelos estáticamente inválidos, analiza una vez y delega el JSON UTF-8 al `ReportSerializer`. Se generan seis archivos `.analysis.json`; el contrato incluye estados formales, métricas, estadísticas, testigos, presupuesto, timeout y causa de terminación.

El validador Python comprueba los informes y los recibos que fijan el momento, tamaño y SHA-256 de la generación:

```bash
python3 tests/generator/verify_json_reports.py
```

Esta orden valida los artefactos existentes; la generación requiere MPS abierto. Sigue [la guía de generación](docs/generator/README.md) para limpiar outputs con los mecanismos de MPS, regenerar y registrar un recibo nuevo. No ejecutes la validación como si hubiese regenerado los informes.

## Pruebas

Las suites Java requieren las clases del núcleo compiladas por MPS en `classes_gen/`:

```bash
bash tests/reasoner/run.sh
bash tests/generator/run.sh
```

La primera ejecuta **156/156 comprobaciones Java** del núcleo; la segunda ejecuta **9/9 pruebas negativas Python** del validador y contrato. Para ejecutar las pruebas nativas, abre la solución `sortingdsl.tests` y ejecuta sus modelos `@tests` con el runner de MPS según [la guía de pruebas](docs/testing/mps-tests.md). La aceptación final registrada para 6.1 fue **81/81 métodos nativos**; no equivale a la ejecución de las suites Java/Python ni a cobertura de código.

## Evaluación experimental

La evidencia de 6.2 registra cinco repeticiones por configuración y dos calentamientos. En la familia de tamaño, el razonador completó **10.000.000 de 10.000.000 asignaciones en las cinco repeticiones**, con mediana de 7.411,756 ms en el entorno documentado. Para 64 reglas sobre 10.000 asignaciones, la mediana observada fue 2.944,602 ms con estadísticas por pares activadas y 43,700 ms desactivadas; los resultados fundamentales se mantuvieron iguales. Son mediciones de una máquina y fixtures sintéticos, no una demostración de complejidad asintótica.

Después de Make del módulo `sortingdsl.reasoner`, reproduce el experimento completo con:

```bash
bash tests/benchmark/run.sh --csv /tmp/sortingdsl-benchmark.csv
```

La orden produce un CSV nuevo y elimina sus clases temporales. El archivo versionado [benchmark-results.csv](docs/evaluation/benchmark-results.csv) conserva la evidencia de la ejecución definitiva; el método, entorno y limitaciones están en [benchmark.md](docs/evaluation/benchmark.md) y [README del harness](tests/benchmark/README.md). No se debe sobrescribir la evidencia versionada al reproducir.

## Resultados y limitaciones conocidas

La aceptación aprobada reúne **81 métodos nativos MPS** (6.1), **156 comprobaciones Java** y **9 pruebas negativas Python** (verificaciones posteriores), distribuidas entre tres suites. Los seis informes JSON fueron generados por MPS y validados mediante recibos; los tres sistemas estáticamente inválidos fueron rechazados y los 13 diagnósticos intencionales del Sandbox se conservaron.

La evaluación experimental confirmó exploración completa hasta diez millones para la familia medida; no garantiza que cualquier universo de ese tamaño termine dentro del límite. El producto cartesiano puede crecer exponencialmente. Las estadísticas por pares y algunas operaciones de contribución única tienen coste potencialmente cuadrático en el número de reglas. Timeout y cancelación son cooperativos entre asignaciones. No hay `EditorTestCase` automatizado; la interacción visual del editor se validó manualmente. TextGen se verificó mediante generación MPS real y recibos, no con una aserción nativa directa sobre el archivo final. El framework tiene una limitación localizada al comprobar un scope con `checkingReference` sin referencia asignada. No se hizo una medición rigurosa de memoria.

Se creó una clonación limpia en el mismo computador y se comprobó que contiene los archivos versionados sin artefactos generados copiados. No se abrió ni ejecutó esa clonación en MPS; no se verificó portabilidad en otro equipo. La compatibilidad de las extensiones MPS es experimental. La tabla de prioridades, evidencia y estados está en [auditoría técnica](docs/evaluation/technical-audit.md); las definiciones y resultados de R00–R14 están en [casos de referencia](docs/evaluation/reference-cases.md).

## Documentación del proyecto

- [Especificación formal](SortingDSL.md)
- [Propuesta del Hito 1 (fuente LaTeX)](docs/hito1/propuesta.tex) y [PDF](docs/hito1/propuesta.pdf)
- [Validación del Hito 2](docs/hito2/validacion.md)
- [Arquitectura del razonador](docs/reasoner/architecture.md) y [guía de usuario](docs/reasoner/user-guide.md)
- [Generación y contrato JSON](docs/generator/README.md)
- [Pruebas nativas de MPS](docs/testing/mps-tests.md)
- [Evaluación experimental](docs/evaluation/benchmark.md), [casos R00–R14](docs/evaluation/reference-cases.md), [auditoría técnica](docs/evaluation/technical-audit.md) y [estado de portabilidad](docs/evaluation/portability.md)
- [Conceptos del Typesystem del Sprint 3](docs/typesystem-sprint-3.md)
- [Entrega final del Hito 3](docs/hito3/entrega-final.md) (este documento consolida la entrega)

El video técnico ya fue grabado; su ubicación y entrega dependen del mecanismo acordado con el profesor. La versión `v1.0.0` está preparada para publicación por el equipo, pero este repositorio no crea ni publica una etiqueta o release.
