# Local Project Dual-AI Rollout

## Portfolio summary

- Inventory wave: Phase 1 / Wave 1
- Root inspected: `/Users/ssyuan/work/test/codex-tv-lab`
- Repositories recorded: 1
- Risk distribution: R0 0 / R1 0 / R2 1 / R3 0
- Target snapshot: clean `main @ be96cbf`, upstream `origin/main`, one worktree
- AgentOps Guard pilot: already completed outside this inventory root

This wave seeds the portfolio with one explicitly selected repository. It does
not infer a broader portfolio ordering from uninspected parent directories.

## Pilot

- Repository: AgentOps Guard
- State: completed before this inventory wave
- New pilot selected in this wave: none
- Reason: `codex-tv-lab` is an R2 Batch B project and should not be downgraded
  merely to populate Batch A.

## Batch A — R0/R1

No candidate has been inventoried yet. Select Batch A only after a later
read-only wave examines at least one low-risk tool or documentation repository.

## Batch B — R2

1. `codex-tv-lab`
   - Why: active local market-data, backtest, TradingView CDP, scheduled
     automation, and signal-publication workspace with a complete offline test
     suite.
   - Verified baseline: seven test files / 95 cases pass; Git diff check passes.
   - Migration preconditions:
     1. Reconcile the stale `HANDOFF.md` snapshot with current clean Git and test
        evidence.
     2. Confirm the operational state of the three workstreams still marked
        `in_progress`.
     3. Separate offline deterministic verification from manual CDP, network,
        QuantDinger, and time-window publication checks.
     4. Preserve the existing read-only TradingView allowlist, chart restoration,
        fail-closed signal publication, and human crontab gate.
     5. Introduce the workflow harness without adding package dependencies or
        mixing business changes into the migration.
   - Recommended smoke task: add a no-network regression test proving the
     scheduled runner does not mutate crontab and the explicit installer is the
     only owner of that side effect.

## Batch C — R3

No R3 repository was inventoried in this wave. If later inspection finds order
placement, wallet/signing, real funds, production migrations, or on-chain writes
inside `codex-tv-lab`, reclassify it before migration.

## Owner decisions required

- Choose the next explicit repository root for Phase 1 Wave 2.
- Before Phase 3 begins for `codex-tv-lab`, confirm whether the three handoff
  workstreams are complete, deferred, or remain active.
- Decide how the existing root `HANDOFF.md` should be refreshed or migrated into
  task-scoped continuity records; this inventory does not edit it.

## Progress

| Repository | Risk | Status | Migration branch | Audit | Cross-review | Smoke task | Operational |
|---|---|---|---|---|---|---|---|
| `codex-tv-lab` | R2 | inventoried | not created | pending Phase 3 | pending Phase 3 | recommended | no |
