#!/usr/bin/env bash
set -euo pipefail

PASS=0
FAIL=0
TESTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

assert_equal() {
  local expected="$1"
  local actual="$2"
  local msg="${3:-}"
  if [ "$expected" = "$actual" ]; then
    PASS=$((PASS + 1))
    echo "PASS: ${msg}"
  else
    FAIL=$((FAIL + 1))
    echo "FAIL: ${msg}"
    echo "  expected: ${expected}"
    echo "  actual:   ${actual}"
  fi
  return 0
}

# Run each test file
for test_file in "$TESTS_DIR"/test_*.sh; do
  if [ -f "$test_file" ]; then
    echo "--- Running $(basename "$test_file") ---"
    source "$test_file"
  fi
done

echo ""
echo "Results: ${PASS} passed, ${FAIL} failed"
if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
