# SortingDSL reasoner core and MPS adapter

## Scope and module layout

Increment 4.1 adds the semantic snapshot layer and its MPS adapter. It does not enumerate assignments, evaluate expressions, or analyze coverage, consistency, or determinism.

The MPS project is `SortingDSL/`. The core solution is `SortingDSL/solutions/sortingdsl.reasoner`, with the model `sortingdsl.reasoner.core`. It contains 12 root declarations. The adapter is `SortingDSL/solutions/sortingdsl.reasoner.adapter`, with model `sortingdsl.reasoner.adapter`. It is a separate solution because it depends on both the SortingDSL language and MPS OpenAPI; keeping it outside the core prevents the core from depending on MPS and avoids a dependency cycle if the language later calls the adapter.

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

Collections are copied on construction, exposed as unmodifiable lists, and retain declaration order. IDs are persistent MPS node references (including the model identity), not names. Enum values store both their persistent value ID and their owning enum declaration ID, so same-named values from distinct declarations remain distinct.

`SortingSystemSnapshot` computes universe cardinality by multiplying domain cardinalities with `BigInteger`, including values above `Long.MAX_VALUE`. It permits systems with no rules. Snapshot validation checks required declarations and names, globally unique persistent IDs within a system, unique attribute/zone/rule names within their respective categories, and unique enum value names within each declaration. It also checks internal references, enum ownership/value membership, operator operand types, and boolean rule conditions. An integer comparison literal outside the declared interval remains well typed; range membership is not part of type compatibility. Coverage, conflicts, and determinism are not snapshot validity requirements.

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

For final verification, MAKE succeeded independently for the core and adapter and for the whole project (`runtimeReady=true`, no pending migrations). The `sortingdsl` language checker covered 52 roots across its models with zero errors or warnings; core covered 12 roots with zero/zero; adapter covered its 2 roots with zero/zero; the valid demo model covered 4 roots with zero/zero. The invalid model retained its expected errors: 5 on `InvalidDeclarations`, 4 on `InvalidReferences`, and 4 on `InvalidExpressions`, all with zero warnings.

## Reproducible core tests

From any working directory, run:

```bash
./tests/reasoner/run.sh
```

The script resolves the repository root relative to itself (including paths with spaces), checks the generated core classes, compiles both committed harnesses with `javac --release 21` into a temporary directory, runs each harness, propagates failures, and removes temporary class files. Run Make on `sortingdsl.reasoner` in MPS first if the class check reports that the module has not been compiled. Generated classes remain under `classes_gen` and are not source-controlled.

The harnesses were recovered from the already executed temporary Java source files and moved into `tests/reasoner/` without rewriting the cases. Their former temporary locations are not required by the committed runner.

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
- No assignment enumeration, expression evaluation, or analysis of system coverage, consistency, or determinism is implemented in increment 4.1.
- Native MPS structural diagnostics may report a broken inactive literal reference even though semantic extraction ignores that field.
