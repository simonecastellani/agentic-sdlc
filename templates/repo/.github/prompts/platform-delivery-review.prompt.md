---
description: Review delivery, runtime configuration, CI/CD, rollout, and rollback impact.
agent: platform
skill: platform-delivery-impact
intent: review-delivery-impact
write_mode: scoped-write
---

## Inputs

- Approved spec, current diff, Helm or Kubernetes assets, CI/CD configuration, and runtime constraints.

## Requested outcome

- Identify deployment, environment, scaling, observability, configuration, rollout, and rollback impact.

## Constraints

- Act only as `platform` using `platform-delivery-impact`.
- Use safe local validation only; do not access clusters, install or upgrade releases, deploy, or modify application code.

## Required output

- Delivery findings, safe validation results, required mitigations, and residual operational risk.

## Artifact destination

- `tasks/<task>/platform-review.md`
- `control/initiatives/<initiative-id>/delivery-impact.md` for initiative-level review.

## Validation

- Trace delivery claims to manifests, charts, pipelines, configuration, or explicit assumptions.
