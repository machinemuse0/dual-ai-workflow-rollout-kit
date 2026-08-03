# Local Project Dual-AI Rollout

## Portfolio summary

- Completed inventory waves: Phase 1 / Wave 1, Wave 2, Wave 3, and Wave 4
- Roots inspected:
  - `/Users/ssyuan/work/test/codex-tv-lab`
  - `/Users/ssyuan/work/test/defillama`
  - `/Users/ssyuan/work/tools/ai-coding-cost-guard`
  - `/Users/ssyuan/work/study/ket`
- Repositories recorded: 4
- Risk distribution: R0 0 / R1 0 / R2 3 / R3 1
- Clean snapshots:
  - `codex-tv-lab`: `main @ be96cbf`, upstream `origin/main`, one worktree
  - `defillama`: `main @ f616eab`, upstream `origin/main`, one worktree
  - `ai-coding-cost-guard`: `release/v1.0 @ 6114b9b`, upstream
    `origin/release/v1.0`; plus one clean local documentation-fix worktree
  - `ket`: `main @ 11f97b3`, no upstream or remote, one worktree
- AgentOps Guard pilot: completed before Wave 3 and now represented by the
  inventoried `ai-coding-cost-guard` root

The portfolio remains intentionally incremental. Each wave inspects one explicit
repository and does not infer the state of unvisited sibling repositories.

## Pilot

- Repository: AgentOps Guard
- State: completed before Wave 3; current workflow is operational
- New pilot selected in this wave: none
- Reason: Wave 3 inventories the already migrated pilot repository. Its prior
  documentation task was R1, but repository-wide privacy, persistence, command-
  capture, and plugin boundaries remain R2. Wave 4 adds another R2 repository,
  not a new pilot.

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

2. `ai-coding-cost-guard`
   - Why: local-first Python CLI that reads privacy-sensitive Codex/Claude logs,
     stores normalized SQLite metadata, writes local reports, can execute an
     explicit capture command, and imports verified local provider plugins.
   - Verified baseline: 16 quick tests pass; 117 full tests, the expected
     blocked release gates, isolated wheel install, and doctor self-check pass
     at the same commit in a writable temporary clone. Existing workflow audit
     reports zero failures and zero warnings.
   - Migration status and invariants:
     1. The dual-agent workflow is already operational; do not rerun bootstrap
        or create a second migration task merely because the project entered the
        Phase 1 portfolio in Wave 3.
     2. Preserve offline-by-default, no telemetry, no-raw persistence/reporting,
        path redaction, salted hashing, and deterministic schema contracts.
     3. Keep real session bodies, local config/auth values, tokens, salts, and
        provider data outside automated evidence and review artifacts.
     4. Keep `schedule print` output-only and `doctor --online` explicit; do not
        install system schedulers or run online diagnostics automatically.
     5. Keep the v1.0 accuracy, beta, P0/P1 bug-bar, version, tag, and publication
        gates honestly blocked and human-controlled until real evidence exists.
   - Existing smoke task: the completed contributor-workflow documentation task
     established the operational workflow. Future changes should continue to
     cover no-raw capture and print-only scheduler behavior.

3. `ket`
   - Why: local child voice tutor combining a LAN FastAPI/WebSocket service,
     shared-token and WiFi configuration, SQLite child-session history,
     Ollama/STT/TTS/audio paths, and ESP32-S3 firmware/device operations.
   - Verified baseline: the repository's existing virtual environment passes
     all 32 model-free unit tests; material validation and nine deterministic
     regression cases pass; CLI help and Git diff checks pass.
   - Migration preconditions:
     1. Make non-loopback startup fail closed when the shared token is empty or
        still the checked-in development placeholder.
     2. Define and test authentication/authorization for the dashboard and
        session-detail routes before exposing child records on a LAN.
     3. Define retention, deletion, redaction, and access rules for child IDs,
        transcripts, corrections, word history, confidence, latency, audio,
        SQLite, and logs.
     4. Split deterministic offline verification from explicit local-model,
        audio-device, LAN integration, firmware build, flash, and hardware
        acceptance lanes.
     5. Reconcile the README's "Mac side only" boundary with the now-tracked
        ESP32 firmware and document ownership/rollback for device changes.
     6. Add a portable `scripts/verify.sh` quick/full entrypoint without making
        optional heavyweight dependencies part of every quick run.
   - Recommended smoke task: add a no-network startup regression proving that
     non-loopback binding is rejected when the shared token is empty/default.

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

- Choose the next explicit repository root for Phase 1 Wave 5, or close the
  incremental Phase 1 inventory after these four repositories.
- Before Phase 3 begins for `codex-tv-lab`, confirm whether the three handoff
  workstreams are complete, deferred, or remain active.
- Decide how the existing root `HANDOFF.md` should be refreshed or migrated into
  task-scoped continuity records; this inventory does not edit it.
- Before any `defillama` migration or smoke task, confirm that the read-only CLI
  and R3 rescue tool will receive separate scoped rules and that no automated
  verification may access a real wallet or mainnet.
- Before any AgentOps Guard v1.0 release action, provide real external beta,
  P0/P1 bug-bar, and accuracy-audit evidence; Wave 3 does not satisfy or waive
  those release gates.
- Before `ket` migration, decide whether the parent dashboard is loopback-only
  or separately authenticated on LAN, and approve any physical firmware flash
  or live child/audio validation as a manual lane.

## Progress

| Repository | Risk | Status | Migration branch | Audit | Cross-review | Smoke task | Operational |
|---|---|---|---|---|---|---|---|
| `codex-tv-lab` | R2 | inventoried | not created | pending Phase 3 | pending Phase 3 | recommended | no |
| `defillama` | R3 | inventoried | not created | pending Phase 3 | pending Phase 3 | recommended | no |
| `ai-coding-cost-guard` | R2 | inventoried | content integrated into `release/v1.0` | pass | pass | completed | yes |
| `ket` | R2 | inventoried | not created | pending Phase 3 | pending Phase 3 | recommended | no |

For `ai-coding-cost-guard`, `Audit=pass`, `Cross-review=pass`, and
`Operational=yes` derive from the current zero-failure audit and completed
`TASK-20260730-contributor-workflow-docs` review. The older migration-evidence
drift was corrected and independently approved on the local
`codex/refresh-workflow-migration-evidence` branch. That fix is not merged or
pushed, so the inventoried `release/v1.0 @ 6114b9b` checkout still carries the
stale file; the current operational status derives from the completed task and
workflow audit.
