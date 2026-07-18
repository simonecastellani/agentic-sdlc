---
name: prd-drafting
description: Use during discovery to turn a requirement, issue, or rough idea into a product requirements document.
---

# PRD drafting

## Goal

Produce a clear product requirements document that separates problem, users, scope, non-goals, acceptance criteria, constraints, dependencies, risks, and open questions.

## When to use

Use this skill during discovery before architecture or implementation, especially when the issue is ambiguous or impacts multiple repositories.

## Required inputs

- GitLab issue or requirement text
- Product/domain context
- Cross-project map
- Relevant existing PRDs, ADRs, or runbooks

## Read first

- task `prompt.md`
- `outputs/intake-summary.md`, if present
- `control/docs/cross-project-map.md`
- relevant repository `AGENTS.md` files
- related ADRs and architecture docs

## Output

Write:

- `tasks/<task>/outputs/prd.md`

Optionally update:

- `tasks/<task>/risk.md`
- `tasks/<task>/plan.md`

## Procedure

1. State the problem without proposing a solution too early.
2. Identify target users, systems, and operational stakeholders.
3. Define in-scope and out-of-scope behavior.
4. Convert requirements into testable acceptance criteria.
5. Identify affected repositories, APIs, contracts, and deployment components.
6. List non-functional requirements: security, performance, reliability, observability, compatibility, maintainability.
7. Identify rollout, rollback, and support considerations.
8. List open questions and assumptions separately.

## Required output structure

```markdown
# PRD: <title>

## Problem

TBD

## Goals

- TBD

## Non-goals

- TBD

## Users and stakeholders

- TBD

## Scope

TBD

## User/system journeys

TBD

## Functional requirements

- TBD

## Non-functional requirements

- TBD

## Acceptance criteria

- TBD

## Affected repositories and systems

- TBD

## Dependencies

- TBD

## Risks

- TBD

## Rollout and rollback considerations

TBD

## Open questions

- TBD
```

## Constraints

- Do not invent business commitments.
- Do not treat implementation assumptions as requirements.
- Mark all uncertain items as assumptions or open questions.
- Do not modify source code.

## Completion criteria

The PRD is usable as the basis for impact analysis, architecture decisions, implementation planning, and validation.
