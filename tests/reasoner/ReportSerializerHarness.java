import java.math.BigDecimal;
import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import sortingdsl.reasoner.AttributeDeclaration;
import sortingdsl.reasoner.ClosedIntegerDomain;
import sortingdsl.reasoner.ComparisonOperator;
import sortingdsl.reasoner.EnumDomain;
import sortingdsl.reasoner.EnumValueSpec;
import sortingdsl.reasoner.Expression;
import sortingdsl.reasoner.LogicalOperator;
import sortingdsl.reasoner.RuleSpec;
import sortingdsl.reasoner.SortingReasoner;
import sortingdsl.reasoner.SortingSystemSnapshot;
import sortingdsl.reasoner.ZoneSpec;
import sortingdsl.reasoner.core.BooleanDomain;
import sortingdsl.reasoner.core.ReportSerializer;

/** Pruebas de ReportSerializer: parsean el JSON generado y verifican estructura, tipos y contenido. */
public final class ReportSerializerHarness {

  private static int total = 0;
  private static int failed = 0;

  public static void main(String[] args) {
    // ---- DistributionCenter (R00)
    test("DistributionCenter: estructura y valores", () -> {
      SortingSystemSnapshot s = distributionCenter(false, false, false, false);
      Map<String, Object> j = report(s, opts(s, 5, true));
      check(keys(j).equals(Arrays.asList("schemaVersion", "system", "status", "universeSize",
          "evaluatedAssignments", "properties", "propertyStates", "metrics", "conflictWitnesses",
          "uncoveredWitnesses", "ruleStats", "zoneStats", "unsatisfiableRules", "redundantRules",
          "conflictPairs", "overlapPairs", "analysis", "diagnostics")), "claves/orden: " + keys(j));
      eq(j.get("schemaVersion"), BigInteger.ONE);
      eq(j.get("system"), "DistributionCenter");
      eq(j.get("status"), "COMPLETE");
      eq(j.get("universeSize"), big(120));
      eq(j.get("evaluatedAssignments"), big(120));
      Map<String, Object> p = obj(j.get("properties"));
      eq(p.get("completeCoverage"), Boolean.TRUE);
      eq(p.get("conflictFree"), Boolean.TRUE);
      eq(p.get("deterministicTotal"), Boolean.TRUE);
      Map<String, Object> m = obj(j.get("metrics"));
      eq(m.get("uncoveredCount"), big(0));
      eq(m.get("uniqueCount"), big(120));
      eq(m.get("conflictCount"), big(0));
      eq(num(m.get("coveragePercent")), 100.0);
      eq(num(m.get("uniquePercent")), 100.0);
      check(arr(j.get("conflictWitnesses")).isEmpty(), "sin testigos de conflicto");
      check(arr(j.get("uncoveredWitnesses")).isEmpty(), "sin testigos sin cobertura");
      check(arr(j.get("diagnostics")).isEmpty(), "sin diagnosticos");
      check(arr(j.get("unsatisfiableRules")).isEmpty(), "ninguna regla insatisfacible");
      check(arr(j.get("redundantRules")).isEmpty(), "ninguna regla redundante");
      check(arr(j.get("conflictPairs")).isEmpty(), "sin pares conflictivos");
      eq(arr(j.get("overlapPairs")).size(), 6);
    });

    test("DistributionCenter: activaciones y zonas exclusivas (10/20/30/60)", () -> {
      SortingSystemSnapshot s = distributionCenter(false, false, false, false);
      Map<String, Object> j = report(s, opts(s, 5, true));
      List<Object> rs = arr(j.get("ruleStats"));
      eq(rs.size(), 4);
      long[] expected = {10, 20, 30, 60};
      for (int i = 0; i < 4; i++) {
        Map<String, Object> r = obj(rs.get(i));
        eq(r.get("rule"), "R" + (i + 1));
        eq(r.get("index"), big(i + 1));
        eq(r.get("matchCount"), big(expected[i]));
        eq(r.get("satisfiability"), "PROVEN");
        eq(r.get("redundancy"), "REFUTED");
      }
      List<Object> zs = arr(j.get("zoneStats"));
      String[] names = {"Standard", "Heavy", "Express", "Special"};
      for (int i = 0; i < 4; i++) {
        Map<String, Object> z = obj(zs.get(i));
        eq(z.get("zone"), names[i]);
        eq(z.get("matchCount"), big(expected[i]));
        eq(z.get("exclusiveCount"), big(expected[i]));
      }
    });

    // ---- TestSystem
    test("TestSystem: conflicto fragile=true (V/F/F)", () -> {
      SortingSystemSnapshot s = testSystem();
      Map<String, Object> j = report(s, opts(s, 2, true));
      eq(j.get("universeSize"), big(2));
      Map<String, Object> p = obj(j.get("properties"));
      eq(p.get("completeCoverage"), Boolean.TRUE);
      eq(p.get("conflictFree"), Boolean.FALSE);
      eq(p.get("deterministicTotal"), Boolean.FALSE);
      Map<String, Object> m = obj(j.get("metrics"));
      eq(m.get("uncoveredCount"), big(0));
      eq(m.get("uniqueCount"), big(1));
      eq(m.get("conflictCount"), big(1));
      eq(num(m.get("coveragePercent")), 100.0);
      eq(num(m.get("uniquePercent")), 50.0);
      List<Object> cw = arr(j.get("conflictWitnesses"));
      eq(cw.size(), 1);
      Map<String, Object> w = obj(cw.get(0));
      eq(obj(w.get("assignment")).get("fragile"), Boolean.TRUE);
      eq(arr(w.get("matchedRules")), Arrays.<Object>asList("R1", "R2"));
      eq(arr(w.get("destinations")), Arrays.<Object>asList("Special", "Standard"));
      List<Object> cp = arr(j.get("conflictPairs"));
      eq(cp.size(), 1);
      eq(arr(obj(cp.get(0)).get("rules")), Arrays.<Object>asList("R1", "R2"));
      eq(obj(cp.get(0)).get("count"), big(1));
      check(obj(cp.get(0)).get("witness") != null, "el par trae testigo");
    });

    // ---- Sistema sin reglas
    test("Sistema sin reglas: todo sin cobertura, sin diagnosticos de truncamiento con limite suficiente", () -> {
      SortingSystemSnapshot s = attributeDemo();
      Map<String, Object> j = report(s, opts(s, 400, true));
      eq(j.get("universeSize"), big(360));
      Map<String, Object> p = obj(j.get("properties"));
      eq(p.get("completeCoverage"), Boolean.FALSE);
      eq(p.get("conflictFree"), Boolean.TRUE);
      eq(p.get("deterministicTotal"), Boolean.FALSE);
      Map<String, Object> m = obj(j.get("metrics"));
      eq(m.get("uncoveredCount"), big(360));
      eq(m.get("uniqueCount"), big(0));
      eq(num(m.get("coveragePercent")), 0.0);
      eq(arr(j.get("uncoveredWitnesses")).size(), 360);
      check(arr(j.get("ruleStats")).isEmpty(), "ruleStats vacio");
      check(arr(j.get("diagnostics")).isEmpty(), "sin diagnosticos");
      Map<String, Object> first = obj(obj(arr(j.get("uncoveredWitnesses")).get(0)).get("assignment"));
      eq(keys(first), Arrays.asList("weight", "fragile", "kind", "express"));
      eq(first.get("weight"), big(1));
      eq(first.get("fragile"), Boolean.FALSE);
      eq(first.get("kind"), "A");
      eq(first.get("express"), Boolean.FALSE);
    });

    // ---- Limite de testigos 0 / positivo
    test("Limite de testigos 0: conserva conteos y marca truncamiento", () -> {
      SortingSystemSnapshot s = attributeDemo();
      Map<String, Object> j = report(s, new SortingReasoner.Options(s.universeCardinality(), 0));
      eq(obj(j.get("metrics")).get("uncoveredCount"), big(360));
      check(arr(j.get("uncoveredWitnesses")).isEmpty(), "sin testigos");
      check(codes(j).contains("UNCOVERED_WITNESSES_TRUNCATED"), "diagnostico de truncamiento: " + codes(j));
      eq(obj(j.get("properties")).get("completeCoverage"), Boolean.FALSE);
    });

    test("Limite de testigos positivo menor al total: trunca y avisa", () -> {
      SortingSystemSnapshot s = attributeDemo();
      Map<String, Object> j = report(s, new SortingReasoner.Options(s.universeCardinality(), 3));
      eq(arr(j.get("uncoveredWitnesses")).size(), 3);
      eq(obj(j.get("metrics")).get("uncoveredCount"), big(360));
      check(codes(j).contains("UNCOVERED_WITNESSES_TRUNCATED"), "truncamiento");
      check(!codes(j).contains("CONFLICT_WITNESSES_TRUNCATED"), "sin truncamiento de conflictos");
    });

    // ---- R01 / R02
    test("R01: R2 usa weight>=10 -> 119 unicas, 1 conflicto en weight=10, LOCAL, false", () -> {
      SortingSystemSnapshot s = distributionCenter(true, false, false, false);
      Map<String, Object> j = report(s, opts(s, 5, true));
      Map<String, Object> m = obj(j.get("metrics"));
      eq(m.get("uniqueCount"), big(119));
      eq(m.get("uncoveredCount"), big(0));
      eq(m.get("conflictCount"), big(1));
      eq(obj(j.get("properties")).get("conflictFree"), Boolean.FALSE);
      Map<String, Object> w = obj(arr(j.get("conflictWitnesses")).get(0));
      Map<String, Object> a = obj(w.get("assignment"));
      eq(a.get("weight"), big(10));
      eq(a.get("destination"), "LOCAL");
      eq(a.get("fragile"), Boolean.FALSE);
      eq(arr(w.get("matchedRules")), Arrays.<Object>asList("R1", "R2"));
      eq(arr(w.get("destinations")), Arrays.<Object>asList("Standard", "Heavy"));
    });

    test("R02: R3 AND weight<=20 -> 110 unicas, 10 sin cobertura, primer testigo weight=21", () -> {
      SortingSystemSnapshot s = distributionCenter(false, true, false, false);
      Map<String, Object> j = report(s, opts(s, 100, true));
      Map<String, Object> m = obj(j.get("metrics"));
      eq(m.get("uniqueCount"), big(110));
      eq(m.get("uncoveredCount"), big(10));
      eq(m.get("conflictCount"), big(0));
      eq(obj(j.get("properties")).get("completeCoverage"), Boolean.FALSE);
      Map<String, Object> a = obj(obj(arr(j.get("uncoveredWitnesses")).get(0)).get("assignment"));
      eq(a.get("weight"), big(21));
      eq(a.get("destination"), "INTERNATIONAL");
      eq(a.get("fragile"), Boolean.FALSE);
      eq(arr(j.get("uncoveredWitnesses")).size(), 10);
      check(codes(j).isEmpty(), "sin diagnosticos: " + codes(j));
    });

    test("R03: eliminar R4 deja 60 unicas y 60 sin cobertura", () -> {
      SortingSystemSnapshot base = distributionCenter(false, false, false, false);
      SortingSystemSnapshot s = new SortingSystemSnapshot("sys_r03", "R03",
          base.attributes(), base.zones(), base.rules().subList(0, 3));
      Map<String, Object> j = report(s, opts(s, 1, true));
      Map<String, Object> m = obj(j.get("metrics"));
      eq(j.get("evaluatedAssignments"), big(120));
      eq(m.get("uniqueCount"), big(60));
      eq(m.get("uncoveredCount"), big(60));
      eq(m.get("conflictCount"), big(0));
      Map<String, Object> a = obj(obj(arr(j.get("uncoveredWitnesses")).get(0)).get("assignment"));
      eq(a.get("weight"), big(1)); eq(a.get("destination"), "LOCAL"); eq(a.get("fragile"), Boolean.TRUE);
    });

    test("R04: combinar R01 y R02 produce 109 unicas, 10 huecos y 1 conflicto", () -> {
      SortingSystemSnapshot s = distributionCenter(true, true, false, false);
      Map<String, Object> j = report(s, opts(s, 10, true));
      Map<String, Object> m = obj(j.get("metrics"));
      eq(j.get("evaluatedAssignments"), big(120));
      eq(m.get("uniqueCount"), big(109));
      eq(m.get("uncoveredCount"), big(10));
      eq(m.get("conflictCount"), big(1));
    });

    test("R07: sistema sin reglas cubre cero y permanece consistente", () -> {
      SortingSystemSnapshot base = distributionCenter(false, false, false, false);
      SortingSystemSnapshot s = new SortingSystemSnapshot("sys_r07", "R07",
          base.attributes(), base.zones(), Collections.<RuleSpec>emptyList());
      Map<String, Object> j = report(s, opts(s, 1, true));
      Map<String, Object> m = obj(j.get("metrics"));
      eq(j.get("evaluatedAssignments"), big(120));
      eq(m.get("uniqueCount"), big(0)); eq(m.get("uncoveredCount"), big(120)); eq(m.get("conflictCount"), big(0));
      eq(obj(j.get("properties")).get("completeCoverage"), Boolean.FALSE);
      eq(obj(j.get("properties")).get("conflictFree"), Boolean.TRUE);
    });

    test("R08: dominio entero unitario se analiza completamente", () -> {
      SortingSystemSnapshot s = new SortingSystemSnapshot("sys_r08", "R08",
          Arrays.asList(intAttr("weight", "weight", 5, 5)), Arrays.asList(zone("Only")),
          Arrays.asList(new RuleSpec("R1", "R1", cmp(ComparisonOperator.EQ, attr("weight"), Expression.integer(5)), "Only")));
      Map<String, Object> j = report(s, opts(s, 1, true));
      eq(j.get("universeSize"), big(1)); eq(j.get("evaluatedAssignments"), big(1));
      eq(obj(j.get("metrics")).get("uniqueCount"), big(1));
      eq(obj(j.get("properties")).get("deterministicTotal"), Boolean.TRUE);
    });

    test("R12: permutar las reglas no cambia resultados fundamentales", () -> {
      SortingSystemSnapshot base = distributionCenter(true, true, false, false);
      List<RuleSpec> reversed = new ArrayList<>(base.rules());
      Collections.reverse(reversed);
      SortingSystemSnapshot permuted = new SortingSystemSnapshot("sys_r12", "R12",
          base.attributes(), base.zones(), reversed);
      Map<String, Object> original = report(base, opts(base, 10, true));
      Map<String, Object> reordered = report(permuted, opts(permuted, 10, true));
      eq(original.get("universeSize"), reordered.get("universeSize"));
      eq(original.get("evaluatedAssignments"), reordered.get("evaluatedAssignments"));
      eq(original.get("properties"), reordered.get("properties"));
      Map<String, Object> om = obj(original.get("metrics")), rm = obj(reordered.get("metrics"));
      eq(om.get("uniqueCount"), rm.get("uniqueCount"));
      eq(om.get("uncoveredCount"), rm.get("uncoveredCount"));
      eq(om.get("conflictCount"), rm.get("conflictCount"));
    });

    test("R14: cada regla que aporta destino unico dentro del conflicto no es redundante", () -> {
      SortingSystemSnapshot s = distributionCenter(true, false, false, false);
      Map<String, Object> j = report(s, opts(s, 10, true));
      List<Object> stats = arr(j.get("ruleStats"));
      eq(obj(stats.get(0)).get("redundancy"), "REFUTED");
      eq(obj(stats.get(1)).get("redundancy"), "REFUTED");
      eq(obj(j.get("properties")).get("conflictFree"), Boolean.FALSE);
      eq(obj(j.get("properties")).get("deterministicTotal"), Boolean.FALSE);
    });

    test("R05/R06: duplicada y regla insatisfacible aparecen como redundantes/insatisfacible", () -> {
      SortingSystemSnapshot s = distributionCenter(false, false, true, true);
      Map<String, Object> j = report(s, opts(s, 5, true));
      List<Object> red = arr(j.get("redundantRules"));
      check(red.contains("R1") && red.contains("R1copy") && red.contains("R5"), "redundantes: " + red);
      eq(arr(j.get("unsatisfiableRules")), Arrays.<Object>asList("R5"));
      Map<String, Object> m = obj(j.get("metrics"));
      eq(m.get("uniqueCount"), big(120));
      eq(m.get("conflictCount"), big(0));
    });

    // ---- Analisis parcial
    test("Presupuesto insuficiente: LIMIT_EXCEEDED, propiedades null, tasas solo de explorados", () -> {
      SortingSystemSnapshot s = distributionCenter(false, false, false, false);
      Map<String, Object> j = report(s, new SortingReasoner.Options(BigInteger.valueOf(30), 2));
      eq(j.get("status"), "LIMIT_EXCEEDED");
      eq(j.get("universeSize"), big(120));
      eq(j.get("evaluatedAssignments"), big(30));
      Map<String, Object> p = obj(j.get("properties"));
      check(p.containsKey("completeCoverage") && p.get("completeCoverage") == null, "coverage null");
      check(p.get("conflictFree") == null && p.get("deterministicTotal") == null, "propiedades null");
      Map<String, Object> st = obj(j.get("propertyStates"));
      eq(st.get("completeCoverage"), "UNKNOWN");
      eq(st.get("conflictFree"), "UNKNOWN");
      Map<String, Object> m = obj(j.get("metrics"));
      check(m.get("coveragePercent") == null && m.get("uniquePercent") == null, "porcentajes universales null");
      eq(m.get("coverageDenominator"), big(30));
      eq(num(m.get("coveragePercentOfExplored")), 100.0);
      eq(obj(j.get("analysis")).get("statisticsPartial"), Boolean.TRUE);
      check(codes(j).contains("PARTIAL_ANALYSIS") && codes(j).contains("PARTIAL_STATISTICS"), "codigos: " + codes(j));
    });

    test("Parcial con refutacion: booleano null pero propertyStates conserva REFUTED y el testigo", () -> {
      SortingSystemSnapshot s = distributionCenter(true, false, false, false);
      // R01 tiene un conflicto en weight=10; exploramos lo suficiente para verlo pero no todo
      Map<String, Object> j = report(s, new SortingReasoner.Options(BigInteger.valueOf(60), 2));
      eq(j.get("status"), "LIMIT_EXCEEDED");
      eq(obj(j.get("properties")).get("conflictFree"), null);
      eq(obj(j.get("propertyStates")).get("conflictFree"), "REFUTED");
      eq(obj(j.get("propertyStates")).get("deterministicTotal"), "REFUTED");
      eq(arr(j.get("conflictWitnesses")).size(), 1);
    });

    test("Presupuesto 0: denominador cero explicito", () -> {
      SortingSystemSnapshot s = distributionCenter(false, false, false, false);
      Map<String, Object> j = report(s, new SortingReasoner.Options(BigInteger.ZERO, 2));
      eq(j.get("status"), "LIMIT_EXCEEDED");
      eq(j.get("evaluatedAssignments"), big(0));
      eq(obj(j.get("metrics")).get("coverageDenominator"), big(0));
      eq(num(obj(j.get("metrics")).get("coveragePercentOfExplored")), 0.0);
    });

    test("Cancelacion y plazo: estados CANCELLED y TIME_LIMIT", () -> {
      SortingSystemSnapshot s = distributionCenter(false, false, false, false);
      Map<String, Object> c = report(s, new SortingReasoner.Options(s.universeCardinality(), 2, true,
          () -> true, 0L, TimeUnit.NANOSECONDS));
      eq(c.get("status"), "CANCELLED");
      eq(obj(c.get("properties")).get("completeCoverage"), null);
      Map<String, Object> t = report(s, new SortingReasoner.Options(s.universeCardinality(), 2, true,
          null, 1L, TimeUnit.NANOSECONDS));
      eq(t.get("status"), "TIME_LIMIT");
      eq(obj(t.get("analysis")).get("completionReason"), "TIME_LIMIT");
      eq(obj(obj(t.get("analysis")).get("timeout")).get("value"), big(1));
      eq(obj(obj(t.get("analysis")).get("timeout")).get("unit"), "NANOSECONDS");
    });

    test("Timeout serializado desde Options en completos, parciales y deshabilitados", () -> {
      SortingSystemSnapshot s = distributionCenter(false, false, false, false);
      SortingReasoner.Options configured = new SortingReasoner.Options(s.universeCardinality(), 2,
          true, null, 50L, TimeUnit.SECONDS);
      Map<String, Object> complete = report(s, configured);
      Map<String, Object> ca = obj(complete.get("analysis"));
      eq(obj(ca.get("timeout")).get("value"), big(50));
      eq(obj(ca.get("timeout")).get("unit"), "SECONDS");
      eq(ca.get("completionReason"), "COMPLETE");
      eq(ca.get("statisticsPartial"), Boolean.FALSE);

      SortingReasoner.Options partialOptions = new SortingReasoner.Options(BigInteger.TEN, 2,
          true, null, 50L, TimeUnit.SECONDS);
      Map<String, Object> partial = report(s, partialOptions);
      Map<String, Object> pa = obj(partial.get("analysis"));
      eq(partial.get("status"), "LIMIT_EXCEEDED");
      eq(obj(pa.get("timeout")).get("value"), big(50));
      eq(obj(pa.get("timeout")).get("unit"), "SECONDS");
      eq(pa.get("completionReason"), "ASSIGNMENT_BUDGET");
      eq(pa.get("statisticsPartial"), Boolean.TRUE);

      SortingReasoner.Options disabledOptions = new SortingReasoner.Options(s.universeCardinality(), 2,
          true, null, 0L, TimeUnit.MILLISECONDS);
      Map<String, Object> disabled = report(s, disabledOptions);
      Map<String, Object> da = obj(disabled.get("analysis"));
      eq(obj(da.get("timeout")).get("value"), big(0));
      eq(obj(da.get("timeout")).get("unit"), "MILLISECONDS");
      eq(da.get("completionReason"), "COMPLETE");
      eq(da.get("statisticsPartial"), Boolean.FALSE);
    });

    test("Sin matriz de pares: las claves de pares estan ausentes (ausencia != cero)", () -> {
      SortingSystemSnapshot s = distributionCenter(false, false, false, false);
      Map<String, Object> j = report(s, new SortingReasoner.Options(s.universeCardinality(), 2, false,
          null, 0L, TimeUnit.NANOSECONDS));
      check(!j.containsKey("conflictPairs") && !j.containsKey("overlapPairs"), "pares ausentes");
      eq(obj(j.get("analysis")).get("pairStatistics"), Boolean.FALSE);
    });

    // ---- Numeros
    test("Contadores enormes: digitos exactos y aviso de rango", () -> {
      List<AttributeDeclaration> at = new ArrayList<>();
      at.add(intAttr("a", "a", Long.MIN_VALUE, Long.MAX_VALUE));
      at.add(intAttr("b", "b", Long.MIN_VALUE, Long.MAX_VALUE));
      SortingSystemSnapshot s = new SortingSystemSnapshot("big", "Big", at,
          Arrays.asList(zone("Z")), Collections.<RuleSpec>emptyList());
      BigInteger expected = new BigInteger("340282366920938463463374607431768211456"); // 2^128
      Map<String, Object> j = report(s, new SortingReasoner.Options(BigInteger.valueOf(3), 0));
      eq(j.get("universeSize"), expected);
      eq(obj(j.get("analysis")).get("universeSizeDecimal"), expected.toString());
      eq(obj(j.get("analysis")).get("exceedsInteroperableRange"), Boolean.TRUE);
      check(codes(j).contains("NUMBER_EXCEEDS_INTEROPERABLE_RANGE"), "aviso de rango");
      eq(j.get("status"), "LIMIT_EXCEEDED");
    });

    test("Valores enteros de testigos fuera de 2^53 se conservan exactos", () -> {
      List<AttributeDeclaration> at = Arrays.asList(intAttr("x", "x", Long.MAX_VALUE - 1, Long.MAX_VALUE));
      SortingSystemSnapshot s = new SortingSystemSnapshot("e", "Edge", at, Arrays.asList(zone("Z")),
          Collections.<RuleSpec>emptyList());
      Map<String, Object> j = report(s, opts(s, 5, true));
      Map<String, Object> a = obj(obj(arr(j.get("uncoveredWitnesses")).get(0)).get("assignment"));
      eq(a.get("x"), BigInteger.valueOf(Long.MAX_VALUE - 1));
      eq(obj(j.get("analysis")).get("exceedsInteroperableRange"), Boolean.TRUE);
    });

    test("Universo gigante (20 atributos) produce JSON valido sin NaN/Infinity", () -> {
      List<AttributeDeclaration> at = new ArrayList<>();
      for (int i = 0; i < 20; i++) {
        at.add(intAttr("a" + i, "a" + i, Long.MIN_VALUE, Long.MAX_VALUE));
      }
      SortingSystemSnapshot s = new SortingSystemSnapshot("g", "Giant", at, Arrays.asList(zone("Z")),
          Collections.<RuleSpec>emptyList());
      String json = ReportSerializer.serialize(s, new SortingReasoner.Options(BigInteger.valueOf(2), 0),
          SortingReasoner.analyze(s, new SortingReasoner.Options(BigInteger.valueOf(2), 0)));
      Map<String, Object> j = obj(Json.parse(json));
      check(big(j.get("universeSize")).toString().length() > 300, "universo > 300 digitos");
      check(!json.contains("NaN") && !json.contains("Infinity"), "sin NaN/Infinity");
    });

    // ---- Escape y UTF-8
    // Los nombres del snapshot real son identificadores ([A-Za-z_][A-Za-z0-9_]*), asi que el escape
    // se prueba directamente sobre escapeJson, que es la funcion que usa todo texto del informe.
    test("escapeJson: comillas, barra, saltos, controles, tildes, emoji y U+2028 sobreviven al parser", () -> {
      String nasty = "Sis \"q\" \\ barra\n\r\t\b\f\u0001\u001f \u00f1\u00e1 \uD83D\uDE00 \u2028\u2029 fin";
      String json = "\"" + ReportSerializer.escapeJson(nasty) + "\"";
      eq(Json.parse(json), nasty);
      check(json.indexOf('\n') < 0 && json.indexOf('\r') < 0 && json.indexOf('\t') < 0, "sin controles crudos");
      check(json.indexOf('\u2028') < 0 && json.indexOf('\u2029') < 0, "U+2028/U+2029 escapados");
      check(json.indexOf('\u0001') < 0, "control U+0001 escapado");
      check(json.contains("\u00f1\u00e1"), "tildes conservadas como UTF-8 (no se escapan)");
    });

    test("escapeJson: sustituto huerfano se escapa y el resultado es UTF-8 valido", () -> {
      String lone = "a\uD800b\uDC00c";
      String esc = ReportSerializer.escapeJson(lone);
      check(esc.indexOf('\uD800') < 0 && esc.indexOf('\uDC00') < 0, "sin sustitutos crudos");
      eq(Json.parse("\"" + esc + "\""), lone);
      eq(new String(esc.getBytes(StandardCharsets.UTF_8), StandardCharsets.UTF_8), esc);
    });

    test("escapeJson: texto vacio y rechazo de null", () -> {
      eq(ReportSerializer.escapeJson(""), "");
      rejects(() -> ReportSerializer.escapeJson(null));
    });

    test("Nombres validos con guiones bajos y digitos se serializan tal cual", () -> {
      List<AttributeDeclaration> at = Arrays.asList(
          new AttributeDeclaration("w", "peso_kg2", new ClosedIntegerDomain(1, 2)));
      SortingSystemSnapshot s = new SortingSystemSnapshot("n", "Sys_Nombre1", at,
          Arrays.asList(new ZoneSpec("z", "Zona_1")), Collections.<RuleSpec>emptyList());
      Map<String, Object> j = report(s, opts(s, 5, true));
      eq(j.get("system"), "Sys_Nombre1");
      Map<String, Object> a = obj(obj(arr(j.get("uncoveredWitnesses")).get(0)).get("assignment"));
      eq(a.get("peso_kg2"), big(1));
      eq(obj(arr(j.get("zoneStats")).get(0)).get("zone"), "Zona_1");
    });

    // ---- Reproducibilidad y forma
    test("Reproducibilidad: mismas entradas => texto identico, tambien entre snapshots equivalentes", () -> {
      SortingSystemSnapshot s1 = distributionCenter(true, true, false, false);
      SortingSystemSnapshot s2 = distributionCenter(true, true, false, false);
      SortingReasoner.Options o = new SortingReasoner.Options(BigInteger.valueOf(200), 5);
      String a = ReportSerializer.serialize(s1, o, SortingReasoner.analyze(s1, o));
      String b = ReportSerializer.serialize(s1, o, SortingReasoner.analyze(s1, o));
      String c = ReportSerializer.serialize(s2, o, SortingReasoner.analyze(s2, o));
      eq(a, b);
      eq(a, c);
    });

    test("Forma: termina en salto de linea, solo \\n, sin claves duplicadas", () -> {
      SortingSystemSnapshot s = testSystem();
      String json = ReportSerializer.serialize(s, opts(s, 2, true), SortingReasoner.analyze(s, opts(s, 2, true)));
      check(json.endsWith("}\n"), "termina en }\\n");
      check(json.indexOf('\r') < 0, "sin \\r");
      Json.parse(json); // el parser rechaza claves duplicadas
    });

    // ---- Invariantes sobre varios sistemas
    test("Invariantes: explorados = unicas + sin clasificar + conflictivas; coherencia propiedades/conteos", () -> {
      List<SortingSystemSnapshot> all = Arrays.asList(
          distributionCenter(false, false, false, false), distributionCenter(true, false, false, false),
          distributionCenter(false, true, false, false), distributionCenter(true, true, false, false),
          testSystem(), attributeDemo());
      for (SortingSystemSnapshot s : all) {
        Map<String, Object> j = report(s, opts(s, 5, true));
        Map<String, Object> m = obj(j.get("metrics"));
        BigInteger sum = big(m.get("uniqueCount")).add(big(m.get("uncoveredCount"))).add(big(m.get("conflictCount")));
        eq(sum, big(j.get("evaluatedAssignments")));
        eq(big(j.get("evaluatedAssignments")), big(j.get("universeSize")));
        Map<String, Object> p = obj(j.get("properties"));
        eq(p.get("completeCoverage"), Boolean.valueOf(big(m.get("uncoveredCount")).signum() == 0));
        eq(p.get("conflictFree"), Boolean.valueOf(big(m.get("conflictCount")).signum() == 0));
        eq(p.get("deterministicTotal"), Boolean.valueOf(
            big(m.get("uncoveredCount")).signum() == 0 && big(m.get("conflictCount")).signum() == 0));
        double cp = num(m.get("coveragePercent"));
        check(cp >= 0.0 && cp <= 100.0, "porcentaje en [0,100]");
      }
    });

    test("Argumentos nulos rechazados", () -> {
      SortingSystemSnapshot s = testSystem();
      SortingReasoner.Options o = opts(s, 2, true);
      SortingReasoner.Result r = SortingReasoner.analyze(s, o);
      rejects(() -> ReportSerializer.serialize(null, o, r));
      rejects(() -> ReportSerializer.serialize(s, null, r));
      rejects(() -> ReportSerializer.serialize(s, o, null));
    });

    System.out.println("TOTAL=" + total + " FAILED=" + failed);
    if (failed > 0) {
      System.exit(1);
    }
  }

  // =====================================================================
  // Fixtures
  // =====================================================================

  private static EnumValueSpec ev(String owner, String id, String name) {
    return new EnumValueSpec(owner, id, name);
  }

  private static AttributeDeclaration intAttr(String id, String name, long lo, long hi) {
    return new AttributeDeclaration(id, name, new ClosedIntegerDomain(lo, hi));
  }

  private static AttributeDeclaration boolAttr(String id, String name) {
    return new AttributeDeclaration(id, name, new BooleanDomain());
  }

  private static ZoneSpec zone(String name) {
    return new ZoneSpec(name, name);
  }

  private static Expression attr(String id) {
    return Expression.attribute(id);
  }

  private static Expression cmp(ComparisonOperator op, Expression l, Expression r) {
    return Expression.compare(op, l, r);
  }

  private static Expression and(Expression l, Expression r) {
    return Expression.logical(LogicalOperator.AND, l, r);
  }

  /**
   * DistributionCenter. r01: R2 usa weight>=10. r02: R3 agrega weight<=20.
   * dupR1: agrega R1copy (igual a R1). unsat: agrega R5 = weight>30 -> Heavy.
   */
  private static SortingSystemSnapshot distributionCenter(boolean r01, boolean r02, boolean dupR1, boolean unsat) {
    EnumValueSpec local = ev("destination", "local", "LOCAL");
    EnumValueSpec intl = ev("destination", "intl", "INTERNATIONAL");
    List<AttributeDeclaration> at = Arrays.asList(
        intAttr("weight", "weight", 1, 30),
        boolAttr("fragile", "fragile"),
        new AttributeDeclaration("destination", "destination", new EnumDomain("destination", Arrays.asList(local, intl))));
    Expression notFragile = Expression.not(attr("fragile"));
    Expression isLocal = cmp(ComparisonOperator.EQ, attr("destination"), Expression.enumLiteral(local));
    Expression isIntl = cmp(ComparisonOperator.EQ, attr("destination"), Expression.enumLiteral(intl));
    Expression r1 = and(and(cmp(ComparisonOperator.LE, attr("weight"), Expression.integer(10)), notFragile), isLocal);
    Expression r2 = and(and(cmp(r01 ? ComparisonOperator.GE : ComparisonOperator.GT, attr("weight"),
        Expression.integer(10)), notFragile), isLocal);
    Expression r3 = and(notFragile, isIntl);
    if (r02) {
      r3 = and(r3, cmp(ComparisonOperator.LE, attr("weight"), Expression.integer(20)));
    }
    Expression r4 = attr("fragile");
    List<RuleSpec> rules = new ArrayList<>();
    rules.add(new RuleSpec("R1", "R1", r1, "Standard"));
    rules.add(new RuleSpec("R2", "R2", r2, "Heavy"));
    rules.add(new RuleSpec("R3", "R3", r3, "Express"));
    rules.add(new RuleSpec("R4", "R4", r4, "Special"));
    if (dupR1) {
      rules.add(new RuleSpec("R1copy", "R1copy", r1, "Standard"));
    }
    if (unsat) {
      rules.add(new RuleSpec("R5", "R5", cmp(ComparisonOperator.GT, attr("weight"), Expression.integer(30)), "Heavy"));
    }
    return new SortingSystemSnapshot("sys_dc", "DistributionCenter", at,
        Arrays.asList(zone("Standard"), zone("Heavy"), zone("Express"), zone("Special")), rules);
  }

  private static SortingSystemSnapshot testSystem() {
    return new SortingSystemSnapshot("sys_ts", "TestSystem", Arrays.asList(boolAttr("fragile", "fragile")),
        Arrays.asList(zone("Standard"), zone("Special")),
        Arrays.asList(new RuleSpec("R1", "R1", attr("fragile"), "Special"),
            new RuleSpec("R2", "R2", Expression.bool(true), "Standard")));
  }

  private static SortingSystemSnapshot attributeDemo() {
    List<AttributeDeclaration> at = Arrays.asList(
        intAttr("weight", "weight", 1, 30),
        boolAttr("fragile", "fragile"),
        new AttributeDeclaration("kind", "kind", new EnumDomain("kind",
            Arrays.asList(ev("kind", "a", "A"), ev("kind", "b", "B"), ev("kind", "c", "C")))),
        boolAttr("express", "express"));
    return new SortingSystemSnapshot("sys_ad", "AttributeDemo", at, Arrays.asList(zone("Standard")),
        Collections.<RuleSpec>emptyList());
  }

  private static SortingReasoner.Options opts(SortingSystemSnapshot s, int witnesses, boolean matrix) {
    return new SortingReasoner.Options(s.universeCardinality(), witnesses, matrix, null, 0L, TimeUnit.NANOSECONDS);
  }

  private static Map<String, Object> report(SortingSystemSnapshot s, SortingReasoner.Options o) {
    SortingReasoner.Result r = SortingReasoner.analyze(s, o);
    return obj(Json.parse(ReportSerializer.serialize(s, o, r)));
  }

  // =====================================================================
  // Utilidades de prueba
  // =====================================================================

  private interface Body {
    void run() throws Exception;
  }

  private static void test(String name, Body body) {
    total++;
    try {
      body.run();
      System.out.println("PASS " + name);
    } catch (Throwable t) {
      failed++;
      System.out.println("FAIL " + name + " -> " + t);
    }
  }

  private static void check(boolean cond, String msg) {
    if (!cond) {
      throw new AssertionError(msg);
    }
  }

  private static void eq(Object actual, Object expected) {
    if (actual == null ? expected != null : !actual.equals(expected)) {
      throw new AssertionError("esperado <" + expected + "> pero fue <" + actual + ">");
    }
  }

  private static void eq(double actual, double expected) {
    if (Math.abs(actual - expected) > 1e-9) {
      throw new AssertionError("esperado " + expected + " pero fue " + actual);
    }
  }

  private static void rejects(Body body) throws Exception {
    try {
      body.run();
    } catch (IllegalArgumentException expected) {
      return;
    }
    throw new AssertionError("debio lanzar IllegalArgumentException");
  }

  private static BigInteger big(long v) {
    return BigInteger.valueOf(v);
  }

  private static BigInteger big(Object o) {
    if (!(o instanceof BigInteger)) {
      throw new AssertionError("se esperaba entero JSON, no " + o);
    }
    return (BigInteger) o;
  }

  private static double num(Object o) {
    if (o instanceof BigDecimal) {
      return ((BigDecimal) o).doubleValue();
    }
    if (o instanceof BigInteger) {
      throw new AssertionError("se esperaba decimal (con punto), no entero: " + o);
    }
    throw new AssertionError("se esperaba numero, no " + o);
  }

  @SuppressWarnings("unchecked")
  private static Map<String, Object> obj(Object o) {
    if (!(o instanceof Map)) {
      throw new AssertionError("se esperaba objeto JSON, no " + o);
    }
    return (Map<String, Object>) o;
  }

  @SuppressWarnings("unchecked")
  private static List<Object> arr(Object o) {
    if (!(o instanceof List)) {
      throw new AssertionError("se esperaba arreglo JSON, no " + o);
    }
    return (List<Object>) o;
  }

  private static List<String> keys(Map<String, Object> m) {
    return new ArrayList<>(m.keySet());
  }

  private static List<String> codes(Map<String, Object> j) {
    List<String> out = new ArrayList<>();
    for (Object d : arr(j.get("diagnostics"))) {
      out.add((String) obj(d).get("code"));
    }
    return out;
  }

  // =====================================================================
  // Parser JSON estricto (RFC 8259), sin dependencias
  // =====================================================================

  private static final class Json {
    private final String s;
    private int pos = 0;

    private Json(String s) {
      this.s = s;
    }

    static Object parse(String text) {
      Json p = new Json(text);
      p.skipWs();
      Object v = p.value();
      p.skipWs();
      if (p.pos != p.s.length()) {
        throw p.error("contenido tras el valor");
      }
      return v;
    }

    private RuntimeException error(String msg) {
      return new IllegalStateException("JSON invalido en " + pos + ": " + msg);
    }

    private void skipWs() {
      while (pos < s.length()) {
        char c = s.charAt(pos);
        if (c == ' ' || c == '\n' || c == '\t' || c == '\r') {
          pos++;
        } else {
          break;
        }
      }
    }

    private Object value() {
      if (pos >= s.length()) {
        throw error("fin inesperado");
      }
      char c = s.charAt(pos);
      if (c == '{') {
        return object();
      }
      if (c == '[') {
        return array();
      }
      if (c == '"') {
        return string();
      }
      if (s.startsWith("true", pos)) {
        pos += 4;
        return Boolean.TRUE;
      }
      if (s.startsWith("false", pos)) {
        pos += 5;
        return Boolean.FALSE;
      }
      if (s.startsWith("null", pos)) {
        pos += 4;
        return null;
      }
      return number();
    }

    private Map<String, Object> object() {
      Map<String, Object> m = new LinkedHashMap<>();
      pos++;
      skipWs();
      if (s.charAt(pos) == '}') {
        pos++;
        return m;
      }
      while (true) {
        skipWs();
        if (pos >= s.length() || s.charAt(pos) != '"') {
          throw error("se esperaba clave");
        }
        String k = string();
        skipWs();
        if (pos >= s.length() || s.charAt(pos) != ':') {
          throw error("se esperaba ':'");
        }
        pos++;
        skipWs();
        Object v = value();
        if (m.containsKey(k)) {
          throw error("clave duplicada: " + k);
        }
        m.put(k, v);
        skipWs();
        char c = pos < s.length() ? s.charAt(pos) : '\0';
        if (c == ',') {
          pos++;
        } else if (c == '}') {
          pos++;
          return m;
        } else {
          throw error("se esperaba ',' o '}'");
        }
      }
    }

    private List<Object> array() {
      List<Object> l = new ArrayList<>();
      pos++;
      skipWs();
      if (s.charAt(pos) == ']') {
        pos++;
        return l;
      }
      while (true) {
        skipWs();
        l.add(value());
        skipWs();
        char c = pos < s.length() ? s.charAt(pos) : '\0';
        if (c == ',') {
          pos++;
        } else if (c == ']') {
          pos++;
          return l;
        } else {
          throw error("se esperaba ',' o ']'");
        }
      }
    }

    private String string() {
      StringBuilder sb = new StringBuilder();
      pos++;
      while (true) {
        if (pos >= s.length()) {
          throw error("cadena sin cerrar");
        }
        char c = s.charAt(pos++);
        if (c == '"') {
          return sb.toString();
        }
        if (c < 0x20) {
          throw error("caracter de control sin escapar");
        }
        if (c != '\\') {
          sb.append(c);
          continue;
        }
        char e = s.charAt(pos++);
        switch (e) {
          case '"': sb.append('"'); break;
          case '\\': sb.append('\\'); break;
          case '/': sb.append('/'); break;
          case 'b': sb.append('\b'); break;
          case 'f': sb.append('\f'); break;
          case 'n': sb.append('\n'); break;
          case 'r': sb.append('\r'); break;
          case 't': sb.append('\t'); break;
          case 'u':
            sb.append((char) Integer.parseInt(s.substring(pos, pos + 4), 16));
            pos += 4;
            break;
          default:
            throw error("escape invalido");
        }
      }
    }

    private Object number() {
      int start = pos;
      if (pos < s.length() && s.charAt(pos) == '-') {
        pos++;
      }
      if (pos >= s.length() || !Character.isDigit(s.charAt(pos))) {
        throw error("valor no reconocido");
      }
      if (s.charAt(pos) == '0') {
        pos++;
        if (pos < s.length() && Character.isDigit(s.charAt(pos))) {
          throw error("cero a la izquierda");
        }
      } else {
        while (pos < s.length() && Character.isDigit(s.charAt(pos))) {
          pos++;
        }
      }
      boolean frac = false;
      if (pos < s.length() && s.charAt(pos) == '.') {
        frac = true;
        pos++;
        int d = pos;
        while (pos < s.length() && Character.isDigit(s.charAt(pos))) {
          pos++;
        }
        if (d == pos) {
          throw error("fraccion vacia");
        }
      }
      if (pos < s.length() && (s.charAt(pos) == 'e' || s.charAt(pos) == 'E')) {
        frac = true;
        pos++;
        if (pos < s.length() && (s.charAt(pos) == '+' || s.charAt(pos) == '-')) {
          pos++;
        }
        int d = pos;
        while (pos < s.length() && Character.isDigit(s.charAt(pos))) {
          pos++;
        }
        if (d == pos) {
          throw error("exponente vacio");
        }
      }
      String t = s.substring(start, pos);
      return frac ? (Object) new BigDecimal(t) : (Object) new BigInteger(t);
    }
  }
}
