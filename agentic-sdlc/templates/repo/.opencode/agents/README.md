# OpenCode team-role agents

These agents map AI work to team roles.

- `tpm`: product discovery, PRD, work item sync
- `architect`: impact, DDD/domain modeling, ADR, technical specs
- `dev`: DDD/TDD implementation in isolated worktrees
- `qa`: acceptance examples, validation, quality gates
- `security`: security and abuse-case review
- `platform`: Helm/Kubernetes/CI/CD impact
- `reviewer`: independent constructive read-only review
- `adversarial-reviewer`: hostile read-only review of assumptions, tests, edge cases, and false confidence
- `release-manager`: MR packaging, rollout, rollback, DORA
- `knowledge`: docs, codebase knowledge, cross-project map

Each role has restricted skill permissions. Skills are role-owned by prefix.

Recommended implementation loop:

```text
@qa -> @dev -> @qa -> @security -> @reviewer -> @adversarial-reviewer -> human decision
```

The same human can drive all agents, but each agent must preserve its role boundary.
