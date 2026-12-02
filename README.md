# agentic-sdlc

[![License](https://img.shields.io/badge/license-Apache%202.0-blue.svg)](LICENSE)
[![Version](https://img.shields.io/badge/version-1.0.0-green.svg)](VERSION)

AI SDLC workspace starter kit. A product-level control plane for orchestrating AI-assisted software delivery across multiple Git repositories.

## Overview

Use a product-level `control/` repository as the control plane:

- Knowledge base
- High-level work item management
- PRDs, ADRs, architecture documentation, diagrams, and cross-project maps
- Agent skills and explicit role permissions
- Repository orchestration CLI
- Work item synchronization maps

Implementation happens in isolated Git worktrees under `worktrees/`. GitLab remains the operational system of record for epics, issues, tasks, MRs, CI status, and merge state.

## Quick start

```bash
git clone https://github.com/simonecastellani/agentic-sdlc.git
cd agentic-sdlc
./bin/ai-sdlc workspace init my-product ~/workspaces
```

## Workspace structure

```text
~/workspaces/my-product/
  control/       # versioned product control plane
  repos/         # canonical local clones
  worktrees/     # isolated implementation worktrees
  tasks/         # local execution evidence and logs
  metrics/
```

## Source structure

```text
agentic-sdlc/
  bin/                       # ai-sdlc command
  skills/                    # role-owned skill definitions
  agents/                    # OpenCode agent role definitions
  config/                    # workflow, tools, repositories config
  docs/                      # framework documentation
  templates/                 # initiative, task, iteration, repo templates
  AGENTS.md                  # control plane agent guidance
```

Prompt and policy top-level directories are not part of the simplified source layout; role instructions and permissions live with agent and skill definitions.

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
./bin/ai-sdlc workspace init my-product ~/workspaces
cd ~/workspaces/my-product

control/bin/ai-sdlc new initiative payment-timeout-improvement

cd repos
git clone <gitlab-repo-url>
cd ..

control/bin/ai-sdlc repo sync repos/<repo-name>

control/bin/ai-sdlc new task GL-1234 change-timeout

control/bin/ai-sdlc worktree new \
  repos/<repo-name> \
  ai/GL-1234/change-timeout
```

## Workflow

Work moves through five phases:

```text
Frame -> Design & Plan -> Build -> Verify & Decide -> Deliver & Learn
```

Knowledge and synchronization are cross-cutting activities throughout. Verification remains role-separated: Dev does not self-certify; QA, Security, constructive review, and adversarial review provide independent evidence; a human makes the iteration and release decision. See the canonical [workflow](docs/workflow.md).

## Documentation

- [Control plane](docs/control-plane.md)
- [Workflow](docs/workflow.md)
- [Synchronization model](docs/synchronization-model.md)
- [Cross-project map](docs/cross-project-map.md)

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for how to propose changes, add skills, and run tests.

## License

[Apache 2.0](LICENSE)
