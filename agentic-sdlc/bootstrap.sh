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
mkdir -p "$CONTROL/.agents/skills"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

cp -R "$SCRIPT_DIR/bin/." "$CONTROL/bin/"
cp -R "$SCRIPT_DIR/config/." "$CONTROL/config/"
cp -R "$SCRIPT_DIR/policies/." "$CONTROL/policies/"
cp -R "$SCRIPT_DIR/prompts/." "$CONTROL/prompts/"
cp -R "$SCRIPT_DIR/templates/." "$CONTROL/templates/"
cp -R "$SCRIPT_DIR/metrics/." "$CONTROL/metrics/"
cp -R "$SCRIPT_DIR/docs/." "$CONTROL/docs/"
cp -R "$SCRIPT_DIR/.agents/." "$CONTROL/.agents/"
cp "$SCRIPT_DIR/README.md" "$CONTROL/README.md"
cp "$SCRIPT_DIR/AGENTS.md" "$CONTROL/AGENTS.md"

chmod +x "$CONTROL/bin/"*

cat > "$WORKSPACE/README.md" <<EOF2
# $PRODUCT AI SDLC workspace

Workspace root: $WORKSPACE

Start here:

- control/README.md
- control/AGENTS.md
- control/config/repositories.example.yaml
- control/policies/agent-policy.md
- control/.agents/skills/README.md
- control/prompts/sdlc/
- control/templates/repo/AGENTS.md

Next steps:

1. Configure control/config/repositories.example.yaml or create control/config/repositories.yaml.
2. Clone repositories into repos/.
3. Copy control/templates/repo/. into each repo.
4. Run control/bin/ai-skills-sync for each repo.
5. Create tasks and worktrees for agent-assisted work.
EOF2

if [ ! -d "$CONTROL/.git" ]; then
  git -C "$CONTROL" init -b main >/dev/null 2>&1 || git -C "$CONTROL" init >/dev/null 2>&1
  git -C "$CONTROL" config user.name "AI SDLC Workspace"
  git -C "$CONTROL" config user.email "ai-sdlc-workspace@example.local"
  git -C "$CONTROL" add . >/dev/null
  git -C "$CONTROL" commit -m "Initialize AI SDLC workspace control" >/dev/null 2>&1 || true
fi

echo "Workspace created: $WORKSPACE"
echo "Control repo:       $CONTROL"
echo "Next: edit $CONTROL/config/repositories.example.yaml, copy repo templates, and run ai-skills-sync for each repo."
