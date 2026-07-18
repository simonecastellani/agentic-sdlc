# GitHub Copilot repository instructions

Follow `AGENTS.md` first. This repository uses a controlled AI SDLC workflow.

Key rules:

- Work only on task branches or worktrees.
- Do not read secrets, tokens, `.env` files, kubeconfigs, or private keys.
- Do not touch production systems.
- Before implementation, produce a short plan.
- After implementation, summarize changed files, checks run, and residual risks.
- Use repository commands from `AGENTS.md`.
- When a reusable workflow is needed, read the relevant local skill under `.agents/skills/<skill-name>/SKILL.md` and follow it as a process guide.

Relevant skill examples:

- `repo-onboarding`, when the repository is unfamiliar
- `implementation-planning`
- `risk-assessment`
- `quality-gate-review`
- `merge-request-prep`
- `cross-project-impact-analysis`
