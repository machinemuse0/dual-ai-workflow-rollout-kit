# Plan — TASK-20260730-rollout-kit-hardening

## Current-state findings

- The supplied plan is already the exact content of `MASTER_ROLLOUT_PLAN.md`.
- Existing scripts provide the main happy path but have no repository-local tests.
- `.ai/workflow.yaml` records policy, while task transitions are not enforced.
- Review scripts write directly to final artifacts and do not protect old output.
- AgentOps Guard is clean on `release/v1.0`; its baseline is 117 passing tests.

## Assumptions

- Bash remains the implementation language and no runtime dependency is added.
- Python may be used by AgentOps Guard but not required by the rollout kit.
- The existing CLI shapes remain valid; additions are backward-compatible.
- The Owner-approved pilot base is `release/v1.0`.

## Option A

Keep the current scripts and add focused validation, a state-transition command,
and a portable shell integration test harness.

## Option B

Replace the shell tools with a packaged application and a YAML runtime.

## Decision and rationale

Use Option A. It preserves the current portable deployment model and minimizes
scope while making the documented workflow enforceable and testable.

## Files, interfaces, data and configuration affected

- Public CLI additions: bootstrap `--dry-run`, audit `--format`, and `aiwf-task-state`.
- Task front matter gains `status_before_block` and `updated_at`.
- Tasks gain `transitions.jsonl`.
- Portfolio templates gain duplicate, inventory-evidence, and task-metrics artifacts.
- Review output becomes atomic and requires clean committed input.

## Test matrix

| Case | Expected result | Verification |
|---|---|---|
| Happy path | Bootstrap, task, transitions, worktree, audit, and review wrappers succeed | `tests/run.sh full` |
| Boundary | Repeated bootstrap is idempotent; duplicate task/worktree is rejected | `tests/run.sh full` |
| Invalid input | Invalid types, risks, states, actors, refs, and formats fail nonzero | `tests/run.sh full` |
| Failure/retry | Failed/invalid review preserves the previous artifact | `tests/run.sh full` |
| Compatibility/regression | Existing documented command shapes remain valid | `./scripts/verify.sh full` |
| Security/privacy | Tests use fake CLIs; reusable artifacts contain no private paths | `bin/aiwf-audit --format json .` |
| Performance/resource bound | All tests use bounded temporary repositories | `./scripts/verify.sh full` |

## Rollback and observability

All work is isolated to dedicated Git branches. The draft baseline commit and
AgentOps Guard `release/v1.0` remain untouched, so rollback is branch deletion or
commit reversion. Text and JSON audit output, task transition logs, reviews, and
verification evidence provide observability.

## Acceptance-criteria mapping

| Criterion | Implementation location | Verification command/evidence |
|---|---|---|
| Backward-compatible CLI hardening | `bin/`, `README.md` | `./scripts/verify.sh full` |
| Enforced task state | `bin/aiwf-task-state`, task template | state tests in `tests/run.sh full` |
| Atomic cross-review | review wrappers | fake CLI review tests |
| Self-hosted release gate | root workflow files and tests | audit + quick/full verify |
| AgentOps Guard operational pilot | isolated pilot branch | audit, 117 tests, smoke-task evidence |

## Plan challenge

### BLOCKING

- Environment only: the installed Claude CLI returned `Not logged in · Please
  run /login`, so the planned independent challenge could not run. This does
  not change the implementation design; final cross-vendor approval remains
  pending and the project cannot be marked operational without it.

### NON-BLOCKING

- A packaged YAML runtime remains deferred; v1 validates the supported template shape without adding dependencies.

### ASSUMPTIONS TO VERIFY

- Claude CLI is installed but has no authenticated session in this environment.

### SUGGESTED CHANGES

- None yet.

## Approval

- Status: OWNER_APPROVED_WITH_CROSS_VENDOR_REVIEW_PENDING
- Owner: human
- Date: 2026-07-30
