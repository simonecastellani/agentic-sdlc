# Task prompt: {{TASK_ID}}

Issue: {{ISSUE_ID}}
Slug: {{TASK_SLUG}}

## Objective

TBD

## SDLC phase

TBD: discovery | architecture | implementation | validation | release | operations

## Affected repositories

- TBD

## Acceptance criteria

- TBD

## Constraints

- No production access
- No secrets or tokens
- Use worktrees only
- Run relevant quality gate
- Write evidence into this task folder

## Suggested skills

Select the minimum necessary skills for this task:

- [ ] `gitlab-issue-intake` - when starting from a GitLab issue
- [ ] `repo-onboarding` - when the repository is unfamiliar or under-documented
- [ ] `prd-drafting` - when requirements are unclear
- [ ] `cross-project-impact-analysis` - when more than one repo/system may be affected
- [ ] `adr-authoring` - when an architecture/operational decision is needed
- [ ] `implementation-planning` - before editing code
- [ ] `test-strategy` - before validation
- [ ] `risk-assessment` - before implementation and before MR
- [ ] `quality-gate-review` - after local checks
- [ ] `merge-request-prep` - before creating/updating MR
- [ ] `runbook-update` - when operational behavior changes
- [ ] `dora-log-update` - when delivery metrics should be updated

## Initial prompt for agent

TBD

## Required outputs

- `plan.md`
- `changes.md`
- `test-results.md`
- `risk.md`
- `review.md`
- relevant files under `outputs/`
