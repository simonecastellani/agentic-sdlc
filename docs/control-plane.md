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
- Templates and local automation scripts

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
  workitems/initiatives/     # versioned high-level initiatives
  docs/adr/                  # product-level ADRs
  docs/architecture/         # product-level architecture
  docs/knowledge/            # durable knowledge base
  .agents/skills/            # role-owned skills
  templates/                 # repo/task/initiative templates
  bin/                       # orchestration scripts
```

The source repository that generates this workspace uses these names:

```text
  skills/                    # role-owned skill definitions (deployed as .agents/skills/)
  agents/                    # OpenCode agent definitions (deployed to control/agents/)
  scripts/                   # orchestration scripts (deployed as bin/)
  templates/                 # repo/task/initiative templates
```

## Handoff flow

```text
TPM -> Architect -> Dev -> QA/Security/Platform/Reviewer -> Release manager -> Knowledge
```

Each handoff produces artifacts in the control plane or task folder.
