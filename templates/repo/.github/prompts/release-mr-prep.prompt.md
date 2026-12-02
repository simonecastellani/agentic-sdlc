---
description: Prepare a GitLab MR description with rollout, rollback, and validation evidence.
agent: release-manager
skill: release-mr-preparation
intent: prepare-merge-request
write_mode: scoped-write
---

## Inputs

- Approved task or spec, diff summary, QA and review evidence, known risks, and rollout constraints.

## Requested outcome

- Prepare an accurate GitLab MR package with validation, rollout, rollback, reviewer, and residual-risk context.

## Constraints

- Act only as `release-manager` using `release-mr-preparation`.
- Do not merge, deploy, invent evidence, or hide failed validation.

## Required output

- MR description, reviewer checklist, rollout plan, rollback plan, and visible unresolved risks.

## Artifact destination

- `tasks/<task>/mr-description.md`

## Validation

- Confirm every readiness claim links to evidence and every failure or residual risk remains visible.
