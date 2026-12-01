# Generación de informes JSON (`TextGen` y `ReportSerializer`)

## 1. Arquitectura de generación

La generación de informes formales de `SortingDSL` aprovecha el núcleo del razonador existente sin crear un segundo motor matemático ni acoplar el núcleo a APIs de MPS o Swing:

SortingSystem (AST en MPS)
  └─> TextGen (concept SortingSystem -> <Node.name>.analysis.json)
        └─> AnalysisReportGenerator.generateForSystem(SNode)
              ├─> runReadAction: SortingSystemMpsAdapter.adapt(node) -> SortingSystemSnapshot
              ├─> SortingReasoner.analyze(snapshot, options) -> SortingReasoner.Result (1 ejecución)
              └─> ReportSerializer.serialize(snapshot, options, result) -> JSON UTF-8
[cite: 1, 2, 3, 4]

### Principios de diseño

* **Aislamiento de capas:** `ReportSerializer` opera sobre el snapshot, las opciones y el resultado del razonador sin introducir dependencias de MPS ni de Swing en el núcleo[cite: 1, 3].
* **Ejecución única y acotada:** `AnalysisReportGenerator` obtiene el snapshot dentro de una acción de lectura del repositorio, rechaza modelos estáticamente inválidos antes de analizar, ejecuta `SortingReasoner.analyze` una sola vez con presupuesto y plazo explícitos (`DEFAULT_MAX_ASSIGNMENTS = 100000`, `DEFAULT_MAX_WITNESSES = 20`, `DEFAULT_TIMEOUT_MS = 10000L`) y serializa el resultado[cite: 1, 2].
* **Rechazo de modelos inválidos:** Si la adaptación del AST falla por invalidez estática o error al construir el snapshot, `AnalysisReportGenerator` lanza una excepción (`STATIC_INVALID` / error de construcción) antes de invocar el razonador y `TextGen` emite error en lugar de generar un reporte exitoso[cite: 1, 2, 4].

---

## 2. Contrato JSON v1 y decisiones de diseño

Cada archivo `<Node.name>.analysis.json` se genera en UTF-8 con `schemaVersion: 1` e incluye los campos base del contrato, las estadísticas calculadas por el razonador, los testigos y los diagnósticos[cite: 1, 3, 4]:

| Campo / Bloque | Tipo | Contenido y comportamiento |
|---|---|---|
| `schemaVersion` | `int` | Versión del contrato (`1`)[cite: 1, 3]. |
| `system` | `string` | Nombre del sistema de clasificación analizado[cite: 1, 3]. |
| `status` | `string` | Estado de terminación mapeado (`COMPLETE`, `LIMIT_EXCEEDED`, `CANCELLED` o `TIME_LIMIT`)[cite: 1, 3]. |
| `universeSize` | `int` / entero exacto | Tamaño total del universo de asignaciones[cite: 1, 3]. |
| `evaluatedAssignments` | `int` / entero exacto | Cantidad de asignaciones exploradas[cite: 1, 3]. |
| `properties` | `object` | `completeCoverage`, `conflictFree` y `deterministicTotal` como booleanos cuando `status` es `"COMPLETE"`, o `null` en caso contrario[cite: 1, 3]. |
| `propertyStates` | `object` | Estados del núcleo (`PROVEN`, `REFUTED`, `UNKNOWN`) para `completeCoverage`, `conflictFree` y `deterministicTotal`[cite: 1, 3]. |
| `metrics` | `object` | `uncoveredCount`, `uniqueCount`, `conflictCount`, `coverageDenominator`, `uniqueDenominator`, `coveragePercent`, `uniquePercent`, `coveragePercentOfExplored` y `uniquePercentOfExplored`[cite: 1, 3]. |
| `conflictWitnesses` | `array` | Testigos de asignaciones conflictivas (`assignment`, `matchedRules`, `destinations`)[cite: 1, 3]. |
| `uncoveredWitnesses` | `array` | Testigos de asignaciones sin cobertura (`assignment`, `matchedRules`, `destinations`)[cite: 1, 3]. |
| `ruleStats` | `array` | Estadísticas por regla (`rule`, `index`, `matchCount`, `satisfiability`, `redundancy`)[cite: 1, 3]. |
| `zoneStats` | `array` | Estadísticas por zona (`zone`, `matchCount`, `exclusiveCount`)[cite: 1, 3]. |
| `unsatisfiableRules` | `array<string>` | Reglas con satisfacibilidad `REFUTED`[cite: 1, 3]. |
| `redundantRules` | `array<string>` | Reglas con redundancia `PROVEN`[cite: 1, 3]. |
| `conflictPairs` / `overlapPairs` | `array` | Pares ordenados de reglas con conteos y testigo de conflicto (cuando `pairStatistics` está activo)[cite: 1, 3]. |
| `analysis` | `object` | `maxAssignments`, `maxWitnessesPerKind`, `pairStatistics`, `completionReason`, `statisticsPartial`, `universeSizeDecimal` y `exceedsInteroperableRange`[cite: 1, 3]. |
| `diagnostics` | `array` | Lista de diagnósticos con `code`, `severity` y `message`[cite: 1, 3]. |

### Decisiones clave del serializador

* **Propiedades booleanas vs. evidencia del núcleo:** `COMPLETE` indica que la exploración terminó, no que el modelo sea determinista[cite: 1]. Cuando el análisis no es `COMPLETE`, las propiedades booleanas se serializan como `null`, mientras `propertyStates` conserva la evidencia del razonador (`PROVEN`, `REFUTED`, `UNKNOWN`)[cite: 1, 3].
* **Mapeo de `ASSIGNMENT_BUDGET`:** La terminación por presupuesto de asignaciones (`CompletionReason.ASSIGNMENT_BUDGET`) se mapea a `"LIMIT_EXCEEDED"`, junto con `"COMPLETE"`, `"CANCELLED"` y `"TIME_LIMIT"`[cite: 1, 3].
* **Precisión numérica y UTF-8:** Los valores `BigInteger` se serializan como dígitos decimales exactos sin convertir contadores a `int`, `long` o `double`; además se incluyen `universeSizeDecimal`, `exceedsInteroperableRange` y el diagnóstico `NUMBER_EXCEEDS_INTEROPERABLE_RANGE` cuando superan el rango entero interoperable ($2^{53} - 1$)[cite: 1, 3]. Las cadenas escapan caracteres de control, comillas, barras, `U+2028`/`U+2029` y pares surrogates UTF-16[cite: 3].
* **Parcialidad y truncamiento:** Cuando el análisis o las estadísticas son parciales, se emiten `PARTIAL_ANALYSIS` y/o `PARTIAL_STATISTICS`, se marcan `statisticsPartial` y los porcentajes parciales se distinguen con sus denominadores correspondientes[cite: 1, 3]. Si hay más testigos que los devueltos (incluso con límite `0`), se conservan los conteos totales y se emiten `CONFLICT_WITNESSES_TRUNCATED` y/o `UNCOVERED_WITNESSES_TRUNCATED`[cite: 1, 3].

---

## 3. Uso y verificación

1. Abre el proyecto interno `SortingDSL/` en **JetBrains MPS 2026.2** y ejecuta **Make** sobre el lenguaje `sortingdsl`[cite: 1].
2. Ejecuta **Generate Model** sobre el modelo sandbox deseado (por ejemplo, `sortingdsl.sandbox.demo` o `sortingdsl.sandbox.fixtures`)[cite: 1, 4].
3. Los archivos `<Node.name>.analysis.json` se escriben bajo:
   ```text
   SortingDSL/solutions/sortingdsl.sandbox/source_gen/sortingdsl/sandbox/<modelo>/<Node.name>.analysis.json
   ```[cite: 4]
4. Valida los reportes JSON y las regresiones desde la raíz del repositorio:
   ```bash
   bash ./tests/reasoner/run.sh
   python ./tests/generator/verify_json_reports.py
   ```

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
    "pairStatistics": true,
    "completionReason": "COMPLETE",
    "statisticsPartial": false,
    "universeSizeDecimal": "120",
    "exceedsInteroperableRange": false
  },
  "diagnostics": []
}
```