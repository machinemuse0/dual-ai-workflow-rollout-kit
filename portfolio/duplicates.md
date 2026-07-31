# Portfolio Duplicate Repositories

| Canonical repository | Duplicate/worktree path | Relationship | Evidence | Action |
|---|---|---|---|---|
| `/Users/ssyuan/work/test/codex-tv-lab` | None observed | Single worktree | `git worktree list --porcelain` returned one entry at `main @ be96cbf` | None |
| `/Users/ssyuan/work/test/defillama` | None observed | Single worktree | `git worktree list --porcelain` returned one entry at `main @ f616eab` | None |

Each wave inspected only its exact repository root. Sibling directories were not
scanned for similarly named clones, so these results prove no linked worktree
for either Git repository rather than no duplicate clone anywhere on disk.

Never delete or modify a repository from this inventory artifact.
