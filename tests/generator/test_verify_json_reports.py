import importlib.util
import json
import subprocess
import sys
import tempfile
import unittest
import os
from pathlib import Path

SCRIPT = Path(__file__).with_name("verify_json_reports.py")
spec = importlib.util.spec_from_file_location("verify_json_reports", SCRIPT)
verify = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = verify
spec.loader.exec_module(verify)


class ValidatorNegativeTests(unittest.TestCase):
    def test_missing_required_report_fails(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            receipt = root / "receipt.json"
            receipt.write_text(json.dumps({"reports": {name: {} for name in verify.ORACLES}}))
            with self.assertRaisesRegex(AssertionError, "No se encontró informe requerido"):
                verify.validate_generated_reports(root, receipt)

    def test_invalid_json_fails(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reports = {}
            for name, item in verify.ORACLES.items():
                path = root / item["path"]
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text("{invalid", encoding="utf-8")
                reports[name] = {"path": item["path"], "mtime_ns": path.stat().st_mtime_ns, "sha256": verify.sha256(path)}
            receipt = root / "receipt.json"
            receipt.write_text(json.dumps({"reports": reports}))
            with self.assertRaises(json.JSONDecodeError):
                verify.validate_generated_reports(root, receipt)

    def test_false_invariant_fails(self):
        with self.assertRaises(AssertionError):
            verify.assert_contract_and_invariants({})

    def test_changed_or_stale_report_fails_receipt(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            path = root / "report.json"
            path.write_text("{}", encoding="utf-8")
            receipt = root / "receipt.json"
            receipt.write_text(json.dumps({"reports": {"sample": {"mtime_ns": path.stat().st_mtime_ns, "sha256": "wrong"}}}))
            with self.assertRaisesRegex(AssertionError, "cambió desde la ejecución registrada"):
                verify.validate_receipt(root, receipt, {"sample": "report.json"})

    def test_successful_old_invalid_output_cannot_be_recorded_as_current_failure(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            path = root / verify.INVALID["InvalidDeclarations"]
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text('{"status":"COMPLETE"}', encoding="utf-8")
            with self.assertRaisesRegex(AssertionError, "dejó un archivo no vacío"):
                verify.record_invalid_attempt(root, root / "invalid-receipt.json", 0)

    def test_old_zero_byte_invalid_output_cannot_be_recorded_as_current_failure(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            path = root / verify.INVALID["InvalidDeclarations"]
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(b"")
            with self.assertRaisesRegex(AssertionError, "es anterior al intento MPS registrado"):
                verify.record_invalid_attempt(root, root / "invalid-receipt.json", path.stat().st_mtime_ns + 1)

    def test_cli_returns_nonzero_and_never_prints_success_on_required_failure(self):
        with tempfile.TemporaryDirectory() as tmp:
            result = subprocess.run(
                [sys.executable, str(SCRIPT), "--report-root", tmp, "--receipt", str(Path(tmp) / "missing.json")],
                capture_output=True, text=True, check=False,
            )
            self.assertNotEqual(result.returncode, 0)
            self.assertNotIn("Todas las verificaciones solicitadas pasaron", result.stdout)

    def test_reasoner_suite_propagates_compiler_failure(self):
        with tempfile.TemporaryDirectory() as directory:
            bin_dir = Path(directory) / "bin"
            bin_dir.mkdir()
            javac = bin_dir / "javac"
            javac.write_text("#!/bin/sh\nexit 37\n", encoding="utf-8")
            javac.chmod(0o755)
            env = os.environ.copy()
            env["PATH"] = f"{bin_dir}:{env['PATH']}"
            result = subprocess.run(["bash", str(verify.ROOT / "tests/reasoner/run.sh")], cwd=verify.ROOT, env=env, text=True, capture_output=True)
        self.assertNotEqual(result.returncode, 0)
        self.assertNotIn("TOTAL=", result.stdout)

    def test_reasoner_suite_propagates_runtime_failure(self):
        with tempfile.TemporaryDirectory() as directory:
            bin_dir = Path(directory) / "bin"
            bin_dir.mkdir()
            javac = bin_dir / "javac"
            java = bin_dir / "java"
            javac.write_text("#!/bin/sh\nexit 0\n", encoding="utf-8")
            java.write_text("#!/bin/sh\nexit 38\n", encoding="utf-8")
            javac.chmod(0o755)
            java.chmod(0o755)
            env = os.environ.copy()
            env["PATH"] = f"{bin_dir}:{env['PATH']}"
            result = subprocess.run(["bash", str(verify.ROOT / "tests/reasoner/run.sh")], cwd=verify.ROOT, env=env, text=True, capture_output=True)
        self.assertNotEqual(result.returncode, 0)
        self.assertNotIn("TOTAL=", result.stdout)


if __name__ == "__main__":
    unittest.main(verbosity=2)
