---
name: architecture-technical-spec
description: Architect-owned technical specification skill. Use to translate an approved PRD and ADRs into cross-repository technical specs and repo-level task contracts. Do not use for product discovery or code implementation.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: architect
  allowed_roles: architect
  phase: design-plan
---

# Architecture technical spec

## Purpose

Translate approved product and architecture decisions into concrete cross-repository implementation contracts.

## Ownership

`architect` owns the technical contract; `dev` owns implementation mechanics.

## Invocation

Use after impact assessment and required architecture decisions, before repository execution planning.

## Required inputs

- Approved PRD.
- Impact assessment.
- Approved or proposed ADRs.
- Repository and cross-project maps.

## Preconditions

Run `architecture-domain-modeling` first when domain behavior or cross-context boundaries change. Record unresolved decisions rather than silently choosing them.

## Procedure

1. Define target architecture and constraints.
2. Split work by repository and integration boundary.
3. Define API, contract, data, and configuration changes.
4. Define migration, rollout, and rollback requirements.
5. Define repo-level implementation tasks.
6. Assign QA, security, and platform validation responsibilities.

## Outputs

- `control/initiatives/<initiative-id>/technical-spec.md`
- `control/initiatives/<initiative-id>/repo-task-contracts.md`

Include architecture summary, repositories, sequencing, contracts, data/config/delivery changes, repo tasks, tests, specialist considerations, rollout, rollback, and open questions.

## Completion criteria

Each affected repository has an implementable contract, cross-project sequencing is explicit, and validation and migration requirements are assigned.

## Boundaries

- Do not edit source code, create product acceptance criteria, or create MR descriptions.

## Handoffs

Hand repository contracts to `dev` and validation responsibilities to `qa`, `security`, and `platform`.
