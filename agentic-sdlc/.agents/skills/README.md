# Shared AI SDLC skills

These skills define reusable SDLC workflows for agents working in the product workspace.

Use them together with:

- `AGENTS.md` in each repository
- `policies/agent-policy.md`
- isolated Git worktrees
- task folders under `tasks/`
- local quality gates

## Core skills

| Skill | Use when |
|---|---|
| `gitlab-issue-intake` | turning a GitLab issue into a structured local task |
| `repo-onboarding` | understanding an unfamiliar repository |
| `prd-drafting` | converting a requirement into a product requirement document |
| `cross-project-impact-analysis` | assessing impact across repositories, contracts, Helm, mobile, APIs, or pipelines |
| `adr-authoring` | creating or updating architecture decision records |
| `implementation-planning` | producing a safe implementation plan before code changes |
| `test-strategy` | deciding unit, contract, security, load, and manual E2E validation |
| `risk-assessment` | documenting technical, security, delivery, and operational risks |
| `quality-gate-review` | interpreting local quality gate output |
| `merge-request-prep` | preparing a GitLab merge request description and evidence |
| `runbook-update` | updating operational documentation after a change |
| `dora-log-update` | updating local DORA and AI-assisted delivery metrics |

## Operating rules

- Skills guide procedure and reasoning; they do not grant extra permissions.
- Scripts and Makefile targets perform deterministic operations.
- Agents must not read secrets, tokens, private keys, kubeconfigs, or production configuration.
- Agents must not access production systems.
- When evidence is missing, the skill output must state the gap explicitly.
