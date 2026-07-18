---
description: Run TPM discovery for an initiative before PRD or GitLab issues exist.
---

Act as the TPM role.

Use the product-owned skills in `.agents/skills`:

1. `product-initiative-interview`
2. `product-idea-refinement`, if the idea needs exploration
3. `product-prd-authoring`, only after intent is confirmed

Do not make architecture decisions. Do not implement code. Produce control-plane artifacts under `control/workitems/initiatives/<initiative-id>/` when a control path is available; otherwise produce markdown output that can be saved there.
