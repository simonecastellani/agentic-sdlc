# AI SDLC workspace starter

This starter kit creates a local, team-replicable workspace for semi-autonomous AI coding agents.
It is optimized for:

- Windows + WSL2
- zsh
- VS Code
- GitLab repositories
- Git worktrees
- Docker / Dev Containers / Kubernetes
- Python, Go, Flutter, Helm, Node.js, FastAPI
- GitHub Copilot, OpenAI Codex, OpenCode, and other compatible coding agents

## Main idea

Do not let agents work directly in your normal repo clone.
Use a product workspace with isolated worktrees, task folders, logs, quality gates, and shared instructions.

Recommended layout after bootstrap:

```text
~/workspaces/<product>/
  control/             # workspace control repository: docs, prompts, policies, repo map
  repos/               # canonical local clones, one per repo
  worktrees/           # disposable per-task worktrees
  tasks/               # per-task traceability folders
  docs/                # cross-project architecture and integration knowledge
  prompts/             # reusable prompts and SDLC artifacts
  logs/                # session logs and command outputs
  metrics/             # local DORA/input metrics
  sandboxes/           # temporary experiments, never production credentials
  tmp/                 # disposable files
```

## Quick start

```bash
chmod +x bootstrap.sh
./bootstrap.sh my-product ~/workspaces
```

Then copy the repo template files into each repository root:

```bash
cp -R templates/repo/. ~/workspaces/my-product/repos/<repo-name>/
```

Create a task:

```bash
~/workspaces/my-product/control/bin/ai-task-new GL-1234 change-payment-timeout
```

Create an isolated worktree for a repo:

```bash
~/workspaces/my-product/control/bin/ai-worktree-new \
  ~/workspaces/my-product/repos/payment-api \
  GL-1234/change-payment-timeout
```

Run an agent only from the worktree directory, not from the repo clone or home directory.

## Guardrails

- No production systems.
- No production credentials.
- No direct push to protected branches.
- No reading `.env`, tokens, kubeconfigs, cloud credentials, or password-manager exports.
- Agent work must happen in a Git worktree or sandbox directory under the product workspace.
- Every task must produce at least: plan, changed files summary, tests/checks executed, residual risks, and review notes.

## Team rollout

Use `control/` as a Git repository and share it with the team.
Keep repository-specific `AGENTS.md` files committed in each source repository.
Keep personal secrets, local overrides, and generated logs out of Git.
