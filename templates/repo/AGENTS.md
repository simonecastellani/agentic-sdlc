# Repository agent guidance

This repository participates in an AI-assisted SDLC workspace.

## Operating model

- The product control plane owns high-level PRD, ADR, architecture docs, cross-project specs, and work item sync maps.
- This repository owns source code, repo-local docs, tests, CI config, and GitLab issues/MRs for repo-specific delivery.
- Agents must work inside isolated Git worktrees for implementation.
- Work follows five phases: `Frame -> Design/Plan -> Build -> Verify/Decide -> Deliver/Learn`.
- Build uses the canonical QA-first loop: QA acceptance design -> Dev red-green-refactor slice -> Verify/Decide.

## Role boundaries

| Role | Owns | Must not do |
|---|---|---|
| TPM | intent, PRD, work item breakdown | code, architecture decisions |
| Architect | impact, ADR, technical spec | product scope, implementation |
| Dev | implementation in worktree | PRD, ADR approval, deployment |
| QA | test strategy, quality gate evidence | production code implementation |
| Security | security review | reading secrets, code changes |
| Platform | Helm/Kubernetes/CI impact | deploy/install/upgrade |
| Reviewer | independent read-only review | file changes |
| Release manager | MR package, rollout, rollback, DORA | merge/deploy |
| Knowledge | docs, maps, onboarding | source changes, product scope |

## Skills

Shared skills are stored in:

```text
.agents/skills/<skill-name>/SKILL.md
```

Use skills by role prefix:

- `product-*` for TPM
- `architecture-*` for Architect
- `dev-*` for Dev
- `qa-*` for QA
- `security-*` for Security
- `platform-*` for Platform
- `review-*` for Reviewer
- `release-*` for Release manager
- `knowledge-*` and `codebase-knowledge-acquisition` for Knowledge

## Safety rules

Agents must not:

- read `.env`, `.env.*`, private keys, kubeconfigs, tokens, or secret stores
- work outside the current worktree unless explicitly approved
- push to protected branches
- merge MRs
- deploy or interact with production systems
- run `kubectl` against clusters
- run `helm install`, `helm upgrade`, or `helm uninstall`
- run destructive filesystem commands outside the repo

## Standard commands

Prefer repository-specific commands if defined. Otherwise standardize toward:

```bash
make setup
make format
make lint
make test
make contract-test
make security-check
make run
make clean
```

## Definition of done for AI-assisted implementation

- Approved task/spec exists.
- Work happened in an isolated worktree.
- Relevant tests or quality gates were run.
- `tasks/<task>/changes.md` was updated when applicable.
- `tasks/<task>/dev-test-results.md` was updated when applicable.
- Risk and rollback notes are explicit.
- MR description is prepared by release-manager or reviewed by a human.

## Build and verification

Build starts only after QA defines acceptance examples with `qa-acceptance-test-design`. Dev then uses `dev-domain-tdd-cycle` for the smallest approved slice and hands its evidence to Verify/Decide.

Verify/Decide runs QA quality gates, security abuse-case review, platform review when affected, constructive review, adversarial review when warranted, and a human readiness decision. A failed gate returns to the earliest affected phase; Dev never self-certifies readiness.

The same human may drive all agents, but every agent must preserve its role boundary and separate evidence.

Use task artifacts for handoff:

- `domain-model.md`
- `acceptance-tests.md`
- `iteration-loop.md`
- `changes.md`
- `dev-test-results.md`
- `qa-validation.md`
- `security-risk-review.md`
- `security-abuse-case-review.md`
- `platform-review.md`
- `constructive-review.md`
- `adversarial-review.md`
