# Plan — TASK-20260731-defillama-readonly-inventory

## Current-state findings

- Wave 1 is complete on the parent branch with `codex-tv-lab` recorded as R2 /
  Batch B.
- `defillama` is clean on `main @ f616eab`, tracks `origin/main`, and has one
  worktree.
- Its read-only DefiLlama CLI performs network reads and local cache/watch/report
  writes.
- Its nested rescue tool uses Slush, Sui mainnet, Pyth, and ZO SDK paths and can
  submit a full-balance redemption transaction after confirmation and wallet
  approval.
- Static syntax/help checks pass; build, network, wallet, and on-chain paths were
  not run.

## Assumptions

- This wave appends to the Wave 1 portfolio on a stacked local branch because
  Wave 1 has not been merged.
- The highest-risk executable path determines repository migration risk.
- A safe future smoke task must avoid the rescue tool and exercise only
  deterministic CLI behavior.

## Option A

Append `defillama` as R3 / Batch C and create scoped Phase 3 preconditions that
separate the read-only CLI from the rescue tool.

## Option B

Classify only the root CLI as R2 and defer the nested rescue tool to a future
inventory because its execution requires human wallet approval.

## Decision and rationale

Use Option A. Portfolio risk applies to the whole repository; ignoring a tracked
mainnet transaction path would understate signer, financial, and irreversible-
action risk. Human approval inside the UI is a runtime safeguard, not a reason
to lower migration risk.

## Files, interfaces, data and configuration affected

- Append one project and root to `portfolio/projects.yaml`.
- Update the cumulative rollout, duplicate, and inventory-evidence documents.
- Complete this task directory and independent review.
- No target API, CLI, schema, configuration, build artifact, or runtime behavior
  changes.

## Test matrix

| Case | Expected result | Verification |
|---|---|---|
| Happy path | Two project records parse and Wave 2 is R3 / Batch C | Parse YAML and inspect rollout |
| Boundary | Only the exact `defillama` root is added | Evidence names explicit roots and excludes sibling scan |
| Invalid input | Unconfirmed remote default remains UNKNOWN | Inspect project record and Git evidence |
| Failure/retry | Reviewer or verification failure blocks DONE | Task-state and review evidence |
| Compatibility/regression | Wave 1 record remains intact | Base-to-head diff and YAML parse |
| Security/privacy | No local settings, wallet data, key, credential, or transaction material appears | Diff review and exclusions |
| Performance/resource bound | Static reads, nine syntax checks, CLI help, and Git checks only | Command evidence and unchanged target status |

## Rollback and observability

Rollback is a revert of the Wave 2 management-repository task and cumulative
portfolio edits. The target requires no rollback because it remains read-only.
Task transitions, base-to-head diff, verification output, and independent review
provide observability.

## Acceptance-criteria mapping

| Criterion | Implementation location | Verification command/evidence |
|---|---|---|
| Two-project inventory | `portfolio/projects.yaml` | YAML parse and count check |
| R3 / Batch C decision | `portfolio/rollout.md` | Diff review |
| Cumulative evidence | duplicate and inventory-evidence files | Diff review |
| Target unchanged | task evidence | Before/after Git snapshot |
| Rollout-kit valid | task evidence | quick, full, audit |
| Independent approval | `reviews/claude.md` | Other-vendor verdict |

## Plan challenge

### BLOCKING

- None.

### NON-BLOCKING

- The repository mixes read-only analysis and mainnet execution; scoped rules
  are a Phase 3 requirement, not a Phase 1 blocker.

### ASSUMPTIONS TO VERIFY

- Verify the target remains clean at `f616eab` at formal completion.

### SUGGESTED CHANGES

- None.

## Approval

- Status: APPROVED
- Owner: human
- Date: 2026-07-31
