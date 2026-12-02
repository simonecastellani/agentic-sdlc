---
name: knowledge-docs-maintenance
description: Knowledge-owned documentation maintenance skill. Use to update durable docs, runbooks, onboarding notes, ADR indexes, glossary, and lessons learned after changes. Do not use for product ownership or implementation.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: knowledge
  allowed_roles: knowledge
  phase: cross-cutting
---

# Knowledge docs maintenance

## Purpose

Keep durable documentation, runbooks, onboarding notes, indexes, glossaries, and lessons learned current and evidence-backed.

## Ownership

`knowledge` owns documentation maintenance, not product scope, architecture approval, or implementation.

## Invocation

Use after approved decisions or validated changes create durable documentation needs.

## Required inputs

- Relevant PRD, ADR, technical spec, task results, and diff summary.
- Existing documentation and source links.

## Preconditions

The underlying change or decision is sufficiently validated to document; unresolved gaps will remain explicit.

## Procedure

1. Read relevant product, architecture, task, and change evidence.
2. Identify durable documentation requiring updates.
3. Write concise, evidence-backed content.
4. Link PRDs, ADRs, GitLab items, and affected repositories where useful.
5. Record open documentation gaps.

## Outputs

- `control/docs/**`
- `<repo>/docs/**`
- `control/initiatives/<initiative-id>/knowledge-notes.md`

## Completion criteria

Affected durable docs reflect validated reality, contain useful links, and expose remaining gaps.

## Boundaries

- Do not modify application source, create product scope, or approve architecture decisions.

## Handoffs

Return intent gaps to `tpm`, decision gaps to `architect`, and implementation inaccuracies to the owning repository role.
