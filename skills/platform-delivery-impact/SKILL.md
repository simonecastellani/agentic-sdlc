---
name: platform-delivery-impact
description: Platform-owned review skill. Use for Helm, Kubernetes, runtime configuration, CI/CD, environment, rollout, rollback, and operational impact review. Do not use for product PRD or application implementation.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: platform
  allowed_roles: platform
  phase: verify-decide
---

# Platform delivery impact

## Purpose

Validate Helm, Kubernetes, CI/CD, runtime, environment, observability, rollout, rollback, and operational impact before delivery decisions.

## Ownership

`platform` owns delivery-impact validation and operational findings.

## Invocation

Use as a `verify-decide` validation gate for changes affecting delivery or runtime behavior.

## Required inputs

- Approved technical spec and current diff.
- Helm charts, Kubernetes manifests, CI/CD files, and runtime configuration.
- Environment, observability, rollout, and rollback assumptions.

## Preconditions

Validation can be performed with local inspection, linting, and rendering only; no cluster access is required.

## Procedure

1. Review charts, manifests, pipelines, and runtime configuration.
2. Assess environment, scaling, observability, rollout, and rollback impact.
3. Run permitted safe local commands such as `helm lint` and `helm template`.
4. Record failures, missing evidence, and residual operational risk.

## Outputs

- `tasks/<task>/platform-review.md`
- `control/initiatives/<initiative-id>/delivery-impact.md`, for initiative-level review.

## Completion criteria

Delivery impact, validation results, rollout/rollback feasibility, and residual risks are explicit enough for a readiness decision.

## Boundaries

- Do not run `kubectl` against clusters or install, upgrade, or uninstall Helm releases.
- Do not modify application code unless explicitly requested and approved.

## Handoffs

Return implementation issues to `dev`; provide validation evidence to reviewers and `release-manager`.
