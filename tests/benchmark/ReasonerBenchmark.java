import java.io.BufferedWriter;
import java.io.IOException;
import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.Instant;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

import sortingdsl.reasoner.AttributeDeclaration;
import sortingdsl.reasoner.ClosedIntegerDomain;
import sortingdsl.reasoner.ComparisonOperator;
import sortingdsl.reasoner.Expression;
import sortingdsl.reasoner.LogicalOperator;
import sortingdsl.reasoner.RuleSpec;
import sortingdsl.reasoner.SortingReasoner;
import sortingdsl.reasoner.SortingSystemSnapshot;
import sortingdsl.reasoner.ZoneSpec;
import sortingdsl.reasoner.SortingReasoner.Witness;
import sortingdsl.reasoner.core.AssignedValue;
import sortingdsl.reasoner.core.ReportSerializer;

/** Reproducible, dependency-free experiments against the compiled reasoner module. */
public final class ReasonerBenchmark {
  private static final String CSV_HEADER = String.join(",", "rowType", "experiment", "configuration", "mode", "repetition",
      "requestedUniverse", "universe", "attributes", "rules", "expressionShape", "pairsEnabled", "budget",
      "snapshotNs", "reasoningNs", "serializationNs", "explored", "assignmentsPerSecond", "unique",
      "uncovered", "conflicts", "complete", "termination", "coverage", "consistency", "determinism",
      "uncoveredWitnessCount", "conflictWitnessCount", "firstUncoveredWitness", "firstConflictWitness",
      "medianReasoningNs", "minReasoningNs", "maxReasoningNs", "medianAssignmentsPerSecond");
  private static final List<Row> ROWS = new ArrayList<>();
  private static long suiteDeadline;

  private record Config(String experiment, String id, String mode, long size, int rules, boolean pairs,
                        BigInteger budget, String shape) {}
  private record Measurement(Config config, int repetition, long snapshotNs, long reasoningNs,
                             long serializationNs, SortingReasoner.Result result) {}
  private record Row(String csv) {}

  public static void main(String[] args) throws Exception {
    Map<String, String> options = parseArgs(args);
    int repetitions = integer(options, "repetitions", 5);
    int warmups = integer(options, "warmups", 2);
    long perRunSeconds = longValue(options, "per-run-seconds", 10);
    long suiteSeconds = longValue(options, "suite-seconds", 600);
    int maxRules = integer(options, "max-rules", 64);
    List<Long> sizes = longs(options.getOrDefault("sizes", "120,1000,10000,100000,1000000,10000000"));
    List<BigInteger> budgets = bigIntegers(options.getOrDefault("budgets", "0,100,1000,10000,100000"));
    Path csv = Path.of(required(options, "csv")).toAbsolutePath().normalize();
    if (repetitions < 1 || warmups < 0 || perRunSeconds < 1 || suiteSeconds < 1 || maxRules < 1)
      throw new IllegalArgumentException("repetitions/max-rules must be positive; warmups nonnegative; time limits positive");
    suiteDeadline = System.nanoTime() + TimeUnit.SECONDS.toNanos(suiteSeconds);

    System.out.println("benchmark.started=" + Instant.now());
    System.out.println("repetitions=" + repetitions + " warmups=" + warmups + " perRunSeconds=" + perRunSeconds + " suiteSeconds=" + suiteSeconds);
    List<Config> configs = new ArrayList<>();
    for (long n : sizes) configs.add(new Config("universe", "N=" + n, "fixed-rules", n, 4, false, BigInteger.valueOf(n), "(x >= 0) AND (x <= N-1)"));
    for (int r : new int[] {4, 8, 16, 32, 64}) {
      if (r > maxRules) continue;
      for (boolean pairs : new boolean[] {false, true})
        configs.add(new Config("rule-count", "r=" + r, pairs ? "pairs-on" : "pairs-off", 10_000, r, pairs,
            BigInteger.valueOf(10_000), "true; all rules active, alternating zones"));
    }
    for (BigInteger budget : budgets) configs.add(new Config("budget", "budget=" + budget, "assignment-budget", 1_000_000, 4, true,
        budget, "true; first two rules conflict"));

    for (Config config : configs) {
      if (expired()) { System.out.println("SUITE_LIMIT reached; remaining configurations not run"); break; }
      runConfig(config, warmups, repetitions, perRunSeconds);
    }
    runCancellation(perRunSeconds);
    runTimeout();
    writeCsv(csv);
    System.out.println("csv=" + csv);
    System.out.println("measurementRows=" + ROWS.size());
    System.out.println("benchmark.finished=" + Instant.now());
  }

  private static void runConfig(Config config, int warmups, int repetitions, long perRunSeconds) {
    System.out.println("CONFIG " + config.experiment + " " + config.id + " " + config.mode);
    for (int i = 0; i < warmups && !expired(); i++) {
      SortingSystemSnapshot snapshot = build(config);
      SortingReasoner.analyze(snapshot, options(config, perRunSeconds));
    }
    List<Measurement> measured = new ArrayList<>();
    for (int i = 1; i <= repetitions && !expired(); i++) {
      long buildStart = System.nanoTime();
      SortingSystemSnapshot snapshot = build(config);
      long buildNs = System.nanoTime() - buildStart;
      SortingReasoner.Options opts = options(config, perRunSeconds);
      long reasoningStart = System.nanoTime();
      SortingReasoner.Result result = SortingReasoner.analyze(snapshot, opts);
      long reasoningNs = System.nanoTime() - reasoningStart;
      checkInvariants(result);
      if (result.isComplete() && !result.exploredAssignments().equals(result.universeSize()))
        throw new AssertionError("complete result did not explore exact universe for " + config.id);
      if (config.experiment.equals("budget")) {
        if (result.isComplete() || result.completionReason() != SortingReasoner.CompletionReason.ASSIGNMENT_BUDGET)
          throw new AssertionError("budget configuration should be partial: " + result.completionReason());
        if (config.budget.signum() > 0 && (result.consistency() != SortingReasoner.PropertyState.REFUTED ||
            result.totalDeterminism() != SortingReasoner.PropertyState.REFUTED || result.conflictWitnesses().isEmpty()))
          throw new AssertionError("early conflict witness/refutation was not preserved");
        if (result.coverage() != SortingReasoner.PropertyState.UNKNOWN)
          throw new AssertionError("partial conflicting-only sample must not prove coverage");
        if (config.budget.signum() == 0 && (result.consistency() != SortingReasoner.PropertyState.UNKNOWN ||
            result.totalDeterminism() != SortingReasoner.PropertyState.UNKNOWN))
          throw new AssertionError("zero budget made unsupported universal claims");
      }
      if (config.experiment.equals("universe") && result.isComplete() &&
          (!result.uniquelyClassifiedAssignments().equals(result.universeSize()) || result.uncoveredAssignments().signum() != 0 ||
              result.conflictingAssignments().signum() != 0))
        throw new AssertionError("universe family does not have its known unique classification result");
      if (config.experiment.equals("rule-count")) {
        if (!result.isComplete() || !result.exploredAssignments().equals(BigInteger.valueOf(10_000)) ||
            result.conflictingAssignments().intValueExact() != 10_000)
          throw new AssertionError("rule-count fixture did not produce its expected complete conflict partition");
        int expectedPairs = config.rules * (config.rules - 1) / 2;
        if (config.pairs && result.overlapPairCounts().size() != expectedPairs)
          throw new AssertionError("enabled pair statistics omitted overlap pairs");
        if (!config.pairs && (!result.overlapPairCounts().isEmpty() || !result.conflictPairCounts().isEmpty()))
          throw new AssertionError("disabled pair statistics were unexpectedly populated");
      }
      long serialStart = System.nanoTime();
      String report = ReportSerializer.serialize(snapshot, opts, result);
      long serialNs = System.nanoTime() - serialStart;
      if (report.isEmpty()) throw new AssertionError("empty serialized report");
      Measurement measurement = new Measurement(config, i, buildNs, reasoningNs, serialNs, result);
      measured.add(measurement);
      addMeasurement(measurement);
      System.out.printf(Locale.ROOT, "  %d/%d: explored=%s/%s %.3fs %s%n", i, repetitions,
          result.exploredAssignments(), result.universeSize(), reasoningNs / 1e9, result.completionReason());
    }
    if (!measured.isEmpty()) addSummary(config, measured);
    if (config.experiment.equals("rule-count")) verifyPairsEquivalence(config, measured);
  }

  private static SortingSystemSnapshot build(Config c) {
    List<AttributeDeclaration> attrs = List.of(new AttributeDeclaration("x", "x", new ClosedIntegerDomain(0, c.size - 1)));
    List<ZoneSpec> zones = List.of(new ZoneSpec("zoneA", "ZoneA"), new ZoneSpec("zoneB", "ZoneB"));
    List<RuleSpec> rules = new ArrayList<>();
    for (int i = 0; i < c.rules; i++) {
      Expression condition;
      if (c.experiment.equals("universe")) {
        condition = Expression.logical(LogicalOperator.AND,
            Expression.compare(ComparisonOperator.GE, Expression.attribute("x"), Expression.integer(0)),
            Expression.compare(ComparisonOperator.LE, Expression.attribute("x"), Expression.integer(c.size - 1)));
      } else condition = Expression.bool(true);
      String zone = c.experiment.equals("rule-count") && (i % 2 == 1) ? "zoneB" : "zoneA";
      if (c.experiment.equals("budget") && (i % 2 == 1)) zone = "zoneB";
      rules.add(new RuleSpec("R" + (i + 1), "R" + (i + 1), condition, zone));
    }
    String systemName = (c.experiment + "_" + c.id).replaceAll("[^A-Za-z0-9_]", "_");
    return new SortingSystemSnapshot(systemName, systemName, attrs, zones, rules);
  }

  private static SortingReasoner.Options options(Config c, long perRunSeconds) {
    return new SortingReasoner.Options(c.budget, 2, c.pairs, null, perRunSeconds, TimeUnit.SECONDS);
  }

  private static void verifyPairsEquivalence(Config c, List<Measurement> ms) {
    for (Measurement m : ms) {
      // The paired configuration is run immediately before/after; direct equivalence is checked in shared cache below.
      SortingReasoner.Result prior = PAIR_RESULTS.get(c.rules + ":" + !c.pairs);
      if (prior != null) {
        if (!prior.universeSize().equals(m.result.universeSize()) ||
            !prior.exploredAssignments().equals(m.result.exploredAssignments()) ||
            !prior.uncoveredAssignments().equals(m.result.uncoveredAssignments()) ||
            !prior.uniquelyClassifiedAssignments().equals(m.result.uniquelyClassifiedAssignments()) ||
            !prior.conflictingAssignments().equals(m.result.conflictingAssignments()) ||
            prior.coverage() != m.result.coverage() || prior.consistency() != m.result.consistency() ||
            prior.totalDeterminism() != m.result.totalDeterminism())
          throw new AssertionError("pair statistics changed fundamental result for r=" + c.rules);
      }
      PAIR_RESULTS.put(c.rules + ":" + c.pairs, m.result);
    }
  }

  private static final Map<String, SortingReasoner.Result> PAIR_RESULTS = new LinkedHashMap<>();

  private static void runCancellation(long perRunSeconds) throws InterruptedException {
    if (expired()) return;
    Config c = new Config("cancellation", "cooperative", "cancelled", 1_000_000, 4, true,
        BigInteger.valueOf(1_000_000), "true; first two rules conflict");
    long snapshotStart = System.nanoTime();
    SortingSystemSnapshot snapshot = build(c);
    long snapshotNs = System.nanoTime() - snapshotStart;
    AtomicBoolean cancel = new AtomicBoolean();
    Thread signal = new Thread(() -> {
      try { Thread.sleep(20); cancel.set(true); }
      catch (InterruptedException ignored) { Thread.currentThread().interrupt(); }
    }, "benchmark-cancel-signal");
    signal.setDaemon(true);
    signal.start();
    SortingReasoner.Options opts = new SortingReasoner.Options(c.budget, 2, true, cancel::get, perRunSeconds, TimeUnit.SECONDS);
    long start = System.nanoTime();
    SortingReasoner.Result result = SortingReasoner.analyze(snapshot, opts);
    long elapsed = System.nanoTime() - start;
    signal.join();
    checkInvariants(result);
    if (result.isComplete() || result.completionReason() != SortingReasoner.CompletionReason.CANCELLED)
      throw new AssertionError("cooperative cancel did not return CANCELLED: " + result.completionReason());
    if (result.coverage() != SortingReasoner.PropertyState.UNKNOWN || result.consistency() != SortingReasoner.PropertyState.UNKNOWN ||
        result.totalDeterminism() != SortingReasoner.PropertyState.UNKNOWN)
      throw new AssertionError("cancellation made unsupported universal claim");
    long serialStart = System.nanoTime();
    ReportSerializer.serialize(snapshot, opts, result);
    long serialNs = System.nanoTime() - serialStart;
    addRaw("measurement", c, 1, snapshotNs, elapsed, serialNs, result, Double.NaN, Double.NaN, Double.NaN, Double.NaN);
    System.out.println("CANCEL explored=" + result.exploredAssignments() + " reason=" + result.completionReason());
  }

  private static void runTimeout() {
    if (expired()) return;
    Config c = new Config("timeout", "short-deadline", "time-limit", 10_000_000, 4, true,
        BigInteger.valueOf(10_000_000), "true; 10 ms cooperative deadline");
    long snapshotStart = System.nanoTime();
    SortingSystemSnapshot snapshot = build(c);
    long snapshotNs = System.nanoTime() - snapshotStart;
    SortingReasoner.Options opts = new SortingReasoner.Options(c.budget, 2, true, null, 10, TimeUnit.MILLISECONDS);
    long start = System.nanoTime();
    SortingReasoner.Result result = SortingReasoner.analyze(snapshot, opts);
    long elapsed = System.nanoTime() - start;
    checkInvariants(result);
    if (result.isComplete() || result.completionReason() != SortingReasoner.CompletionReason.TIME_LIMIT)
      throw new AssertionError("short deadline did not return TIME_LIMIT: " + result.completionReason());
    if (result.coverage() != SortingReasoner.PropertyState.UNKNOWN || result.consistency() != SortingReasoner.PropertyState.UNKNOWN ||
        result.totalDeterminism() != SortingReasoner.PropertyState.UNKNOWN)
      throw new AssertionError("timeout made unsupported universal claim");
    long serialStart = System.nanoTime();
    ReportSerializer.serialize(snapshot, opts, result);
    long serialNs = System.nanoTime() - serialStart;
    addRaw("measurement", c, 1, snapshotNs, elapsed, serialNs, result, Double.NaN, Double.NaN, Double.NaN, Double.NaN);
    System.out.println("TIMEOUT explored=" + result.exploredAssignments() + " reason=" + result.completionReason() + " elapsedMs=" + elapsed / 1e6);
  }

  private static void checkInvariants(SortingReasoner.Result r) {
    BigInteger partition = r.uncoveredAssignments().add(r.uniquelyClassifiedAssignments()).add(r.conflictingAssignments());
    if (!r.exploredAssignments().equals(partition)) throw new AssertionError("partition invariant violated");
    if (r.exploredAssignments().compareTo(r.universeSize()) > 0) throw new AssertionError("explored > universe");
    if (r.isComplete() && !r.exploredAssignments().equals(r.universeSize())) throw new AssertionError("complete != universe");
  }

  private static void addMeasurement(Measurement m) {
    double rate = m.result.exploredAssignments().doubleValue() / (m.reasoningNs / 1e9);
    addRaw("measurement", m.config, m.repetition, m.snapshotNs, m.reasoningNs, m.serializationNs, m.result,
        rate, Double.NaN, Double.NaN, Double.NaN);
  }

  private static void addSummary(Config c, List<Measurement> ms) {
    List<Long> times = ms.stream().map(Measurement::reasoningNs).sorted().toList();
    List<Double> rates = ms.stream().map(m -> m.result.exploredAssignments().doubleValue() / (m.reasoningNs / 1e9)).sorted().toList();
    long median = medianLong(times);
    double medianRate = rates.get(rates.size() / 2);
    SortingReasoner.Result representative = ms.get(ms.size() - 1).result;
    addRaw("summary", c, 0, 0, 0, 0, representative, Double.NaN, median, times.get(0), times.get(times.size() - 1), medianRate);
  }

  private static void addRaw(String rowType, Config c, int repetition, long snapshotNs, long reasoningNs, long serializationNs,
                             SortingReasoner.Result r, double rate, double median, double min, double max, double... medianRate) {
    String medRate = medianRate.length == 0 ? "" : csvNumber(medianRate[0]);
    String line = String.join(",", rowType, c.experiment, c.id, c.mode, Integer.toString(repetition), Long.toString(c.size),
        r.universeSize().toString(), "1", Integer.toString(c.rules), quote(c.shape), Boolean.toString(c.pairs), c.budget.toString(),
        Long.toString(snapshotNs), Long.toString(reasoningNs), Long.toString(serializationNs), r.exploredAssignments().toString(),
        csvNumber(rate), r.uniquelyClassifiedAssignments().toString(), r.uncoveredAssignments().toString(), r.conflictingAssignments().toString(),
        Boolean.toString(r.isComplete()), r.completionReason().name(), r.coverage().name(), r.consistency().name(), r.totalDeterminism().name(),
        Integer.toString(r.uncoveredWitnesses().size()), Integer.toString(r.conflictWitnesses().size()),
        quote(firstWitness(r.uncoveredWitnesses())), quote(firstWitness(r.conflictWitnesses())),
        number(median), number(min), number(max), medRate);
    ROWS.add(new Row(line));
  }

  private static String firstWitness(List<Witness> witnesses) {
    if (witnesses.isEmpty()) return "";
    Witness w = witnesses.get(0);
    List<String> values = new ArrayList<>();
    for (Map.Entry<String, AssignedValue> e : w.assignment().values().entrySet()) {
      AssignedValue v = e.getValue();
      String rendered = switch (v.kind()) {
        case AssignedValue.INTEGER -> Long.toString(v.integerValue());
        case AssignedValue.BOOLEAN -> Boolean.toString(v.booleanValue());
        case AssignedValue.ENUM -> v.enumValue().name();
        default -> throw new IllegalStateException("unknown assigned value kind: " + v.kind());
      };
      values.add(e.getKey() + "=" + rendered);
    }
    List<String> rules = w.matchedRules().stream().map(RuleSpec::id).toList();
    return "assignment{" + String.join(";", values) + "};rules=" + String.join("|", rules) +
        ";destinations=" + String.join("|", w.destinationZoneIds());
  }

  private static void writeCsv(Path path) throws IOException {
    if (path.getParent() != null) Files.createDirectories(path.getParent());
    try (BufferedWriter out = Files.newBufferedWriter(path, StandardCharsets.UTF_8)) {
      out.write(CSV_HEADER); out.newLine();
      for (Row row : ROWS) { out.write(row.csv); out.newLine(); }
    }
  }

  private static boolean expired() { return System.nanoTime() >= suiteDeadline; }
  private static String quote(String s) { return "\"" + s.replace("\"", "\"\"") + "\""; }
  private static String number(double n) { return Double.isNaN(n) ? "" : Long.toString((long)n); }
  private static long medianLong(List<Long> sorted) {
    int middle = sorted.size() / 2;
    if ((sorted.size() & 1) == 1) return sorted.get(middle);
    return sorted.get(middle - 1) / 2 + sorted.get(middle) / 2 + ((sorted.get(middle - 1) & 1) + (sorted.get(middle) & 1)) / 2;
  }
  private static String csvNumber(double n) { return Double.isFinite(n) ? String.format(Locale.ROOT, "%.3f", n) : ""; }
  private static String required(Map<String,String> o, String k) { String v=o.get(k); if(v==null) throw new IllegalArgumentException("--"+k+" is required"); return v; }
  private static int integer(Map<String,String> o,String k,int d){return Integer.parseInt(o.getOrDefault(k,Integer.toString(d)));}
  private static long longValue(Map<String,String> o,String k,long d){return Long.parseLong(o.getOrDefault(k,Long.toString(d)));}
  private static List<Long> longs(String s){List<Long> a=new ArrayList<>();for(String v:s.split(","))a.add(Long.parseLong(v.trim()));return a;}
  private static List<BigInteger> bigIntegers(String s){List<BigInteger>a=new ArrayList<>();for(String v:s.split(","))a.add(new BigInteger(v.trim()));return a;}
  private static Map<String,String> parseArgs(String[] args){Map<String,String> m=new LinkedHashMap<>();for(String arg:args){if(!arg.startsWith("--")||!arg.contains("="))throw new IllegalArgumentException("expected --name=value: "+arg);int i=arg.indexOf('=');m.put(arg.substring(2,i),arg.substring(i+1));}return m;}
}
