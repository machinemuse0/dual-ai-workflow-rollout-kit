# Project Context — dual-ai-workflow-rollout-kit

## Purpose

Provide a portable, local-first harness for migrating Git repositories to a
Codex + Claude Code workflow with one Writer, cross-vendor review, explicit
task state, and deterministic verification.

## Technology stack

- Bash scripts under `bin/`.
- Git branches and worktrees.
- Markdown and YAML task/configuration artifacts.
- No required runtime package dependency beyond standard shell tools and Git.

## Repository map

- `bin/`: bootstrap, audit, task, state, worktree, and review commands.
- `templates/project/`: files installed into a target repository.
- `prompts/`: reusable Planner, Writer, Reviewer, and rescue prompts.
- `portfolio/`: read-only inventory and rollout artifact templates.
- `tests/`: isolated temporary-repository integration tests.
- `MASTER_ROLLOUT_PLAN.md`: protected source-of-truth design.

## Primary entry points and data flows

1. `aiwf-bootstrap` renders `templates/project/` into a clean target Git repo.
2. `aiwf-new-task` creates `.ai/tasks/TASK-*` from committed templates.
3. `aiwf-task-state` validates and records state transitions.
4. `aiwf-worktree` creates the sole Writer checkout.
5. `aiwf-review-codex` or `aiwf-review-claude` snapshots committed diff evidence
   and atomically writes an other-vendor review.
6. `scripts/verify.sh` and `aiwf-audit` determine readiness.

## External systems and dependencies

- Git is required.
- Codex and Claude Code CLIs are optional and used only for explicit review
  commands, never by automated tests.
- No service, deployment, database, financial, or on-chain integration exists.

## High-risk paths

- Creating files in a target repository.
- Creating sibling Git worktrees and branches.
- Treating incomplete templates or review output as approved evidence.
- Allowing two agents from the same vendor to satisfy independent review.

## Invariants

- Existing target files are never overwritten by bootstrap.
- Dry-run does not modify the target repository.
- One task has one Writer.
- Human-only gates cannot be advanced by model actors.
- Failed review commands preserve any prior review artifact.
- `MASTER_ROLLOUT_PLAN.md` remains aligned with the supplied final plan.

## Operations that agents must never perform automatically

- Push, merge, tag, publish, deploy, or release.
- Read or copy secrets, credentials, wallet material, or private auth state.
- Access production, perform financial/on-chain actions, or install dependencies.
- Run real model CLIs as part of automated tests.

## Known baseline failures

- The initial 2026-07-30 plan challenge was blocked because Claude Code was not
  authenticated. Authentication was later restored, and independent Claude
  reviews completed successfully. This is historical evidence, not a current
  workflow blocker.

## Open unknowns

- Claude authentication is environment-specific and must still be checked when
  an explicit review command runs; there is no known current cross-vendor
  availability blocker.
