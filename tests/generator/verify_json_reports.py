#!/usr/bin/env python3
"""Validate MPS TextGen reports against checked-in mathematical oracles.

MPS generation is currently an IDE operation, not a headless build. Record a
successful run by passing the UTC start time captured immediately before
Generate Model / MCP MAKE. The receipt pins every report's mtime and SHA-256;
plain verification refuses reports without that receipt.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import sys
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parents[2]
SANDBOX_GEN = ROOT / "SortingDSL" / "solutions" / "sortingdsl.sandbox" / "source_gen" / "sortingdsl" / "sandbox"
RECEIPT = ROOT / "tests" / "generator" / "generation-receipt.json"
INVALID_RECEIPT = ROOT / "tests" / "generator" / "invalid-generation-receipt.json"

ORACLES: dict[str, dict[str, Any]] = {
    "DistributionCenter": {"path": "demo/DistributionCenter.analysis.json", "universe": 120, "evaluated": 120, "unique": 120, "uncovered": 0, "conflict": 0, "props": {"completeCoverage": True, "conflictFree": True, "deterministicTotal": True}, "zones": {"Standard": (10, 10), "Heavy": (20, 20), "Express": (30, 30), "Special": (60, 60)}},
    "TestSystem": {"path": "demo/TestSystem.analysis.json", "universe": 2, "evaluated": 2, "unique": 1, "uncovered": 0, "conflict": 1, "props": {"completeCoverage": True, "conflictFree": False, "deterministicTotal": False}},
    "AttributeDemo": {"path": "demo/AttributeDemo.analysis.json", "universe": 360, "evaluated": 360, "unique": 0, "uncovered": 360, "conflict": 0, "props": {"completeCoverage": False, "conflictFree": True, "deterministicTotal": False}},
    "ExpressionDemo": {"path": "demo/ExpressionDemo.analysis.json", "universe": 360, "evaluated": 360, "unique": 64, "uncovered": 0, "conflict": 296, "props": {"completeCoverage": True, "conflictFree": False, "deterministicTotal": False}, "rule_matches": {"R1": 60, "R2": 120, "R3": 348, "R4": 244}, "zones": {"Standard": (60, 0), "Heavy": (120, 0), "Express": (348, 58), "Special": (244, 6)}},
    "DistributionCenter_R01": {"path": "fixtures/DistributionCenter_R01.analysis.json", "universe": 120, "evaluated": 120, "unique": 119, "uncovered": 0, "conflict": 1, "props": {"completeCoverage": True, "conflictFree": False, "deterministicTotal": False}},
    "DistributionCenter_R02": {"path": "fixtures/DistributionCenter_R02.analysis.json", "universe": 120, "evaluated": 120, "unique": 110, "uncovered": 10, "conflict": 0, "props": {"completeCoverage": False, "conflictFree": True, "deterministicTotal": False}},
}
INVALID = {
    "InvalidDeclarations": "invalid/InvalidDeclarations.analysis.json",
    "InvalidReferences": "invalid/InvalidReferences.analysis.json",
    "InvalidExpressions": "invalid/InvalidExpressions.analysis.json",
}
REQUIRED_TOP_KEYS = ["schemaVersion", "system", "status", "universeSize", "evaluatedAssignments", "properties", "propertyStates", "metrics", "conflictWitnesses", "uncoveredWitnesses", "ruleStats", "zoneStats", "analysis", "diagnostics"]


def parse_started_at(value: str) -> int:
    parsed = datetime.fromisoformat(value.replace("Z", "+00:00"))
    if parsed.tzinfo is None:
        raise ValueError("--started-at debe incluir zona horaria (por ejemplo, Z)")
    return int(parsed.timestamp() * 1_000_000_000)


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def assert_contract_and_invariants(data: dict[str, Any]) -> None:
    missing = [key for key in REQUIRED_TOP_KEYS if key not in data]
    assert not missing, f"Faltan claves obligatorias: {missing}"
    assert data["schemaVersion"] == 1
    assert isinstance(data["system"], str) and data["system"]
    assert data["status"] in {"COMPLETE", "LIMIT_EXCEEDED", "CANCELLED", "TIME_LIMIT"}
    assert isinstance(data["universeSize"], int) and data["universeSize"] >= 0
    assert isinstance(data["evaluatedAssignments"], int) and data["evaluatedAssignments"] >= 0
    analysis = data["analysis"]
    timeout = analysis["timeout"]
    assert isinstance(timeout["value"], int) and timeout["value"] >= 0
    assert timeout["unit"] in {"NANOSECONDS", "MICROSECONDS", "MILLISECONDS", "SECONDS", "MINUTES", "HOURS", "DAYS"}
    assert analysis["completionReason"] in {"COMPLETE", "ASSIGNMENT_BUDGET", "CANCELLED", "TIME_LIMIT"}
    assert isinstance(analysis["statisticsPartial"], bool)
    metrics = data["metrics"]
    assert data["evaluatedAssignments"] == metrics["uniqueCount"] + metrics["uncoveredCount"] + metrics["conflictCount"]
    for key in ("coveragePercentOfExplored", "uniquePercentOfExplored"):
        assert isinstance(metrics[key], (int, float)) and 0.0 <= metrics[key] <= 100.0
    if data["status"] == "COMPLETE":
        assert data["evaluatedAssignments"] == data["universeSize"]
        assert all(isinstance(data["properties"][key], bool) for key in ("completeCoverage", "conflictFree", "deterministicTotal"))
        assert isinstance(metrics["coveragePercent"], (int, float)) and isinstance(metrics["uniquePercent"], (int, float))
    else:
        assert all(data["properties"][key] is None for key in ("completeCoverage", "conflictFree", "deterministicTotal"))
        assert metrics["coveragePercent"] is None and metrics["uniquePercent"] is None
    for diag in data["diagnostics"]:
        assert diag["severity"] in {"INFO", "WARNING", "ERROR"}
        assert isinstance(diag["code"], str) and isinstance(diag["message"], str)


def validate_receipt(report_root: Path, receipt_path: Path, expected: dict[str, str]) -> dict[str, Any]:
    if not receipt_path.is_file():
        raise AssertionError(f"Falta recibo de generación MPS: {receipt_path}. Genera desde MPS y registra la ejecución.")
    receipt = json.loads(receipt_path.read_text(encoding="utf-8"))
    if set(receipt.get("reports", {})) != set(expected):
        raise AssertionError("El recibo no contiene exactamente los informes requeridos")
    for name, relative in expected.items():
        path = report_root / relative
        record = receipt["reports"][name]
        if not path.is_file():
            raise AssertionError(f"No se encontró informe requerido: {path}")
        stat = path.stat()
        if stat.st_mtime_ns != record["mtime_ns"] or sha256(path) != record["sha256"]:
            raise AssertionError(f"El informe {name} cambió desde la ejecución registrada; regenera y registra de nuevo")
    return receipt


def validate_generated_reports(report_root: Path = SANDBOX_GEN, receipt_path: Path = RECEIPT) -> int:
    validate_receipt(report_root, receipt_path, {name: spec["path"] for name, spec in ORACLES.items()})
    for name, spec in ORACLES.items():
        path = report_root / spec["path"]
        data = json.loads(path.read_text(encoding="utf-8"))
        assert_contract_and_invariants(data)
        assert data["analysis"]["timeout"] == {"value": 10000, "unit": "MILLISECONDS"}
        assert data["system"] == name and data["status"] == "COMPLETE"
        assert data["universeSize"] == spec["universe"] and data["evaluatedAssignments"] == spec["evaluated"]
        metrics = data["metrics"]
        assert metrics["uniqueCount"] == spec["unique"]
        assert metrics["uncoveredCount"] == spec["uncovered"]
        assert metrics["conflictCount"] == spec["conflict"]
        assert data["properties"] == spec["props"]
        if "zones" in spec:
            zones = {z["zone"]: (z["matchCount"], z["exclusiveCount"]) for z in data["zoneStats"]}
            assert zones == spec["zones"], f"{name}: distribución de zonas {zones}"
        if "rule_matches" in spec:
            rules = {r["rule"]: r["matchCount"] for r in data["ruleStats"]}
            assert rules == spec["rule_matches"], f"{name}: activaciones por regla {rules}"
        if name == "DistributionCenter_R01":
            w = data["conflictWitnesses"][0]
            assert len(data["conflictWitnesses"]) == 1
            assert w["assignment"]["weight"] == 10 and w["assignment"]["destination"] == "LOCAL" and w["assignment"]["fragile"] is False
        if name == "DistributionCenter_R02":
            w = data["uncoveredWitnesses"][0]
            assert len(data["uncoveredWitnesses"]) == 10
            assert w["assignment"]["weight"] == 21 and w["assignment"]["destination"] == "INTERNATIONAL" and w["assignment"]["fragile"] is False
        print(f"[OK] Informe generado y fijado por recibo: {name}")
    return len(ORACLES)


def record_generation(report_root: Path, receipt_path: Path, started_ns: int) -> int:
    reports: dict[str, Any] = {}
    for name, spec in ORACLES.items():
        path = report_root / spec["path"]
        if not path.is_file():
            raise AssertionError(f"Falta informe recién generado: {path}")
        if path.stat().st_mtime_ns < started_ns:
            raise AssertionError(f"Informe obsoleto anterior al inicio registrado: {path}")
        data = json.loads(path.read_text(encoding="utf-8"))
        assert_contract_and_invariants(data)
        assert data["system"] == name and data["status"] == "COMPLETE"
        reports[name] = {"path": spec["path"], "mtime_ns": path.stat().st_mtime_ns, "sha256": sha256(path)}
    receipt_path.parent.mkdir(parents=True, exist_ok=True)
    receipt_path.write_text(json.dumps({"recorded_at": datetime.now(timezone.utc).isoformat(), "started_at_ns": started_ns, "method": "MPS Generate Model / MCP MAKE; see CORRECCIONES_SPRINT_5.md", "reports": reports}, indent=2) + "\n", encoding="utf-8")
    print(f"[OK] Recibo de generación actual escrito: {receipt_path}")
    return len(reports)


def record_invalid_attempt(report_root: Path, receipt_path: Path, started_ns: int) -> int:
    outputs: dict[str, Any] = {}
    for name, relative in INVALID.items():
        path = report_root / relative
        if path.exists():
            if path.stat().st_size != 0:
                raise AssertionError(f"Un modelo inválido dejó un archivo no vacío: {path}")
            mtime_ns = path.stat().st_mtime_ns
            if mtime_ns < started_ns:
                raise AssertionError(f"El output vacío de {name} es anterior al intento MPS registrado: {path}")
            state = "empty-after-current-failed-generation"
        else:
            state = "absent-after-current-failed-generation"
            mtime_ns = None
        outputs[name] = {"path": relative, "state": state, "mtime_ns": mtime_ns}
    receipt_path.parent.mkdir(parents=True, exist_ok=True)
    receipt_path.write_text(json.dumps({"recorded_at": datetime.now(timezone.utc).isoformat(), "started_at_ns": started_ns, "method": "MPS Generate Model / MCP MAKE failed with STATIC_INVALID; see CORRECCIONES_SPRINT_5.md", "diagnosticConfirmed": True, "outputs": outputs}, indent=2) + "\n", encoding="utf-8")
    print(f"[OK] Recibo de intento inválido escrito: {receipt_path}")
    return len(outputs)


def validate_invalid_attempt(report_root: Path, receipt_path: Path) -> int:
    receipt = json.loads(receipt_path.read_text(encoding="utf-8"))
    if receipt.get("diagnosticConfirmed") is not True:
        raise AssertionError("El recibo no registra diagnóstico STATIC_INVALID de MPS")
    if set(receipt.get("outputs", {})) != set(INVALID):
        raise AssertionError("El recibo inválido no contiene los tres modelos requeridos")
    for name, relative in INVALID.items():
        path = report_root / relative
        item = receipt["outputs"][name]
        if path.exists() and path.stat().st_size != 0:
            raise AssertionError(f"Modelo estáticamente inválido con salida JSON no vacía: {path}")
        if item["state"].startswith("empty"):
            if not path.is_file() or path.stat().st_mtime_ns != item["mtime_ns"]:
                raise AssertionError(f"La salida de {name} cambió desde el intento inválido registrado")
        elif path.exists():
            raise AssertionError(f"Apareció un output no registrado para {name}: {path}")
    return len(INVALID)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--started-at", help="instante UTC ISO-8601 capturado inmediatamente antes de generar en MPS")
    parser.add_argument("--record-generation", action="store_true", help="validar outputs frescos y escribir recibo")
    parser.add_argument("--record-invalid-attempt", action="store_true", help="registrar outputs ausentes/vacíos tras generar Invalid* en MPS")
    parser.add_argument("--check-invalid", action="store_true", help="validar el recibo del intento inválido")
    parser.add_argument("--confirm-static-invalid", action="store_true", help="confirma que MPS mostró STATIC_INVALID para los tres modelos antes de registrar")
    parser.add_argument("--report-root", type=Path, default=SANDBOX_GEN)
    parser.add_argument("--receipt", type=Path)
    args = parser.parse_args()
    try:
        if args.record_generation:
            if not args.started_at:
                parser.error("--record-generation requiere --started-at")
            record_generation(args.report_root, args.receipt or RECEIPT, parse_started_at(args.started_at))
            validate_generated_reports(args.report_root, args.receipt or RECEIPT)
        elif args.record_invalid_attempt:
            if not args.started_at:
                parser.error("--record-invalid-attempt requiere --started-at")
            if not args.confirm_static_invalid:
                parser.error("--record-invalid-attempt requiere --confirm-static-invalid tras observar STATIC_INVALID en MPS")
            record_invalid_attempt(args.report_root, args.receipt or INVALID_RECEIPT, parse_started_at(args.started_at))
            validate_invalid_attempt(args.report_root, args.receipt or INVALID_RECEIPT)
        elif args.check_invalid:
            validate_invalid_attempt(args.report_root, args.receipt or INVALID_RECEIPT)
            print("[OK] Tres modelos inválidos: ninguna salida JSON exitosa")
        else:
            validate_generated_reports(args.report_root, args.receipt or RECEIPT)
        print("Todas las verificaciones solicitadas pasaron.")
        return 0
    except (AssertionError, OSError, ValueError, json.JSONDecodeError, KeyError) as error:
        print(f"ERROR: {error}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
