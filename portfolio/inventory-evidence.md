# Portfolio Inventory Evidence

## Roots inspected

- Wave 1: `/Users/ssyuan/work/test/codex-tv-lab`
- Wave 2: `/Users/ssyuan/work/test/defillama`

The parent `/Users/ssyuan/work/test` was not recursively scanned.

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

## Commands executed

All target commands were read-only or syntax/help checks. No dependency install,
build, network, wallet, or transaction command was run.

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

## Exclusions

- Local settings contents under `.claude/settings.local.json` were not read.
- No auth files, tokens, wallet data, mnemonic, private key, provider credential,
  cache payload, generated report, or transaction material was read.
- No network request, package installation, build, browser server, wallet
  connection, dry-run, signing, Sui RPC, Pyth, ZO contract, mainnet submission,
  CDP, QuantDinger, cron, or real-funds action was run.

## Unvisited repositories

- All sibling repositories under `/Users/ssyuan/work/test`; they remain outside
  the approved Wave 1 and Wave 2 roots.

This artifact contains paths, metadata, classifications, and summarized command
results only. It does not contain secret values, wallet material, raw provider
output, or transaction payloads.
