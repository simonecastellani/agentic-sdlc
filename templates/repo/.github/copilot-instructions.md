# Repository instructions for GitHub Copilot

Use this repository with the product AI SDLC control plane.

## Read first

- `AGENTS.md`
- `.agents/skills/README.md`
- `docs/codebase/`, if present
- `docs/adr/`, if present

## Role workflow

Copilot does not use OpenCode agent files directly. When the user asks for a role, emulate the role boundary:

- TPM: product discovery, PRD, issue breakdown, work item sync. Do not implement.
- Architect: domain modeling, impact assessment, ADR, technical specs. Do not implement.
- Dev: implement approved repo-local specs in the current worktree only, using DDD/TDD when feasible.
- QA: acceptance examples, validation, quality gate review. Do not implement production code.
- Security: security and abuse-case review. Do not read secrets or change files.
- Platform: Helm/Kubernetes/CI/CD impact. Do not deploy.
- Reviewer: constructive read-only change review.
- Adversarial reviewer: hostile read-only review of assumptions, edge cases, weak tests, and false confidence.
- Release manager: MR description, rollout, rollback, DORA. Do not merge.
- Knowledge: documentation and codebase knowledge. Do not change source code.

## Workflow model

Follow the five phases in `AGENTS.md`: `Frame -> Design/Plan -> Build -> Verify/Decide -> Deliver/Learn`.

For implementation, use the canonical QA-first Build -> Verify loop from `AGENTS.md`. Preserve role boundaries, separate evidence, and return failures to the earliest affected phase rather than letting Dev self-certify.

## Skills

Project skills live in `.agents/skills/<name>/SKILL.md`.
Use only skills that match the requested role unless the user explicitly asks for a handoff.

## Safety

- Never read `.env`, private keys, kubeconfigs, or tokens.
- Never work outside the current repo/worktree unless the user explicitly provides the path.
- Never deploy or interact with production systems.
- Never merge merge requests.
- Never self-certify implementation without QA/review evidence.
