# Plan — TASK-20260803-ket-readonly-inventory

## Current-state findings

- Waves 1-3 are complete with two R2 / Batch B repositories and one R3 /
  Batch C repository.
- `ket` is clean on `main @ 11f97b3`, has no remote or upstream, and has one
  worktree.
- The tracked project combines a Python package, local LLM/STT/TTS/audio
  adapters, FastAPI/WebSocket service, SQLite session history, a read-only
  parent dashboard, data/material validators, and ESP32-S3 firmware.
- Runtime and hardware flows can write logs, SQLite, audio, generated reports,
  build outputs, firmware state, and local device/network configuration.
- The management repository's current Claude-availability note and Wave 3
  AgentOps migration-conflict wording are superseded by reviewed local tasks.

## Assumptions

- Wave 4 stacks on the completed Wave 3 local branch so all portfolio artifacts
  remain cumulative.
- Safe unit tests use standard-library/stub/temporary resources and do not
  require model, network, microphone, speaker, or hardware access.
- A separate reviewed AgentOps branch is sufficient evidence to describe the
  documentation drift as corrected locally, but not merged or pushed.

## Option A

Classify `ket` as R2 / Batch B, record a bounded offline baseline, and keep live
model/audio/LAN/hardware validation as explicit Phase 3 migration gates.

## Option B

Classify `ket` as R1 / Batch A because inference is documented as local and no
cloud production or financial path exists.

## Decision and rationale

Choose Option A. Local-only does not make the repository low risk: it processes
child voice and session records, exposes a LAN service, persists SQLite/logs,
uses shared-token and WiFi credentials, invokes model/audio backends, and
contains firmware build/flash paths. Those privacy, device, and data-integrity
boundaries require full review, while the absence of funds/signing/on-chain
behavior keeps the repository below R3.

## Files, interfaces, data and configuration affected

- Append one project/root to `portfolio/projects.yaml`.
- Update `portfolio/rollout.md`, `portfolio/duplicates.md`, and
  `portfolio/inventory-evidence.md` cumulatively.
- Refresh the superseded Claude-availability note in
  `docs/ai/PROJECT_CONTEXT.md` and the AgentOps Guard conflict entry.
- Complete this task directory and independent review.
- No target API, CLI, schema, configuration, data, firmware, or runtime change.

## Test matrix

| Case | Expected result | Verification |
|---|---|---|
| Happy path | Four projects parse; `ket` is R2 / Batch B | YAML parse and rollout inspection |
| Boundary | Only the exact `ket` root is added | root list, exclusions, unchanged target |
| Invalid input | Missing remote/upstream remains explicit | Git evidence and UNKNOWN/NONE fields |
| Failure/retry | Network/model/hardware prerequisites do not trigger fallback execution | command allowlist and exclusions |
| Compatibility/regression | Wave 1-3 records remain intact | base-to-head diff and YAML parse |
| Security/privacy | No token, WiFi, child record, audio, `.env`, auth, or provider content | diff review and exclusions |
| Performance/resource bound | Only bounded offline tests/validators run | command evidence and unchanged target status |

## Rollback and observability

Rollback is a revert of the Wave 4 management-repository commit. The target
requires no rollback because it remains read-only. Task transitions,
base-to-head diff, before/after Git snapshots, command evidence, and independent
review provide observability.

## Acceptance-criteria mapping

| Criterion | Implementation location | Verification command/evidence |
|---|---|---|
| Four-project inventory | `portfolio/projects.yaml` | YAML parse and count check |
| R2 / Batch B decision | project and rollout artifacts | evidence review |
| Drift corrections | project context and AgentOps record | source/task cross-check |
| Offline boundary | inventory evidence | executed/excluded command lists |
| Target unchanged | task evidence | before/after Git snapshot |
| Rollout-kit valid/reviewed | task evidence and `reviews/claude.md` | quick/full/audit/review |

## Plan challenge

### BLOCKING

- None yet.

### NON-BLOCKING

- Firmware build artifacts exist locally but are ignored/untracked runtime
  material; Phase 1 records their presence at a high level and does not inspect,
  build, clean, or copy them.

### ASSUMPTIONS TO VERIFY

- Verify exact offline test and validator counts.
- Verify the final target snapshot remains identical after testing.

### SUGGESTED CHANGES

- None yet.

## Approval

- Status: APPROVED
- Owner: human
- Date: 2026-08-03
