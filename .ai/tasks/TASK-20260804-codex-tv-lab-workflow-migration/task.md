---
id: TASK-20260804-codex-tv-lab-workflow-migration
title: codex tv lab workflow migration
type: migration
risk: R2
status: IN_REVIEW
status_before_block: null
owner: human
planner: codex
writer: codex
reviewer: claude
base_branch: main
created_at: 2026-08-04T17:28:49+0800
updated_at: 2026-08-04T18:24:31+0800
---

# Task — codex tv lab workflow migration

## Goal

Migrate `/Users/ssyuan/work/test/codex-tv-lab` to the standard dual-agent
workflow on one isolated branch, then complete the recommended no-network cron
side-effect smoke task before promoting the target from `installed` to
`operational`.

## Why

Phase 1 classified the repository as R2 / Batch B and the Owner explicitly
approved skipping Batch A and proceeding with this repository first. Its
offline suite is mature, but it lacks root workflow files and its 2026-07-19
handoff no longer matches the clean committed checkout.

## Current behavior and evidence

- Target is clean on `main @ be96cbf7761e91e58eff8ce951d79fece0acb568`,
  tracks `origin/main`, and has one worktree before migration.
- Seven Node test files / 95 cases passed during Phase 1 in the canonical
  checkout. The isolated clean worktree exposed that one parser test reads the
  ignored runtime file `reports/tradingview_token_watchlist.csv`; the clean
  checkout therefore fails with `ENOENT` after 94 logical cases have run.
- Existing `.codex` policy keeps TradingView actions read-only and forbids
  orders, wallet/key access, broad mutations, and unsanctioned production paths.
- `HANDOFF.md` records `main @ 952a1e1`, dirty state, partial tests, and three
  `in_progress` workstreams. Their implementations are committed at `e915fe3`,
  but time-window publication, live CDP validation, and CMC data replay are not
  proven complete; migration records them as `active-unverified`.

## In scope

- Create one target migration branch/worktree from current `main`.
- Re-run the safe offline baseline before and after migration.
- Install and customize the workflow scaffold, verification entrypoint,
  project context, review policy, and migration evidence.
- Preserve existing `.codex` permissions and historical `HANDOFF.md`.
- Complete independent Claude review of the migration diff.
- Add and review a deterministic no-network smoke task that removes the ignored
  runtime-report dependency from tests and proves the scheduled runner cannot
  modify crontab while only the explicit installer owns that side effect.
- Promote workflow status to `operational` only after the smoke task reaches
  `DONE` and final audit/quick/full verification passes.
- Update rollout-kit portfolio progress and this control task's evidence.

## Out of scope

- Business refactors, model/strategy changes, report generation, data backfill,
  signal publication, TradingView CDP operations, network reads, QuantDinger,
  CMC replay, cron installation, orders, wallet/key access, push, merge,
  deployment, or production mutation.
- Reading `.env`, auth files, provider credentials, wallet material, private
  keys, seed phrases, or sensitive generated reports.
- Declaring any of the three historical workstreams operationally complete.

## Acceptance criteria

- [x] Target workflow scaffold is project-specific, contains no template TODO,
      and preserves existing policy without broadening permissions.
- [x] `scripts/verify.sh --list`, quick, and full clearly separate offline
      deterministic checks from excluded manual/network/CDP/data lanes.
- [x] Migration audit and Claude review pass with no unresolved BLOCKER/HIGH.
- [x] Smoke task makes all 95 logical cases reproducible from a clean checkout,
      adds a no-network regression for the crontab ownership boundary, and
      completes the full task/review/verification state machine.
- [x] Target becomes `operational` only after the smoke task is DONE.
- [x] All 95 existing logical cases pass from a clean checkout after the
      test-fixture correction; target branch is clean; no live or external side
      effect occurs.
- [ ] Rollout-kit control task, progress record, quick/full/audit, and Claude
      review complete locally.

## Constraints and invariants

- One Writer per target/control checkout; independent Claude Reviewer.
- Keep workstream completion `active-unverified` until direct operational
  evidence exists.
- Automated tests use temporary repositories/fake commands and never invoke a
  paid/authenticated model, live CDP, network, crontab, or trading action.
- No push, merge, deploy, scheduler installation, production access, financial,
  or on-chain action without separate Owner approval.

## External side effects

- Production: none
- Database writes: temporary test paths only
- Network: none
- Financial/on-chain: none
- Secrets/permissions: none; sensitive configuration remains unread

## Relevant components

- rollout-kit `portfolio/` and this task directory
- target root workflow scaffold and migration evidence
- target `scripts/verify.sh`
- target no-network smoke task and focused test

## Risk rationale

This is R2 because it writes a workflow harness into an R2 automation/data
repository and adds verification around a scheduler boundary. It does not run
the scheduler installer, network/CDP/data flows, trading, or production paths.

## Open questions

- Operational completion of the three historical business workstreams remains
  UNKNOWN and outside this migration.
- Live manual lanes remain excluded and will require separate approvals.
- The canonical checkout's prior green result was not hermetic because it
  depended on an ignored generated report. The migration records this as a
  baseline defect rather than copying or reading the runtime report.
