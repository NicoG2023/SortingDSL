# Generación de informes JSON (`TextGen` y `ReportSerializer`)

## 1. Arquitectura de generación

La generación de informes formales de `SortingDSL` aprovecha el núcleo del razonador existente sin crear un segundo motor matemático ni acoplar el núcleo a APIs de MPS o Swing:

sortingdsl (TextGen en SortingSystem) → sortingdsl.reasoner.adapter
  → sortingdsl.reasoner (núcleo) → ReportSerializer → JSON UTF-8

La dirección efectiva es acíclica. `sortingdsl.reasoner.adapter` depende de `sortingdsl.reasoner`, MPS OpenAPI y el JDK, pero no del lenguaje `sortingdsl`: `SortingSystemMpsAdapter` reconoce conceptos por nombre/metadatos de runtime y navega `SNode` mediante OpenAPI. El lenguaje mantiene TextGen directo a `AnalysisReportGenerator`; no se añadió un Generator intermedio porque la dependencia inversa resultó innecesaria. La solución UI depende del adaptador y del núcleo; el núcleo no depende de MPS, del lenguaje ni de Swing.

TextGen sobre `SortingSystem`
  └─> AnalysisReportGenerator.generateForSystem(SNode)
        ├─> runReadAction: SortingSystemMpsAdapter.adapt(node) -> SortingSystemSnapshot
        ├─> SortingReasoner.analyze(snapshot, options) -> SortingReasoner.Result (1 ejecución)
        └─> ReportSerializer.serialize(snapshot, options, result) -> JSON UTF-8


### Principios de diseño

* **Aislamiento de capas:** `ReportSerializer` opera sobre el snapshot, las opciones y el resultado del razonador sin introducir dependencias de MPS ni de Swing en el núcleo.
* **Ejecución única y acotada:** `AnalysisReportGenerator` obtiene el snapshot dentro de una acción de lectura del repositorio, rechaza modelos estáticamente inválidos antes de analizar, ejecuta `SortingReasoner.analyze` una sola vez con presupuesto y plazo explícitos (`DEFAULT_MAX_ASSIGNMENTS = 100000`, `DEFAULT_MAX_WITNESSES = 20`, `DEFAULT_TIMEOUT_MS = 10000L`) y serializa el resultado.
* **Rechazo de modelos inválidos:** Si la adaptación del AST falla por invalidez estática o error al construir el snapshot, `AnalysisReportGenerator` lanza una excepción (`STATIC_INVALID` / error de construcción) antes de invocar el razonador y `TextGen` emite error en lugar de generar un reporte exitoso.

---

## 2. Contrato JSON v1 y decisiones de diseño

Cada archivo `<Node.name>.analysis.json` se genera en UTF-8 con `schemaVersion: 1` e incluye los campos base del contrato, las estadísticas calculadas por el razonador, los testigos y los diagnósticos:

| Campo / Bloque | Tipo | Contenido y comportamiento |
|---|---|---|
| `schemaVersion` | `int` | Versión del contrato (`1`). |
| `system` | `string` | Nombre del sistema de clasificación analizado. |
| `status` | `string` | Estado de terminación mapeado (`COMPLETE`, `LIMIT_EXCEEDED`, `CANCELLED` o `TIME_LIMIT`). |
| `universeSize` | `int` / entero exacto | Tamaño total del universo de asignaciones. |
| `evaluatedAssignments` | `int` / entero exacto | Cantidad de asignaciones exploradas. |
| `properties` | `object` | `completeCoverage`, `conflictFree` y `deterministicTotal` como booleanos cuando `status` es `"COMPLETE"`, o `null` en caso contrario. |
| `propertyStates` | `object` | Estados del núcleo (`PROVEN`, `REFUTED`, `UNKNOWN`) para `completeCoverage`, `conflictFree` y `deterministicTotal`. |
| `metrics` | `object` | `uncoveredCount`, `uniqueCount`, `conflictCount`, `coverageDenominator`, `uniqueDenominator`, `coveragePercent`, `uniquePercent`, `coveragePercentOfExplored` y `uniquePercentOfExplored`. |
| `conflictWitnesses` | `array` | Testigos de asignaciones conflictivas (`assignment`, `matchedRules`, `destinations`). |
| `uncoveredWitnesses` | `array` | Testigos de asignaciones sin cobertura (`assignment`, `matchedRules`, `destinations`). |
| `ruleStats` | `array` | Estadísticas por regla (`rule`, `index`, `matchCount`, `satisfiability`, `redundancy`). |
| `zoneStats` | `array` | Estadísticas por zona (`zone`, `matchCount`, `exclusiveCount`). |
| `unsatisfiableRules` | `array<string>` | Reglas con satisfacibilidad `REFUTED`. |
| `redundantRules` | `array<string>` | Reglas con redundancia `PROVEN`. |
| `conflictPairs` / `overlapPairs` | `array` | Pares ordenados de reglas con conteos y testigo de conflicto (cuando `pairStatistics` está activo). |
| `analysis` | `object` | `maxAssignments`, `maxWitnessesPerKind`, `timeout: {value, unit}`, `pairStatistics`, `completionReason`, `statisticsPartial`, `universeSizeDecimal` y `exceedsInteroperableRange`. `timeout.value` y `timeout.unit` proceden de las mismas `SortingReasoner.Options` usadas para analizar. Un valor cero desactiva el límite temporal. |
| `diagnostics` | `array` | Lista de diagnósticos con `code`, `severity` y `message`. |

### Decisiones clave del serializador

* **Propiedades booleanas vs. evidencia del núcleo:** `COMPLETE` indica que la exploración terminó, no que el modelo sea determinista. Cuando el análisis no es `COMPLETE`, las propiedades booleanas se serializan como `null`, mientras `propertyStates` conserva la evidencia del razonador (`PROVEN`, `REFUTED`, `UNKNOWN`).
* **Mapeo de `ASSIGNMENT_BUDGET`:** La terminación por presupuesto de asignaciones (`CompletionReason.ASSIGNMENT_BUDGET`) se mapea a `"LIMIT_EXCEEDED"`, junto con `"COMPLETE"`, `"CANCELLED"` y `"TIME_LIMIT"`.
* **Precisión numérica y UTF-8:** Los valores `BigInteger` se serializan como dígitos decimales exactos sin convertir contadores a `int`, `long` o `double`; además se incluyen `universeSizeDecimal`, `exceedsInteroperableRange` y el diagnóstico `NUMBER_EXCEEDS_INTEROPERABLE_RANGE` cuando superan el rango entero interoperable ($2^{53} - 1$). Las cadenas escapan caracteres de control, comillas, barras, `U+2028`/`U+2029` y pares surrogates UTF-16.
* **Timeout trazable:** `analysis.timeout` conserva el valor y `TimeUnit` de las opciones efectivamente entregadas al razonador. TextGen configura `10000 MILLISECONDS`; el constructor básico de opciones deja `0 MILLISECONDS`, que significa timeout deshabilitado. `completionReason` conserva `TIME_LIMIT` cuando vence el plazo, y `statisticsPartial` sigue indicando si las estadísticas son parciales.
* **Parcialidad y truncamiento:** Cuando el análisis o las estadísticas son parciales, se emiten `PARTIAL_ANALYSIS` y/o `PARTIAL_STATISTICS`, se marcan `statisticsPartial` y los porcentajes parciales se distinguen con sus denominadores correspondientes. Si hay más testigos que los devueltos (incluso con límite `0`), se conservan los conteos totales y se emiten `CONFLICT_WITNESSES_TRUNCATED` y/o `UNCOVERED_WITNESSES_TRUNCATED`.

---

## 3. Uso y verificación

1. Abre el proyecto interno `SortingDSL/` en **JetBrains MPS 2026.2**. Desde MPS Console ejecuta `#removeGenSources(<project>)` para retirar los outputs generados previos mediante el mecanismo de MPS. MPS puede conservar el `mtime` cuando el texto generado no cambia, por lo que solo una limpieza administrada permite una comprobación reproducible por fecha.
2. Captura la hora UTC inmediatamente antes de ejecutar **Make** sobre `sortingdsl.sandbox.demo` y `sortingdsl.sandbox.fixtures` (o **Make whole project**). Los informes se producen desde los AST reales mediante TextGen; el lenguaje conserva TextGen directo hacia `AnalysisReportGenerator`.
3. Los archivos `<Node.name>.analysis.json` se escriben bajo:
   ```text
   SortingDSL/solutions/sortingdsl.sandbox/source_gen/sortingdsl/sandbox/<modelo>/<Node.name>.analysis.json
   ```
4. Después de generar ambos modelos registra y valida un recibo con mtime y SHA-256:
   ```bash
   bash ./tests/reasoner/run.sh
   bash ./tests/generator/run.sh
   python3 ./tests/generator/verify_json_reports.py --record-generation --started-at '2026-12-01T21:52:51Z'
   python3 ./tests/generator/verify_json_reports.py
   ```
   Sustituye la hora ilustrativa por la hora real capturada antes de **Make**. `verify_json_reports.py` solo acepta los seis archivos fijados por el recibo y falla ante archivos faltantes, cambios de contenido, JSON inválido o discrepancias con oráculos. La generación MPS aún requiere IDE; no se simula un modo headless.
5. En la misma ejecución tras `#removeGenSources`, incluye el modelo `sortingdsl.sandbox.invalid` en **Make whole project**. Comprueba que MPS reportó `STATIC_INVALID` para los tres modelos antes de registrar con `--record-invalid-attempt --confirm-static-invalid --started-at '<hora de esta ejecución>'`. MPS puede dejar outputs de cero bytes tras TextGen fallido; el recibo documenta esos resultados y el validador rechaza archivos no vacíos o un JSON exitoso obsoleto. Luego usa `--check-invalid`. No retires outputs con herramientas de terminal: `source_gen` es administrado por MPS.

---

## 4. Ejemplo real generado (`DistributionCenter_R02.analysis.json`)

```json
{
  "schemaVersion": 1,
  "system": "DistributionCenter_R02",
  "status": "COMPLETE",
  "universeSize": 120,
  "evaluatedAssignments": 120,
  "properties": {
    "completeCoverage": false,
    "conflictFree": true,
    "deterministicTotal": false
  },
  "propertyStates": {
    "completeCoverage": "REFUTED",
    "conflictFree": "PROVEN",
    "deterministicTotal": "REFUTED"
  },
  "metrics": {
    "uncoveredCount": 10,
    "uniqueCount": 110,
    "conflictCount": 0,
    "coveragePercent": 91.66666666666667,
    "uniquePercent": 91.66666666666667,
    "coverageDenominator": 120,
    "uniqueDenominator": 120,
    "coveragePercentOfExplored": 91.66666666666667,
    "uniquePercentOfExplored": 91.66666666666667
  },
  "analysis": {
    "maxAssignments": 100000,
    "maxWitnessesPerKind": 20,
    "timeout": { "value": 10000, "unit": "MILLISECONDS" },
    "pairStatistics": true,
    "completionReason": "COMPLETE",
    "statisticsPartial": false,
    "universeSizeDecimal": "120",
    "exceedsInteroperableRange": false
  },
  "diagnostics": []
}
```

MPS puede conservar un archivo de cero bytes cuando TextGen falla en una raíz inválida; la build probada no actualizó necesariamente el mtime de esos archivos al repetir el MAKE fallido y aquí no se usó un mecanismo soportado para retirarlos. El recibo registra el instante del intento fallido confirmado por el operador y el estado/hash observable de cada output. Un archivo exitoso antiguo no vacío hace fallar el registro y la validación; un archivo vacío nunca se interpreta como informe JSON.
