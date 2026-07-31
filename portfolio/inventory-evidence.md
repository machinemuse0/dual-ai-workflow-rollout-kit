# Portfolio Inventory Evidence

## Roots inspected

- `/Users/ssyuan/work/test/codex-tv-lab`

The parent `/Users/ssyuan/work/test` was not recursively scanned.

## Git snapshot

- Branch: `main`
- Upstream: `origin/main`
- Commit: `be96cbf7761e91e58eff8ce951d79fece0acb568`
- Commit date: `2026-07-31T15:27:36+08:00`
- Worktree: clean
- Linked worktrees: none; one canonical worktree was reported
- Remote: configured; URL intentionally redacted
- Remote default: `UNKNOWN`; `refs/remotes/origin/HEAD` is not symbolic

## Commands executed

All target commands were read-only or offline tests using temporary test
directories.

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

The full offline test command exited 0 in approximately 2.03 seconds. Its seven
test files report 5 + 9 + 16 + 12 + 7 + 22 + 24 = 95 passing cases.

## Files and paths read

- Git metadata and tracked-file names
- `.gitignore`
- `HANDOFF.md`
- `.codex/tradingview-automation-permissions.md`
- `.codex/second-stage-verification-checklist.md`
- `.codex/third-stage-outcome-review.md`
- Test file names and offline test execution
- Selected scheduling, backfill, signal-refresh, and TradingView script lines
  needed to classify side effects

## Evidence-backed findings

- The current repository is clean at `main @ be96cbf` and tracks `origin/main`.
- `HANDOFF.md` is stale: it records `main @ 952a1e1`, a dirty worktree, and an
  unexecuted full suite.
- The current full offline suite passes 95 cases.
- `scripts/install_tv_schedule.sh` reads and writes crontab; the scheduled runner
  invokes data, chart, review, pruning, and signal-refresh jobs.
- Existing policy describes TradingView analysis as read-only, restores chart
  state, and denies order placement, wallet/key access, and broad mutation
  tools.
- No root `AGENTS.md`, `CLAUDE.md`, package manifest, CI configuration, or
  standardized `scripts/verify.sh` was found.

## Exclusions

- `.env` contents were not read; Git confirms `.env` is ignored.
- `.claude/settings.local.json`, `.codex/config.toml`, and
  `config/mcporter.json` contents were not read.
- Auth files, tokens, exchange credentials, wallet material, private keys,
  provider logs, generated data, and generated reports were not read.
- No network, localhost CDP, QuantDinger, data backfill, report generation,
  signal publication, cron installation, order, wallet, production, or on-chain
  command was run.

## Unvisited repositories

- All sibling repositories under `/Users/ssyuan/work/test`; they are outside
  this wave's approved root.

This artifact contains paths, metadata, classifications, and summarized command
results only. It does not contain secret values or raw provider output.
