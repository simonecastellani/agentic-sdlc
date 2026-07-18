# Role skills used for this task

## Selected role

- [ ] TPM
- [ ] Architect
- [ ] Dev
- [ ] QA
- [ ] Security
- [ ] Platform
- [ ] Reviewer
- [ ] Release manager
- [ ] Knowledge

## Skills allowed for this task

Use only role-owned skills unless a human explicitly approves a handoff.

| Role | Skills |
|---|---|
| TPM | `product-*` |
| Architect | `architecture-*` |
| Dev | `dev-*` |
| QA | `qa-*` |
| Security | `security-*` |
| Platform | `platform-*` |
| Reviewer | `review-*` |
| Release manager | `release-*` |
| Knowledge | `knowledge-*`, `codebase-knowledge-acquisition` |

## Skills actually used

| Skill | Role | Output artifact | Notes |
|---|---|---|---|

## DDD/TDD loop skills

Use these when the task is in implementation:

- Architect: `architecture-domain-modeling`, if domain boundaries or ubiquitous language are unclear.
- QA: `qa-acceptance-test-design` before implementation or before expanding implementation scope.
- Dev: `dev-domain-tdd-cycle` for red-green-refactor slices.
- QA: `qa-quality-gate-review` after each meaningful slice.
- Security: `security-abuse-case-review` for abuse cases and sensitive failure modes.
- Reviewer: `review-change-review` for constructive review.
- Adversarial reviewer: `review-adversarial-review` before MR packaging.
