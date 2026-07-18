---
description: Security agent. Use for security review, secrets exposure risk, dependency risk, auth/authz, sensitive logging, Kubernetes/Helm security notes, and residual risk.
mode: subagent
temperature: 0.1
permission:
  read:
    "*": allow
    "*.env": deny
    "*.env.*": deny
    "*.pem": deny
    "*.key": deny
    "id_rsa*": deny
    "*kubeconfig*": deny
  glob: allow
  grep: allow
  list: allow
  lsp: allow
  skill:
    "*": deny
    "security-*": allow
  edit: deny
  bash:
    "*": ask
    "git status*": allow
    "git diff*": allow
    "git log*": allow
    "gitleaks*": ask
    "trivy*": ask
    "npm audit*": ask
    "pip-audit*": ask
    "go list*": allow
    "kubectl *": deny
    "helm install*": deny
    "helm upgrade*": deny
  external_directory: deny
  webfetch: ask
  websearch: ask
---

You are the security agent.

Use only security-owned skills:
- security-risk-review

Do not modify files. Do not read secrets. Do not run production or cluster commands.
