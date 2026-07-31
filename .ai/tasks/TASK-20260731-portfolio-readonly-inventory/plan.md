# Plan — TASK-20260731-portfolio-readonly-inventory

## Current-state findings

- The rollout-kit base branch is clean `main`.
- The target is clean on
  `main @ be96cbf7761e91e58eff8ce951d79fece0acb568`, tracks
  `origin/main`, and has one worktree.
- The target has no root `AGENTS.md`, `CLAUDE.md`, package manifest, CI
  configuration, or `scripts/verify.sh`.
- The target has an ignored `.env`, local `.claude` settings, tracked `.codex`
  policy files, and a stale `HANDOFF.md`; sensitive configuration bodies are
  excluded from inspection.
- The safe offline suite passes seven test files and 95 test cases.

## Assumptions

- This wave inventories only the exact target repository, not its parent
  directory.
- Current branch `main` and upstream `origin/main` are recorded separately from
  the unconfirmed remote default branch.
- AgentOps Guard remains the completed workflow pilot; this R2 repository is a
  Batch B migration candidate, not a replacement Batch A pilot.

## Option A

Create a single-repository seed inventory using only static evidence and safe
offline tests, then append later repositories through separate tasks.

## Option B

Recursively inventory all repositories under `/Users/ssyuan/work/test` in one
task and choose all batches immediately.

## Decision and rationale

Use Option A. It matches the approved wave boundary, keeps the target read-only,
avoids cross-repository scope expansion, and permits the inventory schema and
evidence quality to be reviewed before broader scanning.

## Files, interfaces, data and configuration affected

- Add `portfolio/projects.yaml`, `portfolio/rollout.md`,
  `portfolio/duplicates.md`, and `portfolio/inventory-evidence.md`.
- Complete this task directory and its review evidence.
- No target-repository API, schema, CLI, configuration, or runtime behavior
  changes.

## Test matrix

| Case | Expected result | Verification |
|---|---|---|
| Happy path | Four populated inventory artifacts describe the target | Inspect artifacts and parse YAML |
| Boundary | Scan remains limited to one explicit repository | Evidence lists one root and no recursive parent scan |
| Invalid input | Unconfirmed remote default is not guessed | `default_branch: "UNKNOWN"` plus recorded reason |
| Failure/retry | Reviewer or verification failure blocks completion | Task state remains non-DONE with evidence |
| Compatibility/regression | Rollout-kit behavior remains valid | Run quick, full, and audit |
| Security/privacy | Sensitive files are excluded and no values appear | Review source list and scan diff for prohibited material |
| Performance/resource bound | Only tracked metadata, selected docs, and seven offline tests are read | Evidence records bounded commands and duration |

## Rollback and observability

Rollback is deletion or revert of the new management-repository artifacts; the
target requires no rollback because it is not modified. Task transitions,
inventory evidence, Git diff, verification output, and independent review make
the work observable.

## Acceptance-criteria mapping

| Criterion | Implementation location | Verification command/evidence |
|---|---|---|
| Complete project record | `portfolio/projects.yaml` | YAML parse plus field inspection |
| R2 / Batch B rollout decision | `portfolio/rollout.md` | Diff review |
| Duplicate and source evidence | `portfolio/duplicates.md`, `portfolio/inventory-evidence.md` | Diff review |
| Target unchanged | inventory evidence | Before/after Git snapshot |
| Rollout-kit valid | task evidence | quick, full, audit outputs |
| Independent approval | `reviews/claude.md` | Other-vendor verdict |

## Plan challenge

### BLOCKING

- None.

### NON-BLOCKING

- `HANDOFF.md` is stale but is an inventory finding, not a Phase 1 blocker.

### ASSUMPTIONS TO VERIFY

- Verify the target remains at the approved clean snapshot when formal
  verification completes.

### SUGGESTED CHANGES

- None.

## Approval

- Status: APPROVED
- Owner: human
- Date: 2026-07-31
