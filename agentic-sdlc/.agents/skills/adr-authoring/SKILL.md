---
name: adr-authoring
description: Use when a design decision must be captured, reviewed, or updated as an Architecture Decision Record.
---

# ADR authoring

## Goal

Create or update an Architecture Decision Record that captures context, decision, alternatives, consequences, risks, and follow-up actions.

## When to use

Use this skill when a task changes architecture, contracts, deployment shape, integration design, data model, security posture, operational behavior, or major dependency choices.

## Required inputs

- Current task folder
- PRD or issue summary, if present
- Cross-project impact analysis, if present
- Existing ADRs
- Relevant repository architecture docs

## Read first

- `tasks/<task>/prompt.md`
- `tasks/<task>/outputs/prd.md`, if present
- `tasks/<task>/outputs/cross-project-impact.md`, if present
- `docs/adr/`
- `docs/architecture/`
- repository `AGENTS.md`

## Output

Write or update one ADR:

- repository-level: `docs/adr/NNNN-title.md`
- workspace-level: `control/docs/adr/NNNN-title.md`, if the decision spans multiple repositories

Also update:

- `tasks/<task>/outputs/adr-summary.md`

## Procedure

1. Determine whether an ADR is required or whether a lighter note is enough.
2. Locate existing ADRs that may be superseded or amended.
3. State the decision context and forces.
4. Describe considered options.
5. State the decision in direct language.
6. Document consequences: positive, negative, neutral.
7. Document risks and mitigations.
8. Document rollout, rollback, and follow-up actions if applicable.
9. Link related GitLab issue, PRD, impact analysis, and future MR.

## ADR template

```markdown
# ADR-NNNN: <title>

## Status

Proposed | Accepted | Superseded

## Date

YYYY-MM-DD

## Context

TBD

## Decision

TBD

## Options considered

### Option 1: TBD

TBD

### Option 2: TBD

TBD

## Consequences

### Positive

- TBD

### Negative

- TBD

### Neutral

- TBD

## Risks and mitigations

- TBD

## Rollout and rollback

TBD

## Related artifacts

- GitLab issue: TBD
- Task: TBD
- Impact analysis: TBD
```

## Constraints

- Do not make architecture decisions silently.
- If human approval is required, leave status as `Proposed`.
- Do not modify code while authoring the ADR unless explicitly asked.
- Do not hide rejected alternatives.

## Completion criteria

The ADR allows reviewers to understand why the chosen path is better than the alternatives and what risks remain.
