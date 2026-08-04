# Plan — TASK-20260804-codex-tv-lab-workflow-migration

## Current-state findings

- Phase 0, Phase 1, and the AgentOps Guard Pilot are complete. The Owner
  explicitly skipped Batch A and selected `codex-tv-lab` as the first Phase 3
  Batch B repository.
- The target is clean at `main @ be96cbf`, tracks `origin/main`, and currently
  has no root `AGENTS.md`, `CLAUDE.md`, `.ai/workflow.yaml`, or standardized
  `scripts/verify.sh`.
- The intended deterministic baseline is `node --test scripts/*.test.mjs` plus
  `git diff --check`; live CDP/network/report/backfill/cron commands are
  excluded. In the isolated clean worktree the suite exposes one existing
  non-hermetic test dependency on ignored
  `reports/tradingview_token_watchlist.csv` and fails with `ENOENT`.
- Existing `.codex` files contain narrower TradingView permissions that must be
  preserved, not replaced.
- The handoff's three implementations are committed, but their operational
  acceptance is not proven. They remain `active-unverified` in migration docs.

## Assumptions

- The latest rollout-kit `main @ 86a0a6d` is the control source.
- One target branch can contain two logically separate commits/tasks: workflow
  migration first, then the real smoke task.
- The smoke test can inspect scheduler ownership and use tracked deterministic
  fixtures without reading or changing the user's real crontab or ignored
  runtime report.

## Option A

Bootstrap and customize the target, independently review/close the migration
task, then run the cron-boundary smoke task on the same isolated branch and
promote to operational only after its independent review and verification.

## Option B

Install only the workflow scaffold now and defer the real task smoke to a later
branch/session.

## Decision and rationale

Choose Option A. The Owner asked to proceed with the first Batch B migration,
and the recommended smoke task is bounded, offline, reversible, and directly
tests the repository's highest scheduler-side-effect ambiguity. Separate target
tasks/commits keep the migration and behavior test reviewable.

## Files, interfaces, data and configuration affected

- Control repository: one R2 task directory and portfolio progress/evidence.
- Target migration commit: root instructions, `.ai/`, `docs/ai/`, verify script,
  and `.gitignore` additions.
- Target smoke commit: one task directory and focused no-network regression.
- No business API, schema, CLI, scheduler behavior, data, report, or runtime
  configuration change.

## Test matrix

| Case | Expected result | Verification |
|---|---|---|
| Happy path | Scaffold audits; smoke task reaches DONE; workflow operational | audit, state logs, quick/full |
| Boundary | scheduled runner cannot own crontab mutation | fake-command regression and script inspection |
| Invalid input | verification fails closed without live prerequisites | offline-only command manifests |
| Failure/retry | failed Claude review preserves prior artifact and blocks state | review wrapper/state machine |
| Compatibility/regression | all 95 logical cases pass in a clean checkout after fixture correction | Node full suite before/after |
| Security/privacy | no secrets/config/report bodies; existing permissions preserved | diff/path review and exclusions |
| Performance/resource bound | bounded local tests only | command evidence and runtimes |

## Rollback and observability

Rollback is branch deletion or reverting the two target commits and the control
commit. No production/data/device rollback is needed because live side-effect
paths are excluded. Git snapshots, task transitions, audit JSON, test output,
and cross-vendor reviews provide observability.

## Acceptance-criteria mapping

| Criterion | Implementation location | Verification command/evidence |
|---|---|---|
| Customized scaffold | target migration diff | audit + manual source cross-check |
| Layered verify | target `scripts/verify.sh` | `--list`, quick, full |
| Migration approval | target migration review | Claude verdict and resolution |
| Cron boundary smoke | target smoke task/test | focused test + review |
| Operational promotion | workflow/task state | audit and transition evidence |
| Target unchanged behavior | target evidence | 95 cases + diff check |
| Control closure | rollout task/portfolio | kit quick/full/audit + review |

## Plan challenge

### BLOCKING

- Resolved during preflight: the prior 95-case result depended on an ignored
  generated report unavailable in a clean worktree. The migration remains
  `installed` while this is documented; the smoke task must replace that test
  input with a tracked deterministic fixture before operational promotion.

### NON-BLOCKING

- Old `HANDOFF.md` is preserved as historical evidence; a migration-specific
  reconciliation document becomes the current status source for workflow work.

### ASSUMPTIONS TO VERIFY

- Confirm the cron ownership regression can remain purely static or use only
  fake command paths without invoking the user's real scheduler or relying on
  network/time windows.
- Confirm bootstrap dry-run creates no proposal conflicts beyond expected files.

### SUGGESTED CHANGES

- None yet.

## Approval

- Status: APPROVED
- Owner: human
- Date: 2026-08-04
