---
description: Review a spec or change for abuse cases and sensitive failure modes.
agent: security
skill: security-abuse-case-review
intent: review-security-abuse-cases
write_mode: scoped-write
---

## Inputs

- Approved spec, current diff, acceptance and QA evidence, trust boundaries, and data-flow context.

## Requested outcome

- Identify exploitable misuse, data exposure, authorization gaps, unsafe defaults, logging risks, and operational attack paths.

## Constraints

- Act only as `security` using `security-abuse-case-review`.
- Do not read secrets, modify implementation, deploy, or claim unsupported exploitability.

## Required output

- Severity-ordered abuse cases, mitigations, blockers, and residual risk.

## Artifact destination

- `tasks/<task>/security-abuse-case-review.md`
- `control/initiatives/<initiative-id>/security-abuse-case-review.md` for initiative-level review.

## Validation

- Cover relevant trust boundaries and map every finding to evidence, impact, and a concrete mitigation or accepted residual risk.
