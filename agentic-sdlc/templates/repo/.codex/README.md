# Codex usage

Codex should start from this repository root or from an isolated Git worktree.

Read:

- `AGENTS.md`
- `.agents/skills/README.md`
- role-owned skills under `.agents/skills/`

Use role prompts explicitly, for example:

```text
Act as dev. Use dev-execution-plan, then dev-implementation for the approved task only.
```

Do not deploy, merge, read secrets, or work outside the current worktree.
