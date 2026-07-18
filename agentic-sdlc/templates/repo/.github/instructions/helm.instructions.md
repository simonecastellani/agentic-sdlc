---
applyTo: "**/*.{yaml,yml,tpl}"
---

# Helm and Kubernetes instructions

- Do not use production kube contexts.
- Preserve backward-compatible values where possible.
- Run `helm lint` for changed charts.
- Document runtime impact and rollback notes.
