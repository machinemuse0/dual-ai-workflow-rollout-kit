---
id: TASK-20260730-rollout-kit-hardening
title: rollout kit hardening
type: tooling
risk: R2
status: BLOCKED
status_before_block: IN_REVIEW
owner: human
planner: codex
writer: codex
reviewer: claude
base_branch: main
created_at: 2026-07-30T21:00:04+0800
updated_at: 2026-07-30T21:21:14+0800
---

# Task — rollout kit hardening

## Goal

Deliver a self-hosting, regression-tested v1 rollout kit and use it to complete
an isolated AgentOps Guard pilot through a real cross-vendor-reviewed task.

## Why

The current draft documents the workflow and provides shell scripts, but it is
not versioned, has no automated regression harness, does not enforce task
transitions, and has not completed a real repository pilot.

## Current behavior and evidence

- The download and `MASTER_ROLLOUT_PLAN.md` have identical SHA-256 hashes.
- The draft shell scripts pass `bash -n`.
- A temporary repository smoke proved bootstrap, audit failure on unconfigured
  templates, task creation, and worktree creation.
- Before this task, the rollout-kit directory was not a Git repository and had
  no root verification entrypoint.

## In scope

- Version and self-bootstrap this repository.
- Harden bootstrap, audit, task, worktree, review, and state handling.
- Add offline integration tests using temporary repositories and fake model CLIs.
- Cross-review the hardening diff with Claude.
- Pilot the released kit in AgentOps Guard on an isolated branch.
- Complete the `contributor-workflow-docs` smoke task.

## Out of scope

- Portfolio-wide repository migration.
- Network access, dependency installation, push, merge, tag, deploy, or release.
- AgentOps Guard product behavior or external v1 release gates.
- Production, financial, signing, database, or on-chain side effects.

## Acceptance criteria

- [ ] Existing CLI invocations remain compatible and new interfaces are documented.
- [ ] Bootstrap dry-run is non-mutating and normal bootstrap is idempotent.
- [ ] Audit has stable text/JSON output and rejects incomplete operational setups.
- [ ] Task transitions enforce legal edges, human gates, blocking/resume, and terminal states.
- [ ] Review wrappers preserve prior output on failure and never use real CLIs in tests.
- [ ] `./scripts/verify.sh quick` and `full` pass without network access.
- [ ] Claude cross-review has no unresolved BLOCKER/HIGH findings.
- [ ] AgentOps Guard retains its 117-test baseline and reaches `operational` only after the smoke task.

## Constraints and invariants

- One task has one Writer; Reviewer is the other vendor.
- `MASTER_ROLLOUT_PLAN.md` remains byte-identical to the supplied final plan.
- Tests do not invoke real Codex or Claude.
- No secrets or personal absolute paths are added to reusable templates or docs.
- No automatic push, merge, tag, deploy, production action, or release.

## External side effects

- Production: none
- Database writes: only isolated temporary test fixtures
- Network: none for implementation and automated tests
- Financial/on-chain: none
- Secrets/permissions: no secret access; AgentOps Guard writes require the approved isolated branch

## Relevant components

- `bin/`
- `templates/project/`
- root self-hosting `.ai/`, `docs/ai/`, and `scripts/verify.sh`
- `tests/` and `portfolio/`
- `/Users/ssyuan/work/tools/ai-coding-cost-guard` pilot branch

## Risk rationale

The kit creates files, branches, and worktrees in other repositories. Incorrect
state or safety checks could modify the wrong checkout or misreport readiness,
so deterministic regression coverage and cross-vendor review are required.

## Open questions

- None. The Owner explicitly approved the implementation plan.
