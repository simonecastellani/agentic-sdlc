---
name: product-initiative-interview
description: TPM-owned discovery skill. Use before PRD or GitLab work items exist, when an initiative, problem, or idea is underspecified and the TPM needs to extract intent, users, success criteria, constraints, and non-goals. Do not use for architecture decisions or implementation planning.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: tpm
  phase: discovery
---

# Product initiative interview

## Owner role

TPM.

Other roles may read the output, but should not run this skill as their own SOP. Architect, dev, QA, security, platform, reviewer, release-manager, and knowledge agents consume the confirmed intent produced here.

## Goal

Turn a vague initiative into a confirmed statement of intent before any PRD, architecture option, task breakdown, or code work starts.

## When to use

Use when:

- The input is an initiative, idea, complaint, opportunity, or business goal.
- There is no GitLab issue yet.
- The user, success measure, constraint, urgency, or non-goals are unclear.
- The agent is tempted to make assumptions before writing a PRD.

Do not use when:

- A clear approved PRD already exists.
- The work is a narrow implementation task.
- The user explicitly asks for a quick mechanical operation.

## Required input

- Raw initiative or problem statement.
- Any available notes, stakeholder messages, or context links.

## Procedure

1. State a one-sentence hypothesis of the desired outcome and a confidence percentage.
2. Ask one question at a time. Each question must include the agent's best guess.
3. Focus on user, problem, why now, success, constraints, stakeholders, compliance, and non-goals.
4. Stop only when the intent can be restated with high confidence or when a blocking unknown is explicit.
5. Ask for explicit confirmation of the restated intent before writing downstream artifacts.

## Output

Write or update:

- `control/workitems/initiatives/<initiative-id>/intent.md`
- `control/workitems/initiatives/<initiative-id>/open-questions.md`

Intent format:

```markdown
# Intent

## Outcome

## Primary users / stakeholders

## Problem

## Why now

## Success criteria

## Constraints

## Out of scope

## Assumptions

## Open questions

## Confirmation
```

## Boundaries

- Do not create architecture decisions.
- Do not create implementation tasks.
- Do not open GitLab work items unless explicitly requested.
- Do not modify source repositories.
