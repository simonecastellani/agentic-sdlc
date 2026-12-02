---
name: security-abuse-case-review
description: Security-owned adversarial security skill. Use to identify abuse cases, misuse paths, data leakage, auth/authz bypasses, unsafe defaults, and operational attack paths for a spec or diff. Do not use for generic code review.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: security
  allowed_roles: security
  phase: verify-decide
---

# Security abuse case review

## Purpose

Identify threat-oriented abuse cases, misuse paths, data leakage, bypasses, unsafe defaults, and operational attack paths.

## Ownership

`security` owns threat and abuse-case analysis; `adversarial-reviewer` owns general hostile quality critique.

## Invocation

Use when a PRD, spec, diff, or configuration change requires explicit misuse-path analysis.

## Required inputs

- PRD, technical spec, or current diff.
- Data classification assumptions.
- Documented auth/authz model.
- Changed API, event, integration, Helm, Kubernetes, or runtime contracts.

## Preconditions

Assets and trust boundaries can be assessed without reading secrets or accessing production.

## Procedure

1. Identify assets, actors, trust boundaries, and data sensitivity.
2. Enumerate abuse cases and misuse paths.
3. Check authentication, authorization, tenant isolation, validation, encoding, logging, and auditability.
4. Examine errors, retries, timeouts, and fallbacks for leakage or corruption.
5. Assess secret and configuration exposure without reading secret files.
6. Identify missing tests, controls, and telemetry.
7. Assign severity and mitigation owner.

## Outputs

- `tasks/<task>/security-abuse-case-review.md`
- `control/initiatives/<initiative-id>/security-abuse-case-review.md`, for initiative-level review.

Include assets, boundaries, abuse cases, severity, required controls/tests, residual risk, and required human approval.

## Completion criteria

Material abuse paths have evidence, severity, mitigation ownership, required controls, and explicit residual risk.

## Boundaries

- Do not read secrets or production credentials, modify code or other artifacts, or run production/cluster commands.
- Do not provide exploit detail beyond internal defensive review needs.

## Handoffs

Send mitigations to `dev`, `architect`, or `platform`; provide findings to QA and independent reviewers.
