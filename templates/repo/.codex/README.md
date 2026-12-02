# Codex usage in this repository

Use Codex with the same role boundaries defined in `AGENTS.md`.

Relevant assets:

- `AGENTS.md` for repository rules.
- `.agents/skills/<name>/SKILL.md` for role-owned SOPs.
- `.github/prompts/*.prompt.md` for reusable role prompts that also work well in VS Code/Copilot.

Recommended role prompts:

- TPM discovery: `.github/prompts/tpm-discovery.prompt.md`
- TPM work-item sync: `.github/prompts/product-workitem-sync.prompt.md`
- Architect impact: `.github/prompts/architect-impact.prompt.md`
- Architect domain model: `.github/prompts/architect-domain-model.prompt.md`
- Architect technical spec: `.github/prompts/architect-technical-spec.prompt.md`
- Dev DDD/TDD cycle: `.github/prompts/dev-ddd-tdd-cycle.prompt.md`
- QA acceptance design: `.github/prompts/qa-acceptance-tests.prompt.md`
- QA validation: `.github/prompts/qa-validate.prompt.md`
- Security abuse cases: `.github/prompts/security-abuse-case-review.prompt.md`
- Platform delivery review: `.github/prompts/platform-delivery-review.prompt.md`
- Constructive review: `.github/prompts/reviewer-constructive-review.prompt.md`
- Adversarial review: `.github/prompts/adversarial-review.prompt.md`
- Release MR prep: `.github/prompts/release-mr-prep.prompt.md`
- Cross-project knowledge map: `.github/prompts/knowledge-map.prompt.md`
- Knowledge docs maintenance: `.github/prompts/knowledge-docs-maintenance.prompt.md`

Do not use Codex to deploy, merge, read secrets, or work outside the current worktree.
