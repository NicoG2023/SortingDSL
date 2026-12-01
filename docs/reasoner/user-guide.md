# Guía de usuario del razonador

## Abrir la interfaz

Con el proyecto `SortingDSL/` abierto en MPS, selecciona una raíz como `DistributionCenter`, `TestSystem`, `AttributeDemo` o `ExpressionDemo` en el editor o en el árbol del proyecto. Haz clic derecho y elige **Analizar sistema de clasificación**. También puedes seleccionar un nodo descendiente: la acción localiza su `SortingSystem` contenedor. Fuera de un sistema de clasificación, la acción no está disponible.

La ventana no es modal y puede maximizarse y restaurarse con los controles nativos del sistema operativo. Su tamaño inicial se adapta al área útil de la pantalla. Las pestañas con tablas grandes ofrecen desplazamiento horizontal y vertical.

## Configurar y ejecutar

La cabecera muestra el sistema seleccionado y la cardinalidad del universo cuando ya se capturó una instantánea válida. Los presupuestos iniciales son:

| Campo | Valor inicial | Validación |
|---|---:|---|
| Máximo de asignaciones | `100000` | Entero no negativo. Limita cuántas asignaciones visita el razonador. |
| Máximo de contraejemplos | `20` | Entero no negativo. Limita los testigos guardados de cada tipo; cero conserva los contadores y no almacena testigos. |

Pulsa **Analizar** para capturar el sistema y ejecutar el razonador. Un presupuesto menor que el universo produce un análisis parcial si se alcanza primero. Un presupuesto igual o superior permite completar el recorrido, aunque una cancelación o el límite temporal también pueden terminarlo antes. Los valores no válidos se explican antes de iniciar.

El adaptador toma una instantánea inmutable bajo acceso de lectura al repositorio. El razonador trabaja en segundo plano sin retener ese acceso ni bloquear el hilo gráfico. Los resultados describen la instantánea capturada al iniciar; si el AST cambia después, inicia otro análisis. **Cancelar** solicita cancelación cooperativa entre asignaciones. Cerrar la ventana solicita cancelación y descarta actualizaciones tardías. No se presenta un porcentaje de progreso ni resultados parciales como si fueran definitivos.

## Resumen

La pestaña **Resumen** presenta el universo, asignaciones exploradas y cubiertas, clasificación única, casos sin clasificar, conflictos y porcentajes. El denominador aparece una sola vez: el universo cuando el análisis termina completo, o las asignaciones exploradas cuando las estadísticas son parciales. Las propiedades universales aparecen como filas de estado con texto y color:

- `PROVEN`: **Demostrada**.
- `REFUTED`: **Refutada**.
- `UNKNOWN`: **Indeterminada**.

El estado de ejecución diferencia análisis completo y parcial, cancelación y límites de asignaciones o tiempo. Una propiedad universal solo se marca Demostrada tras completar el universo sin contraejemplos. La ausencia de testigos durante una exploración parcial deja la propiedad Indeterminada.

## Contraejemplos

La pestaña **Contraejemplos** separa los casos sin cobertura de los casos inconsistentes y muestra para cada tipo cuántos se detectaron y cuántos testigos se guardaron. La tabla seleccionable presenta tipo, valores de todos los atributos, reglas satisfechas y destinos distintos alcanzados. Los nombres definidos por el usuario permanecen intactos; las identidades persistentes se muestran como detalle secundario.

Si no hay casos detectados, la interfaz distingue entre un análisis completo sin contraejemplos y un análisis parcial sin contraejemplos encontrados. Si el total de casos detectados excede los testigos guardados, se indica que el límite configurado restringió la lista.

## Reglas

La tabla **Reglas** muestra nombre, destino, activaciones, satisfacibilidad y redundancia individual. Los nombres son el texto principal; los IDs persistentes quedan disponibles en los tooltips. Los encabezados permanecen visibles al desplazar la tabla. La satisfacibilidad y la redundancia muestran **Sí**, **No** o **Indeterminada**. En análisis parciales, los estados no decididos permanecen Indeterminada. Una regla redundante individualmente no implica que todas las reglas con esa propiedad puedan eliminarse al mismo tiempo.

## Zonas

La tabla **Zonas** muestra nombre, asignaciones que alcanzan la zona, porcentaje de alcance, asignaciones clasificadas exclusivamente en ella y porcentaje exclusivo. Los IDs persistentes se consultan en el tooltip. Una asignación conflictiva puede contribuir al alcance de varias zonas, pero no a la clasificación exclusiva. La sección incluye barras horizontales para la distribución exclusiva por zona. El denominador y el carácter parcial o completo se explican una vez por sección.

## Solapamientos

La pestaña **Solapamientos** presenta una matriz con reglas en filas y columnas. La diagonal usa un guion; las demás celdas muestran los conteos simétricos de los resultados del razonador. El selector alterna entre solapamientos de condiciones y conflictos entre destinos distintos. Los nombres son la etiqueta principal y los IDs persistentes aparecen en los tooltips. Las celdas distinguen conteos positivos de cero, y ambas direcciones del par muestran el mismo valor. Si el sistema no tiene reglas o la matriz fue desactivada para ese análisis, la pestaña explica el estado.

## Simulación

Después de capturar una instantánea, **Simulación** permite clasificar una asignación individual sin recorrer el universo completo. Los controles se crean a partir de los atributos de esa instantánea:

- Enteros: campo numérico e intervalo válido visible.
- Booleanos: selector **Falso / Verdadero**.
- Enumeraciones: selector con los valores reales declarados.

Pulsa **Clasificar asignación**. El resultado distingue **Sin cobertura**, **Clasificación única** y **Conflicto entre destinos**, y enumera las reglas satisfechas y los destinos distintos. Los errores de entrada se muestran en español. Editar o pegar un valor invalida el resultado anterior; clasifica de nuevo para obtener uno vigente. La simulación conserva la semántica del snapshot y no usa reglas específicas de `DistributionCenter`.

## Generar un informe JSON desde MPS

La acción de la ventana del razonador muestra resultados interactivos; no exporta archivos JSON. Para generar un informe persistente, abre MPS Console y ejecuta `#removeGenSources(<project>)` para limpiar outputs previos mediante MPS. Captura entonces la hora UTC y ejecuta **Make** sobre `sortingdsl.sandbox.demo` y `sortingdsl.sandbox.fixtures` (o **Make whole project**). TextGen produce `<SystemName>.analysis.json` bajo `SortingDSL/solutions/sortingdsl.sandbox/source_gen/sortingdsl/sandbox/<modelo>/` desde el AST de cada `SortingSystem`. La limpieza es necesaria porque MPS puede no actualizar el `mtime` de un output cuyo contenido no cambió.

El JSON v1 incluye `analysis.timeout: { "value": 10000, "unit": "MILLISECONDS" }`, que es el plazo usado por el razonador al generar el informe. Un valor de timeout `0` desactiva el límite temporal. `completionReason` identifica `TIME_LIMIT` si vence el plazo; `statisticsPartial` conserva la parcialidad, y los estados formales y contadores mantienen la semántica del razonador. Consulta [el contrato JSON y la verificación](../generator/README.md).

Para evitar aceptar archivos viejos, después de la limpieza captura la hora UTC justo antes de generar ambos modelos y después registra sus outputs:

```bash
python3 ./tests/generator/verify_json_reports.py --record-generation --started-at '2026-12-01T21:52:51Z'
python3 ./tests/generator/verify_json_reports.py
```

Reemplaza la hora de ejemplo con el instante real. El recibo fija `mtime` y SHA-256 para los seis informes; la validación falla si un informe falta, cambió o no cumple los oráculos. La generación requiere MPS abierto; no hay runner headless. Para los modelos inválidos, registra el intento solo después de comprobar `STATIC_INVALID` en MPS; MPS puede conservar archivos vacíos tras el fallo y el validador los identifica por un recibo del intento actual.

## Comprobación y límites

El checker de MPS y MAKE validan el modelo y la compilación de la interfaz; no verifican maximización, disposición, tema o accesibilidad mediante interacción visual. Queda pendiente comprobar manualmente ambos menús contextuales, maximizar/restaurar, pantallas pequeñas, temas claro/oscuro y cierre durante un análisis en la instancia gráfica.

La cancelación y el plazo se revisan entre asignaciones. Una única evaluación de una expresión excepcionalmente grande no se interrumpe a mitad del árbol. La interfaz no exporta JSON; los informes JSON se generan desde MPS mediante TextGen. No se incluyen generación de código ni funcionalidades P2.
