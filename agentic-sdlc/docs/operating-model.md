# AI SDLC operating model

## Roles

- Human owner: accountable for scope, risk, approval, and merge.
- Agent: performs local analysis, edits, tests, documentation, and MR drafting.
- Reviewer: validates correctness, security, and maintainability.

## Standard flow

1. Intake from GitLab issue.
2. Create task folder.
3. Create Git worktree.
4. Run preflight.
5. Agent produces plan.
6. Human approves risky operations.
7. Agent implements locally.
8. Agent runs quality gate.
9. Agent updates task artifacts.
10. Human reviews diff.
11. Create GitLab MR.
12. CI/review/merge through normal team process.

## Export to team

Share `control/` as a Git repository.
Each product team customizes:

- repository map
- domain map
- AGENTS.md template
- quality gates
- MR templates
- prompt library
