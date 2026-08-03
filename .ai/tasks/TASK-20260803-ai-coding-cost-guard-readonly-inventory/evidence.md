# Verification Evidence — TASK-20260803-ai-coding-cost-guard-readonly-inventory

## Environment

- Base commit: `df3303a`
- Branch: `codex/phase1-ai-coding-cost-guard-inventory`
- Platform: `Darwin 25.5.0 arm64`
- Relevant versions: Python `3.12.8`; Git `2.50.1 (Apple Git-155)`

## Target quick verification

```text
Command: ./scripts/verify.sh quick
Exit code: 0
Summary: 16 tests passed in 24.87 seconds in the canonical read-only target.
```

## Target full verification

```text
Canonical command: ./scripts/verify.sh full
Exit code: 1
Summary: 117 tests passed, then the wheel build was denied when it attempted to
         replace build/lib/aicg/alerts.py in the read-only target. Git remained
         clean; this is a sandbox/write-boundary result, not a test regression.

Temporary-clone command: ./scripts/verify.sh full
Source commit: 6114b9b73a256feb40414d642b8016b42d925f06
Exit code: 0
Summary: 117 tests passed in 39.41 seconds; release-prep remained blocked as
         designed; target 1.0.0 returned the expected blocked result; isolated
         wheel install and doctor --self-check --json passed.
```

## Existing target workflow audit

```text
Command: bin/aiwf-audit --format json /Users/ssyuan/work/tools/ai-coding-cost-guard
Exit code: 0
Summary: 0 failures, 0 warnings, 1 task, 1 DONE task, operational, clean.
```

## Rollout-kit verification

```text
Command: ./scripts/verify.sh --list
Exit code: 0
Summary: quick and full command manifests rendered.

Command: ./scripts/verify.sh quick
Exit code: 0
Summary: All quick tests passed (47 checks).

Command: ./scripts/verify.sh full
Exit code: 0
Summary: All full tests passed (76 checks); embedded audit reported 0 failures
         and one expected warning for the uncommitted Wave 3 worktree.

Command: bin/aiwf-audit --format json .
Exit code: 0
Summary: 0 failures, 1 expected uncommitted-worktree warning, 4 tasks, 3 DONE.

Post-review clean verification:
- quick: 47 checks passed
- full: 76 checks passed
- explicit audit: 0 failures, 0 warnings
- portfolio YAML: 3 projects with risks R2, R3, R2
- target: release/v1.0 @ 6114b9b, origin/release/v1.0, one worktree,
  clean, git diff check passed
```

## Target repository final snapshot

```text
release/v1.0 @ 6114b9b73a256feb40414d642b8016b42d925f06
upstream origin/release/v1.0
one worktree
clean
```

## Artifact verification

```text
Command: ruby -e 'require "yaml"; ...'
Exit code: 0
Summary: Version 1 inventory parsed with three projects:
         codex-tv-lab R2/B, defillama R3/C, ai-coding-cost-guard R2/B.

Command: rg -n 'TODO|/ABSOLUTE/PATH' <four portfolio artifacts>
Exit code: 1
Summary: No template placeholders found; exit 1 means no match.

Command: git diff --check
Exit code: 0
Summary: No whitespace errors.
```

## Acceptance-criteria evidence

| Criterion | Evidence |
|---|---|
| Three-project inventory | YAML parses with all three records and expected risk/batch values |
| R2 / Batch B decision | Project and rollout artifacts record privacy, persistence, capture, and plugin evidence |
| Cumulative duplicate and source evidence | Three explicit roots are present; sibling scan remains excluded |
| Target unchanged | Final snapshot remains clean at `6114b9b`; temporary clone uses the same commit |
| Rollout-kit verification | 47 quick and 76 full checks pass; audit has 0 failures |
| Independent review | Claude returned `APPROVE`; 1 MEDIUM and 2 LOW findings were accepted and resolved |

## Known baseline failures

- v1.0 readiness is intentionally blocked by external beta, bug-bar, accuracy,
  version, tag, and publication gates.
- The canonical read-only full run cannot generate local build metadata; the
  source-identical writable temporary clone is the bounded verification path.

## Final state

- [x] No unresolved BLOCKER/HIGH findings; Claude returned `APPROVE`.
- [x] Diff contains no target-repository changes.
- [x] Rollback is a management-repository revert; the target remains read-only.
- [x] Release, network, production, financial, on-chain, push, merge, and tag
      actions remain human-controlled.
- First review command exit code: 8; sandbox-visible authentication was absent
  and no review artifact was replaced.
- After Owner login, sandbox-external `claude auth status` exited 0 and confirmed
  authentication; no account identifiers are copied into this evidence.
- First authenticated retry completed model output but exited 1 while moving it
  because the empty task `reviews/` directory was not preserved by Git. No
  verdict was adopted and no partial review file remains.
- Remediation: added tracked `reviews/README.md`; the corrected wrapper wrote
  `reviews/claude.md` atomically and returned `APPROVE`.
- Review head: `eccbcb18d11a4a69453136f20a4fd5cdf03399b7` against base
  `df3303aa6ba5e2efc1264576ffb0dfb5856158f1`.
- Findings: 1 MEDIUM and 2 LOW evidence-traceability findings, all accepted and
  resolved without changing target classification or target files.
- Status: DONE after Claude `APPROVE`, accepted review fixes, and final
  quick/full/audit plus unchanged-target verification.
