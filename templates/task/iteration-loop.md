# Five-phase QA-first iteration loop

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

## Phase 1: QA acceptance

- [ ] QA defined acceptance examples before implementation
- [ ] Required validation evidence is explicit
- Acceptance artifact:

## Phase 2: Dev implementation

- [ ] Dev selected the smallest domain slice
- [ ] Red-green-refactor evidence is recorded
- Dev evidence:

## Phase 3: QA validation

- [ ] QA independently ran or verified required quality gates
- [ ] Coverage gaps and regressions are documented
- QA validation:

## Phase 4: Risk and independent review

- [ ] Security risk and abuse cases reviewed
- [ ] Platform impact reviewed when applicable
- [ ] Constructive independent review completed
- [ ] Adversarial review completed
- Review evidence:

## Phase 5: Human decision and MR package

- [ ] Human selected an iteration decision
- [ ] Release manager prepared the MR package only if approved
- Decision evidence:

## Iteration log

| Phase | Role | Action | Evidence | Decision |
|---|---|---|---|---|
| 1 | QA | Define acceptance examples and evidence |  |  |
| 2 | Dev | Red-green-refactor domain slice |  |  |
| 3 | QA | Validate quality gates and coverage |  |  |
| 4 | Security / Platform / Reviewers | Assess risk and challenge the change |  |  |
| 5 | Human / Release manager | Iterate, escalate, or prepare MR package |  |  |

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
