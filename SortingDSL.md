# SortingDSL — Especificación integral y plan de implementación

**Versión del documento:** 1.1 · 28 de noviembre de 2026\
**Estado:** Sprint 0 completado; Sprint 1 en cierre documental; no existe todavía una implementación del lenguaje.\
**Propósito:** fuente de verdad del proyecto académico y contexto de trabajo para el agente Codex conectado a JetBrains MPS por MCP.\
**Repositorio propuesto:** `sorting-dsl` · **Proyecto MPS:** `SortingDSL` · **Lenguaje:** `sortingdsl`.

> Este documento reúne los requisitos del enunciado, las decisiones de diseño aprobadas y la evidencia técnica disponible para guiar el desarrollo. Las decisiones de implementación siguen sujetas a prototipo cuando así se indica; no deben presentarse como funcionalidades implementadas. No hay que construir todo en una sola sesión.

## 0. Estado actual y guía de lectura

- [x] Selección del dominio: clasificación logística (SortingDSL).
- [x] Definición del alcance, sintaxis y razonador.
- [x] Consolidación de la especificación y plan de trabajo en este documento.
- [x] Instalar/configurar JetBrains MPS, proyecto, repositorio, Codex, MCP y Projectional Agent Toolkit (Sprint 0).
- [x] Revisar viabilidad técnica, decisiones de diseño y propuesta del Hito 1 (Sprint 1).
- [ ] Implementar y validar Structure, Editor, Constraints y Typesystem.
- [ ] Completar casos de Sandbox y Hito 2.
- [ ] Implementar razonador, generación, pruebas automatizadas y Hito 3.

**Entorno verificado por MCP el 28 de noviembre de 2026:** MPS 2026.2, build 262.11879.701; el proyecto `SortingDSL` está abierto, sin módulos ni dependencias de proyecto. Los sellos de skills coinciden con la build. `jetbrains.mps.lang.editor.table` (incluidos `CellModel_Table` y `QueryFunction_TableModel`) y `jetbrains.mps.lang.test` están disponibles en la distribución, pero aún no se han probado en un módulo SortingDSL. No se han creado módulos ni ejecutado builds o tests del proyecto. Los ejemplos DSL, JSON y pseudocódigo siguen siendo especificaciones, no resultados de ejecución.

**Estado de evidencia:** “Confirmado por MCP” identifica presencia/forma de mecanismos observados en el IDE; “documentado por skill” identifica una capacidad respaldada por la guía instalada; “pendiente de prototipo” identifica comportamiento que aún no se ha comprobado en SortingDSL. La disponibilidad de un mecanismo no implica que el proyecto ya lo implemente.

**Orden recomendado:** secciones 1–3 (requisitos y alcance), 4–9 (diseño), 10–12 (verificación y entregables), 13–17 (ejecución con Codex, riesgos y referencias). La sección 14 contiene instrucciones y un prompt inicial listo para el agente.

## 1. Enunciado académico y condiciones de evaluación

El proyecto corresponde al diseño e implementación de un lenguaje de dominio específico con razonador en JetBrains MPS, con enfoque de investigación aplicada dentro de Teoría de la Computación. Se debe demostrar cómo las gramáticas, AST, sistemas de tipos, autómatas, lógica y decidibilidad se materializan en herramientas de software. No basta con diseñar una sintaxis agradable: el lenguaje debe verificar propiedades formales, detectar inconsistencias o deducir información.

### 1.1. Cuatro pilares obligatorios

| Pilar | Requisito del enunciado | Aplicación en SortingDSL |
|---|---|---|
| Structure + Editor | 10 a 15 conceptos propios del dominio, herencia, interfaces, composición y referencias; al menos una proyección no puramente textual | Metamodelo de atributos, zonas, reglas y expresiones; tabla editable de reglas |
| Constraints + Typesystem | Scoping y reglas de inferencia o comprobación semántica y de tipos | Referencias locales, compatibilidad de operandos y condiciones booleanas |
| Razonador | Al menos un enfoque: verificación de consistencia, inferencia o simulación operacional | Verificador de consistencia por enumeración de dominios finitos con contraejemplos |
| Generator / TextGen | Uso real desde Sandbox y producción de artefacto útil | Reporte JSON con resultados del análisis |

### 1.2. Hitos obligatorios

| Hito | Entregable | Contenido mínimo |
|---|---|---|
| 1. Propuesta y diseño formal | PDF técnico de máximo 4 páginas | Problema y justificación, pregunta de investigación, gramática abstracta, reglas matemáticas del razonador y reparto de roles |
| 2. Prototipo y semántica estática | Repositorio Git con proyecto funcional | Structure, Editor, Constraints y Typesystem; al menos 3 modelos válidos y 3 inválidos en Sandbox que demuestren errores de contexto y tipos |
| 3. Razonador, pruebas y video | Repositorio final y video técnico de 12–15 min | Razonador, generador, pruebas en `jetbrains.mps.lang.test` para errores e inferencias; demostración y análisis crítico |

El encabezado del enunciado dice grupos de 2 a 3 integrantes; las instrucciones de los hitos mencionan 3 a 4. Confirmar con el profesor; no asumir que la contradicción está resuelta. No se conocen los nombres de los integrantes ni las fechas de entrega.

### 1.3. Rúbrica

| Criterio | Peso | Evidencia planificada |
|---|---:|---|
| Fundamentación teórica | 25 % | AST, gramática de árboles, juicios de tipos, semántica, decidibilidad y corrección |
| Potencia del razonador | 30 % | Cobertura y determinismo comprobados en todo el dominio, testigos y detección de reglas problemáticas |
| Calidad técnica en MPS | 25 % | Metamodelo limpio, editor proyectivo, scoping, tipos, generación y tests |
| Video y sustentación | 20 % | Edición en vivo, diagnósticos, contraejemplos, salida JSON y limitaciones |

El 55 % corresponde a razonamiento y teoría. Priorizar profundidad sobre funcionalidades superficiales. El enunciado recomienda configurar `.gitignore` desde el principio.

## 2. Propuesta de investigación

### 2.1. Título

**Diseño e implementación de un lenguaje de dominio específico para la verificación formal de sistemas de clasificación logística mediante JetBrains MPS.**

### 2.2. Problema

Un centro de distribución puede utilizar condiciones sobre peso, destino, fragilidad u otras características discretas para dirigir paquetes a zonas de clasificación. Cuando las reglas se dispersan en condicionales de código o tablas de configuración, pueden existir combinaciones de atributos sin destino asignado, o combinaciones que activan reglas con destinos incompatibles. Probar manualmente algunas entradas no garantiza que todos los casos posibles hayan sido contemplados.

SortingDSL permitirá declarar el esquema de atributos de un paquete, las zonas y las reglas de clasificación, y analizar el conjunto completo de entradas dentro de un dominio finito. El sistema reportará propiedades y proporcionará paquetes testigo de los errores encontrados. La verificación tiene lugar sobre el modelo lógico, antes de una hipotética implementación física o despliegue.

### 2.3. Justificación del DSL

Un lenguaje de propósito general puede implementar el mismo algoritmo, pero no ofrece necesariamente una abstracción declarativa, referencias restringidas al dominio, tipos específicos, un editor orientado a reglas y verificación integrada. SortingDSL separa la política de clasificación de su implementación y permite expresar reglas sin programar el algoritmo de análisis. MPS permite manipular directamente el AST y proyectar sus nodos como texto y tablas.

### 2.4. Pregunta de investigación

¿Cómo puede un lenguaje de dominio específico, basado en lógica formal y dominios finitos, verificar automáticamente la cobertura, consistencia y determinismo de sistemas de clasificación logística, generando contraejemplos ante posibles inconsistencias?

### 2.5. Objetivo general

Diseñar e implementar un DSL en JetBrains MPS que permita modelar sistemas de clasificación logística y verificar automáticamente sus propiedades lógicas antes de su implementación en un entorno real.

### 2.6. Objetivos específicos

1. Definir un metamodelo y una gramática abstracta para atributos, zonas, reglas y expresiones.
2. Construir un editor proyectivo que incluya una proyección tabular editable.
3. Implementar restricciones de alcance, integridad y tipos que impidan interpretar modelos semánticamente inválidos.
4. Implementar un procedimiento de decisión sobre dominios finitos que compruebe cobertura, ausencia de conflictos y determinismo, con contraejemplos reproducibles.
5. Generar un reporte JSON y validar el lenguaje y razonador mediante casos de Sandbox y pruebas automatizadas en MPS.
6. Analizar corrección, terminación, complejidad, alcance y limitaciones.

### 2.7. Metodología y criterio de éxito

Diseño formal → implementación incremental → validación estática → implementación del algoritmo → pruebas con resultados conocidos → evaluación de escalabilidad → demostración. El éxito no consiste en afirmar que el software industrial es seguro: consiste en demostrar que para el universo finito declarado el algoritmo decide correctamente las propiedades definidas. Comparar contra ejemplos calculados manualmente y registrar resultados observados, no inventar benchmarks.

## 3. Alcance y prioridades

### P0 — Obligatorio

- Atributos enteros con límites inclusivos, booleanos y enumeraciones finitas.
- Zonas y reglas nombradas con condiciones booleanas; operadores `==`, `!=`, `<`, `<=`, `>`, `>=`, `AND`, `OR`, `NOT`.
- Referencias a atributos, valores enumerados y zonas dentro del contexto autorizado.
- Validación de estructura, nombres, rangos, referencias y tipos; condición de regla booleana.
- Editor proyectivo con tabla editable de reglas y edición de expresiones anidadas.
- Razonador propio, exhaustivo, sin IA, SAT ni servicios externos; cobertura, conflicto, determinismo, conteos y contraejemplos.
- Ejecución desde MPS sobre modelos de Sandbox; salida JSON generada a partir del modelo.
- Pruebas automatizadas en MPS y entregables exigidos.

### P1 — Complementario, objetivo recomendado si P0 está estable

- Reglas insatisfacibles (nunca aplican) y redundantes (eliminación individual sin cambiar el conjunto de destinos para ninguna entrada).
- Matriz de conflictos entre reglas con testigo por par y estadísticas por regla y zona.
- Clasificación de un paquete individual, mediante acción o diálogo de MPS, sin ampliar innecesariamente el AST.
- Mensajes y presentación de métricas mejorados.

### P2 — Opcional / trabajo futuro

- Equivalencia de dos clasificadores, optimización de reglas, razonamiento simbólico por intervalos/SAT/SMT y generación de código Java de clasificación.
- No iniciar P2 sin completar y validar P0; P1 tampoco debe bloquear la entrega obligatoria.

### Fuera de alcance

Control de PLC, cintas transportadoras, sensores, simulación física, capacidad de bodegas, horarios y rutas, optimización de costos, sistemas distribuidos, bases de datos, APIs web, frontend separado, contenedores, nube, ML y razonamiento probabilístico. No hay prioridades de reglas, estrategia first-match, regla por defecto implícita, efectos secundarios, aritmética, cadenas libres, números reales ni dominios infinitos en el MVP.

Decisiones de diseño: peso en enteros (por ejemplo kg), todos los atributos son obligatorios, cada paquete es una tupla completa, cada regla tiene una condición y exactamente una zona, las reglas no tienen orden semántico y todas las aplicables se evalúan. Los nombres técnicos y mensajes del DSL serán en inglés; documentación y sustentación en español.

## 4. Sintaxis concreta propuesta y caso de referencia

```text
sorting system DistributionCenter {
    attributes {
        weight: Integer [1..30]
        destination: Enum { LOCAL, INTERNATIONAL }
        fragile: Boolean
    }
    zones {
        Standard
        Heavy
        Express
        Special
    }
    rules {
        R1: when weight <= 10 AND destination == LOCAL AND NOT fragile
            send to Standard
        R2: when weight > 10 AND destination == LOCAL AND NOT fragile
            send to Heavy
        R3: when destination == INTERNATIONAL AND NOT fragile
            send to Express
        R4: when fragile
            send to Special
    }
}
```

Esta notación describe la proyección deseada. MPS edita nodos, no un archivo de texto que se analiza con un parser propio. No implementar lexer, parser ANTLR ni importador textual como requisito. Los ejemplos se deben recrear como nodos de Sandbox mediante herramientas de MPS.

Universo: `30 × 2 × 2 = 120` paquetes. R1 cubre 10, R2 cubre 20, R3 cubre 30 y R4 cubre 60. Todos tienen un destino único. Las reglas son independientes del orden de declaración.

### 4.1. Proyección no textual obligatoria

| Attribute | Type | Domain |
|---|---|---|
| weight | Integer | 1..30 |
| destination | Enum | LOCAL, INTERNATIONAL |
| fragile | Boolean | true, false |

| Rule | Condition (editable) | Zone (reference) |
|---|---|---|
| R1 | weight <= 10 AND destination == LOCAL AND NOT fragile | Standard |
| R2 | weight > 10 AND destination == LOCAL AND NOT fragile | Heavy |
| R3 | destination == INTERNATIONAL AND NOT fragile | Express |
| R4 | fragile | Special |

La segunda tabla es obligatoria en el MVP como proyección real del AST en MPS; la primera es deseable. La celda de condición conserva los subnodos editables y la celda de zona usa referencia. No sustituir el editor con Markdown estático, HTML externo ni una lista vertical de texto presentada como tabla. `jetbrains.mps.lang.editor.table` es el candidato preferente: MCP confirmó que están disponibles `CellModel_Table` y `QueryFunction_TableModel` en MPS 2026.2. Durante el spike inicial de Sprint 2 se debe verificar edición de condiciones y referencias, inserción/eliminación de filas y navegación/completion. Esta disponibilidad no confirma aún que el diseño concreto sea viable. Si falla, documentar el problema y proponer una proyección estructurada editable que satisfaga el requisito académico antes de sustituir el objetivo tabular.

### 4.2. Expresiones y precedencia

La sintaxis ilustrativa usa precedencia comparación > NOT > AND > OR, y asociación izquierda para AND y OR. NOT puede anidar NOT. No se permiten comparaciones encadenadas como `1 < weight < 10`; se escriben dos comparaciones unidas por AND. Durante la primera implementación, el editor usará paréntesis explícitos para representar inequívocamente el agrupamiento del AST. Ejemplo: `NOT (weight > 10 OR fragile)`. La presentación posterior de precedencia implícita requiere validación.

## 5. Structure — Metamodelo y gramática abstracta

### 5.1. Inventario de conceptos

Se mantienen 14 conceptos propios del dominio (12 concretos y 2 abstractos). Los conceptos nombrados implementarán la interfaz nativa `jetbrains.mps.lang.core.structure.INamedConcept`; no declararán una propiedad `name` duplicada ni se añadirá la interfaz propia `INamedElement`. Las enumeraciones son auxiliares estructurales, no conceptos de dominio. Se permiten conceptos técnicos auxiliares para tipos si el prototipo lo requiere; deben documentarse como infraestructura y no como ampliación funcional del dominio.

| Concepto | Naturaleza / herencia | Propiedades, hijos y referencias |
|---|---|---|
| `SortingSystem` | Concreto, rootable, implementa `INamedConcept` | nombre heredado; hijos `attributes: Attribute[1..*]`, `zones: SortingZone[1..*]`, `rules: ClassificationRule[0..*]` |
| `Attribute` | Abstracto, implementa `INamedConcept` | nombre heredado |
| `IntegerAttribute` | Extiende Attribute | `min: integer`, `max: integer` |
| `BooleanAttribute` | Extiende Attribute | Dominio fijo false/true |
| `EnumAttribute` | Extiende Attribute | hijos `values: EnumValue[1..*]` |
| `EnumValue` | Concreto, implementa `INamedConcept` | nombre heredado; pertenece a un EnumAttribute |
| `SortingZone` | Concreto, implementa `INamedConcept` | nombre heredado |
| `ClassificationRule` | Concreto, implementa `INamedConcept` | nombre heredado; hijo `condition: Expression[1]`; referencia `target: SortingZone[1]` |
| `Expression` | Abstracto | Base de todas las expresiones |
| `ComparisonExpression` | Extiende Expression | `operator: ComparisonOperator`; hijos `left`, `right: Expression[1]` |
| `LogicalExpression` | Extiende Expression | `operator: LogicalOperator`; hijos `left`, `right: Expression[1]` |
| `NotExpression` | Extiende Expression | hijo `operand: Expression[1]` |
| `AttributeReference` | Extiende Expression | referencia `attribute: Attribute[1]` |
| `Literal` | Extiende Expression | `kind: LiteralKind`; propiedades `integerValue`, `booleanValue`; referencia `enumValue: EnumValue[0..1]` según kind |

MPS puede requerir multiplicidad `0..n` en colecciones y checking rules adicionales para garantizar el mínimo de un elemento; el contrato semántico es el de la tabla. Permitir modelos temporalmente incompletos durante la edición; nunca analizarlos como válidos. Cero reglas es estáticamente válido y semánticamente incompleto: todos los paquetes quedan sin clasificación.

Enumeraciones propuestas:

- `ComparisonOperator`: EQ, NE, LT, LE, GT, GE.
- `LogicalOperator`: AND, OR.
- `LiteralKind`: INTEGER, BOOLEAN, ENUM.

En `Literal` solo el campo correspondiente a `kind` tiene significado; los campos inactivos se ignoran semánticamente y el editor muestra únicamente el campo activo. La referencia enum debe estar presente para `kind = ENUM`. Se limpiarán los campos inactivos al cambiar `kind` cuando resulte técnicamente viable. Debe verificarse si MPS permite distinguir una propiedad primitiva ausente de su valor predeterminado (por ejemplo cero o `false`); no se asumirá que esa distinción existe. Si no es posible, los valores predeterminados tendrán semántica válida para el discriminante activo, y la presencia se determinará por el discriminante, no por nulidad. No introducir nuevos subtipos de `Literal` sin autorización. Para enum, resolver por identidad del nodo propietario, no por comparación de etiquetas; si se necesita desambiguar visualmente, mostrar `destination.LOCAL`.

### 5.2. Gramática abstracta (notación de árboles)

```text
System      ::= SortingSystem(name, Attribute+, Zone+, Rule*)
Attribute   ::= IntegerAttribute(name, min, max)
              | BooleanAttribute(name)
              | EnumAttribute(name, EnumValue+)
EnumValue   ::= EnumValue(name)
Zone        ::= SortingZone(name)
Rule        ::= ClassificationRule(name, Expression, Ref<Zone>)
Expression  ::= ComparisonExpression(Cmp, Expression, Expression)
              | LogicalExpression(Logic, Expression, Expression)
              | NotExpression(Expression)
              | AttributeReference(Ref<Attribute>)
              | LiteralInt(integer)
              | LiteralBool(boolean)
              | LiteralEnum(Ref<EnumValue>)
Cmp         ::= EQ | NE | LT | LE | GT | GE
Logic       ::= AND | OR
```

`LiteralInt`, `LiteralBool` y `LiteralEnum` son formas abstractas del mismo concepto `Literal` con discriminador; no son tres conceptos adicionales. `Ref<T>` denota una referencia no contenida en el árbol, mientras que los hijos sí tienen un único padre. El AST de contención es un árbol; las referencias cruzadas añaden enlaces que no se recorren como hijos. Evitar confundir gramática abstracta con gramática de cadenas o afirmar que MPS utiliza un parser tradicional.

### 5.3. Diagrama conceptual

```mermaid
classDiagram
    class INamedConcept
    <<interface>> INamedConcept
    class Attribute
    <<abstract>> Attribute
    class Expression
    <<abstract>> Expression
    SortingSystem ..|> INamedConcept
    Attribute ..|> INamedConcept
    SortingZone ..|> INamedConcept
    ClassificationRule ..|> INamedConcept
    EnumValue ..|> INamedConcept
    SortingSystem "1" *-- "1..*" Attribute
    SortingSystem "1" *-- "1..*" SortingZone
    SortingSystem "1" *-- "0..*" ClassificationRule
    Attribute <|-- IntegerAttribute
    Attribute <|-- BooleanAttribute
    Attribute <|-- EnumAttribute
    EnumAttribute "1" *-- "1..*" EnumValue
    ClassificationRule "1" *-- "1" Expression : condition
    ClassificationRule --> SortingZone : target
    Expression <|-- ComparisonExpression
    Expression <|-- LogicalExpression
    Expression <|-- NotExpression
    Expression <|-- AttributeReference
    Expression <|-- Literal
    ComparisonExpression *-- Expression : left/right
    LogicalExpression *-- Expression : left/right
    NotExpression *-- Expression : operand
    AttributeReference --> Attribute
    Literal --> EnumValue : ENUM only
```

## 6. Constraints y Typesystem — semántica estática

### 6.1. Restricciones de contexto e integridad

| Código propuesto | Regla | Componente |
|---|---|---|
| S01 | El nombre de todo elemento nombrado es no vacío y cumple `[A-Za-z_][A-Za-z0-9_]*` | Checking / constraints |
| S02 | Nombres únicos por categoría y ámbito: atributos, zonas y reglas dentro de su `SortingSystem`; valores dentro de su `EnumAttribute` | Checking |
| S03 | `min <= max`, rangos enteros representables | Checking |
| S04 | Al menos un atributo y una zona por sistema; enum no vacío | Checking |
| S05 | Referencia de atributo apunta a un atributo del mismo SortingSystem | Scoping + comprobación defensiva |
| S06 | Destino de regla apunta a una zona del mismo SortingSystem | Scoping + comprobación defensiva |
| S07 | Literal enum referencia un valor de un atributo enumerado del mismo SortingSystem; compatibilidad nominal se verifica en Typesystem | Scoping + checking |
| S08 | Sin hijos obligatorios faltantes, referencias rotas ni literal activo incompleto | Modelo checker + validación previa |
| S09 | Operador y clase de nodo soportados | Structure / validación defensiva |

Las categorías tienen espacios de nombres separados; son sensibles a mayúsculas. El nombre de un sistema debe ser único dentro del modelo o se debe evitar colisión de nombres de artefacto en generación. Las referencias deben limitarse al `SortingSystem` correspondiente. El scoping debe ofrecer únicamente elementos locales en el completado; además, referencias inválidas preexistentes o introducidas por manipulación programática deben detectarse. No depender solo del menú de completado. Para enum, filtrar por enum esperado cuando se pueda determinar con fiabilidad; en todo caso, rechazar incompatibilidades nominales en Typesystem.

### 6.2. Sistema de tipos

Tipos semánticos: `Int`, `Bool`, `Enum(A)` (nominal: identidad del atributo enumerado A). El entorno Γ asigna a cada atributo su tipo. Los rangos de enteros limitan el universo, no constituyen tipos separados. No hay coerciones implícitas entre enteros, booleanos y enumeraciones. Un literal entero fuera del rango del atributo es legal, porque puede expresar una regla insatisfacible; se puede advertir, no rechazar por tipo. Los literales se limitan al rango del entero elegido por MPS.

Notación del juicio: `Γ ⊢ e : τ`.

- Referencia: si `a ∈ dom(Γ)`, entonces `Γ ⊢ ref(a) : Γ(a)`.
- Literal entero: `Γ ⊢ n : Int`; literal booleano: `Γ ⊢ b : Bool`.
- Literal enumerado `v` perteneciente a A: `Γ ⊢ v : Enum(A)`.
- Orden: si ambos operandos son Int, `Γ ⊢ e1 op e2 : Bool` para `<`, `<=`, `>`, `>=`.
- Igualdad: si ambos operandos tienen el mismo tipo τ, `Γ ⊢ e1 op e2 : Bool` para `==`, `!=`.
- Lógica: si `Γ ⊢ e1 : Bool` y `Γ ⊢ e2 : Bool`, `Γ ⊢ e1 AND e2 : Bool` y análogamente OR.
- Negación: si `Γ ⊢ e : Bool`, `Γ ⊢ NOT e : Bool`.
- Regla: si `Γ ⊢ condition : Bool` y el destino pertenece al sistema, la regla es tipada correctamente.

Implementar en el aspecto Typesystem de MPS mediante inference rules y/o checking rules reales. Se conservan los tipos formales `Int`, `Bool` y `Enum(A)`. La identidad nominal de `Enum(A)` depende de la identidad del atributo enumerado, no de su nombre ni de las etiquetas de los valores. La representación concreta de estos tipos debe verificarse experimentalmente en Sprint 3; pueden añadirse conceptos técnicos auxiliares si hacen falta, separados del conteo del dominio. No confiar solamente en comprobaciones Java al ejecutar el razonador. Si se usa BaseLanguage para los tipos primitivos, no permitir que sus conversiones implícitas alteren este contrato.

| Código | Ejemplo inválido | Motivo |
|---|---|---|
| T01 | `weight > INTERNATIONAL` | Orden entre entero y enum |
| T02 | `fragile >= 20` | Orden sobre booleano |
| T03 | `destination AND weight` | Operandos no booleanos |
| T04 | `weight` como condición completa | Condición de tipo Int |
| T05 | `destination == HIGH` cuando HIGH es de enum `priority` | Tipos nominales distintos |
| T06 | `NOT weight` | Negación de no booleano |

Los mensajes deben señalar el nodo correspondiente y explicar esperado/recibido. No confundir un error estático con un conflicto lógico: las reglas `weight <= 10` y `weight >= 10` son ambas bien tipadas, aunque juntas puedan clasificar incorrectamente el peso 10.

## 7. Semántica formal del razonador

### 7.1. Universo y evaluación

Sea un sistema S con atributos `a₁, …, aₖ`, cada uno con dominio finito no vacío `Dᵢ`, conjunto de zonas Z y reglas `R = (r₁, …, rᵣ)`.

- `D(IntegerAttribute(min,max)) = {min, min+1, …, max}`.
- `D(BooleanAttribute) = {false, true}`.
- `D(EnumAttribute) = {v₁, …, vₘ}` con valores nominales.
- Universo `U = D₁ × … × Dₖ`, cardinalidad `N = ∏ |Dᵢ|`.
- Cada `x ∈ U` asigna exactamente un valor a cada atributo.
- Cada regla `rᵢ = (φᵢ, zᵢ)` tiene una condición booleana y una zona `zᵢ ∈ Z`.

La semántica denotacional `⟦e⟧ₓ` se define por recursión estructural: los literales devuelven su valor, una referencia devuelve el componente correspondiente de x, la comparación devuelve la relación indicada entre valores compatibles, AND/OR/NOT siguen las tablas de verdad clásicas. Evaluación pura, total sobre expresiones bien tipadas, sin mutación. AND/OR pueden usar cortocircuito sin cambiar su significado.

Sea `M(x) = {i | ⟦φᵢ⟧ₓ = true}` el conjunto de reglas aplicables y `F(x) = {zᵢ | i ∈ M(x)}` el conjunto de destinos distintos. Las reglas no tienen prioridad. Aunque F devuelve conjuntos, su implementación puede conservar el orden de declaración para obtener resultados reproducibles.

### 7.2. Propiedades

| Propiedad | Definición matemática | Resultado ante incumplimiento |
|---|---|---|
| Cobertura / completitud | `∀x ∈ U: |F(x)| ≥ 1` | Paquete x tal que F(x) = ∅ |
| Ausencia de conflictos / consistencia | `∀x ∈ U: |F(x)| ≤ 1` | Paquete x con dos destinos distintos y reglas causantes |
| Determinismo total | `∀x ∈ U: |F(x)| = 1` | Contraejemplo de cobertura o consistencia |
| Satisfacibilidad de regla i (P1) | `∃x ∈ U: φᵢ(x)` | Regla que nunca coincide si no existe tal x |
| Redundancia individual (P1) | `∀x ∈ U: F_R(x) = F_(R\{rᵢ})(x)` | Identificar regla que puede retirarse individualmente |
| Conflicto entre i,j (P1) | `zᵢ ≠ zⱼ ∧ ∃x ∈ U: φᵢ(x) ∧ φⱼ(x)` | Par de reglas y paquete testigo |

La cobertura equivale a `∀x ∈ U: ⋁ᵢ φᵢ(x)`. La ausencia de conflictos equivale a `∀x ∈ U, ∀i ≠ j: (φᵢ(x) ∧ φⱼ(x)) ⇒ zᵢ = zⱼ`.

Dos reglas aplicables con el mismo destino **no** constituyen un conflicto. Pueden generar solapamiento y eventualmente redundancia. La redundancia se decide respecto al conjunto original, no autoriza eliminar todas las reglas redundantes simultáneamente. Dos reglas duplicadas pueden ser individualmente redundantes y ambas necesarias como conjunto alternativo. Las reglas insatisfacibles son redundantes por definición; reportarlas separadamente para explicar la causa. No llamar ambiguo a un paquete por número de reglas si sus destinos son iguales.

### 7.3. Métricas

Definir `U₀ = {x: |F(x)|=0}`, `U₁ = {x: |F(x)|=1}`, `U_c = {x: |F(x)|>1}`. Particionan U, por tanto `|U₀|+|U₁|+|U_c|=N`.

- Cobertura: `(N - |U₀|)/N × 100`.
- Clasificación única: `|U₁|/N × 100`.
- Conflictos: `|U_c|` (cuenta paquetes, no pares de reglas).
- Sin clasificación: `|U₀|`.
- Por regla: número de entradas que satisfacen su condición, puede solaparse con otras.
- Por zona: número de entradas que incluyen esa zona en F, puede haber doble conteo entre zonas; si se agrega conteo exclusivo, identificarlo aparte.
- P1: matriz simétrica de conflictos por pares de reglas, diagonal 0, con conteo y primer testigo; no confundir su suma con cantidad de paquetes conflictivos.

Cobertura 100 % no implica determinismo. No interpretar las proporciones como probabilidades de paquetes reales: son proporciones combinatorias sobre el universo declarado.

### 7.4. Corrección, terminación y complejidad

**Terminación:** k, N, r y cada AST son finitos. La enumeración visita N tuplas y la evaluación recursiva desciende por hijos de un árbol finito. No se siguen referencias como llamadas recursivas ni se permiten reglas recursivas. Por ello la versión ideal sin límites de ejecución termina para toda entrada estáticamente válida de este fragmento.

**Corrección:** por inducción estructural, la evaluación implementada coincide con la denotación de cada expresión si los casos base (literal/referencia) y los operadores se implementan correctamente. El producto cartesiano enumera cada asignación exactamente una vez. En cada entrada se construye el conjunto de todos los destinos aplicables. Si el algoritmo encuentra un conflicto o vacío, la asignación es un testigo válido (solidez). Si existe un conflicto o vacío, su asignación será visitada (completitud de la búsqueda). En ausencia de testigos tras terminar, la propiedad universal se cumple. La afirmación de decidibilidad se restringe a este lenguaje de dominio finito, no a programas arbitrarios ni a dominios infinitos.

**Complejidad:** si L es el total de nodos de condiciones, el coste de evaluación de todas las reglas para una tupla es O(L), suponiendo acceso O(1) a atributos y agregación esperada O(1) por hash. Con generación/lectura de tuplas y conteos, P0 tiene tiempo O(N(k+L+r)), simplificable a O(Nr) cuando k y tamaño por condición son acotados. Con r reglas, la matriz P1 puede costar O(Nr²) adicional en el peor caso. Para dominios de tamaño d, N puede crecer como d^k; respecto a límites numéricos codificados en binario, el tamaño del universo puede ser exponencial incluso con pocos atributos.

Espacio: con enumeración perezosa, O(k + L + r + z + B·(k+r)) para el modelo compilado, tupla, contadores, destinos, pila y B testigos acotados; matriz opcional O(r²) más almacenamiento de testigos de pares (hasta O(r²k)). No materializar todo U ni guardar todos los estados. Usar índices de atributo y zona para evitar búsquedas lineales innecesarias. Registrar las hipótesis del análisis asintótico.

## 8. Arquitectura técnica del razonador

### 8.1. Separación de responsabilidades

```mermaid
flowchart TD
    U[Usuario en Sandbox] --> AST[AST de SortingDSL]
    AST --> CHECK[Constraints + Typesystem]
    CHECK -->|Errores| FIX[Diagnósticos en MPS]
    CHECK -->|Sin errores| ADAPTER[Adaptador MPS a modelo interno]
    ADAPTER --> CORE[Reasoner puro]
    CORE --> RESULT[AnalysisResult]
    RESULT --> UI[Acción de análisis / vista de resultados]
    RESULT --> GEN[Generator o TextGen]
    GEN --> JSON[Reporte JSON]
```

Arquitectura preliminar: `sortingdsl` contiene el lenguaje y sus aspectos; `sortingdsl.reasoner` es una solution independiente Java/BaseLanguage sin dependencia del DSL ni de `SNode`; `sortingdsl.integration` convierte el AST a un snapshot inmutable y validado; `sortingdsl.sandbox` contiene modelos de demostración; `sortingdsl.tests` contiene pruebas automatizadas. Se añadirá una acción o plugin de integración cuando resulte necesario. Tanto el análisis interactivo como la generación reutilizan una única implementación del razonador. Verificar las dependencias efectivas en MPS para evitar ciclos entre lenguaje, adaptador y generador. La ejecución fuera del hilo de interfaz es objetivo sujeto a prototipo: `updateInBackground` no se considerará evidencia de que la ejecución principal de una acción sucede en segundo plano.

### 8.2. Contratos internos sugeridos (no son conceptos del DSL)

| Componente | Responsabilidad |
|---|---|
| `SystemSpec`, `AttributeSpec`, `RuleSpec`, `ZoneSpec` | Snapshot inmutable y validado del dominio |
| `Value`, `Expr` | Valores tipados y árbol evaluable; identidad nominal de enum |
| `ModelAdapter` | Conversión AST → snapshot; comprobar referencias y datos incompletos |
| `DomainEnumerator` | Cardinalidad y recorrido perezoso por producto cartesiano |
| `ExpressionEvaluator` | Evaluación recursiva pura |
| `SortingReasoner` | Verificación, conteos y testigos |
| `AnalysisOptions` | Límites, cancelación y opciones P1 |
| `AnalysisResult` | Estado, propiedades, métricas, diagnósticos y testigos |
| `ReportSerializer` | JSON válido, estable y escapado correctamente |

Métodos conceptuales: `analyze(SystemSpec, AnalysisOptions) -> AnalysisResult`; `evaluate(Expr, Assignment) -> Value`; `classify(SystemSpec, Assignment) -> ClassificationResult` (P1); `serialize(AnalysisResult) -> String`. No fijar APIs de MPS no verificadas. Usar números de cardinalidad de precisión arbitraria o multiplicación comprobada; no desbordar al evaluar `max - min + 1` ni al recorrer el valor máximo.

### 8.3. Algoritmo (pseudocódigo)

```text
analyze(spec, options):
    validate spec and expression types
    if invalid: return STATIC_INVALID with diagnostics
    N = exact product of cardinalities
    if N > options.maxAssignments or work budget exceeded:
        return LIMIT_EXCEEDED (no verified properties)
    initialize counters, bounded witnesses, match counts
    initialize uniqueContribution flags per rule = false
    for each assignment x in CartesianProduct(spec.domains):
        if cancellation or deadline: return CANCELLED/TIME_LIMIT
        matched = []
        destinations = map<zone, list<rule>>
        for rule in spec.rules:
            if evaluate(rule.condition, x) == true:
                matched.add(rule)
                destinations[rule.target].add(rule)
                increment rule.matchCount
        if destinations is empty:
            uncoveredCount++
            record bounded uncovered witness(x)
        else if destinations.size == 1:
            uniqueCount++
        else:
            conflictCount++
            record bounded conflict witness(x, destinations)
        for each (zone, matchingRules) in destinations:
            increment zone.matchCount
            if matchingRules.size == 1:
                uniqueContribution[matchingRules[0]] = true
        if P1 matrix enabled:
            for each pair of matched rules with different destinations:
                increment pair count and retain first witness
    assert visited == N and uncovered + unique + conflicts == N
    if P1 enabled:
        unsatisfiableRules = rules whose matchCount == 0
        redundantRules = rules whose uniqueContribution == false
    return COMPLETE with properties, metrics and witnesses
```

La optimización de redundancia evita reanalizar el sistema r veces: quitar una regla cambia F en una entrada si y solo si esa regla era la única que aportaba su destino en esa entrada. La matriz usa pares no ordenados (i < j) y refleja simétricamente sus valores.

### 8.4. Límites y estados

Propuesta inicial ajustable después de medir: `maxAssignments = 100000`, `maxRules = 200`, `maxAttributes = 32`, `maxExpressionDepth = 128`, `maxEvaluationWork = 10000000` (estimación conservadora N·L), `maxWitnessesPerKind = 10`; matriz opcional con presupuesto separado, no ejecutar por defecto si es costosa. Plazo de análisis inicial sugerido de 10 s para acción interactiva; permitir cancelación. Estos límites no son exigencia del profesor. El modelo matemático admite dominios más grandes, pero la implementación debe rechazarlos claramente o informar resultado no concluyente. Ajustar límites con datos reales, sin declarar tiempos garantizados.

Estados de ejecución: `COMPLETE`, `STATIC_INVALID`, `LIMIT_EXCEEDED`, `CANCELLED`, `TIME_LIMIT`, `ERROR`. `COMPLETE` significa análisis exhaustivo terminado, no necesariamente modelo correcto. Propiedades verificadas son booleanas solo en COMPLETE; otros estados usan null/unknown y no reportan éxito. Los conteos parciales, si se exponen, se identifican como parciales. Ejecutar por acción explícita, no en cada pulsación; obtener un snapshot coherente e investigar procesamiento fuera del hilo UI. Invalidar resultados antiguos al modificar el modelo, o mostrar claramente que pertenecen a una revisión anterior.

Orden reproducible: atributos y enums en orden de declaración, enteros ascendentes, booleanos false/true, reglas y zonas en orden de declaración; conservar primer testigo según ese recorrido. Orden semántico y orden de presentación son independientes.

## 9. Generator / TextGen y experiencia de usuario

### 9.1. Flujo de uso

1. Abrir Sandbox, crear raíz SortingSystem y definir atributos, zonas y reglas mediante el editor proyectivo.
2. Corregir errores de contexto y tipos que MPS señala.
3. Ejecutar la acción propuesta `Analyze Sorting System` (intention/acción de plugin o mecanismo MPS compatible con la versión).
4. Mostrar conteos, diagnóstico de propiedades y testigos; si no completa, mostrar el motivo.
5. Invocar generación de MPS para obtener `<SystemName>.analysis.json` mediante TextGen directo o Generator hacia un concepto de salida con TextGen.
6. Abrir el JSON y verificar que los resultados coinciden con la acción. No depender exclusivamente de una acción Java de exportación: implementar integración real con Generator/TextGen.

Modelo estáticamente válido pero con conflictos: sí debe poder producir un reporte de análisis negativo. No marcar los conflictos de cobertura como errores estáticos que bloqueen la generación del reporte. Modelo estáticamente inválido: bloquear análisis/generación ordinarios con diagnóstico, no fabricar resultados. Si el mecanismo de generación exige otra política, documentarla y conservar la capacidad de generar reportes de conflictos en modelos bien tipados.

### 9.2. Formato JSON v1

Ejemplo esperado para `DistributionCenter` (P0 + métricas P1):

```json
{
  "schemaVersion": 1,
  "system": "DistributionCenter",
  "status": "COMPLETE",
  "universeSize": 120,
  "evaluatedAssignments": 120,
  "properties": {
    "completeCoverage": true,
    "conflictFree": true,
    "deterministicTotal": true
  },
  "metrics": {
    "uncoveredCount": 0,
    "uniqueCount": 120,
    "conflictCount": 0,
    "coveragePercent": 100.0,
    "uniquePercent": 100.0
  },
  "conflictWitnesses": [],
  "uncoveredWitnesses": [],
  "ruleStats": [
    {"rule": "R1", "matchCount": 10},
    {"rule": "R2", "matchCount": 20},
    {"rule": "R3", "matchCount": 30},
    {"rule": "R4", "matchCount": 60}
  ],
  "zoneStats": [
    {"zone": "Standard", "matchCount": 10},
    {"zone": "Heavy", "matchCount": 20},
    {"zone": "Express", "matchCount": 30},
    {"zone": "Special", "matchCount": 60}
  ],
  "diagnostics": []
}
```

Ejemplo de elemento de `conflictWitnesses`, si R2 usa `>= 10` en vez de `> 10`:

```json
{
  "assignment": {"weight": 10, "destination": "LOCAL", "fragile": false},
  "matchedRules": ["R1", "R2"],
  "destinations": ["Standard", "Heavy"]
}
```

P1 añade `unsatisfiableRules`, `redundantRules`, `conflictPairs` y, si se ejecuta, `zoneStats`. Los campos opcionales ausentes significan análisis no solicitado/no implementado, no lista vacía de problemas. `uncoveredWitnesses` usa la misma forma con reglas y destinos vacíos. Si se limita la lista de testigos, conservar los conteos completos e indicar truncamiento. Para estados no COMPLETE, propiedades null, diagnósticos con `code`, `severity`, `message`; evitar porcentaje concluyente. Cardinalidades que superen el rango de representación numérica interoperable del JSON pueden reportarse como cadena decimal adicional en diagnósticos/metadata (documentar el contrato); en COMPLETE se mantienen dentro del límite. Usar UTF-8, escape JSON correcto y orden estable; no insertar timestamps variables en tests de igualdad. Validar archivos con parser real (por ejemplo `python3 -m json.tool`).

## 10. Estrategia de pruebas y casos de estudio

### 10.1. Modelos válidos de Sandbox para el Hito 2

Se distingue **validez estática** (estructura, contexto, tipos) de **validez lógica** (cobertura y determinismo). Para el requisito de tres modelos válidos, proporcionar tres que cumplan ambas propiedades, aunque el razonador no exista aún en Hito 2. Cada modelo será una raíz independiente de Sandbox.

**V01 — DistributionCenter:** modelo de la sección 4, N=120, únicos=120, conflictos=0, vacíos=0; conteos por regla 10,20,30,60.

**V02 — FragileOnly:**

```text
sorting system FragileOnly {
    attributes { fragile: Boolean }
    zones { Regular Special }
    rules {
        R1: when NOT fragile send to Regular
        R2: when fragile send to Special
    }
}
```

N=2; únicos=2; cada regla coincide con 1. Sirve para el primer smoke test completo, incluso antes de añadir enteros y enums.

**V03 — PriorityCenter:**

```text
sorting system PriorityCenter {
    attributes {
        weight: Integer [0..2]
        priority: Enum { LOW, HIGH }
    }
    zones { Express Regular }
    rules {
        R1: when priority == HIGH OR weight == 2 send to Express
        R2: when priority != HIGH AND weight < 2 send to Regular
    }
}
```

N=6; únicos=6, R1 coincide con 4 y R2 con 2. Comprueba OR, AND, NE, LT, igualdad nominal y límites enteros.

### 10.2. Modelos inválidos de Sandbox para el Hito 2

Crear al menos tres raíces con errores intencionales en Sandbox y conservarlas para inspección y demostración en MPS. Investigar una configuración reproducible para aislarlas de las compilaciones ordinarias cuando sea necesario; la ubicación exacta (Sandbox, modelo de pruebas o solution separada) requiere validación experimental. Documentar cómo abrirlas y comprobar los diagnósticos sin interpretar sus errores esperados como fallos del lenguaje.

| ID | Mutación sobre un modelo válido | Error esperado |
|---|---|---|
| I01 | `weight > INTERNATIONAL` en DistributionCenter | Comparación de tipos incompatibles (T01) |
| I02 | R1 apunta a zona de otro SortingSystem (o referencia rota si scope impide seleccionarla) | Referencia fuera de alcance o no resuelta (S06/S08); probar además que no aparece en completado |
| I03 | `NOT weight` como condición | Operando Int en NOT (T06) |
| I04 | Atributo `weight: Integer [30..1]` | Rango invertido (S03) |
| I05 | Dos atributos con mismo nombre en un sistema | Nombre duplicado (S02) |
| I06 | Comparar enum `destination` con valor `HIGH` del enum `priority` | Incompatibilidad nominal (T05) |

No editar XML a mano para crear I02: usar fixture estructural mediante MPS o una prueba de scope que consulte el conjunto de candidatos; si un nodo inválido no puede construirse por restricciones, usar un placeholder no resuelto más la prueba de exclusión, y documentarlo. Los casos de razonamiento siguientes no sustituyen estos errores de tipos y contexto.

### 10.3. Modelos de razonamiento (estáticamente válidos)

| ID | Mutación / modelo | Resultado esperado |
|---|---|---|
| R00 | V01 sin cambios | N=120; únicos=120; vacíos=0; conflictos=0 |
| R01 | Cambiar R2 `weight > 10` a `weight >= 10` | N=120; únicos=119; vacíos=0; conflictos=1; testigo `(10,LOCAL,false)` |
| R02 | Restringir R3 con `AND weight <= 20` | N=120; únicos=110; vacíos=10; conflictos=0; primer testigo `(21,INTERNATIONAL,false)` |
| R03 | Eliminar R4 | N=120; únicos=60; vacíos=60; conflictos=0; primer testigo `(1,LOCAL,true)` |
| R04 | Combinar R01 y R02 | N=120; únicos=109; vacíos=10; conflictos=1 |
| R05 | Duplicar R1 con nombre distinto y destino Standard | N=120; únicos=120; sin conflicto; ambas reglas duplicadas son individualmente redundantes |
| R06 | Añadir R5 `weight > 30` → Heavy | R5 tiene 0 coincidencias, insatisfacible y redundante; propiedades del sistema se conservan |
| R07 | Eliminar todas las reglas | N=120; vacíos=120; únicos=0; conflictos=0; cobertura falsa, conflictFree verdadera |
| R08 | Dominio unitario `weight: Integer [5..5]`; una zona; regla `weight == 5` | N=1; único=1 |
| R09 | Dos enums diferentes con etiquetas iguales y comparación cruzada | Error estático (no ejecutar el razonador) |
| R10 | Un dominio con más de maxAssignments combinaciones | LIMIT_EXCEEDED; propiedades no verificadas |
| R11 | Simular cancelación o deadline | CANCELLED/TIME_LIMIT; sin éxito de verificación |
| R12 | Permutar las reglas del modelo R04 | Mismas propiedades y conteos; puede cambiar orden de presentación |
| R13 | Regla que coincide solo en paquetes ya cubiertos por otra del mismo destino | Redundante aunque no sea duplicado textual |
| R14 | Una regla es única aportante de un destino en un caso conflictivo | No redundante aunque el sistema ya tenga conflicto |

Todos los números anteriores son oráculos calculados a partir de la especificación, no resultados observados. En R02 la cobertura esperada es 110/120 = 91.666… %. En R01 la cobertura es 100 %, pero el determinismo total es falso. R05 y R14 son esenciales para no confundir número de reglas, número de destinos y redundancia.

### 10.4. Pruebas automatizadas

Implementar en MPS con `jetbrains.mps.lang.test`. MCP confirmó que el lenguaje está disponible en la distribución; aún no se ha configurado una suite SortingDSL. Mantener los modelos válidos e inválidos de Sandbox además de las pruebas automatizadas:

- Pruebas de nodos/modelo (`NodesTestCase`): diagnósticos esperados, referencias, tipos, nombres y cardinalidades; evitar tests que solo comparen texto del editor.
- Pruebas de scope (`ScopesTest`) para conjuntos exactos de candidatos locales.
- Tests del núcleo con BaseLanguage/JUnit integrado en la infraestructura de pruebas de MPS: enumeración, operadores, evaluación anidada, contraejemplos, determinismo, conteos, redundancia, límites y cancelación. Probar tablas de verdad completas y los seis operadores de comparación, casos de frontera, identidad de enums y comparaciones entre atributos del mismo tipo.
- Pruebas de integración: AST real → adaptador → núcleo; al menos un resultado positivo y uno conflictivo desde Sandbox; comprobar que tipos incompatibles no llegan a evaluación.
- GeneratorTests o tests de generación soportados: generar JSON de V01 y R01; parsear y comprobar valores/estructura, testigos y propiedades. Comprobar que un modelo estáticamente inválido no produzca un falso reporte exitoso.
- Pruebas de editor (`EditorTestCase`) cuando resulte viable, además de interacción manual: crear raíz, completar referencias, agregar fila de reglas, cambiar condición, editar, borrar y validar que el resultado se actualiza/invalida.
- Prueba de regresión de cada defecto corregido. Tests con nombres descriptivos, no ligados al número de sprint.

Invariantes para todos los resultados COMPLETE: `visited == N`, `uncovered + unique + conflict == N`, conteos no negativos, porcentajes en [0,100], todo testigo pertenece al universo y satisface el defecto reportado. Para pequeños universos generar también casos de prueba con referencia independiente simple (por ejemplo, oráculo que reevalúe al eliminar cada regla) para contrastar optimización de redundancia. No llamar al mismo código de producción para calcular el resultado esperado.

### 10.5. Evaluación experimental académica

Construir una familia de modelos con N creciente (por ejemplo 10, 100, 1000, 10000, 100000 si cabe en presupuesto), variando el número de atributos y reglas por separado. Registrar versión MPS/JDK, equipo, N, r, L, modo de matriz, tiempo y estado. Ejecutar varias repeticiones, separar calentamiento JVM y reportar mediana o rango. No inventar métricas; usar resultados reales o declarar que faltó medir. Comparar crecimiento observado con el límite asintótico y discutir explosión combinatoria. Un benchmark no sustituye prueba de corrección.

## 11. Mapeo explícito con Teoría de la Computación

| Fundamento requerido | Cómo se materializa | Evidencia |
|---|---|---|
| AST y gramáticas de árboles | Conceptos, subtipos, aridades, contención y referencias | Gramática de §5, inspector de Structure y árbol de una regla |
| Sintaxis concreta, edición proyectiva | Proyección textual y tabla editable sobre un mismo AST | Demo de creación y edición de regla, sin parser externo |
| Restricciones sensibles al contexto | El alcance de nombres y referencias depende de la raíz y el atributo enum | Scoping y casos I02/I06 |
| Sistemas de tipos | Juicios Γ ⊢ e : τ y compatibilidad nominal | Typesystem y diagnósticos T01–T06 |
| Lógica formal | Predicados de clasificación, cuantificación sobre U, testigos | Definiciones de §7 y R01/R02 |
| Semántica denotacional / operacional | Significado de expresiones y función de clasificación a conjuntos de zonas; algoritmo de evaluación | Evaluador y análisis del producto cartesiano |
| Decidibilidad | Dominios y árboles finitos, algoritmo exhaustivo | Prueba de terminación, solidez y completitud |
| Complejidad | Producto cartesiano y tamaño de condiciones; coste adicional de matriz | Análisis asintótico y medición real |
| Generación | Traducción de modelo a reporte que representa deducciones | Generator/TextGen y JSON real |

El enunciado menciona gramáticas sensibles al contexto, máquinas de estados y otros fundamentos como parte del curso. No afirmar que el DSL implementa una gramática tipo 1 formal ni que es un autómata finito tradicional: se explica la analogía entre restricciones contextuales y reglas dependientes del entorno, y se elige semántica denotacional/lógica como fundamento principal del razonador. Si se quiere relacionar con máquinas de estados, se puede describir la enumeración como estados finitos de progreso, sin introducir un simulador artificial.

## 12. Entregables y sustentación

### 12.1. Hito 1 — PDF máximo 4 páginas

Documento aparte, no entregar este Markdown completo como PDF. Distribución sugerida:

1. Página 1: título, problema, justificación, pregunta y objetivo.
2. Página 2: metamodelo, gramática abstracta compacta, ejemplo de sintaxis y relación con AST.
3. Página 3: dominios, predicados, cobertura, conflictos, algoritmo, corrección/terminación y complejidad resumida.
4. Página 4: metodología, alcance, mapeo con MPS, reparto de roles y referencias.

No se han asignado integrantes. Propuesta para tres personas: A, metamodelo/editor; B, constraints/typesystem y pruebas de modelo; C, razonador/generación y pruebas de núcleo. Todos revisan la teoría, participan en el video y validan la integración. Para dos personas, repartir A+B frente a C con revisión cruzada; si el profesor confirma cuatro, separar generación/testing/documentación como cuarto rol. Ajustar según disponibilidad y confirmar el tamaño de grupo.

### 12.2. Hito 2 — repositorio

Incluir código y modelos fuente de MPS, editor tabular, restricciones y reglas de tipos, ejemplos V01–V03 e I01–I03 como mínimo, instrucciones de apertura y versión exacta de MPS. Comprobar que un checkout limpio puede abrirse y construir el lenguaje. Aislar ejemplos intencionalmente inválidos, explicar cómo ver los errores y qué se espera. No declarar el razonador terminado en este hito si aún no existe.

### 12.3. Hito 3 — repositorio final

Razonador integrado, generador, tests en MPS, casos de demostración, instrucciones reproducibles, reporte JSON generado real, evidencias de pruebas, limitaciones y mediciones si se ejecutaron. Mantener fuentes del lenguaje bajo Git y no depender de archivos generados o de una sesión de Codex específica. Opcional: tag de release tras validación y autorización.

### 12.4. Video técnico — 12 a 15 minutos

| Tiempo del enunciado | Contenido propuesto |
|---|---|
| 0:00–3:00 | Problema, pregunta, dominios, AST, tipos, lógica y propiedades |
| 3:00–7:00 | Recorrido real por Structure, proyección tabular, Constraints, Typesystem y núcleo del razonador |
| 7:00–12:00 | Crear/editar modelo en Sandbox, mostrar error de tipo, corregirlo, verificar modelo completo, introducir R01 y R02, obtener contraejemplos y generar JSON |
| 12:00–15:00 | Corrección y terminación, complejidad, limitaciones, resultados y trabajo futuro |

Todos los integrantes deben participar activamente. Ensayar antes; usar datos pequeños, tener MPS abierto y un checkout funcional. No usar capturas o salidas ficticias para sustituir la demostración. Preparar una explicación de por qué un mismo destino no es conflicto, por qué el límite no implica ausencia de errores y por qué la cobertura no garantiza determinismo.

## 13. Plan de implementación por sprints

Cada sprint es una unidad de trabajo con criterios de aceptación y validación, no una estimación de duración. No existen fechas confirmadas. Registrar decisiones, comandos y resultados reales en este archivo o en el seguimiento del repositorio cuando exista. No cambiar el alcance sin justificación.

| Sprint | Actividades | Criterios de aceptación |
|---|---|---|
| 0 — Preparación (completado) | Configurar MPS, repositorio, Codex/MCP y Projectional Agent Toolkit | Proyecto abierto por MCP; build 262.11879.701; skills alineadas; Git inicializado y configuración del Sprint 0 bajo control de versiones; todavía sin módulos MPS |
| 1 — Diseño formal (en cierre) | Refinar gramática, tipos y semántica; revisar viabilidad y propuesta | Decisiones aprobadas y consolidadas en documentos; pregunta, algoritmo, prueba y metamodelo coherentes; PDF ≤4 páginas; no se afirma implementación |
| 2 — Structure + Editor (no iniciado) | Comenzar con spike estructural mínimo y spike de `CellModel_Table`/`QueryFunction_TableModel`; después crear conceptos progresivamente, probar `FragileOnly`, añadir enteros, enums y expresiones | Los spikes registran evidencia y decisión; usuario crea/edita modelos; condiciones, referencias y operaciones de filas verificadas en tabla editable o alternativa estructurada aprobada; lenguaje construye sin errores |
| 3 — Constraints + Typesystem | Scoping, reglas estáticas, tipos nominales, fixtures | V01–V03 sin errores; I01–I03 con diagnósticos esperados; completado local; build reproducible; Hito 2 |
| 4 — Razonador | Núcleo, snapshot, enumerador, evaluador, análisis P0, acción; límites y tests | R00–R04 y R07–R12 correctos (incluido bloqueo estático de R09); testigos reales; análisis cancelado/límite no se presenta como éxito |
| 5 — Generator + mejoras | TextGen/Generator, JSON y tests; P1 si hay margen | Reporte válido para modelo correcto y conflictivo; coherencia acción/reporte; R05/R06/R13/R14 si P1 se implementa; matriz opcional |
| 6 — Testing y sustentación | Suite MPS final, checkout limpio, documentación, evaluación experimental y video | Todas las pruebas requeridas ejecutadas y documentadas; errores esperados aislados; video 12–15 min; Hito 3 |

### 13.1. Orden detallado de implementación

1. **Spike estructural:** crear un lenguaje mínimo de prueba en MPS y confirmar conceptos abstractos, herencia, `INamedConcept`, tipos de propiedad, cardinalidades, referencias y rootability. Registrar límites observados; no inferir resultados de la documentación.
2. **Spike de editor tabular:** probar `CellModel_Table` y `QueryFunction_TableModel` con un pequeño conjunto de reglas. Verificar edición de condición y referencia, alta/baja de filas y completion/navegación. Si no es viable, documentar evidencia y aprobar una alternativa estructurada editable que conserve el requisito de tabla.
3. Crear los conceptos del modelo incrementalmente, con el primer caso booleano `FragileOnly`; conservar los 14 conceptos de dominio y usar `INamedConcept` sin duplicar `name`.
4. Añadir atributos enteros y enum, operadores y expresiones; proyectar inicialmente expresiones anidadas con paréntesis explícitos. Probar valores predeterminados de propiedades primitivas y semántica dependiente de `LiteralKind` sin introducir subtipos de literal.
5. En Sprint 3 implementar scopes, unicidad y tipos nominales `Enum(A)` mediante reglas reales de Constraints/Typesystem; verificar experimentalmente la representación de tipos y los modelos válidos/inválidos.
6. Implementar `sortingdsl.reasoner`, tests puros, snapshot e integración con dependencias unidireccionales verificadas; conectar acción explícita y validar cancelación/concurrencia.
7. Integrar Generator/TextGen para JSON con el mismo núcleo; asegurar estados no concluyentes y reportes negativos para modelos estáticamente válidos con inconsistencias. Añadir P1 solo cuando P0 esté estable.
8. Verificar checkout limpio, aislamiento reproducible de pruebas/fixtures, suite automatizada, reportes y documentación final.

### 13.2. Definition of Done por cambio

- Cambios limitados al objetivo actual y coherentes con este documento.
- Edición de modelos mediante MCP/MPS, no XML interno ni fuentes generadas.
- Build/model checker y pruebas pertinentes ejecutados; evidencias reales y errores pendientes explícitos.
- Modelo de Sandbox comprobable y referencias no rotas inesperadamente.
- Diff Git revisado, sin archivos de caché, credenciales ni rutas locales personales.
- Decisiones, desviaciones y próximos pasos registrados; commit solo cuando se autorice o se haya acordado ese flujo.

## 14. Entorno y protocolo de trabajo con Codex + MCP

### 14.1. Entorno instalado y versiones registradas

Entorno informado: Ubuntu 24.04 LTS, JetBrains MPS 2026.2 build 262.11879.701, Codex CLI 0.172.0. MCP confirmó MPS 2026.2/build 262.11879.701, proyecto abierto y no EAP; ambos sellos oficiales de skills tienen la misma build. El proyecto aún no contiene módulos. Verificar versiones de los demás integrantes antes de colaborar. Para reinstalar, consultar la [página oficial de descargas](https://www.jetbrains.com/mps/download/); no usar EAP salvo motivo acordado. Registrar cambios de versión/build y runtime JVM cuando se actualice el entorno.

Instalar Codex CLI con instrucciones oficiales vigentes, iniciar sesión mediante mecanismo oficial y comprobar desde terminal:

```bash
codex --version
git --version
uname -m
```

Ejecutar Codex **localmente en el mismo equipo que MPS**, desde la raíz Git (o terminal del IDE). Un agente remoto no tiene acceso automático al localhost de la máquina del usuario. No exponer el puerto MCP a Internet ni abrir túneles públicos como solución. Crear un proyecto MPS desde su interfaz, con lenguaje `sortingdsl` y Sandbox; comprobar las opciones del asistente según versión. No crear archivos `.mps` a mano.

### 14.2. Activar MCP y conectar Codex

La documentación oficial confirma que MPS incorpora un servidor MCP y que Projectional Agent Toolkit (2026.1+) añade operaciones especializadas para modelos, lenguajes y proyecciones [2–4]. No basta con detectar herramientas genéricas de IDE: necesitamos las específicas de MPS.

1. Abrir `SortingDSL` en MPS, ir a Settings → Plugins y comprobar que `MCP Server` y `Projectional Agent Toolkit` están disponibles y habilitados.
2. Ir a Settings → Tools → MCP Server; activar el servidor si no está activo y revisar permisos. Mantener confirmaciones de ejecución de comandos y evitar modo sin confirmación por defecto.
3. Preferir Auto-Configure para Codex si MPS lo detecta; revisar qué archivo modificará. Si no, usar Copy HTTP Stream Config y adaptar el endpoint real a Codex.
4. Ejemplo de configuración manual local de Codex (no copiar puerto a ciegas; usar el mostrado por MPS):

```toml
# ~/.codex/config.toml — ejemplo ilustrativo
[mcp_servers.mps]
url = "http://localhost:64342/stream"
```

Alternativa CLI, solo si la versión local de `codex mcp --help` confirma esta sintaxis y MPS muestra exactamente ese endpoint:

```bash
codex mcp add mps --url http://localhost:64342/stream
codex mcp list
```

No duplicar una entrada que ya creó Auto-Configure. No guardar tokens, configuración personal o secretos en el repositorio. Reiniciar Codex después del cambio; mantener MPS abierto. Dentro del TUI, `/mcp` permite revisar conexiones. El puerto 64342 y la ruta `/stream` son el ejemplo de la documentación, no un valor comprobado en el equipo.

### 14.3. Inicializar las skills del agente

Una vez conectados, pedir a Codex que inspeccione las herramientas reales. La documentación describe `mps_mcp_initialize_project_for_agents` para instalar skills en `.agents/skills/` y `.claude/skills/` y crear guías del agente si no existen [3]. Los nombres y capacidades pueden variar con la versión; consultar las descripciones efectivas y respetar sus contratos.

- Identificar el proyecto correcto; si hay múltiples proyectos, inspeccionar `mps_mcp_list_open_projects` si está disponible y seleccionar la raíz correcta. No actuar sobre otros proyectos.
- Ejecutar inicialización del toolkit siguiendo su contrato, informar colisiones y no sobrescribir guías ni skills existentes sin revisión. Si ya hay `AGENTS.md`, integrar las instrucciones oficiales sin perder contenido previo.
- Conservar `SortingDSL.md` en la raíz del repositorio. En el `AGENTS.md` generado, añadir una referencia a este documento como especificación del proyecto, sin eliminar las instrucciones de MPS. No renombrar automáticamente este documento a AGENTS.md antes de inicializar el toolkit.
- Consultar las skills específicas de structure, editor, constraints, typesystem, generation, TextGen, tests y workflow antes de modificar esos aspectos. Si MPS se actualiza, revisar compatibilidad/versión de skills y solicitar autorización antes de refrescarlas.

Ejemplos de herramientas documentadas (no constituyen un contrato fijo de nombres o parámetros): `mps_mcp_get_project_structure`, `mps_mcp_print_node`, `mps_mcp_query_types`, `mps_mcp_check_root_node_problems`, `mps_mcp_generation`, `mps_mcp_initialize_project_for_agents`. Descubrir el inventario disponible; no inventar llamadas ni asumir que puede operar si el servidor no está conectado.

### 14.4. Reglas para Codex durante el desarrollo

1. Leer `SortingDSL.md`, `AGENTS.md` y skills pertinentes. Consultar Git status y el estado real del proyecto por MCP antes de cualquier cambio.
2. Usar las herramientas estructurales de MPS para crear/editar conceptos, propiedades, referencias, nodos, modelos, editores, reglas de tipos, constraints y generadores. No manipular directamente XML de `.mps`, archivos de persistencia ni descriptores para sustituir las APIs; no generar IDs artificiales ni editar `source_gen`/`classes_gen` para arreglar errores. Si MCP no ofrece la operación, detener esa parte y proponer un procedimiento manual dentro del IDE.
3. Herramientas de terminal y edición de texto normales sí se permiten para README, Markdown, Git, configuración no MPS y código auxiliar externo acordado; no para corromper modelos internos. No instalar dependencias externas sin necesidad y autorización.
4. Ciclo de trabajo: explorar nodo/modelo → proponer cambio pequeño → aplicar por MCP → revisar problemas y tipos → guardar desde MPS → construir/generar según corresponda → ejecutar tests → revisar diff → resumir resultados.
5. Distinguir errores esperados de fixtures de errores del proyecto; nunca desactivar checking rules para que el build parezca verde. No afirmar que algo compila si no se ejecutó un build; no inventar capturas, logs o resultados de herramientas.
6. Mantener cambios en el sprint indicado. No ampliar a P2, sustituir JetBrains MPS, convertir el proyecto en app web, añadir infraestructura ni reescribir el razonador sin aprobación. Preferir Java/BaseLanguage y componentes nativos de MPS.
7. No efectuar cambios destructivos, force push, limpieza de archivos no propios, cierre del IDE, migraciones, cambios globales de configuración o publicación remota sin autorización. Si un diálogo modal bloquea una operación, informar al usuario en lugar de desactivar protecciones a ciegas.
8. En cada entrega reportar: cambios, archivos/modelos afectados, pruebas ejecutadas con resultados, desviaciones del diseño, bloqueos y próximo paso recomendado. Actualizar estado del proyecto solamente con evidencia.

### 14.5. Prompt inicial listo para Codex

Prompt para iniciar el Sprint 2 cuando esté autorizado:

```text
Actúa como agente de desarrollo de SortingDSL, un proyecto académico en JetBrains MPS.
Lee íntegramente SortingDSL.md en la raíz del repositorio. Es nuestra especificación
funcional, formal y técnica. Todavía no implementes el lenguaje completo.

Objetivo de esta sesión: comenzar únicamente el Sprint 2, sin crear de entrada el
metamodelo completo.

1. Inspecciona el repositorio, git status, versión de MPS y herramientas MCP disponibles.
2. Confirma que estás conectado al proyecto SortingDSL correcto mediante las herramientas
   estructurales del Projectional Agent Toolkit, no solo herramientas genéricas del IDE.
3. Comprueba la compatibilidad de los sellos de skills con el build de MPS; pide aprobación
   antes de refrescarlos si difieren.
4. Ejecuta primero un spike estructural mínimo y registra qué se confirmó sobre conceptos,
   interfaces, cardinalidades y propiedades. No alteres la especificación sin justificarlo.
5. Ejecuta un spike de editor con CellModel_Table y QueryFunction_TableModel. Verifica
   edición de condiciones y referencias, alta/baja de filas y completion/navegación.
6. Si la tabla no es viable, documenta el fallo y presenta una alternativa estructurada
   editable que cumpla el requisito académico antes de sustituirla.
7. Usa MCP para cualquier artefacto MPS; no edites XML de MPS como texto. No crees todavía
   todos los conceptos ni avances a Constraints/Typesystem o a otro sprint.
8. Informa por separado resultados observados y puntos aún experimentales. No ejecutes
   commits ni publiques cambios sin autorización; detente al concluir los spikes.

Si el MCP no está disponible, no inventes resultados ni edites la persistencia de MPS
manualmente. Explica el bloqueo y limita el trabajo a documentación o instrucciones.
```

Prompt para siguientes sesiones:

```text
Lee SortingDSL.md, AGENTS.md y las skills MPS relevantes. Inspecciona el estado real
por MCP y Git; continúa solamente con Sprint <N>, tarea <tarea>. Conserva el contrato
formal, los criterios de aceptación y la arquitectura. Realiza cambios incrementales,
valida cada lote, añade o ejecuta pruebas pertinentes y reporta resultados reales,
desviaciones y bloqueos. No avances a otro sprint ni publiques cambios sin autorización.
```

## 15. Organización del repositorio, Git y seguimiento

Estructura objetivo aproximada; MPS debe crear sus descriptores, ubicaciones y modelos. Se puede utilizar una estructura equivalente que evite dependencias circulares.

```text
sorting-dsl/
├── SortingDSL.md                      # Este documento, fuente de verdad
├── AGENTS.md                          # Inicializado/ajustado con toolkit MPS
├── .agents/skills/                    # Skills oficiales del toolkit
├── .mps/                              # Configuración de proyecto compartible
├── languages/
│   └── sortingdsl/                    # Structure, Editor, Constraints, Typesystem...
├── solutions/
│   ├── sortingdsl.sandbox/            # Modelos de ejemplo
│   ├── sortingdsl.reasoner/           # Núcleo de razonamiento
│   └── sortingdsl.tests/              # Tests y fixtures, según configuración de MPS
├── docs/                              # PDF del Hito 1, evidencias y material de sustentación
├── .gitignore
└── README.md                          # Instrucciones de uso reproducibles
```

El adaptador puede necesitar módulo auxiliar si hay dependencias cíclicas. Las skills de MPS podrían crear `CLAUDE.md` y `.claude/skills/` aunque se use Codex; revisar qué archivos compartir con el equipo, no borrarlos automáticamente. No confundir la estructura objetivo con un repositorio ya generado.

`.gitignore` inicial sugerido:

```gitignore
# Generated MPS artifacts
**/source_gen/
**/source_gen.caches/
**/classes_gen/
**/test_gen/
**/test_gen.caches/

# Local IDE settings
.mps/workspace.xml

# Local / temporary files
*.log
.DS_Store
Thumbs.db
.env
.env.local
```

Revisar archivos adicionales producidos por la versión real. No ignorar globalmente `.mps/`, `*.mps`, `*.mpl`, `*.msd`, modelos o descriptores fuente. No incluir credenciales ni archivos de configuración personal de Codex. No guardar el JSON generado en `source_gen` por obligación de Git; si se quiere un ejemplo de entrega, copiar únicamente un reporte verificado a `docs/` con origen identificado.

Comandos iniciales orientativos (desde raíz del proyecto existente, si Git aún no fue inicializado):

```bash
git init -b main
git status --short
# Revisar primero los archivos que se van a versionar.
git add .gitignore SortingDSL.md
# Añadir fuentes/configuración compartible de MPS tras inspección.
git diff --cached --stat
git diff --cached --check
# Commit cuando el usuario/equipo autorice.
```

Usar ramas por funcionalidad o sprint, commits descriptivos y revisión cruzada. Evitar edición simultánea del mismo modelo si provoca conflictos; usar las herramientas de merge/modelo compatibles con MPS y revisar referencias tras resolver. No publicar al remoto hasta acordar propietario, permisos y visibilidad. Mantener una sección de seguimiento con fecha, sprint, cambios, estado, evidencias, bloqueos y decisiones. No hay repositorio remoto creado ni URL acordada.

## 16. Riesgos, limitaciones y decisiones abiertas

| Riesgo / decisión | Mitigación |
|---|---|
| Aspectos estructurales aún no probados en SortingDSL | Hacer spike de estructura antes del metamodelo completo; registrar build, resultado y límites |
| API y herramientas cambian entre versiones | Fijar build estable, comparar sellos de skills con IDE e inspeccionar herramientas documentadas |
| Tabla y edición de expresiones complejas | Spike de `CellModel_Table`/`QueryFunction_TableModel`; iniciar con paréntesis explícitos y verificar edición real de filas y celdas |
| Conteo académico de conceptos y tipos auxiliares | Mantener 14 conceptos de dominio; marcar explícitamente tipos auxiliares como técnicos y confirmar que no alteren el conteo evaluado |
| Propiedades primitivas y valores predeterminados | Verificar si MPS distingue ausencia de cero/false; definir semántica por discriminante y no inferir nulidad |
| Literal con estado dependiente del discriminante | Mostrar solo el campo activo, ignorar campos inactivos, validar referencia enum y probar limpieza de inactivos |
| Identidad nominal de enums | Usar identidad del atributo en el tipo y snapshot; probar enums distintos con etiquetas iguales |
| Explosión combinatoria | Enumeración perezosa, límites, métricas, no prometer verificación de dominios arbitrarios |
| Conflicto entre análisis y generación | Distinguir estático inválido de lógico inconsistente; generar reportes negativos para modelos bien tipados |
| Identidad de enums y scope | Identidad de nodo/atributo en AST y snapshot; pruebas de etiquetas iguales |
| Dependencias entre lenguaje, adaptador y generador | Núcleo independiente y dependencias unidireccionales; revisar el grafo real de módulos con MCP |
| Modelos inválidos afectan compilación ordinaria | Mantenerlos visibles en Sandbox e investigar configuración reproducible de aislamiento |
| Ejecución del razonador bloquea interfaz | Acción explícita y snapshot inmutable; comprobar ejecución en background y cancelación; no inferirlo de `updateInBackground` |
| Tiempo insuficiente | Completar P0 primero; P1 incremental; P2 fuera de entrega mínima |
| Falta de acceso a MCP local | No editar XML como reemplazo; operación manual en MPS si hace falta |

Confirmado por MCP: proyecto abierto, MPS 2026.2 build 262.11879.701, cero módulos/dependencias de proyecto, skills con el mismo build, disponibilidad de `jetbrains.mps.lang.editor.table` (`CellModel_Table`, `QueryFunction_TableModel`) y `jetbrains.mps.lang.test`. Pendiente de prototipo: metamodelo SortingDSL, cardinalidades mínimas en edición, tipos auxiliares y nominalidad `Enum(A)`, campos primitivos por defecto, edición tabular de filas/celdas, reglas concretas de scope/typesystem, aislamiento de fixtures inválidos, grafo de dependencias, integración Generator/TextGen, ejecución en background y límites medidos. No se han ejecutado builds ni tests del proyecto.

## 17. Referencias y fuentes

**Fuente primaria de requisitos:** enunciado del docente «Diseño e Implementación de un Lenguaje de Dominio Específico (DSL) con Razonador en JetBrains MPS», cuatro capturas suministradas en la conversación del 28 de noviembre de 2026. El alcance, la sintaxis y la arquitectura de SortingDSL son propuestas del equipo desarrolladas en la conversación, no ejemplos prescritos por el enunciado.

Documentación técnica consultada el 28 de noviembre de 2026 (los enlaces pueden actualizarse entre versiones):

1. JetBrains. [MPS — Download](https://www.jetbrains.com/mps/download/).
2. JetBrains. [MPS 2026.1 Has Been Released!](https://blog.jetbrains.com/mps/2026/07/mps-2026-1-released/). Introducción del Projectional Agent Toolkit.
3. JetBrains. [Projectional Agent Toolkit](https://www.jetbrains.com/help/mps/mps-projectional-agent-toolkit.html). Configuración, herramientas estructurales, inicialización de skills, recomendaciones de workflow.
4. JetBrains. [MCP Server](https://www.jetbrains.com/help/mps/mcp-server.html). Plugins, activación, Auto-Configure, HTTP y permisos.
5. OpenAI. [Model Context Protocol — Codex](https://learn.chatgpt.com/docs/extend/mcp). Configuración CLI, `config.toml`, transporte y gestión de servidores.
6. JetBrains. [MPS project structure](https://www.jetbrains.com/help/mps/mps-project-structure.html) y [Basic notions](https://www.jetbrains.com/help/mps/basic-notions.html). Módulos, aspectos y generación.
7. JetBrains. [Editor](https://www.jetbrains.com/help/mps/editor.html). Proyecciones y layouts tabulares.
8. JetBrains. [Constraints](https://www.jetbrains.com/help/mps/constraints.html). Restricciones y scoping.
9. JetBrains. [Typesystem](https://www.jetbrains.com/help/mps/typesystem.html). Reglas de inferencia y comprobación.
10. JetBrains. [TextGen](https://www.jetbrains.com/help/mps/textgen.html). Generación textual.
11. JetBrains. [Testing languages](https://www.jetbrains.com/help/mps/testing-languages.html). Pruebas de modelos, editor y generación.
12. JetBrains. [Getting started](https://www.jetbrains.com/help/mps/getting-started.html). Material de aprendizaje inicial.

Las fórmulas, algoritmos y casos esperados de este documento se derivan del diseño propuesto para SortingDSL. Añadir referencias teóricas del curso (libro o apuntes usados por el profesor) al redactar el Hito 1; no se ha proporcionado una bibliografía específica para este proyecto.

---

**Próximo paso cuando se autorice Sprint 2:** ejecutar primero el spike estructural y el spike de editor tabular definidos en §13.1. No crear todavía el metamodelo completo. Actualizar este documento con evidencia de prototipo y mantener claramente separadas las capacidades confirmadas, las propuestas y las funcionalidades efectivamente implementadas.
