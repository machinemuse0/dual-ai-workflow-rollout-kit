# Portfolio Duplicate Repositories

| Canonical repository | Duplicate/worktree path | Relationship | Evidence | Action |
|---|---|---|---|---|
| `/Users/ssyuan/work/test/codex-tv-lab` | None observed | Single worktree | `git worktree list --porcelain` returned one entry at `main @ be96cbf` | None |
| `/Users/ssyuan/work/test/defillama` | None observed | Single worktree | `git worktree list --porcelain` returned one entry at `main @ f616eab` | None |
| `/Users/ssyuan/work/tools/ai-coding-cost-guard` | `/private/tmp/aicg-doc-drift.hWze26` | Intentional linked Writer worktree | Wave 4 recheck found canonical `release/v1.0 @ 6114b9b` plus clean local `codex/refresh-workflow-migration-evidence @ 0ed6100` | Keep for reviewed local handoff; do not treat as a duplicate clone |
| `/Users/ssyuan/work/study/ket` | None observed | Single worktree | `git worktree list --porcelain` returned one entry at `main @ 11f97b3`; no remote is configured | None |

Each wave inspected only its exact repository root. Sibling directories were not
scanned for similarly named clones. The results identify the one known linked
Writer worktree and do not prove that no duplicate clone exists elsewhere.

Never delete or modify a repository from this inventory artifact.
