---
id: TASK-20260803-ai-coding-cost-guard-readonly-inventory
title: ai-coding-cost-guard readonly inventory
type: research
risk: R1
status: BLOCKED
status_before_block: IN_REVIEW
owner: human
planner: codex
writer: codex
reviewer: claude
base_branch: codex/phase1-defillama-inventory
created_at: 2026-08-03T21:11:53+0800
updated_at: 2026-08-03T21:18:17+0800
---

# Task — ai-coding-cost-guard readonly inventory

## Goal

Append a verified, read-only Phase 1 Wave 3 inventory entry for
`/Users/ssyuan/work/tools/ai-coding-cost-guard` without changing the target
repository or weakening the completed Wave 1 and Wave 2 evidence.

## Why

Extend the portfolio with AgentOps Guard itself, distinguish repository
migration risk from the already completed R1 contributor-workflow pilot, and
record its current operational workflow and intentionally blocked release
gates.

## Current behavior and evidence

- The target is clean on
  `release/v1.0 @ 6114b9b73a256feb40414d642b8016b42d925f06`, tracks
  `origin/release/v1.0`, and has one worktree.
- The package is a Python 3.11+ local-first CLI with a standard-library-only
  runtime, SQLite state, local Codex/Claude log readers, report generation,
  provider plugins, and optional command capture.
- The existing dual-agent workflow is operational and audits with zero failures
  and zero warnings.
- Quick verification passes 16 tests. Full verification passes 117 tests and
  isolated wheel/self-check smoke in a temporary clone; v1.0 readiness remains
  intentionally blocked by external accuracy and beta/bug-bar gates.

## In scope

- Read-only inspection of `/Users/ssyuan/work/tools/ai-coding-cost-guard`.
- Append the cumulative portfolio inventory, rollout order, duplicate evidence,
  and source evidence.
- Record R2 / Batch B classification, current operational workflow status, and
  release-gate unknowns.
- Independent Claude review against the completed Wave 2 branch.

## Out of scope

- Any target file, branch, worktree, local state, session log, config, report,
  cache, provider plugin, build artifact, scheduler, or release change.
- Network access, dependency installation, PyPI access/publication, real command
  capture, real-session scanning, system scheduler installation, push, merge,
  tag, release, or production action.
- Other repositories outside the three explicit Phase 1 roots.
- Re-running `aiwf-bootstrap` against the already operational target.

## Acceptance criteria

- [x] `portfolio/projects.yaml` contains all three Wave 1–3 records and
      classifies `ai-coding-cost-guard` as R2 / Batch B.
- [x] `portfolio/rollout.md` records that its workflow is already operational,
      while v1.0 readiness remains honestly blocked by external evidence gates.
- [x] Duplicate and inventory evidence cover all three explicit roots without
      claiming sibling-repository coverage.
- [x] The target remains on the same commit, branch, upstream, worktree set, and
      clean status.
- [x] Rollout-kit quick, full, and audit verification pass.
- [ ] No unresolved BLOCKER or HIGH independent-review findings remain.

## Constraints and invariants

- Treat the target repository as read-only.
- Keep task risk R1 separate from target migration risk R2 and from the prior R1
  contributor-workflow pilot.
- Do not read or copy real session bodies, local AICG state, auth/config values,
  provider data, raw prompts/code/output, tokens, salts, or credentials.
- Preserve offline-by-default, no-raw, no-telemetry, human release gates, and
  the intentionally blocked v1.0 readiness status.
- Preserve Wave 1 and Wave 2 artifacts and all human gates for installation,
  production, financial, on-chain, push, merge, tag, and deployment actions.

## External side effects

- Production: none
- Database writes: none in the target; temporary verification uses isolated
  state under `/private/tmp`
- Network: none
- Financial/on-chain: none
- Secrets/permissions: real session, config, auth, token, and salt material
  remain unread

## Relevant components

- `portfolio/`
- `.ai/tasks/TASK-20260803-ai-coding-cost-guard-readonly-inventory/`
- `/Users/ssyuan/work/tools/ai-coding-cost-guard` as a read-only evidence source

## Risk rationale

The task changes only management-repository metadata and evidence, so it is R1.
The target is R2 because it reads privacy-sensitive local agent logs, persists
normalized SQLite metadata, can execute an explicitly supplied capture command,
imports locally verified provider plugins, and writes reports/local state. It
has no default network, telemetry, production, financial, signing, or on-chain
path, so current evidence does not justify R3.

## Open questions

- The remote default branch is unconfirmed because local `origin/HEAD` is not a
  symbolic ref; the current branch tracks `origin/release/v1.0`.
- External beta, P0/P1 bug-bar, and 30-day accuracy evidence remain pending.
- The repository documents version `0.9.0` on the `release/v1.0` branch; the
  final 1.0.0 version bump, tag, publication, and release are human-only.
