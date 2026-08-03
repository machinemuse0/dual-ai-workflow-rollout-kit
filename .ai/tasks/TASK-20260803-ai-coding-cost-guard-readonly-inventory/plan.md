# Plan — TASK-20260803-ai-coding-cost-guard-readonly-inventory

## Current-state findings

- Waves 1 and 2 are complete with `codex-tv-lab` recorded as R2 / Batch B and
  `defillama` as R3 / Batch C.
- `ai-coding-cost-guard` is clean on `release/v1.0 @ 6114b9b`, tracks
  `origin/release/v1.0`, and has one worktree.
- Its existing `.ai` workflow is operational and passes `aiwf-audit` with zero
  failures and zero warnings.
- The CLI is offline by default but processes privacy-sensitive local agent
  logs, writes normalized local metadata/reports, can run a user-supplied
  capture command, and can import explicitly verified local provider plugins.
- Quick verification passes 16 tests. Full verification passes 117 tests plus
  isolated wheel/self-check smoke when run in a writable temporary clone.
- Release readiness remains deliberately blocked until external beta, bug-bar,
  accuracy, and final release evidence exists.

## Assumptions

- This wave appends to the Wave 2 portfolio on a stacked local branch because
  the Wave 2 branch is the current cumulative inventory base.
- The previous R1 contributor-workflow pilot does not lower the repository-wide
  migration classification below its configured and evidenced R2 boundary.
- Existing operational workflow artifacts are inventoried, not reinstalled or
  rewritten.

## Option A

Classify the repository as R2 / Batch B and record that workflow migration is
already operational, while release readiness remains a separate blocked gate.

## Option B

Classify the repository as R1 / Batch A because the package is local-only and
the prior contributor-documentation pilot was R1.

## Decision and rationale

Use Option A. The prior pilot's task risk describes a documentation-only change,
not the whole repository. The repository processes potentially sensitive local
logs, writes persistent metadata and artifacts, imports local plugin code, and
can execute an explicit capture command. Those paths require full review and
privacy/data-integrity verification, so R2 is the conservative portfolio class.
There is no automatic network, production, financial, signing, or on-chain
execution path, so R3 is not supported by current evidence.

## Files, interfaces, data and configuration affected

- Append one project and root to `portfolio/projects.yaml`.
- Update the cumulative rollout, duplicate, and inventory-evidence documents.
- Complete this task directory and independent review.
- No target API, CLI, schema, configuration, state, build artifact, scheduler,
  or runtime behavior changes.

## Test matrix

| Case | Expected result | Verification |
|---|---|---|
| Happy path | Three project records parse and Wave 3 is R2 / Batch B | Parse YAML and inspect rollout |
| Boundary | Only the exact AgentOps Guard root is added | Evidence names explicit roots and excludes sibling scan |
| Invalid input | Unconfirmed remote default remains UNKNOWN | Inspect project record and Git evidence |
| Failure/retry | Reviewer or verification failure blocks DONE | Task-state and review evidence |
| Compatibility/regression | Wave 1 and Wave 2 records remain intact | Base-to-head diff and YAML parse |
| Security/privacy | No real session/config/auth/token/salt/raw data appears | Diff review and exclusions |
| Resource bound | Target quick runs in place; full runs in a temporary clone | Command evidence and unchanged target status |

## Rollback and observability

Rollback is a revert of the Wave 3 management-repository task and cumulative
portfolio edits. The target requires no rollback because it remains read-only.
Task transitions, base-to-head diff, target before/after snapshots, isolated
verification output, and independent review provide observability.

## Acceptance-criteria mapping

| Criterion | Implementation location | Verification command/evidence |
|---|---|---|
| Three-project inventory | `portfolio/projects.yaml` | YAML parse and count check |
| R2 / Batch B decision | `portfolio/rollout.md` | Diff review |
| Cumulative evidence | duplicate and inventory-evidence files | Diff review |
| Target unchanged | task evidence | Before/after Git snapshot |
| Rollout-kit valid | task evidence | quick, full, audit |
| Independent approval | `reviews/claude.md` | Other-vendor verdict |

## Plan challenge

### BLOCKING

- None.

### NON-BLOCKING

- The in-place target full verification cannot build a wheel under the enforced
  read-only sandbox. A local temporary clone provides the same committed source
  while keeping the canonical target unchanged.

### ASSUMPTIONS TO VERIFY

- Verify the target remains clean at `6114b9b` at formal completion.
- Verify the full temporary-clone run is source-identical to the target commit.

### SUGGESTED CHANGES

- None.

## Approval

- Status: APPROVED
- Owner: human
- Date: 2026-08-03
