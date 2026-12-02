# Product control plane

## Definition

The product control plane is a versioned repository that coordinates AI-assisted SDLC work across multiple Git repositories.

It is not a monorepo for source code. It is an orchestration and knowledge repository.

## Responsibilities

- Knowledge base
- Product initiatives
- PRDs
- ADRs
- Architecture docs and diagrams
- Cross-project maps
- Repo map and ownership
- Work item synchronization maps
- Agent skills and role agents
- Templates and local automation CLI

## Non-responsibilities

- Production source code
- Secrets
- Runtime credentials
- Production deployments
- Merge authority
- GitLab operational state as canonical data

## Main folders

```text
control/
  initiatives/               # versioned high-level initiatives
  docs/adr/                  # product-level ADRs
  docs/architecture/         # product-level architecture
  docs/knowledge/            # durable knowledge base
  skills/                    # role-owned skill definitions
  agents/                    # role definitions and explicit permissions
  templates/                 # repo/task/initiative templates
  bin/                       # orchestration CLI
```

The source repository that generates this workspace uses these names:

```text
  bin/                       # unified ai-sdlc command (copied to control/bin/)
  skills/                    # role-owned skill definitions (copied to control/skills/)
  agents/                    # OpenCode agent definitions (copied to control/agents/)
  templates/                 # repo/task/initiative templates
```

Prompt and policy top-level directories are not part of the simplified source layout. Agent instructions, permissions, and role-owned procedures stay with agent and skill definitions.

Each handoff produces artifacts in the control plane or task folder. See the canonical [workflow](workflow.md) for phases and role boundaries.
