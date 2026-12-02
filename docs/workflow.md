# Workflow

This is the canonical operating model for the framework. Work progresses through five phases; knowledge and synchronization operate across every phase rather than as separate gates.

## Principles

- Use role-owned agents and skills instead of one agent owning the entire SDLC.
- Hand off through versioned artifacts and evidence.
- Implement only in isolated `worktrees/`, never canonical `repos/` clones.
- Keep production access, merge, deployment, and final decisions under human control.
- Preserve independent verification: an implementing agent cannot certify its own readiness.

## Five phases

| Phase | Outcome | Typical role ownership |
|---|---|---|
| Frame | Intent, scope, outcomes, constraints, and initial work-item links are clear | TPM |
| Design & Plan | Domain boundaries, acceptance examples, risks, delivery impact, architecture decisions, and repository task contracts are explicit | Architect, QA, Security, Platform, TPM |
| Build | The smallest useful domain slice is implemented with red-green-refactor and recorded evidence | Dev |
| Verify & Decide | Independent roles assess behavior, risk, maintainability, assumptions, and evidence; a human chooses the next state | QA, Security, Reviewer, Adversarial reviewer, human |
| Deliver & Learn | The MR, rollout and rollback material, delivery metrics, and durable documentation are prepared and updated | Release manager, Platform, Knowledge, human |

### Frame

Capture initiative intent in `control/initiatives/<initiative-id>/`, refine the idea when needed, define a PRD, and draft the work-item breakdown. Stop for human clarification when outcomes, ownership, or constraints are ambiguous.

### Design & Plan

Assess cross-repository impact and domain boundaries. Create ADRs or a technical spec only when the decision warrants them. QA defines acceptance examples before implementation; Security and Platform identify relevant risk and delivery constraints. The result must be small, testable repository work with explicit contracts.

### Build

Create a task and an isolated worktree, then implement one domain slice at a time:

```text
failing acceptance or domain test -> minimal implementation -> passing tests -> refactor
```

Dev records changes and test evidence but does not declare the work ready. Escalate rather than guess if a domain boundary, public contract, invariant, or requirement changes unexpectedly.

### Verify & Decide

Use a strict role-separated sequence for non-trivial changes:

```text
QA acceptance evidence
  -> Dev red-green-refactor slice
  -> QA validation
  -> Security risk and abuse-case review
  -> Independent constructive review
  -> Adversarial review
  -> Human decision
```

The same human may operate multiple agents, but each agent uses its role-owned skills and produces role-specific evidence. Reviewers must test claims against artifacts rather than inherit the implementing role's authority.

Adversarial review is especially important for domain rules, contracts, authorization, money, time or state transitions, retries, concurrency, migrations, deployment configuration, broad refactors, ambiguous assumptions, or weak happy-path-only evidence.

The human selects one decision:

- `iterate`: fix implementation or tests.
- `refactor`: improve design without changing behavior.
- `escalate-architect`: resolve domain, architecture, invariant, or cross-project contract uncertainty.
- `escalate-tpm`: resolve requirement ambiguity.
- `escalate-platform`: resolve delivery or runtime uncertainty.
- `ready-for-mr`: evidence is sufficient for delivery preparation.

Stop and escalate for unresolved high or critical security risk, blocking review findings, inadequate acceptance evidence, or any validation that requires production secrets, data, or systems.

### Deliver & Learn

Prepare the MR package, rollout and rollback notes, and required delivery evidence. A human approves merge and deployment. After the outcome is known, update DORA data, initiative status, architecture or operational documentation, and reusable knowledge.

## Cross-cutting work

### Knowledge

Knowledge work keeps intent, decisions, contracts, repository relationships, and lessons durable throughout all phases. Update the cross-project map and documentation when evidence changes, not only at the end.

### Synchronization

The control plane owns intent and durable product or architecture artifacts; GitLab owns operational work-item, discussion, CI, MR, and merge state. Record explicit links in `control/initiatives/<initiative-id>/sync-map.yaml`. Agents propose synchronization actions, and humans approve external changes; there is no hidden bidirectional sync.

## Minimum entry criteria

- Approved spec or explicit human instruction.
- Identified domain language and meaningful acceptance criteria.
- An isolated worktree on a non-protected branch for implementation.
- Explicit agent permissions appropriate to each role.
