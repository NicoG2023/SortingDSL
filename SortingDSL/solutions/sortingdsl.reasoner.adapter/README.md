# SortingDSL MPS adapter

`sortingdsl.reasoner.adapter` depends on the SortingDSL language, the MPS OpenAPI, and `sortingdsl.reasoner` core. The adapter lives in a separate solution so the core remains independent of MPS APIs and the language can depend on the adapter without forming a dependency cycle.

`SortingSystemMpsAdapter.adapt(SNode)` must run inside an MPS repository read or write action. It reads declared properties, containment links, and reference links from the live model, then returns only immutable core values with persistent node references as IDs.

For `Literal`, only the field selected by `LiteralKind` contributes to extraction. An omitted `kind` is interpreted as the enum's default (`BOOLEAN`); inactive value fields are ignored. This semantic interpretation does not suppress MPS's native structural diagnostics: MPS may still report a broken reference stored in an inactive field such as `enumValue`, because its structural checker validates stored references independently of which literal field is semantically active.
