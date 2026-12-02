---
name: security-risk-review
description: Security-owned review skill. Use to review a PRD, architecture spec, diff, Helm/Kubernetes config, or dependencies for security risks, secret exposure, auth/authz, sensitive logging, and residual risk. Do not use for product or architecture ownership.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: security
  allowed_roles: security
  phase: verify-decide
---

# Security risk review

## Purpose

Assess a design or change for security risks, control gaps, production access exposure, mitigation, and residual risk.

## Ownership

`security` owns broad security risk review; `security-abuse-case-review` owns explicit misuse-path analysis.

## Invocation

Use for a PRD, technical spec, diff, dependency change, or Helm/Kubernetes configuration requiring security validation.

## Required inputs

- Proposed design or current diff.
- Relevant data, auth/authz, dependency, logging, and deployment context.
- Available test and validation evidence.

## Preconditions

Review can proceed without opening secret files or accessing production systems.

## Procedure

1. Review changed files or the proposed design.
2. Check auth/authz, input validation, data handling, secret exposure, logging, dependencies, and deployment configuration.
3. Identify production access risk.
4. Assign severity, mitigation, and owner.
5. Record residual risk and missing evidence.

## Outputs

- `tasks/<task>/security-risk-review.md`
- `control/initiatives/<initiative-id>/security-risk-review.md`, for initiative-level review.

## Completion criteria

Findings have evidence, severity, mitigation ownership, and residual risk; missing evidence is explicit.

## Boundaries

- Do not read `.env`, private keys, kubeconfigs, or tokens.
- Do not modify source code or artifacts other than the dedicated review.
- Do not deploy or run cluster commands.

## Handoffs

Send remediation to `dev` or `architect`; provide the review to QA and independent reviewers.
