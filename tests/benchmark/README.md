# Reasoner benchmark

This harness is an experimental, headless driver for the compiled `sortingdsl.reasoner` module. It builds valid snapshots through the module's public APIs and invokes `SortingReasoner.analyze`; it does not open the MPS GUI or change production code. The compiled module must first be built in the project's supported MPS version.

## Requirements and reproduction

- Java 21 runtime and a `javac` that supports `--release 21`.
- A successful MPS Make/Rebuild of `sortingdsl.reasoner` for this checkout, leaving `SortingReasoner.class` and `ReportSerializer.class` in `classes_gen`.
- Bash, `timeout`, and standard JDK tools. No external library is used.

From the repository root:

```bash
bash tests/benchmark/run.sh --csv /tmp/sortingdsl-benchmark.csv
```

The script fails on missing classes, compilation errors, nonzero JVM exit, and an existing output file. Use a new CSV path for each run. `--overwrite` must be given explicitly to replace a file. Example with smaller scope:

```bash
bash tests/benchmark/run.sh --csv /tmp/sortingdsl-small.csv \
  --sizes=120,1000,10000 --repetitions=5 --warmups=2 \
  --per-run-seconds=10 --suite-seconds=600 --budgets=0,100,1000
```

Options are passed to the Java harness as `--name=value`: `sizes`, `budgets`, `repetitions`, `warmups`, `per-run-seconds`, `suite-seconds`, and `max-rules`. Defaults are 5 measured repetitions, 2 warmups, 10 s per analysis, 600 s suite budget, sizes 120 through 10,000,000, budgets 0 through 100,000, and rule counts 4–64. The process is also protected by a 610 s external timeout. Configurations that hit a per-analysis timeout return partial data and do not stop later configurations. A suite-time cap stops subsequent configurations and retains completed CSV rows.

`--csv` is mandatory so each invocation has an explicit evidence destination. The repository's `docs/evaluation/benchmark-results.csv` is a captured result, not a Make output. To reproduce it without replacing the original, select another output path and compare the records.

## Experiments

1. **Universe size:** one integer attribute with domain `[0..N-1]`; four structurally identical bounded conditions and four same-zone rules. Every assignment has one unique destination. The requested values are 120, 1,000, 10,000, 100,000, 1,000,000, and 10,000,000.
2. **Rule count:** a 10,000-assignment universe, 4–64 always-active rules, and two alternating destination zones. This creates simultaneous matches and conflicts. Each rule's expression is the same constant predicate. Runs compare pair statistics disabled and enabled.
3. **Budgets:** a 1,000,000-assignment universe and two always-active rules with different destinations. This produces a conflict at the first assignment for positive budgets; zero budget provides no counterexample. A cooperative cancellation signal and a 10 ms reasoner deadline are also measured.

Snapshot construction, reasoning, and report serialization are timed separately with `System.nanoTime()`. Reasoning is the primary measurement. Every measured result checks the partition invariant and exact exploration count when complete. For the rule-count experiment the benchmark also checks that pair-statistics settings preserve universe, explored/unique/uncovered/conflict counts, and the three fundamental properties.

The CSV contains individual measurements and per-configuration summary rows (median, minimum, maximum reasoning time, and median assignments/second). It also records bounded witness counts and the first uncovered/conflict witness, when present, including assignment values, matched rule IDs, and destinations. A partial result includes its termination reason and observed counts. No incomplete result is described as an exhaustive measurement. The serialization interval measures `ReportSerializer.serialize` on the returned result.

## Interpretation

This is a small experimental benchmark, not an exhaustive JVM performance study. It has few repetitions, uses synthetic systems, has no process isolation or controlled CPU frequency, and is affected by GC, JIT compilation, background load, and the host machine. The two warmups are per configuration and are excluded from the measured rows. The 10,000,000 case is exploratory; it may time out and need not complete. Do not infer a formal asymptotic complexity from these measurements.
