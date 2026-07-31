---
id: TASK-20260731-defillama-readonly-inventory
title: defillama readonly inventory
type: research
risk: R1
status: SELF_CHECKED
status_before_block: null
owner: human
planner: codex
writer: codex
reviewer: claude
base_branch: codex/phase1-codex-tv-lab-inventory
created_at: 2026-07-31T17:30:35+0800
updated_at: 2026-07-31T17:34:42+0800
---

# Task — defillama readonly inventory

## Goal

Append a verified, read-only Phase 1 Wave 2 inventory entry for
`/Users/ssyuan/work/test/defillama` without changing the target repository or
weakening the completed Wave 1 evidence.

## Why

Extend the portfolio with a second evidence-backed repository and apply the
highest-risk rule when a read-only data CLI shares a repository with a real
wallet and Sui mainnet transaction path.

## Current behavior and evidence

- The target is clean on
  `main @ f616eab4349cb1b5b8d0d0bcfb2f1545f8cd8ed7`, tracks
  `origin/main`, and has one worktree.
- The root DefiLlama CLI is documented as read-only, but
  `tools/zo-usdz-rescue` connects to Slush and can sign and submit a Sui mainnet
  transaction redeeming the pinned address's entire USDZ balance.
- All nine tracked JavaScript entrypoints pass `node --check`; CLI help and Git
  diff check pass without writing the target.
- No automated tests, CI configuration, root `AGENTS.md`, root `CLAUDE.md`, or
  standardized `scripts/verify.sh` was found.

## In scope

- Read-only inspection of `/Users/ssyuan/work/test/defillama`.
- Append the cumulative portfolio inventory, rollout order, duplicate evidence,
  and source evidence.
- Record R3 / Batch C classification and migration preconditions.
- Independent Claude review against the completed Wave 1 branch.

## Out of scope

- Any target file, branch, worktree, cache, report, dependency, build artifact,
  wallet state, or transaction change.
- Network/API access, npm installation, Vite build/server, browser automation,
  Slush connection, Sui dry-run, signing, submission, or real-funds action.
- Other repositories under `/Users/ssyuan/work/test`.
- Running `aiwf-bootstrap` against the target.

## Acceptance criteria

- [ ] `portfolio/projects.yaml` contains both Wave 1 and Wave 2 records and
      classifies `defillama` as R3 / Batch C.
- [ ] `portfolio/rollout.md` records R3 migration preconditions that prohibit
      automated wallet/mainnet validation.
- [ ] Duplicate and inventory evidence cover both explicit roots without
      claiming sibling-repository coverage.
- [ ] The target remains on the same commit, branch, upstream, worktree set, and
      clean status.
- [ ] Rollout-kit quick, full, and audit verification pass.
- [ ] No unresolved BLOCKER or HIGH independent-review findings remain.

## Constraints and invariants

- Treat the target repository as read-only.
- Apply repository-level highest risk: the mainnet transaction path makes the
  repository R3 even though the root CLI is read-only.
- Do not read local settings, credentials, wallet data, mnemonic/private keys,
  cache contents, generated reports, or transaction material.
- Automated verification must not access network, Slush, Sui mainnet, Pyth, ZO
  contracts, or real funds.
- Preserve Wave 1 artifacts and human gates for installation, production,
  financial, on-chain, push, merge, and deployment actions.

## External side effects

- Production: none
- Database writes: none
- Network: none
- Financial/on-chain: none; only static evidence about the R3 path is recorded
- Secrets/permissions: local settings and wallet material remain unread

## Relevant components

- `portfolio/`
- `.ai/tasks/TASK-20260731-defillama-readonly-inventory/`
- `/Users/ssyuan/work/test/defillama` as a read-only evidence source

## Risk rationale

The task itself changes only management-repository metadata and evidence, so it
is R1. The inventoried target is R3 because it contains a real mainnet wallet
transaction flow capable of redeeming an entire token balance.

## Open questions

- The remote default branch is unconfirmed because local `origin/HEAD` is not a
  symbolic ref.
- The documented rescue build and all live wallet/on-chain paths remain
  unverified by design.
