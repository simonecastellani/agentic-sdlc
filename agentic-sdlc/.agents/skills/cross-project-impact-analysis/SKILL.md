---
name: cross-project-impact-analysis
description: Use when a change may affect multiple repositories, APIs, contracts, Helm charts, pipelines, mobile clients, or integration flows.
---

# Cross-project impact analysis

## Goal

Identify affected repositories, contracts, runtime dependencies, deployment artifacts, tests, documentation, and operational risks before implementation.

## When to use

Use this skill when the task involves any of the following:

- API or contract changes
- producer/consumer relationships
- mobile/backend dependency
- Helm or Kubernetes changes
- pipeline or deployment changes
- shared libraries or schemas
- cross-service behavior
- backward compatibility concerns

## Required inputs

- Current task folder
- Product repository map
- Cross-project map
- Target repository or repositories
- Proposed change, issue, PRD, or implementation idea

## Read first

- `control/docs/cross-project-map.md`
- `control/config/repositories.example.yaml` or team-specific repository map
- `tasks/<task>/prompt.md`
- `tasks/<task>/outputs/prd.md`, if present
- relevant repository `AGENTS.md` files
- relevant ADRs
- API specs, contract files, Helm charts, and CI files where applicable

## Output

Write or update:

- `tasks/<task>/outputs/cross-project-impact.md`
- `tasks/<task>/risk.md`
- `tasks/<task>/plan.md`

## Procedure

1. Identify the primary repository and change surface.
2. Identify direct consumers and producers.
3. Identify indirect dependencies through API contracts, messages, events, Helm values, shared schemas, pipeline artifacts, or mobile clients.
4. Classify impact per repository: none, documentation-only, test-only, code change, contract change, deployment change, operational change.
5. Check backward compatibility.
6. Identify migration, versioning, rollout, and rollback needs.
7. Identify tests required per affected repository.
8. Identify documentation and ADR updates.
9. List unresolved questions and required human decisions.

## Required output structure

```markdown
# Cross-project impact analysis

## Summary

TBD

## Affected repositories

| Repository | Impact level | Required change | Evidence |
|---|---:|---|---|
| TBD | TBD | TBD | TBD |

## Contracts and interfaces

TBD

## Runtime and deployment impact

TBD

## Backward compatibility

TBD

## Required tests

| Repository | Test type | Command/check | Notes |
|---|---|---|---|
| TBD | TBD | TBD | TBD |

## Documentation updates

TBD

## Risks and mitigations

TBD

## Open questions

TBD
```

## Constraints

- Do not modify source code during impact analysis.
- Do not read secrets, environment files, kubeconfigs, private keys, or tokens.
- Do not assume production access.
- Do not claim impact is absent unless supported by repository evidence.

## Completion criteria

The task owner can decide which repositories, tests, docs, and reviewers are required before implementation begins.
