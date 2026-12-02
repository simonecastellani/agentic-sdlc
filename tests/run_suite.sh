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

assert_contains() {
  local expected="$1"
  local actual="$2"
  local msg="${3:-}"
  if [[ "$actual" == *"$expected"* ]]; then
    PASS=$((PASS + 1))
    echo "PASS: ${msg}"
  else
    FAIL=$((FAIL + 1))
    echo "FAIL: ${msg}"
    echo "  expected output to contain: ${expected}"
    echo "  actual: ${actual}"
  fi
  return 0
}

assert_not_contains() {
  local unexpected="$1"
  local actual="$2"
  local msg="${3:-}"
  if [[ "$actual" != *"$unexpected"* ]]; then
    PASS=$((PASS + 1))
    echo "PASS: ${msg}"
  else
    FAIL=$((FAIL + 1))
    echo "FAIL: ${msg}"
    echo "  expected output not to contain: ${unexpected}"
    echo "  actual: ${actual}"
  fi
  return 0
}

assert_path() {
  local path="$1"
  local kind="$2"
  local msg="${3:-}"
  local result=false
  case "$kind" in
    file) [ -f "$path" ] && result=true ;;
    dir) [ -d "$path" ] && result=true ;;
    executable) [ -f "$path" ] && [ -x "$path" ] && result=true ;;
    absent) [ ! -e "$path" ] && result=true ;;
    *) echo "Unknown path assertion kind: $kind" >&2; exit 2 ;;
  esac
  assert_equal true "$result" "$msg"
}

# Run each test file
for test_file in "$TESTS_DIR"/test_*.sh; do
  if [ -f "$test_file" ]; then
    echo "--- Running $(basename "$test_file") ---"
    # shellcheck source=/dev/null
    source "$test_file"
  fi
done

echo ""
echo "Results: ${PASS} passed, ${FAIL} failed"
if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
