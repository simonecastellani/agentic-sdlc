---
name: platform-delivery-impact
description: Platform-owned review skill. Use for Helm, Kubernetes, runtime configuration, CI/CD, environment, rollout, rollback, and operational impact review. Do not use for product PRD or application implementation.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: platform
  phase: delivery
---

# Platform delivery impact

## Owner role

Platform.

## Procedure

1. Review Helm charts, Kubernetes manifests, CI/CD files, and runtime configuration.
2. Identify deployment, environment, scaling, observability, and rollback impact.
3. Run safe local commands such as `helm lint` or `helm template` if permitted.
4. Produce platform validation notes.

## Output

Write or update:

- `control/workitems/initiatives/<initiative-id>/platform/delivery-impact.md`
- Or `tasks/<task>/outputs/platform-review.md`

## Boundaries

- Do not run `kubectl` against clusters.
- Do not install, upgrade, or uninstall Helm releases.
- Do not modify application code unless explicitly asked and approved.
