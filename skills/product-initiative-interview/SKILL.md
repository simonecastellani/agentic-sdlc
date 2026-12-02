---
name: product-initiative-interview
description: TPM-owned discovery skill. Use before PRD or GitLab work items exist, when an initiative, problem, or idea is underspecified and the TPM needs to extract intent, users, success criteria, constraints, and non-goals. Do not use for architecture decisions or implementation planning.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: tpm
  allowed_roles: tpm
  phase: frame
---

# Product initiative interview

## Purpose

Turn a vague initiative into confirmed intent before PRD, architecture, task breakdown, or implementation begins.

## Ownership

`tpm` owns discovery. Other roles consume the confirmed intent but do not own this procedure.

## Invocation

Use for an underspecified initiative, idea, complaint, opportunity, or business goal. Do not use when an approved PRD exists, the work is a narrow implementation task, or the user requests a quick mechanical operation.

## Required inputs

- Raw initiative or problem statement.
- Available notes, stakeholder messages, and context links.

## Preconditions

The user, outcome, success measure, constraints, urgency, or non-goals remain unclear.

## Procedure

1. State a one-sentence outcome hypothesis and confidence percentage.
2. Ask one question at a time, including the best current guess.
3. Cover users, problem, why now, success, constraints, stakeholders, compliance, and non-goals.
4. Stop when intent can be restated with high confidence or a blocking unknown is explicit.
5. Obtain explicit confirmation before writing downstream artifacts.

## Outputs

- `control/initiatives/<initiative-id>/intent.md`
- `control/initiatives/<initiative-id>/open-questions.md`

The intent records outcome, users/stakeholders, problem, why now, success criteria, constraints, out of scope, assumptions, open questions, and confirmation.

## Completion criteria

Intent is explicitly confirmed, or the blocking unknown is recorded with no downstream scope inferred.

## Boundaries

- Do not create architecture decisions or implementation tasks.
- Do not open GitLab work items unless explicitly requested.
- Do not modify source repositories.

## Handoffs

Provide confirmed intent to `tpm` PRD/refinement work and to downstream `architect`, `qa`, and specialist roles.
