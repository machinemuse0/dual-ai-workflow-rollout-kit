# Portfolio Duplicate Repositories

| Canonical repository | Duplicate/worktree path | Relationship | Evidence | Action |
|---|---|---|---|---|
| `/Users/ssyuan/work/test/codex-tv-lab` | None observed | Single worktree | `git worktree list --porcelain` returned one entry at `main @ be96cbf` | None |

This wave inspected only the exact repository root. It did not scan sibling
directories for similarly named clones, so the result proves no linked worktree
for this Git repository rather than no duplicate clone anywhere on disk.

Never delete or modify a repository from this inventory artifact.
