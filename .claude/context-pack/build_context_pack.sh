#!/bin/bash

set -euo pipefail

OUT="artifacts/latest_context_pack.txt"
TEST_OUT="artifacts/latest_test_output.txt"

if [ ! -f "$TEST_OUT" ]; then
  echo "Missing $TEST_OUT. Run tests first." >&2
  exit 2
fi

FAIL_SNIPPET="$(grep -n -E 'FAIL|ERROR|AssertionError|Traceback|panic:|Exception|TypeError|ReferenceError' "$TEST_OUT" | head -200)"

GIT_STATUS="$(git status --porcelain=v1 2>/dev/null | head -200 || true)"
GIT_DIFF="$(git diff -- . ':(exclude)artifacts/**' ':(exclude).claude/**' | head -400 || true)"

{
  echo "## GOAL"
  echo "Fix the failing tests/lint with the smallest safe change."
  echo
  echo "## TEST/ERROR SNIPPET (capped)"
  echo "$FAIL_SNIPPET"
  echo
  echo "## GIT STATUS (capped)"
  echo "$GIT_STATUS"
  echo
  echo "## GIT DIFF (capped)"
  echo "$GIT_DIFF"
  echo
  echo "## CONSTRAINTS"
  echo "- Output: unified diff only (no prose)."
  echo "- Keep changes minimal; avoid refactors."
  echo "- Do not add new dependencies."
} > "$OUT"

echo "Wrote $OUT"


