---
name: security-abuse-case-review
description: Security-owned adversarial security skill. Use to identify abuse cases, misuse paths, data leakage, auth/authz bypasses, unsafe defaults, and operational attack paths for a spec or diff. Do not use for generic code review.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: security
  phase: validation
---

# Security abuse case review

## Owner role

Security.

Security owns threat and abuse case analysis. Reviewer owns general adversarial product/code critique.

## Required inputs

- PRD, technical spec, or current diff.
- Data classification assumptions.
- Auth/authz model, if documented.
- API, event, or integration contract changes.
- Helm/Kubernetes/config changes, if relevant.

## Procedure

1. Identify assets, trust boundaries, actors, and data sensitivity.
2. List abuse cases and misuse paths.
3. Check authorization, authentication, tenant isolation, input validation, output encoding, logging, and auditability.
4. Check whether errors, retries, timeouts, and fallback paths leak or corrupt data.
5. Check secrets and configuration exposure without reading secret files.
6. Identify missing tests, controls, or telemetry.
7. Assign severity and mitigation owner.

## Output

Write or update:

- `tasks/<task>/outputs/security-abuse-cases.md`
- `tasks/<task>/risk.md`
- `control/workitems/initiatives/<initiative-id>/security/security-review.md`, if initiative-level.

## Required sections

- Assets and trust boundaries
- Abuse cases
- Security findings by severity
- Required tests or controls
- Residual risk
- Human approval required

## Boundaries

- Do not read `.env`, keys, tokens, kubeconfigs, or production credentials.
- Do not modify code.
- Do not run production or cluster commands.
- Do not provide exploit instructions beyond what is required for internal defensive review.
