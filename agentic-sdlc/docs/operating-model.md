# AI SDLC operating model

## Roles

- Human owner: accountable for scope, risk, approval, and merge.
- Agent: performs local analysis, edits, tests, documentation, and MR drafting within approved boundaries.
- Reviewer: validates correctness, security, maintainability, and operational safety.

## Standard flow

1. Intake from GitLab issue.
2. Create task folder.
3. Run `gitlab-issue-intake`.
4. Run `cross-project-impact-analysis` when multi-repo or integration impact is possible.
5. Run `prd-drafting` when requirements are unclear.
6. Run `adr-authoring` when an architectural decision is required.
7. Run `implementation-planning` before edits.
8. Create Git worktree.
9. Run preflight through `ai-agent-guard`.
10. Agent implements locally.
11. Run `test-strategy` and local quality gate.
12. Run `quality-gate-review`.
13. Run `risk-assessment` before MR.
14. Run `merge-request-prep`.
15. Human reviews diff.
16. Create GitLab MR as draft.
17. CI/review/merge through normal team process.
18. Run `runbook-update` and `dora-log-update` when relevant.

## Skills and scripts

Use scripts for deterministic operations:

- `bin/ai-task-new`: create a traceable local task folder
- `bin/ai-worktree-new`: create an isolated Git worktree
- `bin/ai-agent-guard`: enforce workspace location and preflight before starting an agent
- `bin/ai-preflight`: detect unsafe files and protected branches
- `bin/ai-quality-gate`: run local quality checks
- `bin/ai-skills-sync`: copy shared skills into a repository for agents that prefer repo-local discovery

Use skills for repeatable reasoning workflows:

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

Skills do not grant permissions. The policy in `policies/agent-policy.md`, ignore files, worktree isolation, and guard scripts remain authoritative.

## Required task artifacts

Every non-trivial task should maintain:

- `prompt.md`
- `plan.md`
- `changes.md`
- `test-results.md`
- `risk.md`
- `review.md`

Task-specific generated artifacts should go under:

```text
tasks/<task>/outputs/
```

Examples:

- `intake-summary.md`
- `prd.md`
- `cross-project-impact.md`
- `implementation-plan.md`
- `test-strategy.md`
- `merge-request-description.md`
- `runbook-update-summary.md`

## Human approval triggers

Require explicit human approval before:

- adding production dependencies
- changing authentication or authorization behavior
- changing data models or migrations
- changing API contracts
- changing Helm/Kubernetes runtime behavior
- changing CI/CD deployment behavior
- accessing any non-local environment
- pushing branches or creating MRs
- deleting files outside the task scope

## Export to team

Share `control/` as a Git repository.
Each product team customizes:

- repository map
- domain map
- shared skills
- AGENTS.md template
- quality gates
- MR templates
- prompt library
