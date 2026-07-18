# OpenCode team-role agents

These agents map AI work to team roles.

- `tpm`: product discovery, PRD, work item sync
- `architect`: impact, ADR, technical specs
- `dev`: implementation in isolated worktrees
- `qa`: validation and quality gates
- `security`: security review
- `platform`: Helm/Kubernetes/CI/CD impact
- `reviewer`: independent read-only review
- `release-manager`: MR packaging, rollout, rollback, DORA
- `knowledge`: docs, codebase knowledge, cross-project map

Each role has restricted skill permissions. Skills are role-owned by prefix.
