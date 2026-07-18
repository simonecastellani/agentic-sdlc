# AGENTS.md

This repository participates in the product AI SDLC workspace.

## Repository summary

- Repository name: TBD
- Domain: TBD
- Runtime: TBD
- Main language: TBD
- Service type: TBD
- Owner team: TBD

## Agent boundaries

Agents may:

- inspect source code and documentation
- edit files in a task branch/worktree
- run local build, lint, test, and security checks
- create local commits
- draft GitLab merge request text

Agents must not:

- read `.env`, `.env.*`, kubeconfigs, private keys, tokens, or secrets
- use production Kubernetes contexts
- push directly to protected branches
- merge merge requests
- add production dependencies without human approval
- perform destructive filesystem operations outside this repository
- bypass workspace policy, ignore rules, or guard scripts

## Workspace relationship

This repository should be used through the product workspace:

```text
~/workspaces/<product>/
  control/      # shared policy, scripts, prompts, skills, repo map
  repos/        # canonical clones
  worktrees/    # per-task worktrees where agents operate
  tasks/        # traceability artifacts
```

Agents should operate from a Git worktree under `worktrees/`, not from the canonical clone under `repos/`.

## Shared skills

Shared skills are maintained in the product control repository:

```text
~/workspaces/<product>/control/.agents/skills/
```

Use these skills when applicable:

| Situation | Skill |
|---|---|
| starting from GitLab issue | `gitlab-issue-intake` |
| unfamiliar repository | `repo-onboarding` |
| unclear requirement | `prd-drafting` |
| API, mobile, Helm, pipeline, integration, or multi-repo impact | `cross-project-impact-analysis` |
| architecture or operational decision | `adr-authoring` |
| before editing code | `implementation-planning` |
| defining validation approach | `test-strategy` |
| assessing technical/security/operational risk | `risk-assessment` |
| after running quality gates | `quality-gate-review` |
| preparing GitLab MR | `merge-request-prep` |
| changing operational behavior | `runbook-update` |
| updating delivery metrics | `dora-log-update` |

Skills guide procedure. They do not override this file or the workspace policy.

## Standard commands

Update these commands for the repository.

```bash
make setup
make format
make lint
make test
make security-check
make run
```

## Quality gate

Before completing a task, run:

```bash
make format
make lint
make test
make security-check
```

If a command is not available, document why in the task `test-results.md`.

## Architecture notes

- Public contracts live under `docs/contracts/` when applicable.
- Architecture docs live under `docs/architecture/`.
- ADRs live under `docs/adr/`.
- Operational runbooks live under `docs/runbooks/`.

## Coding conventions

- Keep diffs focused.
- Prefer explicit error handling.
- Preserve backward compatibility unless the task says otherwise.
- Update tests when behavior changes.
- Update docs when public behavior changes.
- Do not mix refactoring with behavioral changes unless the task explicitly requires it.

## Commit convention

Use concise commits linked to the GitLab issue.

Example:

```text
GL-1234: update payment timeout handling
```

## Merge request checklist

- [ ] Linked GitLab issue
- [ ] Summary of behavior change
- [ ] Tests/checks listed
- [ ] Risks listed
- [ ] Rollback notes included
- [ ] Cross-repository impact documented
- [ ] Required skills/artifacts completed or explicitly marked not applicable
