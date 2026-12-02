#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
classes_dir="${REASONER_CLASSES_DIR:-$repo_root/SortingDSL/solutions/sortingdsl.reasoner/classes_gen}"
source_file="$repo_root/tests/benchmark/ReasonerBenchmark.java"
tmp_classes="$(mktemp -d "${TMPDIR:-/tmp}/sortingdsl-benchmark.XXXXXX")"
trap 'rm -rf -- "$tmp_classes"' EXIT

if [[ ! -f "$classes_dir/sortingdsl/reasoner/SortingReasoner.class" || \
      ! -f "$classes_dir/sortingdsl/reasoner/core/ReportSerializer.class" ]]; then
  printf 'Missing compiled reasoner module classes in:\n  %s\nRun Make on sortingdsl.reasoner in MPS first.\n' "$classes_dir" >&2
  exit 2
fi

csv_path=""
overwrite=false
forward=()
while (($#)); do
  case "$1" in
    --csv)
      (($# >= 2)) || { echo '--csv requires a path' >&2; exit 2; }
      csv_path="$2"
      shift 2
      ;;
    --overwrite)
      overwrite=true
      shift
      ;;
    *) forward+=("$1"); shift ;;
  esac
done
if [[ -z "$csv_path" ]]; then
  echo 'Specify an output with --csv PATH. Existing files are never overwritten unless --overwrite is given.' >&2
  exit 2
fi
if [[ -e "$csv_path" && "$overwrite" != true ]]; then
  printf 'Refusing to overwrite existing benchmark evidence: %s\nUse a new path or pass --overwrite explicitly.\n' "$csv_path" >&2
  exit 2
fi

javac --release 21 -cp "$classes_dir" -d "$tmp_classes" "$source_file"
args=("--csv=$csv_path")
args+=("${forward[@]}")
timeout --signal=TERM 610s java -cp "$tmp_classes:$classes_dir" ReasonerBenchmark "${args[@]}"
