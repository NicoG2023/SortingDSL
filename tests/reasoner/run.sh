#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
classes_dir="$repo_root/SortingDSL/solutions/sortingdsl.reasoner/classes_gen"
test_classes="$(mktemp -d "${TMPDIR:-/tmp}/sortingdsl-reasoner-tests.XXXXXX")"
trap 'rm -rf -- "$test_classes"' EXIT

if [[ ! -f "$classes_dir/sortingdsl/reasoner/SortingSystemSnapshot.class" || \
      ! -f "$classes_dir/sortingdsl/reasoner/core/DomainSpec.class" ]]; then
  printf 'Missing compiled sortingdsl.reasoner classes in:\n  %s\nRun Make on sortingdsl.reasoner first.\n' "$classes_dir" >&2
  exit 2
fi

javac --release 21 -cp "$classes_dir" -d "$test_classes" \
  "$repo_root/tests/reasoner/ReasonerDomainHarness.java" \
  "$repo_root/tests/reasoner/SortingSystemSnapshotHarness.java" \
  "$repo_root/tests/reasoner/ReasonerIncrement42Harness.java" \
  "$repo_root/tests/reasoner/ReasonerIncrement43Harness.java"\
  "$repo_root/tests/reasoner/ReportSerializerHarness.java"

classpath="$test_classes:$classes_dir"
java -cp "$classpath" ReasonerDomainHarness
java -cp "$classpath" SortingSystemSnapshotHarness
java -cp "$classpath" ReasonerIncrement42Harness
java -cp "$classpath" ReasonerIncrement43Harness
java -cp "$classpath" ReportSerializerHarness
