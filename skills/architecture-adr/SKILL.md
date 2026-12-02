---
name: architecture-adr
description: Architect-owned ADR skill. Use to propose, write, update, supersede, or validate Architecture Decision Records. ADRs must include context, decision, alternatives, consequences, implementation notes, verification criteria, and links to affected repositories.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: architect
  allowed_roles: architect
  phase: design-plan
---

# Architecture ADR

## Purpose

Record consequential architecture decisions, alternatives, consequences, implementation notes, and verification criteria.

## Ownership

`architect` owns ADR authorship; a human approves the decision.

## Invocation

Use when a decision changes build, integration, delivery, security, or operations; is hard to reverse; affects multiple teams or repositories; or has meaningful alternatives. Do not use for routine implementation within an established pattern.

## Required inputs

- PRD or technical problem statement.
- Impact assessment.
- Existing ADR index.
- Affected repositories and contracts.

## Preconditions

The decision and its alternatives are material enough to preserve; existing ADRs have been checked for overlap.

## Procedure

1. Scan existing ADRs and architecture docs.
2. Capture intent and decision drivers.
3. Document options considered, including rejected options.
4. Use `assets/templates/simple-adr.md` for straightforward choices or `assets/templates/madr-style-adr.md` when richer drivers and roles matter.
5. Add implementation notes and verification criteria.
6. Validate with `references/adr-review-checklist.md`.
7. Keep status proposed until human approval.

## Outputs

- `control/docs/adr/NNNN-title.md` for product-level decisions, or `<repo>/docs/adr/NNNN-title.md` for repo-local decisions.
- Updated ADR index, if present.

## Completion criteria

Context, drivers, decision, alternatives, consequences, implementation guidance, verification, and approval status are explicit.

## Boundaries

- Do not approve your own ADR, implement before approval, or hide rejected options.

## Handoffs

After human approval, provide the ADR to `architecture-technical-spec`, `dev`, and relevant validation roles.
