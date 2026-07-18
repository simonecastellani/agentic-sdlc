# Adversarial review checklist

## Spec quality

- Is the behavior testable?
- Are acceptance criteria unambiguous?
- Are out-of-scope items explicit?
- Are old clients and consumers considered?

## Domain quality

- Are names aligned with ubiquitous language?
- Are invariants explicit?
- Are bounded context boundaries respected?
- Is infrastructure leaking into domain decisions?

## Test quality

- Do tests fail for the right reason?
- Is there at least one negative case for critical behavior?
- Are contract and integration assumptions covered?
- Are tests too coupled to implementation details?

## Delivery quality

- Is rollback realistic?
- Are migrations backward-compatible?
- Are feature flags or compatibility shims needed?
- Are operational signals sufficient?
