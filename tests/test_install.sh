#!/usr/bin/env bash

echo "== install.sh tests =="

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

output=$("$REPO_DIR/install.sh" --help 2>&1)
assert_equal 0 $? "install.sh --help exits 0"
assert_equal "Usage: install.sh <product-name> [base-dir]" "$(echo "$output" | head -1)" "install.sh --help shows usage"

output=$("$REPO_DIR/install.sh" --version 2>&1)
assert_equal 0 $? "install.sh --version exits 0"

output=$("$REPO_DIR/install.sh" --dry-run test-product /tmp 2>&1)
assert_equal 0 $? "install.sh --dry-run exits 0"

rc=0
"$REPO_DIR/install.sh" >/dev/null 2>&1 || rc=$?
assert_equal 1 $rc "install.sh with no args exits 1"
