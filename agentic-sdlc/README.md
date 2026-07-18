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
Use a product workspace with isolated worktrees, task folders, logs, quality gates, shared instructions, and reusable SDLC skills.

Recommended layout after bootstrap:

```text
~/workspaces/<product>/
  control/             # workspace control repository: docs, skills, prompts, policies, repo map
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

## Included shared skills

Shared skills live under:

```text
.agents/skills/<skill-name>/SKILL.md
```

Included core skills:

- `gitlab-issue-intake`
- `repo-onboarding`
- `prd-drafting`
- `cross-project-impact-analysis`
- `adr-authoring`
- `implementation-planning`
- `test-strategy`
- `risk-assessment`
- `quality-gate-review`
- `merge-request-prep`
- `runbook-update`
- `dora-log-update`

Use skills for repeatable SDLC workflows. Use scripts for deterministic actions such as creating task folders, creating worktrees, syncing skills into repositories, running preflight checks, and running quality gates.

## Quick start

```bash
chmod +x bootstrap.sh
./bootstrap.sh my-product ~/workspaces
```

Then copy the repo template files into each repository root:

```bash
cp -R ~/workspaces/my-product/control/templates/repo/. \
  ~/workspaces/my-product/repos/<repo-name>/

# Optional: sync shared skills into a repo when the selected agent benefits from repo-local skill discovery
~/workspaces/my-product/control/bin/ai-skills-sync \
  ~/workspaces/my-product/repos/<repo-name>/
```

Create a task:

```bash
~/workspaces/my-product/control/bin/ai-task-new GL-1234 change-payment-timeout
```

Create an isolated worktree for a repo:

```bash
~/workspaces/my-product/control/bin/ai-worktree-new \
  ~/workspaces/my-product/repos/payment-api \
  ai/GL-1234/change-payment-timeout
```

Run an agent only from the worktree directory, not from the repo clone or home directory:

```bash
~/workspaces/my-product/control/bin/ai-agent-guard \
  ~/workspaces/my-product/worktrees/payment-api/ai-GL-1234-change-payment-timeout \
  codex
```

## Recommended SDLC flow

1. Start from a GitLab issue.
2. Create a task folder with `ai-task-new`.
3. Use `gitlab-issue-intake`.
4. Use `cross-project-impact-analysis` when more than one repo, API, Helm chart, mobile app, pipeline, or integration flow may be affected.
5. Use `prd-drafting` if the requirement is ambiguous.
6. Use `adr-authoring` if an architecture or operational decision is required.
7. Use `implementation-planning` before editing code.
8. Create a worktree with `ai-worktree-new`.
9. Run the agent through `ai-agent-guard`.
10. Use `test-strategy`, then run the relevant quality gate.
11. Use `quality-gate-review` to summarize evidence.
12. Use `risk-assessment` before MR.
13. Use `merge-request-prep` to prepare the GitLab MR description.
14. Use `runbook-update` and `dora-log-update` when relevant.

## Guardrails

- No production systems.
- No production credentials.
- No direct push to protected branches.
- No reading `.env`, tokens, kubeconfigs, cloud credentials, or password-manager exports.
- Agent work must happen in a Git worktree or sandbox directory under the product workspace.
- Every task must produce at least: plan, changed files summary, tests/checks executed, residual risks, and review notes.
- Skills do not grant permissions; they only define repeatable procedures.

## Team rollout

Use `control/` as a Git repository and share it with the team.
Keep repository-specific `AGENTS.md` files committed in each source repository.
Keep shared skills committed in `control/.agents/skills/`.
Keep personal secrets, local overrides, generated logs, and production credentials out of Git.
