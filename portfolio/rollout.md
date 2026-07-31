# Local Project Dual-AI Rollout

## Portfolio summary

- Completed inventory waves: Phase 1 / Wave 1 and Wave 2
- Roots inspected:
  - `/Users/ssyuan/work/test/codex-tv-lab`
  - `/Users/ssyuan/work/test/defillama`
- Repositories recorded: 2
- Risk distribution: R0 0 / R1 0 / R2 1 / R3 1
- Clean snapshots:
  - `codex-tv-lab`: `main @ be96cbf`, upstream `origin/main`, one worktree
  - `defillama`: `main @ f616eab`, upstream `origin/main`, one worktree
- AgentOps Guard pilot: already completed outside these inventory roots

The portfolio remains intentionally incremental. Each wave inspects one explicit
repository and does not infer the state of unvisited sibling repositories.

## Pilot

- Repository: AgentOps Guard
- State: completed before this inventory wave
- New pilot selected in this wave: none
- Reason: the inventoried repositories are R2 and R3; neither should be
  downgraded merely to populate Batch A.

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

1. `defillama`
   - Why: the root DefiLlama CLI is a read-only data layer, but the same
     repository contains `tools/zo-usdz-rescue`, which connects to Slush and can
     submit a real Sui mainnet transaction redeeming the pinned address's entire
     USDZ balance.
   - Verified baseline: all nine tracked JavaScript entrypoints pass
     `node --check`; `node scripts/llama.mjs --help` and `git diff --check` pass.
   - Migration preconditions:
     1. Split read-only CLI rules from the R3 rescue-tool rules with directory-
        scoped instructions and verification.
     2. Record a threat model covering sender pinning, full-balance redemption,
        selected output asset, 99.5% minimum output, oracle freshness, wallet
        confirmation, replay/timing, and fail-closed behavior.
     3. Add deterministic tests with fake wallet, fake Sui client, fake oracle,
        and transaction fixtures; automated tests must never invoke Slush or
        mainnet.
     4. Keep dependency installation, live dry-run, signing, submission, and any
        real-funds validation behind separate Owner approvals.
     5. Establish `scripts/verify.sh` quick/full so quick is offline and full
        clearly separates build checks from human-only R3 validation.
   - Recommended smoke task: add a no-network test for `llama` help and invalid-
     command behavior without touching the rescue tool.

## Owner decisions required

- Choose the next explicit repository root for Phase 1 Wave 3.
- Before Phase 3 begins for `codex-tv-lab`, confirm whether the three handoff
  workstreams are complete, deferred, or remain active.
- Decide how the existing root `HANDOFF.md` should be refreshed or migrated into
  task-scoped continuity records; this inventory does not edit it.
- Before any `defillama` migration or smoke task, confirm that the read-only CLI
  and R3 rescue tool will receive separate scoped rules and that no automated
  verification may access a real wallet or mainnet.

## Progress

| Repository | Risk | Status | Migration branch | Audit | Cross-review | Smoke task | Operational |
|---|---|---|---|---|---|---|---|
| `codex-tv-lab` | R2 | inventoried | not created | pending Phase 3 | pending Phase 3 | recommended | no |
| `defillama` | R3 | inventoried | not created | pending Phase 3 | pending Phase 3 | recommended | no |
