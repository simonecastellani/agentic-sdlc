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

mkdir -p "$WORKSPACE"/{repos,worktrees,tasks,logs,metrics,sandboxes,tmp}
mkdir -p "$CONTROL"/{bin,config,policies,templates,prompts,docs,metrics,workitems}
mkdir -p "$CONTROL/workitems"/{initiatives,epics,cross-repo-tasks}
mkdir -p "$CONTROL/docs"/{adr,architecture,runbooks,knowledge}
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

The versioned control plane is:

- control/

Start here:

- control/README.md
- control/AGENTS.md
- control/docs/control-plane.md
- control/docs/synchronization-model.md
- control/config/repositories.example.yaml
- control/policies/agent-policy.md
- control/.agents/skills/README.md

First actions:

1. Configure control/config/repositories.example.yaml or create control/config/repositories.yaml.
2. Create an initiative with control/bin/ai-initiative-new <slug>.
3. Clone repositories into repos/.
4. Run control/bin/ai-repo-template-sync for each repo.
5. Create worktrees for dev implementation.
EOF2

if [ ! -d "$CONTROL/.git" ]; then
  git -C "$CONTROL" init -b main >/dev/null 2>&1 || git -C "$CONTROL" init >/dev/null 2>&1
  git -C "$CONTROL" config user.name "AI SDLC Workspace"
  git -C "$CONTROL" config user.email "ai-sdlc-workspace@example.local"
  git -C "$CONTROL" add . >/dev/null
  git -C "$CONTROL" commit -m "Initialize AI SDLC workspace control plane" >/dev/null 2>&1 || true
fi

echo "Workspace created: $WORKSPACE"
echo "Control plane:     $CONTROL"
echo "Next: edit repositories.yaml, create an initiative, clone repos, and run ai-repo-template-sync for each repo."
