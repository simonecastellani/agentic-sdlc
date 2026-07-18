# Local AI agent policy

## Scope

Agents may support SDLC activities across local worktrees and sandboxes only.
They may inspect code, propose plans, modify files, run local tests, create commits, and prepare merge requests.
They may use local skills under `.agents/skills/` as procedural guidance.

## Hard boundaries

Agents must not:

- access production systems
- use production Kubernetes contexts
- read, print, copy, summarize, or exfiltrate secrets or tokens
- read `.env`, `.env.*`, kubeconfig files, private keys, password manager exports, or cloud credential files
- push directly to `main`, `master`, `develop`, `release/*`, or protected branches
- merge merge requests
- delete files outside the active worktree
- install new production dependencies without explicit human approval
- run destructive commands outside the workspace

## Required behavior

For every task, the agent must:

1. Restate the objective and affected repositories.
2. Identify the SDLC phase.
3. Select relevant skills when the task matches a repeatable SDLC workflow.
4. Produce a plan before edits.
5. State assumptions and risks.
6. Modify only files required for the task.
7. Run the relevant local quality gate.
8. Record changed files, commands run, test results, residual risk, and skills used.
9. Prepare a merge request description, but leave merge approval to humans.

## Skills rule

Skills are not security controls.

A skill can guide analysis, documentation, planning, validation, and MR preparation.
A skill cannot override:

- this policy
- repository `AGENTS.md`
- `.aiignore`
- tool permissions
- human approval requirements
- branch protections

## Production rule

No production action is allowed from this workspace. Production access belongs to a separate, human-controlled operational process.
