# SortingDSL

Proyecto académico para construir en JetBrains MPS un lenguaje de clasificación logística y un razonador sobre reglas. La especificación funcional, formal y técnica está en [SortingDSL.md](SortingDSL.md).

## Estado

Los sprints 0 y 1 están completados. El Sprint 2 implementa Structure y Editor y cuenta con cuatro ejemplos de Sandbox; su cierre académico está pendiente de verificar la proyección tabular obligatoria y las pruebas interactivas. El siguiente sprint previsto es Constraints y Typesystem; no ha comenzado.

El lenguaje permite definir atributos enteros con límites, booleanos y enumerados, zonas, reglas y expresiones recursivas con comparaciones, operadores lógicos y literales. Las referencias a valores enumerados se presentan cualificadas, por ejemplo `destination.LOCAL`.

El editor muestra las reglas en filas estructuradas con encabezados, condiciones y zonas. La alineación dinámica de columnas se investigó sin conseguirse y `LiteralKind` se modifica mediante el Inspector. Esta presentación aún no demuestra el cumplimiento de la tabla editable exigida en la especificación. El autocompletado y las restricciones semánticas todavía no tienen el scoping definitivo del Sprint 3.

Constraints, Typesystem, razonador, generación de resultados y pruebas automatizadas del DSL están pendientes. Los aspectos vacíos existentes no constituyen una implementación de esas funciones.

## Entorno y apertura

- JetBrains MPS 2026.2, build `262.11879.701`, y Git.
- Para operaciones estructurales asistidas: servidor MPS MCP y Projectional Agent Toolkit habilitados.

Abre en MPS la carpeta `SortingDSL/` como proyecto. En la vista de proyecto, compila el módulo de lenguaje `sortingdsl` mediante **Make**; después abre las raíces de `sortingdsl.sandbox.demo` en la solución `sortingdsl.sandbox`. El lenguaje depende de `jetbrains.mps.lang.core` y Sandbox depende de `sortingdsl`. En el entorno verificado, el MAKE del lenguaje finalizó correctamente y cargó su runtime. No se ha verificado una clonación limpia ni una reapertura completa.

## Organización y ejemplos

- `SortingDSL/languages/sortingdsl/`: lenguaje, con metamodelo en Structure y proyecciones en Editor.
- `SortingDSL/solutions/sortingdsl.sandbox/`: modelo `sortingdsl.sandbox.demo`, con cuatro raíces independientes.
- `SortingDSL.md`: especificación principal; `docs/hito1/`: propuesta académica.
- `.agents/skills/`, `.claude/skills/` y `AGENTS.md`: herramientas e instrucciones para el trabajo asistido.

| Raíz | Atributos | Zonas | Reglas | Propósito |
|---|---:|---:|---:|---|
| `TestSystem` | 1 | 2 | 2 | Ejemplo booleano básico. |
| `AttributeDemo` | 4 | 4 | 0 | Ejemplos de atributos y zonas. |
| `ExpressionDemo` | 4 | 4 | 4 | Comparaciones, operadores lógicos y valores enumerados. |
| `DistributionCenter` | 3 | 4 | 4 | Caso de referencia de la especificación. |

Para `DistributionCenter`, el universo matemático de referencia tiene 120 combinaciones: 10 para Standard, 20 para Heavy, 30 para Express y 60 para Special, con cobertura completa y sin conflictos. Estos valores no son resultados de un razonador ejecutado.

Los modelos fuente y descriptores se mantienen en Git; `.gitignore` excluye los directorios generados y el estado personal del IDE. Lee `AGENTS.md` y `.agents/skills/mps-mcp-workflow/SKILL.md` antes de modificar artefactos MPS. El trabajo avanza por sprints y requiere autorización para iniciar el siguiente.
