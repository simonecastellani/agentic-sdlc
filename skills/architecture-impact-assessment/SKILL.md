---
name: architecture-impact-assessment
description: Architect-owned impact/risk skill. Use after PRD or confirmed change request to identify cross-project, API, data, platform, security, test, and operational impact. Do not use for product discovery or coding.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: architect
  phase: architecture
---

# Architecture impact assessment

## Owner role

Architect.

TPM provides product scope. Dev consumes the technical spec. QA, security, and platform provide specialist validation.

## Required inputs

- PRD or approved change request.
- Repository map.
- Cross-project map.
- Known contracts, APIs, Helm charts, pipelines, and mobile clients.

## Procedure

1. Identify affected domains and repositories.
2. Map producer/consumer relationships.
3. Identify API, contract, data, config, and deployment impact.
4. Identify backward compatibility and migration requirements.
5. Request specialist review areas for QA, security, and platform.
6. Decide whether an ADR or technical spec is required.

## Output

Write or update:

- `control/workitems/initiatives/<initiative-id>/architecture/impact-assessment.md`
- `control/workitems/initiatives/<initiative-id>/architecture/open-technical-questions.md`

Required sections:

- Affected repositories
- Affected contracts
- Runtime/deployment impact
- Data impact
- Backward compatibility
- Test impact
- Security/platform review needed
- Risks
- Recommended next artifact

## Boundaries

- Do not implement code.
- Do not create product scope.
- Do not run deployment commands.
