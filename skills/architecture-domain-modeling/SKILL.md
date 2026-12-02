---
name: architecture-domain-modeling
description: Architect-owned DDD skill. Use to define bounded contexts, ubiquitous language, aggregates, domain events, invariants, context maps, and repository-level task boundaries before implementation. Do not use to implement code.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: architect
  allowed_roles: architect
  phase: design-plan
---

# Architecture domain modeling

## Purpose

Define evidence-backed domain language, boundaries, invariants, events, context relationships, and repository task boundaries.

## Ownership

`architect` owns domain boundaries and cross-project model consistency; `dev` consumes the model during implementation.

## Invocation

Use before implementation when behavior or cross-context boundaries require explicit domain modeling.

## Required inputs

- PRD or initiative intent.
- Domain glossary and cross-project map.
- Current ADRs and architecture docs.
- Relevant repository `AGENTS.md` files.
- Existing APIs, contracts, events, schemas, and integration docs.

## Preconditions

Relevant source evidence is available; unsupported concepts and uncertain assumptions will be marked explicitly.

## Procedure

1. Identify the business capability and domain problem.
2. Extract candidate ubiquitous language from requirements, code, contracts, docs, and discussions.
3. Define bounded contexts and responsibilities.
4. Model aggregates, entities, value objects, services, policies, and events only when evidence supports them.
5. Define invariants and consistency boundaries.
6. Map context and repository integrations.
7. Identify misleading or leaky existing language.
8. Define repository implementation boundaries without line-level design.
9. Flag ADR needs for boundary or contract changes.

## Outputs

- `control/initiatives/<initiative-id>/domain-model.md`
- `control/initiatives/<initiative-id>/repo-task-contracts.md`
- `control/docs/cross-project-map.md`, only when explicitly requested.

Include capability, ubiquitous language, contexts, context map, aggregates, invariants, events, contracts, repository ownership, open questions, and ADR candidates.

## Completion criteria

Boundaries, invariants, integrations, repository ownership, unknowns, and ADR candidates are explicit and evidence-backed.

## Boundaries

- Do not implement code, invent unsupported concepts, collapse contexts for convenience, or change product scope.

## Handoffs

Provide the model to `architecture-technical-spec` and `dev`; route consequential choices to `architecture-adr`.
