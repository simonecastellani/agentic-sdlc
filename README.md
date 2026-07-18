# agentic-sdlc

[![License](https://img.shields.io/badge/license-Apache%202.0-blue.svg)](LICENSE)
[![Version](https://img.shields.io/badge/version-1.0.0-green.svg)](VERSION)

AI SDLC workspace starter kit. A product-level control plane for orchestrating AI-assisted software delivery across multiple Git repositories.

## Overview

Use a product-level `control/` repository as the control plane:

- Knowledge base
- High-level work item management
- PRDs, ADRs, architecture documentation, diagrams, and cross-project maps
- Agent skills and role policies
- Repository orchestration scripts
- Work item synchronization maps

Implementation happens in isolated Git worktrees under `worktrees/`. GitLab remains the operational system of record for epics, issues, tasks, MRs, CI status, and merge state.

## Quick start

```bash
git clone https://github.com/simonecastellani/agentic-sdlc.git
cd agentic-sdlc
./install.sh my-product ~/workspaces
```

Or install from a specific version:

```bash
curl -fsSL https://raw.githubusercontent.com/simonecastellani/agentic-sdlc/main/install.sh | bash -s -- my-product ~/workspaces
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

## Source structure

```text
agentic-sdlc/
  scripts/                   # orchestration shell scripts
  skills/                    # role-owned skill definitions
  agents/                    # OpenCode agent role definitions
  config/                    # workflow, tools, repositories config
  docs/                      # operating model documentation
  templates/                 # initiative, task, iteration, repo templates
  policies/                  # agent policy
  prompts/                   # reusable role prompts
  AGENTS.md                  # control plane agent guidance
  install.sh                 # workspace bootstrap script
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

Agent role definitions are in `agents/`. They map to team roles:

```text
tpm, architect, dev, qa, security, platform, reviewer,
adversarial-reviewer, release-manager, knowledge
```

Each agent has restricted skill permissions.

## GitHub Copilot and Codex

The repo template includes:

```text
.github/copilot-instructions.md
.github/prompts/*.prompt.md
.vscode/settings.json
.codex/README.md
AGENTS.md
```

Skills are shared across OpenCode, Copilot, and Codex-style workflows.

## First workflow

```bash
./install.sh my-product ~/workspaces

~/workspaces/my-product/control/bin/ai-initiative-new payment-timeout-improvement

cd ~/workspaces/my-product/repos
git clone <gitlab-repo-url>

~/workspaces/my-product/control/bin/ai-repo-template-sync \
  ~/workspaces/my-product/repos/<repo-name>

~/workspaces/my-product/control/bin/ai-task-new GL-1234 change-timeout

~/workspaces/my-product/control/bin/ai-worktree-new \
  ~/workspaces/my-product/repos/<repo-name> \
  ai/GL-1234/change-timeout
```

## DDD/TDD agent loop

The implementation loop coordinates dev, QA, security, reviewer, and adversarial reviewer:

```text
@qa -> @dev -> @qa -> @security -> @reviewer -> @adversarial-reviewer -> human decision
```

Create an iteration folder:

```bash
control/bin/ai-iteration-new ~/workspaces/<product>/tasks/<task-id> first-slice
```

Key principle: agents do not self-certify. Dev implements, QA validates, security reviews abuse cases, reviewer checks constructively, adversarial reviewer tries to break the reasoning, and the human decides.

See `docs/ddd-tdd-agent-loop.md` for details.

## Documentation

- [Control plane](docs/control-plane.md)
- [Operating model](docs/operating-model.md)
- [DDD/TDD agent loop](docs/ddd-tdd-agent-loop.md)
- [Synchronization model](docs/synchronization-model.md)
- [Cross-project map](docs/cross-project-map.md)

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for how to propose changes, add skills, and run tests.

## License

[Apache 2.0](LICENSE)
