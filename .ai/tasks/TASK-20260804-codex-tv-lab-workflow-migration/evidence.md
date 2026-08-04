# Verification Evidence — TASK-20260804-codex-tv-lab-workflow-migration

## Environment

- Control base: `86a0a6d4b2e52c1557c18d9b8bc69bffec3ff12e`
- Target base: `be96cbf7761e91e58eff8ce951d79fece0acb568`
- Target head: `4cff6be79f7471bb998d3dbede28d72f7c907f40`
- Platform: Darwin 25.5.0 arm64
- Node.js: v26.0.0
- Rollout-kit: 1.0.0

## Target verification

```text
Command: ./scripts/verify.sh --list
Exit code: 0
Summary: offline quick/full commands listed; network, CDP, report/publish/replay,
real crontab, production, financial and Git publication lanes excluded.

Command: ./scripts/verify.sh quick
Exit code: 0
Summary: shell syntax, eight test files / 97 logical cases, working and committed
diff checks pass.

Command: ./scripts/verify.sh full
Exit code: 0
Summary: quick plus syntax validation for every scripts/, scripts/lib/ and
tools/quantdinger/ .mjs file passes.

Command: aiwf-audit --format json .
Exit code: 0
Summary: 0 failures, 0 warnings, 2 DONE tasks, operational status, clean worktree.
```

## Target review and safety

- Migration Claude review: `APPROVE`, no BLOCKER/HIGH. Durable target pointer:
  `.ai/tasks/TASK-20260804-dual-ai-workflow-migration/reviews/claude.md` at
  `299e8eb1d75df722382fedde3be686cb0ea69850`.
- Smoke Claude Round 1: `APPROVE`. Durable target pointer:
  `.ai/tasks/TASK-20260804-verification-hermeticity-scheduler-boundary/reviews/claude-round1.md`
  at `a5c447e08a65560dc868bd833d3fe84a538a9a91`.
- Smoke targeted recheck: every finding `RESOLVED`, verdict `APPROVE`. Durable
  target pointer:
  `.ai/tasks/TASK-20260804-verification-hermeticity-scheduler-boundary/reviews/claude-recheck.md`
  at `4cff6be79f7471bb998d3dbede28d72f7c907f40`.
- Protected-path diff for `HANDOFF.md`, `.codex/**`, runner and installer: exit 0.
- No runtime scheduler, network/provider, CDP, report, publication, CMC replay,
  real crontab, production, trading, wallet, push, merge or deployment action.
- Ignored report/data and sensitive configuration contents were not read.

## Control quick verification

```text
Command: ./scripts/verify.sh quick
Exit code: 0
Summary: all 47 quick checks pass.
```

## Control full verification

```text
Command: ./scripts/verify.sh full
Exit code: 0
Summary: all 76 full checks pass; embedded audit has 0 failures and only the
expected pre-commit working-tree warning.
```

`portfolio/projects.yaml` also parses successfully as YAML and contains four
project records; `git diff --check` exits 0.

## Acceptance-criteria evidence

| Criterion | Evidence |
|---|---|
| Project-specific target scaffold | target audit 0/0 and migration review APPROVE |
| Layered verification | target list/quick/full outputs above |
| Hermetic 95-case baseline | 95 existing cases pass without ignored report input |
| Cron boundary smoke | 2 new static cases pass; real cron never accessed |
| Operational promotion gate | migration and smoke tasks DONE before status change |
| Protected behavior unchanged | target protected-path diff exit 0 |
| Portfolio progress | projects/rollout record local operational, unmerged status |
| Control verification/review | 47/76 checks pass; audit/review closure pending candidate commit |

## Known baseline failures

- None in target deterministic offline verification.
- None in rollout-kit verification.

## Final state

- [ ] No unresolved BLOCKER/HIGH findings (pending control Claude review).
- [x] Diff contains no unrelated changes.
- [x] Rollback is documented for R2.
- [x] R3 human approval is not applicable.
- Status: SELF_CHECKED_PENDING_CONTROL_REVIEW
