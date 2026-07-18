# Local AI agent policy

## Scope

Agents may support SDLC activities across local worktrees and sandboxes only.
They may inspect code, propose plans, modify files, run local tests, create commits, and prepare merge requests.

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
3. Produce a plan before edits.
4. State assumptions and risks.
5. Modify only files required for the task.
6. Run the relevant local quality gate.
7. Record changed files, commands run, test results, and residual risk.
8. Prepare a merge request description, but leave merge approval to humans.

## Production rule

No production action is allowed from this workspace. Production access belongs to a separate, human-controlled operational process.
