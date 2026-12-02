# Portabilidad y clonación limpia

## Resultado resumido

Se creó una clonación independiente y limpia en el mismo computador desde `main` en el commit probado `3ba31c2a3c3fd9407fa277b4dc7b4f702fdb1068`. El clon temporal está en:

```text
/tmp/sortingdsl-6.2-portability-3ba31c2
```

Está separado del repositorio original y permanece en estado detached, sin archivos generados ni cambios. Esto comprueba reproducibilidad de checkout en el mismo entorno; **no es una prueba en un segundo computador**.

La prueba MPS del clon no se completó. El servidor MPS conectado puede inspeccionar y validar el proyecto original, pero no ofrece una operación de apertura de proyecto; la shell disponible no puede controlar la instancia MPS conectada. No se cerró el original para evitar dejar al usuario en la pantalla Welcome sin poder reabrirlo desde esta sesión. El usuario decidió no continuar con la verificación de portabilidad; el clon permanece cerrado y conservado. Esta documentación registra el alcance realizado y no deja una acción de portabilidad abierta para la entrega.

## Commit y entorno

- Rama original: `main`.
- Commit aprobado de base de 6.1 según el historial: `a3048bf159b2ae8848c0501c73481979ad73c8fa` (`sprint-5`).
- Commit evaluado para 6.2 y copiado: `3ba31c2a3c3fd9407fa277b4dc7b4f702fdb1068`, commit posterior de pruebas nativas de 6.1.
- MPS del entorno original: JetBrains MPS 2026.2, build `262.11879.701`.
- Requisito declarado por el proyecto: JetBrains MPS 2026.2 y el conjunto versionado Cell Layout / MPS Hacks `2026.1.27018.609296e`; la compatibilidad está documentada como experimental.
- Java del equipo: runtime OpenJDK 21.0.13.1; `javac` 24.0.1 con opción `--release 21`.
- Sistema: Ubuntu 24.04 LTS x86_64.

## Procedimiento desde cero

1. Clonar el repositorio a una carpeta independiente y hacer checkout del commit de base fijado. En esta evaluación se usó `git clone --no-local` a la ruta temporal indicada; no se copió nada del checkout original.
2. Confirmar que el clone está limpio. La revisión encontró 18 JAR versionados de MPS Extensions, tres modelos `sortingdsl.tests.*@tests` y cero artefactos ignorados/generados en el nuevo directorio.
3. Abrir `SortingDSL/` del clon en MPS 2026.2. No abrir a la vez original y clon: ambos contienen los mismos IDs de módulos MPS.
4. Seguir el bootstrap de [README.md](../../README.md#clonar-abrir-y-compilar): desactivar temporalmente `Check models for errors before generation`, hacer **Rebuild Language** de `sortingdsl`, y reactivar esa opción después.
5. Hacer Make/Rebuild en orden de dependencias: `sortingdsl.reasoner` → `sortingdsl.reasoner.adapter` → `sortingdsl` → `sortingdsl.reasoner.ui` y plugin → Sandbox → `sortingdsl.tests`. Si la primera carga no ofrece los módulos hasta generar el lenguaje, completar primero el paso 4.
6. Revisar los checkers y Make/Rebuild. Los diagnósticos en `sortingdsl.sandbox.invalid` son intencionales. Las configuraciones de ejecución de MPS son personales; las pruebas deben seleccionarse por raíz/modelo desde el runner y no dependen de run configurations versionadas.
7. Para los seis informes: desde MPS Console ejecutar `#removeGenSources(<project>)`; capturar el instante UTC; Make de `sortingdsl.sandbox.demo` y `sortingdsl.sandbox.fixtures`; registrar y validar el recibo con los comandos del README.
8. Ejecutar `bash tests/reasoner/run.sh` y `bash tests/generator/run.sh` después del Make. El primero necesita `classes_gen` del núcleo; el segundo valida los seis informes y su recibo.

## Hallazgos del clon cerrado

| Comprobación | Evidencia / resultado |
|---|---|
| Identificador de base | `git rev-parse HEAD` devuelve `3ba31c2a3c3fd9407fa277b4dc7b4f702fdb1068`; checkout detached |
| Estado de Git | Limpio (`## HEAD (no branch)`), sin cambios locales del incremento 6.2 |
| Archivos generados/copias personales | No se copiaron; `git clean -ndx` en el clon no encontró artefactos ignorados. No hay `source_gen`, `classes_gen` ni `test_gen` en el clone recién creado |
| Lenguaje y soluciones | El checkout contiene las carpetas versionadas para `sortingdsl`, `sortingdsl.reasoner`, `sortingdsl.reasoner.adapter`, `sortingdsl.reasoner.ui`, `sortingdsl.sandbox` y `sortingdsl.tests` |
| Modelos de prueba | `sortingdsl.tests.integration@tests`, `sortingdsl.tests.nodes@tests` y `sortingdsl.tests.scopes@tests` están versionados |
| Extensiones MPS | 18 JAR versionados bajo `SortingDSL/lib/mps-extensions`; `SortingDSL/lib/mps-extensions/README.md` registra versión, licencia, origen y checksum del ZIP |
| Rutas de bibliotecas | `README.md` documenta `$PROJECT_DIR$/lib/mps-extensions`; el módulo depende de módulos MPS/JDK. La estructura MCP del original no reportó rutas absolutas al checkout original ni al worktree de auditoría |
| Revisión de archivos legibles | El escaneo de documentación y scripts versionados no encontró rutas absolutas `/home/...` que deban existir para construir. Los descriptores `.mps`/`.msd` no se abrieron como texto, conforme a las reglas del proyecto |
| Runner Java limpio | Se ejecutó contra el clon y terminó con código 2: falta `SortingDSL/solutions/sortingdsl.reasoner/classes_gen`. Es el pre-requisito esperado antes de abrir MPS y hacer Make, no un fallo de compilación observado |
| Make, checker, informes y tests MPS dentro del clon | Pendientes de la apertura manual del clon; no se declaran aprobados |

## Estado del proyecto original observado por MCP

MPS reportó un único proyecto abierto con base `<repo>/SortingDSL`, versión/build requeridas. `mps_mcp_get_project_structure` enumeró seis módulos: `sortingdsl`, `sortingdsl.reasoner`, `sortingdsl.reasoner.adapter`, `sortingdsl.reasoner.ui`, `sortingdsl.sandbox` y `sortingdsl.tests`. El lenguaje contiene seis modelos de aspectos con 53 raíces en total; Sandbox tiene 4 + 2 + 3 raíces y la solución de pruebas mantiene los tres modelos `@tests`.

Los directorios `source_gen` y `classes_gen` existen solo en el original y están cubiertos por `.gitignore`. `SortingReasoner.java` generado y `SortingReasoner.class` tenían timestamps coincidentes de generación del 1 de diciembre de 2026. La producción del commit evaluado no difiere de `sprint-5`; el commit posterior solo incorpora infraestructura de pruebas nativas. En la sesión de 6.2 no se reconstruyó el módulo porque no se editaron modelos ni código de producción.

Un helper `get_project_modules` de MCP devolvió una lista vacía, mientras `mps_mcp_get_project_structure(includeModels=true)` y las consultas de conceptos enumeraron los módulos y modelos efectivos. Se usó la estructura detallada y el checker, que sí resolvieron el proyecto correctamente; se conserva esta diferencia como incidencia del helper, no como evidencia de que falten módulos.

Checkers ejecutados en el proyecto original: lenguaje 6 modelos/53 raíces, núcleo 1/20, adaptador 1/4 y UI/plugin 2/4. Todos devolvieron “no problems found”; la información del checker sobre strings/tipos técnicos no se cuenta como advertencias.

## Transición manual que no se realizó

Los pasos siguientes describen el procedimiento que habría sido necesario para completar C.3 y C.4; **no son tareas pendientes de este incremento**, porque se decidió no continuar la comprobación:

1. En el original, guardar todos los modelos y anotar `git status --short` antes de cerrar. Conservar toda diferencia previa del Sandbox; no editar los modelos originales durante esta revisión.
2. Cerrar el proyecto original en MPS.
3. Abrir `/tmp/sortingdsl-6.2-portability-3ba31c2/SortingDSL/` en MPS 2026.2 y confirmar mediante MCP que `mpsProjectBaseDirectory` apunta al clon y que sus seis módulos/modelos son los esperados.
4. Aplicar el bootstrap y ejecutar los checkers, Make/Rebuild, 81 pruebas nativas, 156 pruebas Java, 9 pruebas negativas Python y los seis informes generados con recibos actuales.
5. Completar la lista de aceptación visual de la sección siguiente y registrar resultados.
6. Cerrar el clon, reabrir el proyecto original, comprobar la ruta MCP y confirmar que el estado de Git previo se conservó.

### Lista de aceptación visual preparada, no ejecutada

- [ ] Abrir `DistributionCenter` y confirmar que el editor tabular funciona.
- [ ] Modificar y restaurar una regla en un fixture aislado.
- [ ] Abrir **Analizar sistema de clasificación**.
- [ ] Confirmar 120 asignaciones únicas.
- [ ] Verificar la pestaña Zonas y legibilidad de etiquetas.
- [ ] Ejecutar `TestSystem` y comprobar su conflicto.
- [ ] Ejecutar una simulación individual.
- [ ] Generar un informe mediante TextGen.
- [ ] Ejecutar al menos una raíz nativa de pruebas desde el IDE.

No se afirma haber realizado interacciones visuales del clon. No se abrió, ejecutó ni eliminó el clon temporal. La clonación limpia en el mismo computador es la única evidencia de portabilidad; la apertura/build MPS y la prueba en otro equipo no se realizaron.
