# SortingDSL reasoner core and MPS adapter

## Scope and module layout

Increment 4.1 added the semantic snapshot layer and its MPS adapter. Increment 4.2 adds validated assignments, lazy domain enumeration, recursive expression evaluation, and classification of one assignment. Global coverage, consistency, determinism, redundancy, counterexamples, exploration budgets, and incomplete-analysis states remain out of scope until increment 4.3.

The MPS project is `SortingDSL/`. The core solution is `SortingDSL/solutions/sortingdsl.reasoner`, with the model `sortingdsl.reasoner.core`. After increment 4.2, it contains 18 root declarations: the original 12 plus six new semantic components. The adapter is `SortingDSL/solutions/sortingdsl.reasoner.adapter`, with model `sortingdsl.reasoner.adapter`. It is a separate solution because it depends on both the SortingDSL language and MPS OpenAPI; keeping it outside the core prevents the core from depending on MPS and avoids a dependency cycle if the language later calls the adapter.

The adapter solution depends on `sortingdsl.reasoner` and MPS OpenAPI (plus JDK stubs). It recognizes SortingDSL concept qualified names through MPS runtime metadata rather than importing the language statically. The core depends only on Java/JDK types and has no MPS API dependency. MPS model access is through the repository's read/write model-access mechanism; `SortingSystemMpsAdapter.adapt(SNode)` checks that it is called inside a repository action with read access. It reads live nodes and does not mutate the AST.

## Core declarations

All core Java classes are in package `sortingdsl.reasoner` except `DomainSpec` and `BooleanDomain`, which are in `sortingdsl.reasoner.core`.

| Declaration | Responsibility |
|---|---|
| `DomainSpec` | Domain contract, including exact cardinality. |
| `ClosedIntegerDomain` | Inclusive integer interval and its cardinality. |
| `BooleanDomain` | Two-valued boolean domain. |
| `EnumValueSpec` | Immutable named enum value with owner declaration identity. |
| `EnumDomain` | Immutable enum declaration domain and ordered values. |
| `AttributeDeclaration` | Immutable attribute identity, name, and domain. |
| `ZoneSpec` | Immutable zone identity and name. |
| `ComparisonOperator` | EQ, NE, GT, GE, LT, and LE operators. |
| `LogicalOperator` | AND and OR operators. |
| `Expression` | Immutable recursive expression tree: attribute references, integer/boolean/enum literals, comparisons, logic, and negation. |
| `RuleSpec` | Immutable rule identity, name, boolean condition, and destination zone ID. |
| `SortingSystemSnapshot` | Immutable system identity, declarations, zones, and rules; validates semantics and computes universe size. |
| `AssignedValue` | Explicit tagged integer, boolean, or nominal enum value; no implicit conversions. |
| `Assignment` | Immutable map keyed by persistent attribute IDs; requires a complete domain-valid tuple. |
| `DomainEnumerator` | Independent `Iterable<Assignment>` cursors over the Cartesian product. |
| `ExpressionEvaluator` | Pure recursive evaluation with integer-safe comparisons and logical short-circuiting. |
| `AssignmentClassifier` | Evaluates every rule and returns all matches plus distinct destination IDs. |
| `ClassificationResult` | Immutable ordered matched rules and first-seen distinct destination IDs. |

Collections are copied on construction, exposed as unmodifiable lists, and retain declaration order. IDs are persistent MPS node references (including the model identity), not names. Enum values store both their persistent value ID and their owning enum declaration ID, so same-named values from distinct declarations remain distinct.

`SortingSystemSnapshot` computes universe cardinality by multiplying domain cardinalities with `BigInteger`, including values above `Long.MAX_VALUE`. It permits systems with no rules. Snapshot validation checks required declarations and names, globally unique persistent IDs within a system, unique attribute/zone/rule names within their respective categories, and unique enum value names within each declaration. It also checks internal references, enum ownership/value membership, operator operand types, and boolean rule conditions. An integer comparison literal outside the declared interval remains well typed; range membership is not part of type compatibility. Coverage, conflicts, and determinism are not snapshot validity requirements. An `Assignment` has exactly one `AssignedValue` per snapshot attribute ID. Integer values must lie inside the closed domain, booleans must use the boolean tag, and enum values must match both the declaration ID and a declared value ID. Enum display names and Java object identity do not establish membership.

## Assignment enumeration, evaluation, and classification

`DomainEnumerator` implements `Iterable<Assignment>`. Each iterator owns only one cursor: one long slot per integer attribute, one boolean slot per boolean attribute, and one enum index per enum attribute. It emits a fresh immutable `Assignment` and advances from the last declared attribute toward the first, so the last attribute varies fastest. Integer cursors increment only while the current value is below the inclusive maximum; this avoids adding one to `Long.MAX_VALUE`. Booleans visit `false` then `true`, and enum indices follow declaration order. The enumerator never builds integer-domain lists, computes a `long`/`int` product bound, or stores prior assignments. Cursor memory is O(k); each emitted assignment itself occupies O(k). Cursor advancement is O(k) worst case. Including fresh assignment construction and validation, total time is O(N·(k + E)), where E is the sum of enum-domain sizes, because enum membership is checked by stable IDs; N is the product cardinality and k is the attribute count.

`ExpressionEvaluator.evaluate(snapshot, expression, assignment)` recursively evaluates every expression kind to an explicit `AssignedValue`. Comparisons use direct primitive relations (`<`, `<=`, `>`, `>=`) rather than subtraction. Enum equality compares declaration and value IDs. Typed comparisons with integer literals outside an attribute's domain remain evaluable. AND and OR short-circuit. Evaluation is pure with respect to the snapshot and assignment.

`AssignmentClassifier.classify` traverses every rule in declaration order, retaining each satisfied `RuleSpec`. It forms destination IDs in a `LinkedHashSet`, so repeated targets are deduplicated while distinct targets remain in first-seen order. Both lists in `ClassificationResult` are defensive, unmodifiable copies. Empty rule matches and empty destinations are valid individual results. This API does not infer global coverage, consistency, or determinism.

The 35 cases in `ReasonerIncrement42Harness` construct Java snapshots directly and execute against compiled MPS output. It includes a TestSystem-equivalent fixture with its two boolean rules. Its DistributionCenter-equivalent fixture encodes R1 (`weight <= 10 AND destination = LOCAL AND NOT fragile` → Standard), R2 (`weight > 10 AND destination = LOCAL AND NOT fragile` → Heavy), R3 (`destination = INTERNATIONAL AND NOT fragile` → Express), and R4 (`fragile` → Special). Those rule shapes, destinations, attribute domains, and enum values were cross-checked against the live `DistributionCenter` AST through MPS MCP. The five expected cases pass on the direct Java fixture. The fixture is not an execution on an AST-extracted snapshot; no new live-console classifier run was retained in this increment.

## MPS extraction semantics

`SortingSystemMpsAdapter` reads declared properties and containment/reference links from actual MPS concepts. It extracts integer intervals, enum declarations and values, zones, rules, destination references, and the complete recursive expression tree. References are translated into persistent IDs; the returned snapshot contains only core values and no `SNode` objects.

For a `Literal`, the adapter reads only the active field selected by `LiteralKind`. An omitted `kind` resolves through the MPS enumeration's default, `BOOLEAN`; a missing active boolean property follows the DSL's default value. Inactive fields do not affect semantic extraction. MPS structural checking can still report a broken stored reference in an inactive field, such as `enumValue`, because its reference diagnostics validate persisted links independently of semantic field selection. This does not mean the adapter interpreted that inactive field.

## Verification results

The core Java harnesses contain 21 domain tests and 31 snapshot tests (52 total). They cover cardinalities, operators, recursive expressions, ID references, collection immutability, no-rule systems, invalid references/types/nominal enum identity, out-of-domain integer literals, and values larger than `Long.MAX_VALUE`.

The adapter's MPS checks were executed in the live MPS Console against the real AST, not snapshots or MCP JSON dumps. `SortingSystemAdapterChecks.verifyAll(SNode)` checked the four original valid roots and the three intentionally invalid roots. Observed valid counts/cardinalities were:

| Root | Attributes | Zones | Rules | Universe |
|---|---:|---:|---:|---:|
| `TestSystem` | 1 | 2 | 2 | 2 |
| `AttributeDemo` | 4 | 4 | 0 | 360 |
| `ExpressionDemo` | 4 | 4 | 4 | 360 |
| `DistributionCenter` | 3 | 4 | 4 | 120 |

The MPS helper compared expression tree signatures and AST IDs for declarations, enum values, references, and rule destinations. It checked that the default boolean literal is extracted as `true`. `InvalidDeclarations`, `InvalidReferences`, and `InvalidExpressions` were rejected with diagnostic messages that identify the system and failure. Snapshot independence was checked by copying `TestSystem` with MPS `COPY_NODE`, capturing a snapshot of the copy in the Console, changing the copied attribute name, and confirming the snapshot retained its original value. The copy was removed; the demo model again contained only the four original roots.

These Java harnesses are core regression tests, not a replacement for native MPS tests required by Hito 3. Adapter verification is an MPS Console execution against actual model nodes; it is also not an MPS `@tests` suite.

For final verification, MAKE succeeded independently for the core and adapter and for the whole project (`runtimeReady=true`, no pending migrations). The `sortingdsl` language checker covered 52 roots across its models with zero errors or warnings; core covered 18 roots with zero/zero; adapter covered its 2 roots with zero/zero; the valid demo model covered 4 roots with zero/zero. The invalid model retained its expected errors: 5 on `InvalidDeclarations`, 4 on `InvalidReferences`, and 4 on `InvalidExpressions`, all with zero warnings.

## Reproducible core tests

From any working directory, run:

```bash
./tests/reasoner/run.sh
```

The script resolves the repository root relative to itself (including paths with spaces), checks the generated core classes, compiles all three committed harnesses with `javac --release 21` into a temporary directory, runs each harness, propagates failures, and removes temporary class files. Run Make on `sortingdsl.reasoner` in MPS first if the class check reports that the module has not been compiled. Generated classes remain under `classes_gen` and are not source-controlled.

The first two harnesses preserve the 4.1 regression cases. `ReasonerIncrement42Harness.java` adds 35 checks and is compiled against the classes under `classes_gen`; no generated Java source is compiled as a substitute for the MPS output.

## Reproducing the MPS adapter checks

Open `SortingDSL/` in MPS with the Console plugin and the adapter module built. In the MPS Console, execute:

```text
#instances(SortingSystem).select({it => SortingSystemAdapterChecks.verifyAll(it/); })
```

This traverses `SortingSystem` instances in the project, checks the four valid examples and rejects the three invalid fixtures. The helper inspects the live `SNode`s and compares extracted values to the corresponding AST features. JSON output from MCP is useful for inspecting these models but is not used as the extractor input.

For the immutability check, use MPS `COPY_NODE` on the original `TestSystem` root, rename the copy to `SnapshotMutationFixture`, then run a Console query filtered to that name calling `SortingSystemAdapterChecks.captureSnapshot(it/)`. Change the copied root's first `attributes` child's `name` property to `changedAttribute` with MPS node/property mutation. Run the same filtered query calling `SortingSystemAdapterChecks.assertSnapshotUnchanged(it/)`; it must pass. Delete the copied root with MPS `DELETE` and confirm the demo model has four roots. Never perform this mutation on the original examples.

## Technical procedures used

- Complete Java declarations were inserted into MPS with `mps_mcp_parse_java_and_insert`, `featureKind=CLASS`, and `insert.mode=root`; `postProcess.importUsedLanguages=true` and `postProcess.resolveReferences=true` were enabled. Method-level corrections used parser replacement and MPS reference repair. No model XML or generated code was edited.
- MCP node dumps larger than its inline limit were emitted to temporary `mps-node-*.json` files in the system temporary directory. Their contents were read with Python from the terminal; MCP read APIs were not used to read those temp files.
- Java regression tests compiled against the actual `SortingDSL/solutions/sortingdsl.reasoner/classes_gen` output, not hand-written substitutes for the generated core classes.
- Harness compilation used `javac --release 21`; test bytecode was written to a temporary directory and removed after execution.

## Limitations

- The MPS adapter checks are repeatable through the live MPS Console but are not packaged as a native `@tests` model or headless CI runner.
- This increment does not run global analysis or add the 4.3 exploration budget, cancellation, or incomplete-result state.
- The 4.2 functional harness uses snapshots constructed directly in Java. Its expected DistributionCenter rules were checked against the live MPS AST, but those checks do not substitute for running the classifier on an AST-extracted live snapshot.
- Native MPS structural diagnostics may report a broken inactive literal reference even though semantic extraction ignores that field.
