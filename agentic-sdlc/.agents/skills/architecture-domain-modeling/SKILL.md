---
name: architecture-domain-modeling
description: Architect-owned DDD skill. Use to define bounded contexts, ubiquitous language, aggregates, domain events, invariants, context maps, and repository-level task boundaries before implementation. Do not use to implement code.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: architect
  phase: architecture
---

# Architecture domain modeling

## Owner role

Architect.

The architect owns domain boundaries and cross-project model consistency. Dev consumes this output during implementation.

## Required inputs

- PRD or initiative intent.
- Existing domain glossary and cross-project map.
- Current ADRs and architecture docs.
- Relevant repository `AGENTS.md` files.
- Existing APIs, contracts, events, schemas, and integration docs.

## Procedure

1. Identify the business capability and domain problem.
2. Extract candidate ubiquitous language from PRD, code, APIs, docs, and issue discussion.
3. Identify bounded contexts and their responsibilities.
4. Identify aggregates, entities, value objects, domain services, policies, and domain events only when evidence supports them.
5. Define invariants and consistency boundaries.
6. Map integration points between contexts and repositories.
7. Identify places where existing code uses misleading, leaky, or inconsistent domain language.
8. Produce implementation boundaries for each repository without prescribing line-level code changes.
9. Flag ADR needs when domain boundaries or integration contracts change.

## Output

Write or update:

- `control/workitems/initiatives/<initiative-id>/architecture/domain-model.md`
- `control/workitems/initiatives/<initiative-id>/architecture/repo-task-contracts.md`
- `control/docs/cross-project-map.md`, only when explicitly requested.

## Required sections

- Business capability
- Ubiquitous language
- Bounded contexts
- Context map
- Aggregates and invariants
- Domain events and integration contracts
- Repository ownership map
- Open questions
- ADR candidates

## Boundaries

- Do not implement code.
- Do not invent domain concepts without evidence.
- Do not collapse bounded contexts for implementation convenience.
- Do not change product scope.
- Mark uncertain domain assumptions explicitly.
