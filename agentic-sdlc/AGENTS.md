# AGENTS.md - AI SDLC workspace control repository

This repository controls a product-level AI SDLC workspace. It contains shared policy, skills, prompts, scripts, templates, documentation, repository maps, and local metrics.

## Purpose

Use this repository to orchestrate AI-assisted work across multiple Git repositories without allowing agents to operate directly in normal clones, system directories, or production environments.

## Agent boundaries

Agents may:

- read workspace documentation, policies, prompts, skills, templates, and repository maps
- create or update task artifacts under `tasks/<task>/` when operating from the product workspace
- propose changes to templates, policies, prompts, and skills
- draft GitLab issue and merge request text
- run non-destructive local scripts under `bin/`

Agents must not:

- read `.env`, `.env.*`, kubeconfigs, private keys, tokens, password-manager exports, or cloud credential files
- access production systems or production Kubernetes contexts
- push to protected branches
- merge merge requests
- run destructive filesystem commands outside the product workspace
- alter security policy to bypass guardrails

## Workspace model

Expected product workspace layout:

```text
~/workspaces/<product>/
  control/
  repos/
  worktrees/
  tasks/
  docs/
  prompts/
  logs/
  metrics/
  sandboxes/
  tmp/
```

Agents should work in `worktrees/` or `sandboxes/` only, normally through `bin/ai-agent-guard`.

## Shared skills

Shared skills live in:

```text
.agents/skills/<skill-name>/SKILL.md
```

Use them for repeatable SDLC workflows such as issue intake, impact analysis, ADR authoring, implementation planning, risk assessment, quality gate review, and merge request preparation.

Skills do not grant permissions. The policy in `policies/agent-policy.md` and the guard scripts remain authoritative.

## Standard task flow

1. Use `gitlab-issue-intake` when starting from a GitLab issue.
2. Use `cross-project-impact-analysis` for multi-repo, API, Helm, mobile, pipeline, or integration impact.
3. Use `prd-drafting` when requirements are unclear.
4. Use `adr-authoring` when architecture or operational design changes.
5. Use `implementation-planning` before editing code.
6. Use `test-strategy` to define required validation.
7. Use `risk-assessment` before implementation and again before MR if risk changed.
8. Use `quality-gate-review` after local checks.
9. Use `merge-request-prep` before creating or updating a GitLab MR.
10. Use `runbook-update` and `dora-log-update` when applicable.

## Files to keep stable

- `policies/agent-policy.md`
- `config/workflow.yaml`
- `config/tools.yaml`
- `config/repositories.example.yaml`
- `docs/cross-project-map.md`
- `.agents/skills/*/SKILL.md`
- `templates/repo/AGENTS.md`
- `templates/task/*.md`

## Quality expectations

All generated artifacts must be explicit about:

- evidence used
- assumptions
- open questions
- tests run or skipped
- residual risk
- required human decisions
