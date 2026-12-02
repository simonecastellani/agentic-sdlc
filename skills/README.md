# Role-owned skills

This directory contains shared, vendor-neutral Agent Skills for the product control plane.

## Rule

A skill is owned by exactly one role unless the skill explicitly says otherwise. This avoids mixing SOPs across TPM, architect, dev, QA, security, platform, reviewer, adversarial-reviewer, release-manager, and knowledge responsibilities.

## Skill ownership

| Role | Skill prefix |
|---|---|
| TPM | `product-*` |
| Architect | `architecture-*` |
| Dev | `dev-*` |
| QA | `qa-*` |
| Security | `security-*` |
| Platform | `platform-*` |
| Reviewer | `review-change-review` |
| Adversarial reviewer | `review-adversarial-review` |
| Release manager | `release-*` |
| Knowledge | `knowledge-*`, `codebase-knowledge-acquisition` |

## Compatibility

The canonical source is `skills/<name>/SKILL.md`. `ai-sdlc repo sync` installs those skills into a repository's `.agents/skills/` compatibility path.

## Promotion rule

Start a workflow in the owner role. Handoff by artifact, not by shared responsibility.

Example:

```text
Frame -> Design & Plan -> Build -> Verify & Decide -> Deliver & Learn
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

Do not create a generic shared implementation-loop skill. The loop is part of the canonical workflow in `docs/workflow.md`; each role still uses its own SOP.
