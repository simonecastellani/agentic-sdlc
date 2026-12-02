---
name: product-prd-authoring
description: TPM-owned PRD skill. Use to produce a product requirements document from confirmed intent and refined direction. It defines product scope, acceptance criteria, success metrics, dependencies, and non-goals. It must not define implementation architecture.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: tpm
  allowed_roles: tpm
  phase: frame
---

# Product PRD authoring

## Purpose

Produce a reviewable product requirements document from confirmed intent and product direction without prescribing implementation.

## Ownership

`tpm` owns product scope, requirements, acceptance criteria, and success measures.

## Invocation

Use after intent is confirmed and before architecture design or GitLab work item creation.

## Required inputs

- Confirmed intent.
- Refined idea one-pager, if available.
- Stakeholder constraints.
- Known repositories or domains, if available.

## Preconditions

Product intent is confirmed; unresolved technical choices can remain explicit questions.

## Procedure

1. Read intent and the idea one-pager.
2. Define users, problem, scope, non-goals, success metrics, and acceptance criteria.
3. Identify dependencies, risks, assumptions, and required validation.
4. Route technical unknowns to `architect`, `platform`, `security`, or `qa`.
5. Produce a PRD suitable for review before work item creation.

## Outputs

- `control/initiatives/<initiative-id>/prd.md`

Include summary, background, users, goals, non-goals, scope, scenarios, functional and non-functional requirements, acceptance criteria, success metrics, dependencies, risks, assumptions, open questions, and suggested work item structure.

## Completion criteria

The PRD is reviewable, acceptance criteria are testable, and assumptions and open questions are explicit.

## Boundaries

- Do not prescribe architecture or edit source repositories.
- Do not create GitLab work items unless explicitly requested.

## Handoffs

Hand the approved PRD to `architect`, `qa`, and `product-workitem-breakdown`.
