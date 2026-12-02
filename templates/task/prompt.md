# Task prompt contract

## Agent

agent: {{AGENT}}

## Skill

skill: {{SKILL}}

## Intent

intent: {{INTENT}}

## Task

task: {{TASK_ID}} - {{TASK_TITLE}}

## Repository/worktree

repository/worktree: {{WORKTREE_PATH}}

## Write mode

write_mode: {{WRITE_MODE}}

## Requested outcome

requested outcome: {{REQUESTED_OUTCOME}}

## Approved inputs

- Work item: {{ISSUE_ID}}
- PRD:
- ADR:
- Technical spec:
- MR:

## Constraints

- Work only inside the approved repository/worktree.
- Do not read secrets, deploy, or merge.
- Use only the named skill and role-owned capabilities.

## Validation and evidence

- Required checks:
- Required output artifacts:
