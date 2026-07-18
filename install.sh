#!/usr/bin/env bash
set -euo pipefail

VERSION="1.0.0"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  echo "Usage: install.sh <product-name> [base-dir]"
  echo ""
  echo "Bootstrap an AI SDLC workspace with the control plane files."
  echo ""
  echo "Arguments:"
  echo "  product-name   Name of the product (used as workspace directory name)"
  echo "  base-dir       Base directory for the workspace (default: \$HOME/workspaces)"
  echo ""
  echo "Options:"
  echo "  --help         Show this help message"
  echo "  --version      Show version information"
  echo "  --dry-run      Show what would be created without making changes"
  echo ""
  echo "Example:"
  echo "  ./install.sh my-product ~/workspaces"
}

show_version() {
  echo "agentic-sdlc v${VERSION}"
}

if [ "${1:-}" = "--help" ]; then
  show_help
  exit 0
fi

if [ "${1:-}" = "--version" ]; then
  show_version
  exit 0
fi

DRY_RUN=false
if [ "${1:-}" = "--dry-run" ]; then
  DRY_RUN=true
  shift
fi

PRODUCT="${1:-}"
BASE_DIR="${2:-$HOME/workspaces}"

if [ -z "$PRODUCT" ]; then
  show_help
  exit 1
fi

WORKSPACE="$BASE_DIR/$PRODUCT"
CONTROL="$WORKSPACE/control"

if $DRY_RUN; then
  echo "== DRY RUN =="
  echo "PRODUCT:  $PRODUCT"
  echo "WORKSPACE: $WORKSPACE"
  echo "CONTROL:   $CONTROL"
  echo ""
  echo "Would create workspace structure:"
  echo "  $WORKSPACE/{repos,worktrees,tasks,logs,metrics,sandboxes,tmp}"
  echo "  $CONTROL/{bin,config,policies,templates,prompts,docs,metrics,workitems,.agents/skills,agents}"
  echo ""
  echo "Would copy files from:"
  echo "  $SCRIPT_DIR/scripts/     -> $CONTROL/bin/"
  echo "  $SCRIPT_DIR/config/       -> $CONTROL/config/"
  echo "  $SCRIPT_DIR/policies/     -> $CONTROL/policies/"
  echo "  $SCRIPT_DIR/prompts/      -> $CONTROL/prompts/"
  echo "  $SCRIPT_DIR/templates/    -> $CONTROL/templates/"
  echo "  $SCRIPT_DIR/docs/         -> $CONTROL/docs/"
  echo "  $SCRIPT_DIR/skills/       -> $CONTROL/.agents/skills/"
  echo "  $SCRIPT_DIR/agents/       -> $CONTROL/agents/"
  echo "  $SCRIPT_DIR/README.md     -> $CONTROL/README.md"
  echo "  $SCRIPT_DIR/AGENTS.md     -> $CONTROL/AGENTS.md"
  exit 0
fi

mkdir -p "$WORKSPACE"/{repos,worktrees,tasks,logs,metrics,sandboxes,tmp}
mkdir -p "$CONTROL"/{bin,config,policies,templates,prompts,docs,metrics,workitems}
mkdir -p "$CONTROL/workitems"/{initiatives,epics,cross-repo-tasks}
mkdir -p "$CONTROL/docs"/{adr,architecture,runbooks,knowledge}
mkdir -p "$CONTROL/.agents/skills"
mkdir -p "$CONTROL/agents"

cp -R "$SCRIPT_DIR/scripts/." "$CONTROL/bin/"
cp -R "$SCRIPT_DIR/config/." "$CONTROL/config/"
cp -R "$SCRIPT_DIR/policies/." "$CONTROL/policies/"
cp -R "$SCRIPT_DIR/prompts/." "$CONTROL/prompts/"
cp -R "$SCRIPT_DIR/templates/." "$CONTROL/templates/"
cp -R "$SCRIPT_DIR/docs/." "$CONTROL/docs/"
cp -R "$SCRIPT_DIR/skills/." "$CONTROL/.agents/skills/"
cp -R "$SCRIPT_DIR/agents/." "$CONTROL/agents/"
cp "$SCRIPT_DIR/README.md" "$CONTROL/README.md" 2>/dev/null || true
cp "$SCRIPT_DIR/AGENTS.md" "$CONTROL/AGENTS.md" 2>/dev/null || true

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
