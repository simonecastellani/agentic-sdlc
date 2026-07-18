# Operating model

## Principle

Use role-owned agents and skills. Do not let one all-powerful agent own the entire SDLC.

## Roles

| Role | Primary responsibility |
|---|---|
| TPM | initiative discovery, PRD, GitLab epic/issue breakdown, sync map |
| Architect | impact assessment, ADR, technical spec, cross-repo task contracts |
| Dev | implementation in isolated worktree |
| QA | test strategy and quality evidence |
| Security | security risk review |
| Platform | Helm/Kubernetes/CI/CD delivery impact |
| Reviewer | independent read-only review |
| Release manager | MR package, rollout, rollback, DORA |
| Knowledge | docs, codebase knowledge, cross-project map |

## End-to-end workflow

```text
1. @tpm uses product-initiative-interview.
2. @tpm uses product-idea-refinement if needed.
3. @tpm uses product-prd-authoring.
4. @tpm uses product-workitem-breakdown and product-workitem-sync.
5. @architect uses architecture-impact-assessment.
6. @architect uses architecture-adr and architecture-technical-spec when needed.
7. @dev uses dev-execution-plan and dev-implementation in a worktree.
8. @qa validates with qa-test-strategy and qa-quality-gate-review.
9. @security reviews with security-risk-review.
10. @platform reviews with platform-delivery-impact.
11. @reviewer performs review-change-review.
12. @release-manager uses release-mr-preparation and release-dora-update.
13. @knowledge updates durable docs and cross-project map.
```

## Guardrails

- Worktrees for implementation.
- No production access.
- No secret reads.
- No merge/deploy by agents.
- Explicit sync plans for GitLab.
