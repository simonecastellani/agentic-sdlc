# Control plane agent guidance

This repository is the product-level AI SDLC control plane.

## Purpose

The control plane owns:

- Product knowledge base
- High-level work item management
- Initiatives, PRDs, ADRs, architecture docs, specs, diagrams
- Cross-project maps and relationships
- Agent skills, role policies, and repo templates
- Orchestration scripts for repositories and worktrees
- Synchronization maps between control-plane artifacts and GitLab work items

It does not own source implementation. Source implementation belongs to Git repositories under `repos/` and isolated worktrees under `worktrees/`.

## Source of truth model

- Control plane owns intent, PRD, ADR, architecture docs, cross-project specs, and sync maps.
- GitLab owns operational status, issue discussions, MR discussions, CI status, and merge state.
- Synchronization is explicit through `sync-map.yaml`, not hidden bidirectional sync.

## Role boundaries

| Role | Owns |
|---|---|
| TPM | `product-*` skills, PRD, work item breakdown, sync map |
| Architect | `architecture-*` skills, domain model, impact, ADR, technical spec |
| Dev | `dev-*` skills, DDD/TDD implementation in repo worktrees |
| QA | `qa-*` skills, acceptance examples, test strategy, validation evidence |
| Security | `security-*` skills, security risk and abuse-case review |
| Platform | `platform-*` skills, Helm/Kubernetes/CI delivery impact |
| Reviewer | `review-change-review`, independent constructive review |
| Adversarial reviewer | `review-adversarial-review`, hostile read-only review of assumptions and weak evidence |
| Release manager | `release-*` skills, MR package, rollout, rollback, DORA |
| Knowledge | `knowledge-*`, `codebase-knowledge-acquisition`, documentation |

## Rules

- Do not store secrets in this repository.
- Do not run agents against production systems.
- Do not let implementation agents work in `repos/` canonical clones; use `worktrees/`.
- Do not merge or deploy from agent sessions.
- Handoff by artifact: PRD -> impact/ADR/spec -> dev plan -> implementation -> validation -> MR package -> docs.

## Implementation loop

For non-trivial implementation work, use the DDD/TDD validation loop:

```text
QA acceptance examples
  -> Dev red-green-refactor domain slice
  -> QA quality gate review
  -> Security abuse-case review
  -> Constructive review
  -> Adversarial review
  -> Human decision
```

The same human may drive all agents, but each role must use its own skills and write role-specific evidence. Dev must not self-certify readiness.

Read `docs/ddd-tdd-agent-loop.md` before changing this workflow.

