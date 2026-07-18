---
name: security-risk-review
description: Security-owned review skill. Use to review a PRD, architecture spec, diff, Helm/Kubernetes config, or dependencies for security risks, secret exposure, auth/authz, sensitive logging, and residual risk. Do not use for product or architecture ownership.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: security
  phase: validation
---

# Security risk review

## Owner role

Security.

## Procedure

1. Review changed files or proposed design.
2. Check auth/authz, input validation, data handling, secrets, logging, dependencies, and deployment config.
3. Identify production access risk.
4. Assign severity and propose mitigation.
5. Record residual risk.

## Output

Write or update:

- `control/workitems/initiatives/<initiative-id>/security/security-review.md`
- Or `tasks/<task>/outputs/security-review.md`
- Update `tasks/<task>/risk.md` if applicable.

## Boundaries

- Do not read `.env`, private keys, kubeconfigs, or tokens.
- Do not modify source code.
- Do not deploy or run cluster commands.

## Relationship to abuse-case review

Use `security-abuse-case-review` when the task requires explicit misuse, abuse path, or threat-oriented analysis. This skill owns broader security risk review.

