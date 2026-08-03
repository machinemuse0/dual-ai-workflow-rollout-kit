---
id: TASK-20260803-ket-readonly-inventory
title: ket readonly inventory
type: research
risk: R1
status: IN_REVIEW
status_before_block: null
owner: human
planner: codex
writer: codex
reviewer: claude
base_branch: codex/phase1-ai-coding-cost-guard-inventory
created_at: 2026-08-03T22:54:54+0800
updated_at: 2026-08-03T23:01:41+0800
---

# Task — ket readonly inventory

## Goal

Append a verified Phase 1 Wave 4 read-only inventory for
`/Users/ssyuan/work/study/ket` and refresh the rollout-kit's superseded Claude
availability note without changing the target repository.

## Why

Extend the cumulative portfolio to the Owner-selected fourth repository and
remove two current-state contradictions: the rollout-kit still describes
cross-vendor review as unavailable, while authenticated Claude review completed
Wave 3; the portfolio still records AgentOps Guard's migration evidence as
stale after the dedicated correction task completed.

## Current behavior and evidence

- `ket` is clean on
  `main @ 11f97b332fb64f12d5c5286be3507c9bfb2084d3`, has no configured
  upstream or remote, and has one worktree.
- It combines a Python 3.11+ local voice-tutor/LAN service with SQLite,
  Ollama/STT/TTS/audio integrations, child-session data, and ESP32-S3 firmware.
- `docs/ai/PROJECT_CONTEXT.md` still says Claude is unauthenticated and review
  unavailable, contradicted by the completed Wave 3 Claude review.
- AgentOps Guard's `.ai/migration/evidence.md` and `handoff.md` were corrected
  on a separate reviewed R1 branch; the cumulative portfolio must stop calling
  them current conflicts.

## In scope

- Read-only inspection and offline verification of the exact `ket` root.
- Append `ket` to the four cumulative `portfolio/` artifacts.
- Classify repository migration risk and rollout batch from observed behavior.
- Refresh the rollout-kit Claude-availability context and AgentOps Guard
  portfolio conflict note.
- Independent Claude review against the completed Wave 3 branch.

## Out of scope

- Any target file, branch, worktree, config, database, audio, log, firmware,
  device, model, or generated-artifact change.
- Reading `.env`, real shared tokens, WiFi credentials, auth state, child
  session contents, SQLite data, audio recordings, or model/provider caches.
- Network requests, model downloads, Ollama/STT/TTS execution, server startup,
  microphone/speaker use, ESP-IDF build/flash/monitor, hardware access, push,
  merge, deploy, or sibling-repository scans.

## Acceptance criteria

- [x] `portfolio/projects.yaml` parses with four cumulative project records and
      classifies `ket` as R2 / Batch B.
- [x] Rollout, duplicate, and source evidence cover only the four explicit roots
      and preserve all prior-wave facts.
- [x] The rollout-kit and AgentOps Guard drift notes reflect their newly reviewed
      current state without claiming merge/push.
- [x] Safe offline target tests and data validators are recorded; all live,
      network, audio, model, server, and firmware paths remain unexecuted.
- [x] `ket` ends at the same branch, commit, upstream/remote state, worktree set,
      and clean status.
- [ ] Rollout-kit quick/full/audit and independent Claude review pass with no
      unresolved BLOCKER/HIGH findings.

## Constraints and invariants

- Treat `ket` as read-only and keep task risk R1 separate from target migration
  risk R2.
- Summarize configuration names and side effects without copying values or
  sensitive child/session/audio data.
- Preserve all human gates for device flashing, dependency/model installation,
  network, secrets, production, push, merge, and deployment.
- One Writer (Codex); independent final Reviewer (Claude).

## External side effects

- Production: none
- Database writes: temporary test directories only; no target database write
- Network: none
- Financial/on-chain: none
- Secrets/permissions: real tokens, WiFi credentials, auth, child records, and
  audio remain unread

## Relevant components

- `portfolio/`
- `docs/ai/PROJECT_CONTEXT.md`
- `.ai/tasks/TASK-20260803-ket-readonly-inventory/`
- `/Users/ssyuan/work/study/ket` as a read-only evidence source

## Risk rationale

The task changes only management-repository metadata, documentation, and
evidence. The target is R2 because it handles child voice/session data, local
credentials, LAN service exposure, persistent SQLite state, model/audio
processes, and firmware/device paths. No financial, signing, on-chain, or
irreversible production path was observed, so current evidence does not support
R3.

## Open questions

- No remote default branch can be confirmed because no remote is configured.
- Live model, audio, LAN, dashboard-auth, and ESP32 hardware behavior remain
  unverified in Phase 1.
