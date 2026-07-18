# Codex usage in this repository

Use Codex with the same role boundaries defined in `AGENTS.md`.

Relevant assets:

- `AGENTS.md` for repository rules.
- `.agents/skills/<name>/SKILL.md` for role-owned SOPs.
- `.github/prompts/*.prompt.md` for reusable role prompts that also work well in VS Code/Copilot.

Recommended role prompts:

- TPM discovery: `.github/prompts/tpm-discovery.prompt.md`
- Architect impact/domain work: `.github/prompts/architect-impact.prompt.md`
- Dev DDD/TDD cycle: `.github/prompts/dev-ddd-tdd-cycle.prompt.md`
- QA validation: `.github/prompts/qa-validate.prompt.md`
- Security review: `.github/prompts/security-review.prompt.md`
- Security abuse cases: `.github/prompts/security-abuse-case-review.prompt.md`
- Adversarial review: `.github/prompts/adversarial-review.prompt.md`
- Release MR prep: `.github/prompts/release-mr-prep.prompt.md`

Do not use Codex to deploy, merge, read secrets, or work outside the current worktree.
