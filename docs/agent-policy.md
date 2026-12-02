# Agent policy

Agents operate only within their declared role, skill permissions, and approved workspace paths.

## Allowed

- Read source and documentation in approved repositories or worktrees.
- Update role-owned control-plane or evidence artifacts.
- Modify source only as Dev in an approved isolated worktree.
- Run permitted local build, lint, test, and scan commands.
- Create local commits or draft GitLab content when approved.

## Forbidden

- Read secrets, private keys, kubeconfigs, tokens, or secret stores.
- Access production systems or mutate clusters.
- Merge MRs, deploy, or push protected branches.
- Work outside approved paths or modify another role's evidence.

## Ownership

Each invocation has one role and one primary skill. Roles hand off through artifacts; they do not share authority. Dev cannot certify its own implementation. The same human may drive several agents, but QA, security, platform, constructive review, adversarial review, and the human readiness decision remain separate passes.

See [Workflow](workflow.md) for lifecycle gates and `config/workflow.yaml` for role ownership.
