# Changelog

## [Unreleased]

### Changed
- Simplified delivery into five phases: Frame, Design & Plan, Build, Verify & Decide, and Deliver & Learn
- Made knowledge and synchronization cross-cutting while preserving role-separated verification and human decisions
- Consolidated the operating model and DDD/TDD loop into `docs/workflow.md`
- Replaced legacy bootstrap and per-action commands with the unified `bin/ai-sdlc` CLI
- Flattened workspace initiative artifacts to `control/initiatives/` and removed top-level prompt and policy concepts from the documented source layout

## [1.0.0] - 2026-07-18

### Added
- Initial open-source release
- Role-based skill system with 25 skills across 9 roles
- 12 orchestration shell scripts for workspace management
- DDD/TDD implementation loop with QA/Dev/Security/Reviewer/Adversarial roles
- Control plane model with initiative, task, and iteration templates
- OpenCode agent definitions for all 10 team roles
- GitHub Copilot integration with prompts and language instructions
- Workspace bootstrap installer
- Agent policy and safety guard scripts
- Repository template sync for multi-repo projects
- GitLab work item synchronization model

[1.0.0]: https://github.com/simonecastellani/agentic-sdlc/releases/tag/v1.0.0
