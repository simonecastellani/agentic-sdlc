#!/usr/bin/env bash

echo "== ai-preflight tests =="

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PREFLIGHT="$REPO_DIR/scripts/ai-preflight"

tmpdir=$(mktemp -d)
output=$("$PREFLIGHT" "$tmpdir" 2>&1)
assert_equal 0 $? "ai-preflight on empty temp dir exits 0"
rm -rf "$tmpdir"
