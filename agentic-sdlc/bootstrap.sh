#!/usr/bin/env bash
set -euo pipefail

PRODUCT="${1:-}"
BASE_DIR="${2:-$HOME/workspaces}"

if [ -z "$PRODUCT" ]; then
  echo "Usage: $0 <product-name> [base-dir]"
  exit 1
fi

WORKSPACE="$BASE_DIR/$PRODUCT"
CONTROL="$WORKSPACE/control"

mkdir -p "$WORKSPACE"/{repos,worktrees,tasks,docs,prompts,logs,metrics,sandboxes,tmp}
mkdir -p "$CONTROL"/{bin,config,policies,templates,prompts,docs,metrics}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

cp -R "$SCRIPT_DIR/bin/." "$CONTROL/bin/"
cp -R "$SCRIPT_DIR/config/." "$CONTROL/config/"
cp -R "$SCRIPT_DIR/policies/." "$CONTROL/policies/"
cp -R "$SCRIPT_DIR/prompts/." "$CONTROL/prompts/"
cp -R "$SCRIPT_DIR/templates/." "$CONTROL/templates/"
cp -R "$SCRIPT_DIR/metrics/." "$CONTROL/metrics/"
cp "$SCRIPT_DIR/README.md" "$CONTROL/README.md"

chmod +x "$CONTROL/bin/"*

cat > "$WORKSPACE/README.md" <<EOF
# $PRODUCT AI SDLC workspace

Workspace root: $WORKSPACE

Start here:

- control/README.md
- control/config/repositories.example.yaml
- control/policies/agent-policy.md
- control/prompts/sdlc/
- control/templates/repo/AGENTS.md
EOF

if [ ! -d "$CONTROL/.git" ]; then
  git -C "$CONTROL" init >/dev/null
  git -C "$CONTROL" add . >/dev/null
  git -C "$CONTROL" commit -m "Initialize AI SDLC workspace control" >/dev/null || true
fi

echo "Workspace created: $WORKSPACE"
echo "Control repo:       $CONTROL"
echo "Next: edit $CONTROL/config/repositories.example.yaml and copy repo templates into each repo."
