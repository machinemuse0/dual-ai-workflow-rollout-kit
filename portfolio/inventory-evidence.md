# Portfolio Inventory Evidence

## Roots inspected

- Wave 1: `/Users/ssyuan/work/test/codex-tv-lab`
- Wave 2: `/Users/ssyuan/work/test/defillama`
- Wave 3: `/Users/ssyuan/work/tools/ai-coding-cost-guard`
- Wave 4: `/Users/ssyuan/work/study/ket`

The parent directories `/Users/ssyuan/work/test` and
`/Users/ssyuan/work/tools`, plus `/Users/ssyuan/work/study`, were not
recursively scanned.

## Git snapshots

### `codex-tv-lab`

- Branch/upstream: `main` / `origin/main`
- Commit: `be96cbf7761e91e58eff8ce951d79fece0acb568`
- Commit date: `2026-07-31T15:27:36+08:00`
- Worktree: clean; one canonical worktree
- Remote: configured and redacted; default `UNKNOWN`

### `defillama`

- Branch/upstream: `main` / `origin/main`
- Commit: `f616eab4349cb1b5b8d0d0bcfb2f1545f8cd8ed7`
- Commit date: `2026-07-31T17:26:23+08:00`
- Worktree: clean; one canonical worktree
- Remote: configured and redacted
- Remote default: `UNKNOWN`; `refs/remotes/origin/HEAD` is not symbolic

### `ai-coding-cost-guard`

- Branch/upstream: `release/v1.0` / `origin/release/v1.0`
- Commit: `6114b9b73a256feb40414d642b8016b42d925f06`
- Commit date: `2026-07-30T22:32:31+08:00`
- Worktrees: clean canonical worktree plus clean local documentation-fix Writer
  worktree at `codex/refresh-workflow-migration-evidence @ 0ed6100`
- Remote: configured and redacted
- Remote default: `UNKNOWN`; `refs/remotes/origin/HEAD` is not symbolic

### `ket`

- Branch/upstream: `main` / none
- Commit: `11f97b332fb64f12d5c5286be3507c9bfb2084d3`
- Commit date: `2026-08-03T22:41:02+08:00`
- Worktree: clean; one canonical worktree
- Remote: none configured; default `UNKNOWN`

## Commands executed

Canonical-target commands were read-only or offline tests configured not to
write bytecode or pytest cache. No network, real-session scan, real capture,
wallet, transaction, scheduler installation, publication, or release command
was run. AgentOps Guard's build smoke ran only in a writable temporary clone.

### `codex-tv-lab`

```text
git status --short --branch
git show -s --format='%H%n%cI%n%s' HEAD
git rev-parse --abbrev-ref --symbolic-full-name '@{upstream}'
git worktree list --porcelain
git symbolic-ref --short refs/remotes/origin/HEAD
git branch --all --verbose --no-abbrev
git ls-files
git check-ignore -v .env
git log -6 --oneline --decorate
git diff --check
node --test scripts/*.test.mjs
```

The full offline suite exited 0 in approximately 2.03 seconds. Seven test files
reported 95 passing cases.

### `defillama`

```text
git status --short --branch
git show -s --format='%H%n%cI%n%s' HEAD
git rev-parse --abbrev-ref --symbolic-full-name '@{upstream}'
git worktree list --porcelain
git symbolic-ref --short refs/remotes/origin/HEAD
git branch --all --verbose --no-abbrev
git ls-files
git log -6 --oneline --decorate
git diff --check
node --check <each of 9 tracked JavaScript entrypoints>
node scripts/llama.mjs --help
```

All nine syntax checks, CLI help, and Git diff check exited 0. The documented
`npm run zo:build` command was not run because it writes target build artifacts.

### `ai-coding-cost-guard`

```text
rtk git status --short --branch
rtk git rev-parse HEAD
rtk git branch --show-current
rtk git rev-parse --abbrev-ref --symbolic-full-name '@{upstream}'
rtk git worktree list --porcelain
rtk git symbolic-ref refs/remotes/origin/HEAD
rtk git log -5 --date=iso-strict --pretty=format:...
rtk git ls-files
rtk git diff --check
rtk ./scripts/verify.sh --list
rtk ./scripts/verify.sh quick
rtk ./scripts/verify.sh full
rtk bin/aiwf-audit --format json /Users/ssyuan/work/tools/ai-coding-cost-guard
```

Quick verification exited 0 with 16 passing tests in 24.87 seconds. The first
canonical-source full attempt passed all 117 tests, then exited 1 because the
wheel build tried to replace `build/lib/aicg/alerts.py` and the read-only
sandbox returned `Operation not permitted`. The canonical target stayed clean.

The target was then cloned locally with `--no-hardlinks` into `/private/tmp` at
the same `6114b9b` commit. Full verification there exited 0: 117 tests passed in
39.41 seconds, the release-prep command remained visibly blocked as designed,
the target-1.0.0 command returned its expected blocked result, and isolated
wheel install plus `doctor --self-check --json` passed. No network or dependency
resolution was needed. The existing target workflow audit exited 0 with zero
failures and zero warnings.

### `ket`

```text
rtk git status --porcelain=v1
rtk git log -1 --format=... --date=iso-strict
rtk git branch --show-current
rtk git rev-parse --abbrev-ref --symbolic-full-name '@{upstream}'
rtk git remote -v
rtk git worktree list --porcelain
rtk git ls-files
rtk git diff --check
rtk env PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=src python3 -m unittest discover -s tests -v
rtk env PYTHONDONTWRITEBYTECODE=1 .venv/bin/python -m unittest discover -s tests -v
rtk env PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=src python3 scripts/validate_materials.py
rtk env PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=src python3 scripts/run_regression_cases.py
rtk env PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=src python3 -m ket_tutor --help
```

The first system-Python unit run executed all 32 tests but exited 1 because the
optional audio dependency `numpy` was absent; 31 passed and one dependency-
availability test errored. No installation or network fallback was attempted.
The repository's existing ignored virtual environment then ran the same 32
tests with exit 0 in 0.070 seconds. Material validation passed, all nine
deterministic regression cases passed, CLI help and `git diff --check` passed.

## Files and paths read

### `codex-tv-lab`

- Git metadata, tracked-file names, `.gitignore`, `HANDOFF.md`, selected `.codex`
  policy documents, test files, and selected scheduling/signal script lines.

### `defillama`

- Git metadata and tracked-file names
- `.gitignore`, `README.md`, and root `package.json`
- `.claude/skills/defillama/SKILL.md`
- `scripts/llama.mjs`, `scripts/lib/common.mjs`, and side-effect-related script
  lines
- `tools/zo-usdz-rescue/README.md`, package manifests, `.gitignore`, and the
  wallet/dry-run/sign/submit-related lines in `src/main.js`

### `ai-coding-cost-guard`

- Git metadata and tracked-file names
- `AGENTS.md`, `CLAUDE.md`, `README.md`, `pyproject.toml`, and
  `.github/workflows/ci.yml`
- `.ai/workflow.yaml`, selected `.ai/migration/` records, and the completed
  contributor-workflow task artifacts
- `docs/ai/PROJECT_CONTEXT.md`, `docs/threat-model.md`, the local-only ADR, and
  the release checklist
- `scripts/verify.sh` and selected side-effect-related lines in `aicg/cli.py`,
  `aicg/config.py`, `aicg/doctor.py`, `aicg/schedule.py`, and tests

### `ket`

- Git metadata and tracked-file names
- `README.md`, `TASKS.md`, `KET_Tutor_Mac_Brain_SPEC.md`, `.gitignore`,
  `pyproject.toml`, `run.sh`, and tracked `config.toml`
- Test files and deterministic material/regression validators
- Selected configuration, WebSocket/auth, dashboard, SQLite, LLM, STT, TTS,
  pipeline, safety, and audio paths under `src/ket_tutor/`
- ESP32-S3 firmware README, build manifests, project Kconfig, and selected
  WiFi/WebSocket/audio/device-control source paths

## Evidence-backed findings

### `codex-tv-lab`

- The repository is clean at `main @ be96cbf` and tracks `origin/main`.
- `HANDOFF.md` is stale relative to current Git and 95-case offline test evidence.
- The repository is R2 because of data collection, CDP chart control, scheduling,
  network reads, report writes, and cross-repository signal publication.
- `scripts/install_tv_schedule.sh` reads and writes crontab; installation remains
  an explicit human-controlled side effect.
- Existing TradingView policy denies order placement, wallet/private-key/seed
  access, and broad chart/alert/watchlist mutation tools, supporting R2 rather
  than R3 for the observed `codex-tv-lab` scope.

### `defillama`

- The repository is clean at `main @ f616eab` and tracks `origin/main`.
- The root CLI is a read-only DefiLlama data layer but performs network reads and
  can write cache, watchlist, and report files.
- `tools/zo-usdz-rescue` connects to Slush, uses Sui mainnet/Pyth endpoints,
  performs a dry-run, and can sign and submit a mainnet transaction after human
  confirmation and wallet approval.
- The rescue README states the transaction redeems the pinned address's entire
  USDZ balance and uses a minimum output equal to 99.5% of preview.
- Repository-level migration risk is therefore R3 / Batch C.
- No root `AGENTS.md`, `CLAUDE.md`, CI configuration, automated test suite, or
  standardized `scripts/verify.sh` was found.

### `ai-coding-cost-guard`

- The repository is clean at `release/v1.0 @ 6114b9b`, tracks
  `origin/release/v1.0`, and has one worktree.
- It is a standard-library-only runtime Python CLI with pytest, setuptools,
  SQLite, JSON Schema, and cross-platform GitHub Actions validation.
- Default behavior is local and offline. It reads privacy-sensitive local agent
  inputs and stores normalized no-raw metadata; reports, exports, dashboards,
  support bundles, and fixtures are explicit local artifacts.
- `capture` executes a user-supplied child command; provider verification imports
  local plugin code; `doctor --online` explicitly invokes local Codex diagnostics.
  These are explicit boundaries rather than default background behavior.
- `schedule print` emits configuration text only and does not write crontab,
  launchd, or systemd state.
- The existing dual-agent workflow is operational, its one task is DONE, and
  audit reports zero failures and zero warnings. The Wave 3 migration-evidence
  drift was corrected and independently approved on a separate local branch;
  that correction is not claimed merged or pushed.
- A Wave 4 recheck found the canonical `release/v1.0 @ 6114b9b` worktree and
  the clean reviewed local documentation-fix worktree at `0ed6100`; the latter
  is an intentional linked worktree, not a duplicate clone.
- Repository risk is R2 / Batch B because of sensitive local inputs, persistent
  metadata/schema migration, artifact generation, child-command capture, and
  local plugin execution. No production, financial, signing, or on-chain path
  was observed, so R3 is not supported.
- v1.0 readiness remains intentionally blocked by external beta, P0/P1 bug-bar,
  accuracy, version, tag, and publication gates. Phase 1 does not mark them met.

### `ket`

- The repository is clean at `main @ 11f97b3`, has no upstream or remote, and
  has one worktree.
- The tracked scope combines the Mac-side Python tutor and ESP32-S3 satellite
  firmware, despite the README's opening claim that hardware is separate.
- The model-free code uses stubs and temporary SQLite files for tests; 32 tests
  pass in the existing local virtual environment, while plain system Python
  lacks the optional `numpy` dependency.
- Material validation and nine deterministic response/safety regressions pass
  without model, network, server, audio, or device access.
- The service defaults to non-loopback LAN binding and a documented development
  token. The WebSocket path checks the shared token, while the observed
  dashboard and session-detail routes have no equivalent auth check and render
  persisted child-session data.
- Runtime paths can write SQLite, logs, audio, reports, model caches, and
  generated directories. Firmware setup can write ignored credential-bearing
  `sdkconfig`, build artifacts, and attached-device firmware.
- Repository migration risk is R2 / Batch B because of child voice/session
  privacy, LAN exposure, credentials, persistence, local model/audio processes,
  and hardware/device mutation. No financial, signing, trading, funds, or
  on-chain path was found, so R3 is not supported.
- No root dual-agent workflow, standardized quick/full verification entrypoint,
  or CI configuration was found.

## Exclusions

- Local settings contents under `.claude/settings.local.json` were not read.
- No auth files, tokens, wallet data, mnemonic, private key, provider credential,
  cache payload, generated report, or transaction material was read.
- No real AICG_HOME, Codex/Claude session body, raw prompt/code/output, local
  config value, auth material, provider cache, hash salt, or real command output
  was read.
- No network request, package installation, build, browser server, wallet
  connection, dry-run, signing, Sui RPC, Pyth, ZO contract, mainnet submission,
  CDP, QuantDinger, cron, or real-funds action was run.
- AgentOps Guard's full wheel smoke wrote only to a disposable local clone and
  temporary isolated homes. No online doctor, real capture, real provider plugin,
  scheduler install, PyPI access, target-environment install, push, merge, tag,
  publication, or release action was run.
- `ket` `.env`, `sdkconfig`, auth material, shared-token/WiFi values, child
  session records, SQLite contents, audio, model caches, logs, reports, and
  ignored firmware build outputs were not inspected or copied.
- No model download, dependency install, Ollama/STT/TTS request, server start,
  microphone/speaker access, LAN/WebSocket client, ESP-IDF build, menuconfig,
  flash, serial monitor, or physical-device action was run.

## Unvisited repositories

- All sibling repositories under `/Users/ssyuan/work/test` and
  `/Users/ssyuan/work/tools`, plus `/Users/ssyuan/work/study`; they remain
  outside the approved Wave 1–4 roots.

This artifact contains paths, metadata, classifications, and summarized command
results only. It does not contain secret values, child-session content, audio,
wallet material, raw provider output, or transaction payloads.
