# Dev / QA / Security / Review iteration loop

## Loop objective

- Task:
- Current hypothesis:
- Target behavior:
- Domain slice:

## Roles used in this iteration

- [ ] Dev
- [ ] QA
- [ ] Security
- [ ] Reviewer
- [ ] Adversarial reviewer
- [ ] Platform
- [ ] Architect escalation

## Entry criteria

- [ ] Approved PRD/spec or explicit human instruction exists
- [ ] Worktree is isolated
- [ ] Branch is not protected
- [ ] Domain language and acceptance criteria are understood
- [ ] Stop conditions are known

## Iteration log

| Step | Role | Action | Evidence | Decision |
|---|---|---|---|---|
| 1 | Dev | Red test / implementation slice |  |  |
| 2 | QA | Validation / missing coverage |  |  |
| 3 | Security | Security or abuse-case check |  |  |
| 4 | Reviewer | Independent review |  |  |
| 5 | Adversarial reviewer | Break assumptions |  |  |

## Decision

- [ ] Continue implementation
- [ ] Add or fix tests
- [ ] Refactor
- [ ] Escalate to architect
- [ ] Escalate to platform
- [ ] Escalate to TPM/product
- [ ] Ready for MR preparation

## Residual risks

-
