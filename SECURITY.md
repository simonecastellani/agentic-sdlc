# Security Policy

## Reporting a Vulnerability

If you discover a security vulnerability in agentic-sdlc, please report it privately.

Do not open a public issue.

Instead, send a detailed report to the project maintainers via email or private
communication channel. Include:

- A description of the vulnerability
- Steps to reproduce
- Potential impact
- Suggested fix (if any)

## Scope

The agentic-sdlc project is a workspace starter kit and SDLC orchestration tool.
It does not run production services or handle sensitive data directly.

Security concerns relevant to this project include:

- Shell script injection vulnerabilities in orchestration scripts
- Policy bypass in agent guard scripts
- Unsafe handling of workspace paths or environment variables
- Template files that could enable unsafe agent behavior

## Out of scope

- Vulnerabilities in third-party tools (git, glab, kubectl, helm, docker)
- Vulnerabilities in user-controlled workspace content
- Misconfigurations in user-deployed control planes

## Supported versions

| Version | Supported |
|---|---|
| 1.x.x   | Yes       |

## Best practices for users

- Do not store secrets in your control plane repository
- Do not commit `.env` files or tokens
- Review all agent permissions in `policies/agent-policy.md`
- Run `ai-preflight` before starting agent work
- Use isolated worktrees for implementation, never canonical repos
