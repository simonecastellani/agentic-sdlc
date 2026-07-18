# Role-owned skills

This directory contains shared, vendor-neutral Agent Skills for the product control plane.

## Rule

A skill is owned by exactly one role unless the skill explicitly says otherwise. This avoids mixing SOPs across TPM, architect, dev, QA, security, platform, reviewer, release-manager, and knowledge responsibilities.

## Skill ownership

| Role | Skill prefix |
|---|---|
| TPM | `product-*` |
| Architect | `architecture-*` |
| Dev | `dev-*` |
| QA | `qa-*` |
| Security | `security-*` |
| Platform | `platform-*` |
| Reviewer | `review-*` |
| Release manager | `release-*` |
| Knowledge | `knowledge-*`, `codebase-knowledge-acquisition` |

## Compatibility

Use `.agents/skills/<name>/SKILL.md` as the source location because it is compatible with OpenCode, GitHub Copilot agent skills, and Codex-style Agent Skills.

## Promotion rule

Start a workflow in the owner role. Handoff by artifact, not by shared responsibility.

Example:

```text
TPM creates PRD -> architect creates technical spec/ADR -> dev implements -> QA/security/platform/reviewer validate -> release-manager packages MR -> knowledge updates docs.
```

## DDD/TDD loop skills

The implementation loop uses separate role-owned SOPs and shared handoff artifacts.

| Role | Additional skills | Purpose |
|---|---|---|
| Architect | `architecture-domain-modeling` | Define bounded contexts, ubiquitous language, invariants, and context map. |
| QA | `qa-acceptance-test-design` | Define behavior examples and validation evidence before or during implementation. |
| Dev | `dev-domain-tdd-cycle` | Implement the smallest domain slice with red-green-refactor when feasible. |
| Security | `security-abuse-case-review` | Review abuse cases and security failure modes. |
| Adversarial reviewer | `review-adversarial-review` | Challenge assumptions, weak tests, hidden coupling, and false confidence. |

Do not create a generic shared `implementation-loop` skill. The loop is an operating model documented in `docs/ddd-tdd-agent-loop.md`; each role still uses its own SOP.
