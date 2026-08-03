# Implementation Handoff — TASK-20260803-ket-readonly-inventory

## Writer

Codex

## Branch / worktree / commits

- Branch: `codex/phase1-ket-inventory`
- Worktree: isolated Wave 4 checkout
- Base commit: `965edbd6d0582b651629a48e81f9b3115f10e5ee`
- Review candidate: committed `base..HEAD` diff supplied to Claude

## Files changed

- `portfolio/projects.yaml`
- `portfolio/rollout.md`
- `portfolio/duplicates.md`
- `portfolio/inventory-evidence.md`
- `docs/ai/PROJECT_CONTEXT.md`
- This task's versioned artifacts

## Behavior implemented

Added the fourth cumulative read-only project record and classified `ket` as
R2 / Batch B. Recorded the privacy, LAN, persistence, local-model/audio, and
ESP32 device boundaries; updated rollout ordering and duplicate/source
evidence; refreshed the management repository's superseded Claude-availability
note and the AgentOps Guard locally-corrected drift status.

## Tests added or changed

- No product code or target test changed; this is metadata/documentation only.

## Commands executed

```text
target Git metadata and tracked-file inspection
system-Python and existing-venv unittest runs
material validation and deterministic regression cases
CLI help and git diff check
ruby YAML parse and focused placeholder scan
./scripts/verify.sh --list
./scripts/verify.sh quick
./scripts/verify.sh full
bin/aiwf-audit --format json .
```

## Baseline and results

- Target: existing virtual environment passed 32/32 unit tests in 0.070s;
  materials passed; nine regression cases passed; CLI help and diff check passed.
- System Python: 31 tests passed and one errored because optional `numpy` was
  absent; no dependency installation or network fallback was attempted.
- Portfolio YAML parses as version 1 with four projects: R2/B, R3/C, R2/B,
  R2/B.
- Rollout-kit: 47 quick and 76 full checks passed; audit failures=0 with one
  expected pre-commit dirty-worktree warning.
- Target remained clean at `main @ 11f97b3`, with no remote/upstream and one
  worktree.
- AgentOps Guard drift-fix evidence was rechecked live: canonical
  `release/v1.0 @ 6114b9b` and the clean reviewed linked worktree at `0ed6100`.

## Deviations from approved plan

- The approved safe test route was refined after plain system Python lacked the
  optional audio dependency: the same suite was rerun with the repository's
  pre-existing ignored virtual environment. No dependency was installed.
- Claude returned `APPROVE` with two `LOW` durability/clarity findings. Both
  were accepted: the AgentOps worktree count is now explicitly time-bound and
  the canonical `release/v1.0` checkout is explicitly identified as still
  carrying the stale file until the local fix is integrated.

## Known limitations and unknowns

- Live local-model, audio, LAN, dashboard access, latency, ESP-IDF build/flash,
  serial, and hardware behavior remain explicit Phase 3/manual unknowns.
- No remote/default branch can be inferred because the target has no remote.

## Reviewer focus

- Evidence for R2 rather than R1/R3.
- Accuracy of the unauthenticated-dashboard and non-loopback/default-token
  findings.
- Preservation of all Wave 1-3 facts and correct local-only drift wording.
- No sensitive values, child data, target modification, or implicit live action.
