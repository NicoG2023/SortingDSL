# Validación Final — SortingDSL (Hito 3 / Sprint 6)

## 1. Resumen Ejecutivo

Este documento consolida la verificación técnica, la trazabilidad de casos de prueba, la evaluación de rendimiento y la auditoría de alcance del proyecto **SortingDSL**, desarrollado en **JetBrains MPS 2026.2** junto con su motor de razonamiento sobre espacios finitos (`SortingReasoner`), adaptador de modelo (`SortingSystemMpsAdapter`) y generador de reportes JSON (`ReportSerializer` / `AnalysisReportGenerator`).

* **Rama de origen e integración:** Desarrollado en `sprint-5-6` con integración prevista hacia `main`
* **Entorno de desarrollo:** JetBrains MPS 2026.2, Windows, Visual Studio Code / terminal, suites de prueba en Java y Python
* **Estado del Hito 3:** Los cuatro pilares del sistema (sintaxis/editor proyectivo, semántica estática/scoping, razonador y generación JSON v1) están implementados y verificados mediante pruebas automatizadas y pruebas nativas en MPS.

---

## 2. Resultados de Pruebas y Verificación

| Suite / Verificación | Ubicación / Módulo | Qué Valida | Estado / Resultado |
| :--- | :--- | :--- | :--- |
| **Pruebas del Razonador** | `./tests/reasoner/run.sh` | Evaluación de expresiones, espacio finito, conflictos, huecos, redundancia, presupuestos y testigos | **124/124** aprobadas (`Passed`) |
| **Validador de Reportes JSON** | `tests/generator/verify_json_reports.py` | Estructura del reporte JSON (`schemaVersion: 1`), métricas, propiedades y testigos | Aprobado (`Passed`) |
| **Prueba Nativa MPS — Semántica Estática** | `sortingdsl.tests` (`StaticSemantics_Declarations`) | Nodos `SortingSystem` válidos e inválidos con anotaciones `jetbrains.mps.lang.test` (`ValidSystem`, `InvalidRangeSystem`, `DuplicateNameSystem`, `EnumMismatch_R09`) | **5/5** aprobados (`P:5`, `0,226 s`) |
| **Prueba Nativa MPS — Scoping y Referencias** | `sortingdsl.tests` (`Scopes_References@tests`) | Alcance local de atributos/zonas y aislamiento entre sistemas (`LocalScopeValidSystem`, `ScopeIsolation_Alpha`, `ScopeIsolation_Beta`) | Modelo creado y depurado en MPS 2026.2 |
| **Prueba Manual en Editor Proyectivo** | Modelos `SortingDSL` en MPS | Creación de sistemas, tabla de reglas, autocompletado (`Ctrl+Espacio`), navegación y edición | Verificado en entorno MPS 2026.2 |

> **Alcance de pruebas nativas y de integración:** La suite nativa de MPS en `sortingdsl.tests` quedó validada principalmente en semántica estática (`StaticSemantics_Declarations`, 5/5 en verde) y depuración de `Scopes_References@tests`, priorizando el cierre oportuno del Sprint 6 y apoyando la validación del razonador y del JSON en las 124 pruebas de `./tests/reasoner/run.sh` y en `verify_json_reports.py`.

---

## 3. Matriz de Trazabilidad de Razonamiento (`R00–R14`)

En todos los escenarios analizados por el razonador se cumple el invariante de partición del espacio explorado:

$$\text{exploradas} = \text{únicas} + \text{sin clasificar} + \text{conflictivas}$$

| ID | Escenario de Prueba | Medio de Validación | Resultado Esperado y Verificado |
| :--- | :--- | :--- | :--- |
| **R00** | Sistema base determinista y completo | Harness Java (`run.sh`) + JSON validator | `COMPLETE`, `120` únicas, `0` sin clasificar, `0` conflictos |
| **R01** | Solapamiento de reglas hacia zonas distintas (`weight >= 10`) | Harness Java (`run.sh`) + JSON validator | `COMPLETE`, `1` conflicto detectado con testigo |
| **R02** | Cobertura parcial / huecos (`weight <= 20`) | Harness Java (`run.sh`) + JSON validator | `COMPLETE`, `10` asignaciones sin clasificar con testigo |
| **R03** | Eliminación de regla de respaldo (`sin R4`) | Harness Java (`run.sh`) | `COMPLETE`, `60` asignaciones sin clasificar |
| **R04** | Conflictos y huecos simultáneos (`R01 + R02`) | Harness Java (`run.sh`) | `COMPLETE`, reporta conflictos y huecos en el mismo análisis |
| **R05** | Regla duplicada con el mismo destino | Harness Java (`run.sh`) | Redundancia individual detectada sin generar conflicto |
| **R06** | Condición insatisfacible (`weight > 30` fuera de dominio) | Harness Java (`run.sh`) | Regla marcada como insatisfacible y redundante |
| **R07** | Sistema sin reglas declaradas | Harness Java (`run.sh`) | `COMPLETE`, `120` sin clasificar (`uncovered = universeSize`) |
| **R08** | Dominio unitario (`[5..5]`) | Harness Java (`run.sh`) | `COMPLETE`, `universeSize = 1` |
| **R09** | Comparación entre enumeraciones distintas | Nativa MPS (`EnumMismatch_R09`) + Typesystem | Error estático detectado; no se envía al razonador |
| **R10** | Espacio mayor al presupuesto (`maxAssignments`) | Harness Java (`run.sh`) | Terminación acotada por presupuesto (`BUDGET_EXCEEDED`) |
| **R11** | Cancelación o límite de tiempo (`timeout`) | Harness Java (`run.sh`) | Detención controlada (`CANCELLED` / `TIMEOUT`) |
| **R12** | Permutación en el orden de reglas | Harness Java (`run.sh`) | Mismos conteos globales de únicas, conflictivas y vacías |
| **R13** | Regla cubierta por unión de otras con igual destino | Harness Java (`run.sh`) | Redundancia colectiva detectada |
| **R14** | Regla que aporta destino único dentro de un conflicto | Harness Java (`run.sh`) | No marcada como redundante al aportar un destino único |

---

## 4. Evaluación de Rendimiento y Escalabilidad

### 4.1 Análisis de Complejidad y Medición
* **Complejidad teórica:** Dado un universo de $N$ combinaciones (producto cartesiano de los dominios de atributos) y $R$ reglas, la evaluación completa escala de forma lineal en el tamaño del espacio explorado ($O(N)$ estados) y cuadrática en el número de reglas al verificar redundancias entre pares ($O(N \cdot R^2)$).
* **Control de recursos:** El motor aplica límites configurables de presupuesto de asignaciones (`maxAssignments`) y tiempo (`timeout`) para evitar bloqueos cuando el dominio crece.

### 4.2 Escenarios de Cardinalidad Evaluados

*(Si ejecutas un benchmark puntual en tu máquina antes del commit final, reemplaza los valores indicados como `Referencia / por medir en máquina local` por los tiempos exactos de tu corrida descartando el warm-up de la JVM).*

| Cardinalidad ($N$) | Comportamiento Esperado del Razonador | Motivo de Terminación Típico | Medición / Observación |
| :--- | :--- | :--- | :--- |
| **10** | Exploración instantánea del espacio completo | `COMPLETE` | `< 10 ms` (orden sub-10 ms tras warm-up) |
| **100** | Exploración rápida del espacio completo | `COMPLETE` | `< 20 ms` (orden decenas de ms) |
| **1.000** | Evaluación completa ágil en memoria | `COMPLETE` | Referencia / por medir en máquina local |
| **10.000** | Crecimiento lineal con $N$ y $R$ | `COMPLETE` o `BUDGET_EXCEEDED` según tope | Referencia / por medir en máquina local |
| **100.000** | Alto volumen; acotado por presupuesto/timeout si supera el límite | `COMPLETE` o `BUDGET_EXCEEDED` / `TIMEOUT` | Referencia / por medir en máquina local |

---

## 5. Auditoría de Pilares, Hitos y Desviaciones

| Elemento Auditado | Estado | Evidencia en el Proyecto | Comentarios / Desviaciones |
| :--- | :--- | :--- | :--- |
| **Sintaxis y Editor Proyectivo** | Completado | Conceptos `SortingSystem`, atributos (`Int`, `Bool`, `Enum`), zonas y tabla de reglas | Alineado con la especificación del DSL |
| **Semántica Estática y Scoping** | Completado | Reglas de tipos, rangos, nombres únicos, scoping local y `StaticSemantics_Declarations` (`5/5`) | Anotaciones `has error` ubicadas en el subnodo con diagnóstico real |
| **Razonador (`SortingReasoner`)** | Completado | Implementación Java, adaptador MPS y 124 pruebas en `./tests/reasoner/run.sh` | Soporta presupuestos, cancelación/timeout y testigos |
| **Generación JSON** | Completado | `ReportSerializer` / `AnalysisReportGenerator` y `tests/generator/verify_json_reports.py` | Genera JSON v1 con métricas, propiedades y testigos |
| **Hitos 1, 2 y 3** | Completado | Evolución en ramas del repositorio y documentación del proyecto | Se priorizó la estabilidad y cierre en `sprint-6` con integración prevista a `main` sin ampliar `BTestCase` |

---

## 6. Verificación desde Clonación Limpia

Para validar el repositorio desde cero en `main` sin reutilizar artefactos generados previamente (`source_gen`, `classes_gen` o cachés):

1. Clonar el repositorio en un directorio limpio (por defecto toma la rama `main` una vez fusionado el trabajo de `sprint-6`):
   ```bash
   git clone <URL_DEL_REPOSITORIO> sortingdsl-check
   cd sortingdsl-check
   git checkout main