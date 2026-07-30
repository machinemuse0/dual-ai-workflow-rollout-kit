# Official tooling notes used by this kit

Verified against current official documentation on 2026-07-30:

- Codex loads project instructions from `AGENTS.md`; nested instructions can specialize rules.
- `codex exec` supports non-interactive runs and defaults to a read-only sandbox; explicit `--sandbox workspace-write` is required for automated edits.
- Codex supports review workflows against a base branch, uncommitted changes, or a commit.
- Claude Code loads `CLAUDE.md`; a project `CLAUDE.md` can import `@AGENTS.md` and add Claude-specific rules.
- Claude Code supports plan mode, non-interactive `-p`, tool restrictions, custom subagents, hooks and isolated worktrees.
- Git worktrees allow multiple branches to be checked out in separate linked working trees.

Design consequences:

1. `AGENTS.md` is the compact common entry point.
2. `CLAUDE.md` imports it rather than duplicating it.
3. Review automation uses read-only modes.
4. Writing agents use isolated worktrees and least permissions.
5. Hooks are reserved for deterministic enforcement; natural-language instructions are not treated as hard security controls.
