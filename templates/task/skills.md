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

## Five-phase implementation loop

Use role-owned skills in this order. QA defines acceptance behavior and required evidence before Dev changes production code.

| Phase | Owner | Skill and outcome |
|---|---|---|
| 1. Acceptance | QA | `qa-acceptance-test-design`: acceptance examples and evidence requirements |
| 2. Implementation | Dev | `dev-domain-tdd-cycle`: smallest red-green-refactor domain slice |
| 3. Validation | QA | `qa-quality-gate-review`: independent validation and coverage gaps |
| 4. Risk and review | Security, Platform when affected, Reviewer, Adversarial reviewer | `security-*`, `platform-*`, `review-change-review`, then `review-adversarial-review` |
| 5. Decision and MR package | Human, then Release manager | Decide whether to iterate or escalate; use `release-*` only when approved for MR preparation |

Use `architecture-domain-modeling` before phase 1 when domain boundaries or ubiquitous language are unclear. A failed phase returns to the earliest affected phase and preserves each role's evidence separately.
