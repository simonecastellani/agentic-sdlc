#!/usr/bin/env bash

echo "== unified CLI tests =="

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CLI="$REPO_DIR/bin/ai-sdlc"
TMP_ROOT="$(mktemp -d "${TMPDIR:-/tmp}/ai-sdlc-tests.XXXXXX")"

cleanup() {
  rm -rf "$TMP_ROOT"
}
trap cleanup EXIT
trap 'exit 129' HUP
trap 'exit 130' INT
trap 'exit 143' TERM

run_cli() {
  COMMAND_OUTPUT=""
  COMMAND_STATUS=0
  COMMAND_OUTPUT=$("$@" 2>&1) || COMMAND_STATUS=$?
}

run_cli "$CLI" --help
assert_equal 0 "$COMMAND_STATUS" "--help exits successfully"
assert_contains "Usage: ai-sdlc <command> [arguments]" "$COMMAND_OUTPUT" "--help prints usage"

run_cli "$CLI" --version
assert_equal 0 "$COMMAND_STATUS" "--version exits successfully"
assert_equal "agentic-sdlc $(tr -d '[:space:]' < "$REPO_DIR/VERSION")" "$COMMAND_OUTPUT" "--version prints the repository version"

run_cli "$CLI"
assert_equal 0 "$COMMAND_STATUS" "no arguments exits successfully"
assert_contains "Usage: ai-sdlc <command> [arguments]" "$COMMAND_OUTPUT" "no arguments prints usage"

run_cli "$CLI" unknown-command
assert_equal 1 "$COMMAND_STATUS" "unknown command exits with failure"
assert_contains "Usage: ai-sdlc <command> [arguments]" "$COMMAND_OUTPUT" "unknown command prints usage"

BASE_DIR="$TMP_ROOT/workspaces"
mkdir -p "$BASE_DIR"
run_cli "$CLI" workspace init "Test Product" "$BASE_DIR" --dry-run
assert_equal 0 "$COMMAND_STATUS" "workspace dry run exits successfully"
assert_contains "Would create workspace: $BASE_DIR/test-product" "$COMMAND_OUTPUT" "workspace dry run describes the destination"
assert_path "$BASE_DIR/test-product" absent "workspace dry run creates nothing"

run_cli "$CLI" workspace init "Test Product" "$BASE_DIR"
assert_equal 0 "$COMMAND_STATUS" "workspace init exits successfully"
WORKSPACE="$BASE_DIR/test-product"
INSTALLED_CLI="$WORKSPACE/control/bin/ai-sdlc"
for directory in repos worktrees tasks metrics control/initiatives control/templates control/skills control/agents; do
  assert_path "$WORKSPACE/$directory" dir "workspace contains $directory/"
done
assert_path "$WORKSPACE/README.md" file "workspace contains README.md"
assert_path "$WORKSPACE/control/VERSION" file "control plane contains VERSION"
assert_path "$INSTALLED_CLI" executable "installed CLI is executable"

run_cli "$CLI" workspace init "Test Product" "$BASE_DIR"
assert_equal 1 "$COMMAND_STATUS" "workspace init refuses a collision"
assert_contains "workspace already exists: $WORKSPACE" "$COMMAND_OUTPUT" "collision identifies the existing workspace"

TODAY="$(date +%Y-%m-%d)"
INITIATIVE_ID="$TODAY-improve-search"
run_cli "$INSTALLED_CLI" new initiative "Improve Search"
assert_equal 0 "$COMMAND_STATUS" "new initiative exits successfully"
INITIATIVE_DIR="$WORKSPACE/control/initiatives/$INITIATIVE_ID"
assert_path "$INITIATIVE_DIR/sync-map.yaml" file "new initiative copies its artifacts"
INITIATIVE_MAP="$(<"$INITIATIVE_DIR/sync-map.yaml")"
assert_contains "local_id: \"$INITIATIVE_ID\"" "$INITIATIVE_MAP" "initiative ID is rendered"
assert_contains "title: \"Improve Search\"" "$INITIATIVE_MAP" "initiative title is rendered"
assert_contains "control_plane_path: \"initiatives/$INITIATIVE_ID\"" "$INITIATIVE_MAP" "initiative path is rendered"

SYNC_REPO="$WORKSPACE/repos/example"
mkdir -p "$SYNC_REPO"
git -C "$SYNC_REPO" init -q
run_cli "$INSTALLED_CLI" repo sync "$SYNC_REPO"
assert_equal 0 "$COMMAND_STATUS" "repo sync exits successfully"
assert_path "$SYNC_REPO/AGENTS.md" file "repo sync installs repository guidance"
assert_path "$SYNC_REPO/.agents/skills/dev-domain-tdd-cycle/SKILL.md" file "repo sync installs shared skills"
assert_path "$SYNC_REPO/.opencode/agents/dev.md" file "repo sync installs OpenCode agents"
printf 'local repository guidance\n' > "$SYNC_REPO/AGENTS.md"
run_cli "$INSTALLED_CLI" repo sync "$SYNC_REPO"
assert_equal 1 "$COMMAND_STATUS" "repo sync refuses to overwrite changed files"
assert_contains "rerun with --force" "$COMMAND_OUTPUT" "repo sync explains explicit overwrite"
run_cli "$INSTALLED_CLI" repo sync "$SYNC_REPO" --force
assert_equal 0 "$COMMAND_STATUS" "repo sync force replaces managed content"
assert_not_contains "local repository guidance" "$(<"$SYNC_REPO/AGENTS.md")" "repo sync force restores managed guidance"

TASK_ID="$TODAY-eng-42-add-ranking"
run_cli "$INSTALLED_CLI" new task "ENG-42" "Add Ranking"
assert_equal 0 "$COMMAND_STATUS" "new task exits successfully"
TASK_DIR="$WORKSPACE/tasks/$TASK_ID"
assert_path "$TASK_DIR/prompt.md" file "new task copies its artifacts"
TASK_PROMPT="$(<"$TASK_DIR/prompt.md")"
assert_contains "task: $TASK_ID - Add Ranking" "$TASK_PROMPT" "task ID and title are rendered"
assert_contains "Work item: ENG-42" "$TASK_PROMPT" "task work item is rendered"
assert_path "$TASK_DIR/iteration" absent "new task omits the template iteration directory"
ITERATION_ENTRIES=$(find "$TASK_DIR/iterations" -mindepth 1 -print -quit)
assert_equal "" "$ITERATION_ENTRIES" "new task does not create speculative iterations"

run_cli "$INSTALLED_CLI" new iteration "$TASK_DIR" "First Pass"
assert_equal 0 "$COMMAND_STATUS" "first iteration exits successfully"
assert_path "$TASK_DIR/iterations/01-first-pass/README.md" file "first iteration is numbered 01"
run_cli "$INSTALLED_CLI" new iteration "$TASK_DIR" "Review Fixes"
assert_equal 0 "$COMMAND_STATUS" "second iteration exits successfully"
assert_path "$TASK_DIR/iterations/02-review-fixes/README.md" file "second iteration is numbered 02"

VALIDATE_DIR="$TMP_ROOT/validate"
mkdir -p "$VALIDATE_DIR"
run_cli "$INSTALLED_CLI" validate "$VALIDATE_DIR" -- sh -c 'printf validated > validation.txt'
assert_equal 0 "$COMMAND_STATUS" "explicit validate command can succeed"
assert_path "$VALIDATE_DIR/validation.txt" file "explicit validate command runs in the requested directory"
run_cli "$INSTALLED_CLI" validate "$VALIDATE_DIR" -- sh -c 'exit 7'
assert_equal 7 "$COMMAND_STATUS" "explicit validate command preserves failure status"

run_cli "$INSTALLED_CLI" check
assert_equal 0 "$COMMAND_STATUS" "check exits successfully"
assert_equal "Framework structure is consistent." "$COMMAND_OUTPUT" "check confirms framework structure"
