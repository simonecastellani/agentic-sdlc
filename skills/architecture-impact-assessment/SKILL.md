---
name: architecture-impact-assessment
description: Architect-owned impact/risk skill. Use after PRD or confirmed change request to identify cross-project, API, data, platform, security, test, and operational impact. Do not use for product discovery or coding.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: architect
  allowed_roles: architect
  phase: design-plan
---

# Architecture impact assessment

## Purpose

Identify cross-project, contract, data, delivery, compatibility, validation, and operational impact of approved product scope.

## Ownership

`architect` owns impact analysis. `tpm` supplies scope; `qa`, `security`, and `platform` supply specialist validation.

## Invocation

Use after a PRD or change request is approved and before architecture decisions or implementation planning.

## Required inputs

- Approved PRD or change request.
- Repository and cross-project maps.
- Known contracts, APIs, charts, pipelines, and clients.

## Preconditions

Product scope is stable enough to identify affected systems; unknowns may be recorded rather than guessed.

## Procedure

1. Identify affected domains and repositories.
2. Map producer and consumer relationships.
3. Assess API, contract, data, configuration, and deployment impact.
4. Identify compatibility and migration requirements.
5. Request needed QA, security, and platform reviews.
6. Decide whether an ADR or technical spec is required.

## Outputs

- `control/initiatives/<initiative-id>/impact-assessment.md`
- `control/initiatives/<initiative-id>/open-questions.md`

Cover repositories, contracts, runtime, data, compatibility, tests, specialist reviews, risks, and the recommended next artifact.

## Completion criteria

Affected boundaries, risks, unknowns, migration needs, and follow-on architecture artifacts are explicit.

## Boundaries

- Do not implement code, create product scope, or run deployment commands.

## Handoffs

Send decision needs to `architecture-adr`, model changes to `architecture-domain-modeling`, and implementation detail to `architecture-technical-spec`.
