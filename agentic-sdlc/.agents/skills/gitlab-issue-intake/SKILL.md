---
name: gitlab-issue-intake
description: Use when starting work from a GitLab issue and creating a structured local task folder.
---

# GitLab issue intake

## Goal

Convert a GitLab issue into a local, traceable AI SDLC task with clear scope, acceptance criteria, affected repositories, initial risks, and suggested next skills.

## When to use

Use this skill at the beginning of work when the input is a GitLab issue, GitLab epic item, ticket reference, or copied issue text.

## Required inputs

- GitLab issue ID or issue URL
- Product workspace path
- Task folder path, if already created
- Repository map from `control/config/repositories.example.yaml` or the team-specific equivalent
- Cross-project map from `control/docs/cross-project-map.md`

## Allowed commands

Only run GitLab read-only commands unless explicitly instructed otherwise by a human.

Examples:

```bash
glab issue view <issue-id>
glab issue view <issue-id> --comments
```

Do not create, close, assign, relabel, or modify issues unless explicitly instructed.

## Read first

- `control/policies/agent-policy.md`
- `control/config/repositories.example.yaml`
- `control/docs/cross-project-map.md`
- existing task files, if present

## Output

Write or update these task files:

- `prompt.md`
- `inputs/gitlab-issue.md`
- `outputs/intake-summary.md`
- `risk.md`
- `plan.md`

## Procedure

1. Capture the issue title, description, labels, assignees, milestone, links, and relevant comments.
2. Extract the requested outcome in plain language.
3. Identify the SDLC phase: discovery, architecture, implementation, validation, release, or operations.
4. Identify affected domains and repositories using the repository map and cross-project map.
5. Extract explicit acceptance criteria.
6. Infer missing acceptance criteria only when clearly supported by the issue text; otherwise list open questions.
7. Identify constraints: timeline, compatibility, security, operational, data, API, mobile, Helm, or pipeline.
8. Suggest the next skills to use.
9. Update the task prompt with a concise initial instruction for the agent.

## Required output structure for `outputs/intake-summary.md`

```markdown
# Intake summary

## Source

- GitLab issue: TBD
- Retrieved at: TBD

## Objective

TBD

## SDLC phase

TBD

## Affected repositories

- TBD

## Acceptance criteria

- TBD

## Constraints

- TBD

## Open questions

- TBD

## Suggested next skills

- TBD
```

## Constraints

- Do not read secrets, `.env`, kubeconfigs, private keys, or tokens.
- Do not access production systems.
- Do not modify source code during intake.
- Do not invent requirements that are not present or strongly implied.
- Mark uncertainty explicitly.

## Completion criteria

The task is ready for planning when `prompt.md` contains the objective, phase, affected repositories, acceptance criteria, constraints, and suggested next skills.
