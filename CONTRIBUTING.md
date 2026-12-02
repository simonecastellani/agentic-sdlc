# Contributing to agentic-sdlc

Thank you for your interest in contributing. This project uses a role-based SDLC model for its own development.

## Ways to contribute

- **Propose a new skill**: Skills are role-owned SOPs in `skills/`. Open an issue with the `skill-proposal` template.
- **Improve existing skills**: Skills use `SKILL.md` with optional references, asset templates, and helper scripts.
- **Fix CLI bugs**: The command entry point is `bin/ai-sdlc`. See the testing section below.
- **Improve documentation**: Docs are in `docs/` and `README.md`.
- **Report issues**: Use the issue templates for bugs, feature requests, or questions.

## Development setup

```bash
git clone https://github.com/simonecastellani/agentic-sdlc.git
cd agentic-sdlc
make lint
make test
```

## Role ownership

This project follows its own role-based operating model:

| Role | Scope |
|---|---|
| TPM | Product strategy, skill scoping |
| Architect | Skill and template design, ADRs |
| Dev | CLI implementation, template authoring |
| QA | Testing and validation |
| Security | Policy and safety review |
| Reviewer | Constructive review |

Contributions should respect these role boundaries. A small CLI fix does not need a full PRD, but a new skill or major structural change should follow the canonical [workflow](docs/workflow.md). Verification evidence must come from roles other than the implementer, and a human retains the decision.

## Pull request checklist

Before submitting a PR:

- [ ] The CLI passes `shellcheck bin/ai-sdlc`
- [ ] YAML configs pass `yamllint config/`
- [ ] Tests pass: `make test`
- [ ] New skills include a complete `SKILL.md`
- [ ] No secrets, tokens, or environment files are included
- [ ] Documentation is updated if relevant

## Code conventions

- Shell: Bash, `set -euo pipefail`, lowercase snake_case variables
- YAML: 2-space indent, no tabs, lint with yamllint
- Markdown: standard GitHub Flavored Markdown

## Running tests

```bash
make test
```

## License

By contributing, you agree that your contributions will be licensed under the [Apache 2.0 License](LICENSE).
