# DDD/TDD agent loop

## Purpose

This workflow coordinates dev, QA, security, reviewer, and adversarial reviewer agents during implementation of a spec.

The same human may drive all agents. Role separation is still required because it reduces blind spots and prevents the implementing agent from self-certifying the change.

## Principle

- Architect defines domain boundaries and technical spec.
- QA defines acceptance examples and validation evidence.
- Dev implements the smallest domain slice using red-green-refactor.
- Security reviews abuse cases and sensitive failure modes.
- Reviewer performs independent correctness and maintainability review.
- Adversarial reviewer attacks assumptions, weak tests, hidden coupling, compatibility gaps, and false confidence.
- Human decides whether to continue, escalate, or prepare MR.

## Loop

```text
spec + domain model + acceptance criteria
  -> QA acceptance test design
  -> Dev red-green-refactor slice
  -> QA quality gate review
  -> Security / abuse-case review
  -> Independent review
  -> Adversarial review
  -> Human iteration decision
  -> repeat or prepare MR
```

## Entry criteria

- Approved spec or explicit human instruction.
- Isolated worktree.
- Non-protected branch.
- Domain language identified.
- Acceptance criteria exist or QA creates them before implementation proceeds.

## Stop conditions

Stop the dev loop and escalate when:

- A bounded context boundary changes.
- A public API or contract changes unexpectedly.
- Domain invariants are unclear.
- QA cannot define meaningful acceptance evidence.
- Security finds a high or critical unresolved risk.
- Adversarial review finds a blocking assumption.
- Validation requires production secrets, production clusters, or production data.

## Handoff artifacts

| Artifact | Owner | Consumers |
|---|---|---|
| `domain-model.md` | Architect | Dev, QA, reviewer |
| `acceptance-tests.md` | QA | Dev, reviewer, release-manager |
| `iteration-loop.md` | Human/agents | All roles |
| `changes.md` | Dev | QA, reviewer, release-manager |
| `test-results.md` | QA/Dev | Reviewer, release-manager |
| `risk.md` | Security/reviewer | Release-manager, human |
| `adversarial-review.md` | Adversarial reviewer | Human, dev, architect |

## Same-human usage

When one human drives multiple agents, use a strict sequence and ask each role to ignore previous role authority unless supported by evidence.

Example:

```text
@qa design acceptance examples for this spec. Do not implement.
@dev implement the smallest red-green-refactor slice using the QA examples.
@qa validate the slice and update test evidence.
@security run abuse-case review on the diff.
@reviewer perform independent change review.
@adversarial-reviewer attack the assumptions and weak evidence.
```

## Decision states

- `iterate`: fix implementation or tests.
- `refactor`: improve design without changing behavior.
- `escalate-architect`: domain or architecture issue.
- `escalate-tpm`: requirement ambiguity.
- `escalate-platform`: delivery or runtime issue.
- `ready-for-mr`: evidence is sufficient for MR preparation.
