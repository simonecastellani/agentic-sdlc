---
name: merge-request-prep
description: Use before opening or updating a GitLab merge request for an AI-assisted change.
---

# Merge request preparation

## Goal

Prepare a complete GitLab merge request description with scope, test evidence, risk notes, rollback information, and reviewer checklist.

## When to use

Use this skill after implementation and local validation, before creating or updating a GitLab merge request.

## Required inputs

- Current Git branch
- Target branch
- Current task folder
- Git diff against target branch
- Test results
- Risk assessment
- Related GitLab issue
- Existing MR template, if available

## Allowed commands

Read-only Git commands are allowed:

```bash
git status
git diff <target-branch>...HEAD
git log --oneline <target-branch>..HEAD
git branch --show-current
```

GitLab MR creation is allowed only when explicitly requested by the human:

```bash
glab mr create --draft --fill
```

Do not merge, approve, or close merge requests.

## Read first

- `tasks/<task>/changes.md`
- `tasks/<task>/test-results.md`
- `tasks/<task>/risk.md`
- `tasks/<task>/review.md`
- `templates/gitlab/merge_request_templates/ai_change.md`, if present
- repository MR templates, if present

## Output

Write:

- `tasks/<task>/outputs/merge-request-description.md`

Update:

- `tasks/<task>/review.md`

## Procedure

1. Confirm branch is not protected.
2. Inspect changed files and commits.
3. Summarize functional changes.
4. Summarize non-functional changes.
5. Identify out-of-scope items.
6. Summarize test evidence.
7. Summarize security and operational considerations.
8. Summarize rollback plan.
9. Add manual validation checklist.
10. Add reviewer notes and residual risk.
11. Produce the MR description in the team template format.

## Required output structure

```markdown
# Merge request description

## Summary

TBD

## Related issue

TBD

## Scope

TBD

## Out of scope

TBD

## Changed files

TBD

## Test evidence

TBD

## Security considerations

TBD

## Operational considerations

TBD

## Rollback plan

TBD

## Manual validation checklist

- [ ] TBD

## Reviewer notes

TBD

## Residual risks

TBD
```

## Constraints

- Do not create, push, approve, merge, or close the MR unless explicitly instructed by a human.
- Do not hide failing tests or skipped checks.
- Do not claim production validation.
- Do not omit security and rollback sections.

## Completion criteria

The MR description can be pasted into GitLab or used with `glab mr create --draft` after human approval.
