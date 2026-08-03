# Verification Evidence — TASK-20260803-ket-readonly-inventory

## Environment

- Base commit: `965edbd6d0582b651629a48e81f9b3115f10e5ee`
- Branch: `codex/phase1-ket-inventory`
- Platform: `Darwin 25.5.0 arm64`
- Relevant versions: Python `3.14.6`; Git `2.50.1 (Apple Git-155)`

## Quick verification

```text
Target command: PYTHONDONTWRITEBYTECODE=1 .venv/bin/python -m unittest discover -s tests -v
Exit code: 0
Summary: 32 tests passed in 0.070 seconds.

Target command: PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=src python3 scripts/validate_materials.py
Exit code: 0
Summary: Material validation passed.

Target command: PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=src python3 scripts/run_regression_cases.py
Exit code: 0
Summary: 9 deterministic regression cases passed.

Rollout-kit command: ./scripts/verify.sh quick
Exit code: 0
Summary: All quick tests passed (47 checks).
```

## Full verification

```text
Command: ./scripts/verify.sh full
Exit code: 0
Summary: All full tests passed (76 checks); embedded audit reported zero
failures and one expected warning for the uncommitted Wave 4 worktree.

Command: bin/aiwf-audit --format json .
Exit code: 0
Summary: failures=0; warnings=1 for the expected uncommitted worktree;
5 tasks, 4 DONE before this task completes.
```

## Acceptance-criteria evidence

| Criterion | Evidence |
|---|---|
| Four-project inventory | YAML parses with `codex-tv-lab:R2/B`, `defillama:R3/C`, `ai-coding-cost-guard:R2/B`, and `ket:R2/B`. |
| Cumulative rollout/duplicate/source evidence | All four explicit roots are present; sibling scans remain excluded. |
| Drift corrections | Project context now treats 2026-07-30 auth failure as historical; AgentOps drift is described as corrected on an unmerged local reviewed branch. |
| Safe offline baseline | Existing venv passes 32 tests; materials and 9 regressions pass; live paths remain excluded. |
| Target unchanged | `main @ 11f97b3`, no remote/upstream, one worktree, clean after verification. |
| Rollout-kit deterministic verification | 47 quick and 76 full checks pass; audit failures=0. |

## Environment-bound first attempt

```text
Command: PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=src python3 -m unittest discover -s tests -v
Exit code: 1
Summary: all 32 tests were discovered; 31 passed and the Kokoro cache test
errored because optional numpy was not installed in system Python. No install
or network fallback was attempted; the existing target virtual environment
passed the same full suite.
```

## Artifact and target checks

```text
Command: ruby -e 'require "yaml"; ...'
Exit code: 0
Summary: version=1; projects=4; risks/batches are R2/B, R3/C, R2/B, R2/B.

Command: git diff --check
Exit code: 0
Summary: rollout-kit and target checks reported no whitespace errors.

Target final snapshot:
main @ 11f97b332fb64f12d5c5286be3507c9bfb2084d3
upstream NONE; remote NONE; one worktree; clean
```

## Cross-vendor review

- Reviewer: Claude in a fresh, read-only context.
- Reviewed diff: `965edbd..6538ee6`.
- Verdict: `APPROVE`.
- Findings: two `LOW`, both accepted with minimal durability/clarity updates.
- No BLOCKER, HIGH, or MEDIUM finding.

## Post-review remediation verification

```text
Command: ./scripts/verify.sh quick
Exit code: 0
Summary: All quick tests passed (47 checks).

Command: ./scripts/verify.sh full
Exit code: 0
Summary: All full tests passed (76 checks); embedded audit failures=0 with one
expected dirty-worktree warning before the final task commit.

Command: bin/aiwf-audit --format json .
Exit code: 0
Summary: failures=0; one expected dirty-worktree warning before commit.

Command: portfolio YAML parse and git diff --check
Exit code: 0
Summary: four projects parse with R2/B, R3/C, R2/B, R2/B; AgentOps worktree
counts are 2 as a time-bound snapshot; no whitespace errors.

Target recheck: ket remains clean at main @ 11f97b3 with no remote/upstream
and one worktree. AgentOps canonical remains release/v1.0 @ 6114b9b and clean;
the clean temporary documentation-fix worktree remains at 0ed6100.
```

## Known baseline failures

- Plain system Python lacks optional `numpy`; the pre-existing target virtual
  environment provides the dependency and passes all tests.
- Live model/audio/LAN/firmware/hardware verification remains intentionally
  unrun in this read-only phase.
- The target has no configured remote or upstream.

## Final state

- [x] No unresolved BLOCKER/HIGH findings.
- [x] Diff contains no target or unrelated business changes.
- [x] Rollback is a management-repository revert; target R2 requires no target rollback.
- [x] Human approval for R3 is not applicable to this R1 task/R2 target.
- [x] Task reached `DONE` after review and final verification.
- Status: DONE
