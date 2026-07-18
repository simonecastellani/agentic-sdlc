# AI SDLC workspace starter

This starter kit creates a local, versioned product control plane for AI-assisted SDLC work across multiple Git repositories.

## Core idea

Use a product-level `control/` repository as the control plane:

- Knowledge base
- High-level work item management
- PRDs
- ADRs
- Architecture documentation
- Diagrams and cross-project maps
- Agent skills and role policies
- Repository orchestration scripts
- Work item synchronization maps

Implementation happens in isolated Git worktrees under `worktrees/`. GitLab remains the operational system of record for epics, issues, tasks, MRs, CI status, and merge state.

## Bootstrap

```bash
unzip ai-sdlc-workspace-starter.zip
cd ai-sdlc-workspace-starter
chmod +x bootstrap.sh
./bootstrap.sh my-product ~/workspaces
```

## Workspace structure

```text
~/workspaces/my-product/
  control/       # versioned product control plane
  repos/         # canonical local clones
  worktrees/     # isolated implementation worktrees
  tasks/         # local execution evidence and logs
  logs/
  metrics/
  sandboxes/
  tmp/
```

## Control plane structure

```text
control/
  AGENTS.md
  .agents/skills/
  bin/
  config/
  docs/
  metrics/
  policies/
  prompts/
  templates/
  workitems/
    initiatives/
    epics/
    cross-repo-tasks/
```

## Role-owned skills

Skills are organized by team role to avoid SOP confusion:

| Role | Skill prefix |
|---|---|
| TPM | `product-*` |
| Architect | `architecture-*` |
| Dev | `dev-*` |
| QA | `qa-*` |
| Security | `security-*` |
| Platform | `platform-*` |
| Reviewer | `review-*` |
| Release manager | `release-*` |
| Knowledge | `knowledge-*`, `codebase-knowledge-acquisition` |

## OpenCode agents

Repository templates include OpenCode agents in:

```text
.opencode/agents/
```

They map to team roles:

```text
tpm
architect
dev
qa
security
platform
reviewer
adversarial-reviewer
release-manager
knowledge
```

Each agent has restricted skill permissions.

## GitHub Copilot and Codex

The repo template includes:

```text
.github/copilot-instructions.md
.github/prompts/*.prompt.md
.vscode/settings.json
.codex/README.md
.agents/skills/*/SKILL.md
AGENTS.md
```

Use `.agents/skills` as the shared skill location for OpenCode, Copilot, and Codex-style workflows.

## First workflow

```bash
# Create product control plane
./bootstrap.sh my-product ~/workspaces

# Create initiative before GitLab issue exists
~/workspaces/my-product/control/bin/ai-initiative-new payment-timeout-improvement

# Clone repos
cd ~/workspaces/my-product/repos
git clone <gitlab-repo-url>

# Install repo templates, skills, OpenCode agents, and Copilot prompts
~/workspaces/my-product/control/bin/ai-repo-template-sync \
  ~/workspaces/my-product/repos/<repo-name>

# Create repo-local execution task when ready
~/workspaces/my-product/control/bin/ai-task-new GL-1234 change-timeout

# Create isolated worktree
~/workspaces/my-product/control/bin/ai-worktree-new \
  ~/workspaces/my-product/repos/<repo-name> \
  ai/GL-1234/change-timeout
```

## DDD/TDD agent loop

Version 4 adds an explicit implementation loop for dev, QA, security, reviewer, and adversarial reviewer.

The loop is designed for cases where one human drives multiple agents during the same spec implementation:

```text
@qa -> @dev -> @qa -> @security -> @reviewer -> @adversarial-reviewer -> human decision
```

Use:

```bash
control/bin/ai-iteration-new ~/workspaces/<product>/tasks/<task-id> first-slice
```

This creates an iteration folder with role-specific evidence files.

Read:

```text
docs/ddd-tdd-agent-loop.md
```

Key principle: agents do not self-certify. Dev implements, QA validates, security reviews abuse cases, reviewer checks constructively, adversarial reviewer tries to break the reasoning, and the human decides.
