---
name: repo-onboarding
description: Use when an agent or developer needs to understand an unfamiliar repository before making changes.
---

# Repository onboarding

## Goal

Create a concise, evidence-based repository summary that explains purpose, structure, runtime, build/test commands, contracts, dependencies, and safe change points.

## When to use

Use this skill before planning or implementation when the repository is new to the agent, poorly documented, or has unclear build/test behavior.

## Required inputs

- Repository worktree path
- Current task folder, if any
- Repository `AGENTS.md`, if present
- Existing README and architecture docs

## Read first

- `AGENTS.md`
- `README.md`
- `docs/architecture/`
- `docs/adr/`
- `Makefile`, `Taskfile`, `package.json`, `pyproject.toml`, `go.mod`, `pubspec.yaml`, `Chart.yaml`, `.gitlab-ci.yml`
- API or contract files under `docs/contracts/`, `openapi*`, `proto/`, or equivalent

## Output

Write one of these, depending on context:

- `tasks/<task>/outputs/repo-onboarding-<repo>.md`
- `docs/architecture/repository-overview.md` when the team wants a durable repo document

## Procedure

1. Identify repository type: FastAPI, Go service, Flutter app, Helm chart, Node service, integration component, pipeline, or mixed.
2. Identify main entry points and runtime configuration.
3. Identify build, lint, test, security, and run commands.
4. Identify public contracts and consumers/producers.
5. Identify external dependencies and local dependencies.
6. Identify test coverage shape and missing quality gates.
7. Identify dangerous areas: migrations, auth, payments, security, deployment, secrets, production config.
8. Identify documentation gaps.
9. Produce a concise onboarding summary.

## Required output structure

```markdown
# Repository onboarding: <repo>

## Purpose

TBD

## Runtime and stack

TBD

## Main directories

| Path | Purpose |
|---|---|
| TBD | TBD |

## Build and test commands

| Command | Status | Notes |
|---|---|---|
| TBD | TBD | TBD |

## Contracts and integrations

TBD

## Operational surface

TBD

## Risky areas

TBD

## Documentation gaps

TBD

## Recommendations

TBD
```

## Constraints

- Do not modify source code unless explicitly asked.
- Do not read secrets or environment files.
- Do not rely on guesses for commands; verify from repository files when possible.
- If a command is missing, state that it is missing.

## Completion criteria

A new contributor or agent can understand what the repository does, how to validate changes locally, and where risk is concentrated.
