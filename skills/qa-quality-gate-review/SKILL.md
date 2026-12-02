---
name: qa-quality-gate-review
description: QA-owned quality gate skill. Use to run or interpret local validation output, classify failures, and decide whether a change is ready for MR review. Do not use for code implementation.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: qa
  allowed_roles: qa
  phase: verify-decide
---

# QA quality gate review

## Purpose

Run or interpret repository quality gates, classify failures, and provide independent evidence for a readiness decision.

## Ownership

`qa` owns QA validation evidence and its readiness recommendation.

## Invocation

Use after a meaningful implementation slice or before MR review.

## Required inputs

- Approved requirements and acceptance examples.
- Current implementation and developer test results.
- Repository `AGENTS.md`, build files, package scripts, or test documentation.

## Preconditions

Safe local quality-gate commands are identifiable. If commands cannot run, record the missing evidence rather than infer success.

## Procedure

1. Identify authoritative quality-gate commands.
2. Run permitted safe local commands.
3. Capture each command, result, and relevant output.
4. Determine whether passing tests prove the required behavior.
5. Classify failures as blocking, non-blocking, flaky, environment-related, or unknown.
6. Recommend the next action.

## Outputs

- `tasks/<task>/qa-validation.md`

## Completion criteria

Executed and missing checks, failure classifications, behavior evidence, and the readiness recommendation are explicit.

## Boundaries

- Do not modify source code, ignore failures, or mark MR-ready without sufficient evidence.

## Handoffs

Return failures to `dev`; provide completed QA evidence to `security`, `reviewer`, and `adversarial-reviewer`.
