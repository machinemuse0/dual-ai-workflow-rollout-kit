# Portfolio Duplicate Repositories

| Canonical repository | Duplicate/worktree path | Relationship | Evidence | Action |
|---|---|---|---|---|
| `/Users/ssyuan/work/test/codex-tv-lab` | None observed | Single worktree | `git worktree list --porcelain` returned one entry at `main @ be96cbf` | None |
| `/Users/ssyuan/work/test/defillama` | None observed | Single worktree | `git worktree list --porcelain` returned one entry at `main @ f616eab` | None |
| `/Users/ssyuan/work/tools/ai-coding-cost-guard` | None observed | Single worktree | `git worktree list --porcelain` returned one entry at `release/v1.0 @ 6114b9b` | None |

Each wave inspected only its exact repository root. Sibling directories were not
scanned for similarly named clones, so these results prove no linked worktree
for the three Git repositories rather than no duplicate clone anywhere on disk.
The configured, redacted `origin` values for the three explicit roots are all
distinct; no remote-identity collision was observed within this bounded set.

Never delete or modify a repository from this inventory artifact.
