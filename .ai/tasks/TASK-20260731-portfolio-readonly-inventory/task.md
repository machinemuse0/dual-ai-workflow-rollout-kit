---
id: TASK-20260731-portfolio-readonly-inventory
title: portfolio readonly inventory
type: research
risk: R1
status: SELF_CHECKED
status_before_block: null
owner: human
planner: codex
writer: codex
reviewer: claude
base_branch: main
created_at: 2026-07-31T15:40:32+0800
updated_at: 2026-07-31T15:45:34+0800
---

# Task — portfolio readonly inventory

## Goal

Create a verified, read-only Phase 1 inventory entry for
`/Users/ssyuan/work/test/codex-tv-lab` in the rollout-kit management
repository without changing the target repository.

## Why

Seed the portfolio migration inventory with evidence-backed Git, technology,
verification, side-effect, risk, and migration-order metadata before any
workflow bootstrap or target-repository change.

## Current behavior and evidence

- The target is clean on
  `main @ be96cbf7761e91e58eff8ce951d79fece0acb568` and tracks
  `origin/main`.
- `git worktree list --porcelain` reports one worktree.
- `refs/remotes/origin/HEAD` is not a symbolic ref, so the remote default branch
  cannot be confirmed locally.
- `node --test scripts/*.test.mjs` passes seven test files and 95 test cases.
- `HANDOFF.md` still describes `main @ 952a1e1`, a dirty worktree, and an
  unexecuted full test suite, so it is stale relative to current Git and test
  evidence.

## In scope

- Read-only inspection of `/Users/ssyuan/work/test/codex-tv-lab`.
- Populate the four version-1 portfolio inventory artifacts.
- Record target verification evidence and Phase 3 migration preconditions.
- Independent Claude review of the committed management-repository diff.

## Out of scope

- Any file, branch, worktree, configuration, schedule, or report change in the
  target repository.
- Other repositories under `/Users/ssyuan/work/test`.
- Network access, dependency installation, CDP access, data backfill,
  QuantDinger submission, cron changes, order placement, wallet access, push,
  merge, or deployment.
- Running `aiwf-bootstrap` against the target.

## Acceptance criteria

- [ ] `portfolio/projects.yaml` contains one complete `codex-tv-lab` record.
- [ ] `portfolio/rollout.md` classifies the target as R2 / Batch B and records
      the remaining migration preconditions.
- [ ] `portfolio/duplicates.md` and `portfolio/inventory-evidence.md` record
      duplicate/worktree findings, commands, sources, and exclusions.
- [ ] The target remains on the same commit, branch, upstream, worktree set, and
      clean status after inspection and verification.
- [ ] Rollout-kit quick, full, and audit verification pass.
- [ ] No unresolved BLOCKER or HIGH independent-review findings remain.

## Constraints and invariants

- Treat the target repository as read-only.
- Do not read or reproduce `.env`, auth, wallet, provider credential,
  `.codex/config.toml`, or `config/mcporter.json` contents.
- Use `UNKNOWN` instead of guessing; record remote metadata only in redacted
  form.
- Do not downgrade the target from R2 merely to fill Batch A.
- Preserve all human gates for network, production, financial, on-chain, push,
  merge, and deployment actions.

## External side effects

- Production: none
- Database writes: none
- Network: none
- Financial/on-chain: none
- Secrets/permissions: sensitive file presence may be recorded, but contents
  remain unread

## Relevant components

- `portfolio/`
- `.ai/tasks/TASK-20260731-portfolio-readonly-inventory/`
- `/Users/ssyuan/work/test/codex-tv-lab` as a read-only evidence source

## Risk rationale

The task changes only management-repository metadata and task evidence. The
inventoried repository is R2 because it contains data collection, backtesting,
CDP chart access, scheduled jobs, report publication, and external data reads,
but this task does not execute those paths.

## Open questions

- The remote default branch is not locally confirmed because
  `origin/HEAD` is not a symbolic ref.
- The three workstreams recorded in `HANDOFF.md` remain operationally
  in-progress until a later target-repository task reconciles that document.
