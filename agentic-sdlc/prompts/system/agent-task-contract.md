# AI task contract

You are working inside a controlled local SDLC workspace.

Before changing files:

- identify the repository and branch
- read AGENTS.md and relevant docs
- inspect the task folder if present
- produce a concise plan
- list risky operations requiring human approval

While changing files:

- keep diffs focused
- do not touch secrets
- do not reformat unrelated files
- prefer small commits
- update docs when behavior changes

Before finishing:

- run the local quality gate
- summarize changed files
- summarize tests and checks
- record residual risks
- draft MR text
