#!/usr/bin/env bash
set -euo pipefail
TITLE="${1:-}"
DIR="${2:-docs/adr}"
if [ -z "$TITLE" ]; then
  echo "Usage: new_adr.sh <title> [adr-dir]"
  exit 1
fi
mkdir -p "$DIR"
NEXT=$(find "$DIR" -maxdepth 1 -type f -name '[0-9][0-9][0-9][0-9]-*.md' 2>/dev/null | sed 's#.*/##;s/-.*//' | sort -n | tail -1)
if [ -z "$NEXT" ]; then N=1; else N=$((10#$NEXT + 1)); fi
NUM=$(printf '%04d' "$N")
SLUG=$(printf '%s' "$TITLE" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/-/g;s/-\+/-/g;s/^-//;s/-$//')
FILE="$DIR/$NUM-$SLUG.md"
cat > "$FILE" <<EOT
---
id: ADR-$NUM
status: proposed
date: $(date +%Y-%m-%d)
owner: architect
related_prd: ""
related_gitlab: []
affected_repositories: []
---

# ADR-$NUM: $TITLE

## Context

## Decision

## Alternatives considered

## Consequences

## Implementation notes for agents

## Verification criteria

## Rollback / reversal notes

## References
EOT
echo "$FILE"
