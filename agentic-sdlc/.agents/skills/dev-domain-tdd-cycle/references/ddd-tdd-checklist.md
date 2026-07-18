# DDD/TDD checklist

## Before coding

- Is the target behavior described in domain language?
- Are acceptance criteria explicit?
- Is there a domain model, glossary, or existing code vocabulary to follow?
- Is the change within a single bounded context?
- Is the repository boundary clear?
- Is the smallest vertical slice identified?

## Red

- Does the failing test express behavior rather than implementation detail?
- Does the test fail for the expected reason?
- Is the failure captured in the task notes?

## Green

- Is the implementation minimal?
- Are domain invariants preserved?
- Are integration boundaries respected?

## Refactor

- Did names improve toward ubiquitous language?
- Did duplication reduce without hiding behavior?
- Did test intent remain readable?
- Did the public contract remain compatible unless the spec says otherwise?

## Stop conditions

Stop and request human or architect input if:

- A bounded context boundary changes.
- A public API or contract changes unexpectedly.
- A domain invariant is unclear.
- Test setup requires production secrets or production services.
- The implementation requires broad refactoring outside the approved scope.
