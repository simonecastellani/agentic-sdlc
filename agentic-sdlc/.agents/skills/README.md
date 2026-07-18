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
