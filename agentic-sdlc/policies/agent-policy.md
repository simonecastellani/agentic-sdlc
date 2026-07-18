# Agent policy

## Scope

This policy applies to AI agents working in this workspace.

## Allowed

Agents may:

- Read source code and documentation inside approved repositories/worktrees.
- Create and update control-plane artifacts according to role ownership.
- Modify files in isolated worktrees when acting as dev and when task scope is approved.
- Run safe local build, lint, test, and scan commands when permitted.
- Create local commits with approval.
- Draft GitLab issue/MR content with approval.

## Forbidden

Agents must not:

- Read `.env`, `.env.*`, private keys, kubeconfigs, tokens, or secret stores.
- Work outside approved workspace paths without explicit approval.
- Touch production systems.
- Run cluster-mutating commands.
- Merge MRs.
- Deploy.
- Push to protected branches.
- Delete files or directories outside the current repo/worktree.

## Role ownership

Each role owns its SOP and skill prefix:

- TPM: `product-*`
- Architect: `architecture-*`
- Dev: `dev-*`
- QA: `qa-*`
- Security: `security-*`
- Platform: `platform-*`
- Reviewer: `review-*`
- Release manager: `release-*`
- Knowledge: `knowledge-*`, `codebase-knowledge-acquisition`

## Handoff rule

Handoff by artifact, not by shared authority.

Examples:

- TPM produces PRD; architect consumes it.
- Architect produces technical spec; dev consumes it.
- Dev produces diff and test evidence; QA/reviewer/security/platform validate it.
- Release-manager packages MR; human approves.

## Self-certification rule

An implementation agent must not mark its own work ready for merge.

Minimum evidence for an AI-assisted MR:

- Dev change summary.
- QA validation evidence.
- Independent reviewer result.
- Adversarial review result for non-trivial changes.
- Security review for sensitive, auth, data, config, dependency, or integration changes.

The same human may drive all agents, but the evidence must remain role-separated.
