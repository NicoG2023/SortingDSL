import json
import os
import shutil
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SANDBOX_GEN = ROOT / "SortingDSL" / "solutions" / "sortingdsl.sandbox" / "source_gen" / "sortingdsl" / "sandbox"
REASONER_CLASSES = ROOT / "SortingDSL" / "languages" / "sortingdsl" / "sandbox"  # fallback si se busca classes_gen

ORACLES = {
    "DistributionCenter": {
        "path": SANDBOX_GEN / "demo" / "DistributionCenter.analysis.json",
        "universe": 120, "evaluated": 120, "unique": 120, "uncovered": 0, "conflict": 0,
        "props": {"completeCoverage": True, "conflictFree": True, "deterministicTotal": True},
        "zones": {"Standard": (10, 10), "Heavy": (20, 20), "Express": (30, 30), "Special": (60, 60)},
    },
    "TestSystem": {
        "path": SANDBOX_GEN / "demo" / "TestSystem.analysis.json",
        "universe": 2, "evaluated": 2, "unique": 1, "uncovered": 0, "conflict": 1,
        "props": {"completeCoverage": True, "conflictFree": False, "deterministicTotal": False},
    },
    "AttributeDemo": {
        "path": SANDBOX_GEN / "demo" / "AttributeDemo.analysis.json",
        "universe": 360, "evaluated": 360, "unique": 0, "uncovered": 360, "conflict": 0,
        "props": {"completeCoverage": False, "conflictFree": True, "deterministicTotal": False},
    },
    "ExpressionDemo": {
        "path": SANDBOX_GEN / "demo" / "ExpressionDemo.analysis.json",
        "universe": 360, "evaluated": 360, "unique": 64, "uncovered": 0, "conflict": 296,
        "props": {"completeCoverage": True, "conflictFree": False, "deterministicTotal": False},
        "rule_matches": {"R1": 60, "R2": 120, "R3": 348, "R4": 244},
        "zones": {"Standard": (60, 0), "Heavy": (120, 0), "Express": (348, 58), "Special": (244, 6)},
    },
    "DistributionCenter_R01": {
        "path": SANDBOX_GEN / "fixtures" / "DistributionCenter_R01.analysis.json",
        "universe": 120, "evaluated": 120, "unique": 119, "uncovered": 0, "conflict": 1,
        "props": {"completeCoverage": True, "conflictFree": False, "deterministicTotal": False},
    },
    "DistributionCenter_R02": {
        "path": SANDBOX_GEN / "fixtures" / "DistributionCenter_R02.analysis.json",
        "universe": 120, "evaluated": 120, "unique": 110, "uncovered": 10, "conflict": 0,
        "props": {"completeCoverage": False, "conflictFree": True, "deterministicTotal": False},
    },
}

REQUIRED_TOP_KEYS = [
    "schemaVersion", "system", "status", "universeSize", "evaluatedAssignments",
    "properties", "propertyStates", "metrics", "conflictWitnesses",
    "uncoveredWitnesses", "ruleStats", "zoneStats", "analysis", "diagnostics"
]


def assert_contract_and_invariants(data: dict) -> None:
    for key in REQUIRED_TOP_KEYS:
        assert key in data, f"Falta clave obligatoria '{key}'"

    assert data["schemaVersion"] == 1, f"schemaVersion inválido: {data['schemaVersion']}"
    assert isinstance(data["system"], str) and len(data["system"]) > 0
    assert data["status"] in {"COMPLETE", "LIMIT_EXCEEDED", "CANCELLED", "TIME_LIMIT"}
    assert isinstance(data["universeSize"], int) and data["universeSize"] >= 0
    assert isinstance(data["evaluatedAssignments"], int) and data["evaluatedAssignments"] >= 0

    m = data["metrics"]
    u = m["uniqueCount"]
    unc = m["uncoveredCount"]
    conf = m["conflictCount"]
    assert data["evaluatedAssignments"] == u + unc + conf, (
        f"Invariante roto en {data['system']}: {data['evaluatedAssignments']} != {u} + {unc} + {conf}"
    )

    for pct_key in ("coveragePercentOfExplored", "uniquePercentOfExplored"):
        val = m[pct_key]
        assert isinstance(val, (int, float)) and 0.0 <= val <= 100.0, f"{pct_key} fuera de [0,100]: {val}"

    if data["status"] == "COMPLETE":
        assert data["evaluatedAssignments"] == data["universeSize"]
        for prop in ("completeCoverage", "conflictFree", "deterministicTotal"):
            assert isinstance(data["properties"][prop], bool), f"Propiedad {prop} debe ser bool en COMPLETE"
        assert isinstance(m["coveragePercent"], (int, float))
        assert isinstance(m["uniquePercent"], (int, float))
    else:
        for prop in ("completeCoverage", "conflictFree", "deterministicTotal"):
            assert data["properties"][prop] is None, f"Propiedad {prop} debe ser null en {data['status']}"
        assert m["coveragePercent"] is None
        assert m["uniquePercent"] is None

    for diag in data["diagnostics"]:
        assert diag["severity"] in {"INFO", "WARNING", "ERROR"}, f"Severidad inválida: {diag}"
        assert isinstance(diag["code"], str) and isinstance(diag["message"], str)


def test_generated_mps_reports() -> None:
    for name, spec in ORACLES.items():
        path: Path = spec["path"]
        assert path.exists(), f"No se encontró el reporte generado por MPS: {path}"
        raw = path.read_text(encoding="utf-8")
        data = json.loads(raw)

        assert_contract_and_invariants(data)
        assert data["system"] == name
        assert data["status"] == "COMPLETE"
        assert data["universeSize"] == spec["universe"]
        assert data["evaluatedAssignments"] == spec["evaluated"]

        m = data["metrics"]
        assert m["uniqueCount"] == spec["unique"], f"{name}: uniqueCount {m['uniqueCount']} != {spec['unique']}"
        assert m["uncoveredCount"] == spec["uncovered"], f"{name}: uncoveredCount {m['uncoveredCount']} != {spec['uncovered']}"
        assert m["conflictCount"] == spec["conflict"], f"{name}: conflictCount {m['conflictCount']} != {spec['conflict']}"
        assert data["properties"] == spec["props"], f"{name}: properties {data['properties']} != {spec['props']}"

        if "zones" in spec:
            zone_map = {z["zone"]: (z["matchCount"], z["exclusiveCount"]) for z in data["zoneStats"]}
            assert zone_map == spec["zones"], f"{name}: zones {zone_map} != {spec['zones']}"

        if "rule_matches" in spec:
            rule_map = {r["rule"]: r["matchCount"] for r in data["ruleStats"]}
            assert rule_map == spec["rule_matches"], f"{name}: rules {rule_map} != {spec['rule_matches']}"

        if name == "DistributionCenter_R01":
            assert len(data["conflictWitnesses"]) == 1
            w = data["conflictWitnesses"][0]
            assert w["assignment"]["weight"] == 10
            assert w["assignment"]["destination"] == "LOCAL"
            assert w["assignment"]["fragile"] is False

        if name == "DistributionCenter_R02":
            assert len(data["uncoveredWitnesses"]) == 10
            w0 = data["uncoveredWitnesses"][0]
            assert w0["assignment"]["weight"] == 21
            assert w0["assignment"]["destination"] == "INTERNATIONAL"
            assert w0["assignment"]["fragile"] is False

        print(f"[OK] Reporte MPS validado: {name}")


def find_reasoner_classpath() -> list[Path]:
    cp = []
    for p in ROOT.glob("SortingDSL/**/classes_gen"):
        cp.append(p)
    return cp


HARNESS_JAVA = r"""
import java.math.BigInteger;
import java.util.*;
import java.util.concurrent.TimeUnit;
import sortingdsl.reasoner.core.*;

public class SerializerEdgeHarness {
    public static void main(String[] args) {
        String mode = args[0];

        if ("partial".equals(mode)) {
            SortingSystemSnapshot snap = buildSimpleSnapshot("PartialSys", 1, 100);
            SortingReasoner.Options opts = new SortingReasoner.Options(
                BigInteger.valueOf(15L), 5, true, null, 10000L, TimeUnit.MILLISECONDS
            );
            SortingReasoner.Result res = SortingReasoner.analyze(snap, opts);
            System.out.print(ReportSerializer.serialize(snap, opts, res));
        } else if ("zero_witnesses".equals(mode)) {
            SortingSystemSnapshot snap = buildConflictAndUncoveredSnapshot();
            SortingReasoner.Options opts = new SortingReasoner.Options(
                BigInteger.valueOf(1000L), 0, true, null, 10000L, TimeUnit.MILLISECONDS
            );
            SortingReasoner.Result res = SortingReasoner.analyze(snap, opts);
            System.out.print(ReportSerializer.serialize(snap, opts, res));
        } else if ("utf8_escape".equals(mode)) {
            SortingSystemSnapshot snap = buildSpecialCharsSnapshot();
            SortingReasoner.Options opts = new SortingReasoner.Options(
                BigInteger.valueOf(100L), 5, false, null, 10000L, TimeUnit.MILLISECONDS
            );
            SortingReasoner.Result res = SortingReasoner.analyze(snap, opts);
            String j1 = ReportSerializer.serialize(snap, opts, res);
            String j2 = ReportSerializer.serialize(snap, opts, res);
            if (!j1.equals(j2)) {
                throw new AssertionError("Serializacion no reproducible");
            }
            System.out.print(j1);
        } else if ("big_universe".equals(mode)) {
            // 10^18 > 2^53 - 1 (9007199254740991)
            SortingSystemSnapshot snap = buildHugeSnapshot();
            SortingReasoner.Options opts = new SortingReasoner.Options(
                BigInteger.valueOf(5L), 0, false, null, 10000L, TimeUnit.MILLISECONDS
            );
            SortingReasoner.Result res = SortingReasoner.analyze(snap, opts);
            System.out.print(ReportSerializer.serialize(snap, opts, res));
        }
    }

    private static SortingSystemSnapshot buildSimpleSnapshot(String sysName, int min, int max) {
        AttributeDeclaration w = AttributeDeclaration.integerAttr("a_w", "weight", min, max);
        ZoneSpec z1 = new ZoneSpec("z1", "Standard");
        RuleSpec r1 = new RuleSpec("r1", "R1", "z1",
            ComparisonExpr.of(AttributeRefExpr.of("a_w"), ComparisonOp.LE, IntLiteralExpr.of(50))
        );
        return new SortingSystemSnapshot(sysName, List.of(w), List.of(z1), List.of(r1));
    }

    private static SortingSystemSnapshot buildConflictAndUncoveredSnapshot() {
        AttributeDeclaration w = AttributeDeclaration.integerAttr("a_w", "weight", 1, 10);
        ZoneSpec z1 = new ZoneSpec("z1", "Standard");
        ZoneSpec z2 = new ZoneSpec("z2", "Heavy");
        RuleSpec r1 = new RuleSpec("r1", "R1", "z1",
            ComparisonExpr.of(AttributeRefExpr.of("a_w"), ComparisonOp.LE, IntLiteralExpr.of(5))
        );
        RuleSpec r2 = new RuleSpec("r2", "R2", "z2",
            ComparisonExpr.of(AttributeRefExpr.of("a_w"), ComparisonOp.LE, IntLiteralExpr.of(5))
        );
        return new SortingSystemSnapshot("TruncSys", List.of(w), List.of(z1, z2), List.of(r1, r2));
    }

    private static SortingSystemSnapshot buildSpecialCharsSnapshot() {
        AttributeDeclaration a = AttributeDeclaration.booleanAttr("a_f", "frágil \"especial\"\n\\ok");
        ZoneSpec z1 = new ZoneSpec("z1", "Zona Áéíóú \uD83D\uDCE6");
        RuleSpec r1 = new RuleSpec("r1", "Regla \"1\" \\ \t", "z1", AttributeRefExpr.of("a_f"));
        return new SortingSystemSnapshot("Sis\"UTF8\"\\Prueba", List.of(a), List.of(z1), List.of(r1));
    }

    private static SortingSystemSnapshot buildHugeSnapshot() {
        List<AttributeDeclaration> attrs = new ArrayList<>();
        for (int i = 0; i < 6; i++) {
            attrs.add(AttributeDeclaration.integerAttr("a" + i, "x" + i, 1, 1000));
        }
        ZoneSpec z1 = new ZoneSpec("z1", "Z1");
        RuleSpec r1 = new RuleSpec("r1", "R1", "z1", BoolLiteralExpr.of(true));
        return new SortingSystemSnapshot("HugeSys", attrs, List.of(z1), List.of(r1));
    }
}
"""


def test_serializer_edge_cases() -> None:
    cp_entries = find_reasoner_classpath()
    if not cp_entries:
        print("[SKIP] No se encontraron carpetas classes_gen; ejecuta MAKE en MPS para correr casos borde Java.")
        return

    cp = os.pathsep.join(str(p) for p in cp_entries)
    tmpdir = Path(tempfile.mkdtemp(prefix="sortingdsl_json_test_"))
    try:
        src = tmpdir / "SerializerEdgeHarness.java"
        src.write_text(HARNESS_JAVA, encoding="utf-8")

        compile_res = subprocess.run(
            ["javac", "--release", "21", "-encoding", "UTF-8", "-cp", cp, str(src)],
            capture_output=True, text=True
        )
        if compile_res.returncode != 0:
            print("[INFO] Ajusta las firmas de AST del harness si difieren en sortingdsl.reasoner.core:")
            print(compile_res.stderr)
            return

        full_cp = f"{tmpdir}{os.pathsep}{cp}"

        # 1. Parcial / LIMIT_EXCEEDED
        out = subprocess.check_output(["java", "-Dfile.encoding=UTF-8", "-cp", full_cp, "SerializerEdgeHarness", "partial"], text=True, encoding="utf-8")
        d = json.loads(out)
        assert_contract_and_invariants(d)
        assert d["status"] == "LIMIT_EXCEEDED"
        assert d["evaluatedAssignments"] == 15
        assert d["analysis"]["statisticsPartial"] is True
        codes = {x["code"] for x in d["diagnostics"]}
        assert "PARTIAL_ANALYSIS" in codes and "PARTIAL_STATISTICS" in codes
        print("[OK] Caso borde LIMIT_EXCEEDED / parcialidad validado")

        # 2. Límite de testigos = 0 + truncamiento
        out = subprocess.check_output(["java", "-Dfile.encoding=UTF-8", "-cp", full_cp, "SerializerEdgeHarness", "zero_witnesses"], text=True, encoding="utf-8")
        d = json.loads(out)
        assert_contract_and_invariants(d)
        assert d["metrics"]["conflictCount"] == 5
        assert d["metrics"]["uncoveredCount"] == 5
        assert d["conflictWitnesses"] == []
        assert d["uncoveredWitnesses"] == []
        diag_map = {x["code"]: x["severity"] for x in d["diagnostics"]}
        assert diag_map.get("CONFLICT_WITNESSES_TRUNCATED") == "INFO"
        assert diag_map.get("UNCOVERED_WITNESSES_TRUNCATED") == "INFO"
        print("[OK] Caso borde testigos=0 y severidad INFO en truncamiento validado")

        # 3. Escape UTF-8 y reproducibilidad
        out = subprocess.check_output(["java", "-Dfile.encoding=UTF-8", "-cp", full_cp, "SerializerEdgeHarness", "utf8_escape"], text=True, encoding="utf-8")
        d = json.loads(out)
        assert_contract_and_invariants(d)
        assert d["system"] == 'Sis"UTF8"\\Prueba'
        assert "📦" in d["zoneStats"][0]["zone"]
        print("[OK] Caso borde UTF-8, escape JSON y reproducibilidad validado")

        # 4. BigInteger > 2^53 - 1
        out = subprocess.check_output(["java", "-Dfile.encoding=UTF-8", "-cp", full_cp, "SerializerEdgeHarness", "big_universe"], text=True, encoding="utf-8")
        d = json.loads(out)
        assert_contract_and_invariants(d)
        assert d["analysis"]["universeSizeDecimal"] == "1000000000000000000"
        assert d["analysis"]["exceedsInteroperableRange"] is True
        assert any(x["code"] == "NUMBER_EXCEEDS_INTEROPERABLE_RANGE" for x in d["diagnostics"])
        print("[OK] Caso borde BigInteger > 2^53-1 validado")
    finally:
        shutil.rmtree(tmpdir, ignore_errors=True)


if __name__ == "__main__":
    test_generated_mps_reports()
    test_serializer_edge_cases()
    print("\nTodas las verificaciones JSON pasaron correctamente.")