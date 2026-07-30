# Cross-Vendor Review Policy

## Review inputs

- Approved `task.md` and `plan.md`.
- Clean, committed base-to-head diff.
- Tests and verification evidence.
- Only architecture documents needed to judge the change.

Do not use the Writer's hidden reasoning or a long chat transcript as evidence.

## Required review dimensions

- CLI backward compatibility and exit-code stability.
- Shell portability, quoting, path handling, and bounded temporary files.
- Idempotence and preservation of existing repository content.
- State-machine legality, human gates, terminal states, and recovery.
- Git branch/worktree ownership and clean-tree enforcement.
- Atomic output, failure recovery, and review-vendor independence.
- Secret/private-path exposure and external side-effect boundaries.
- Test isolation: temporary repositories, fake model CLIs, and no network.
- Documentation and manifest agreement with executable behavior.

## Finding format

```text
Severity: BLOCKER | HIGH | MEDIUM | LOW
Location: path:line
Problem:
Evidence or counterexample:
Expected behavior:
Minimal fix direction:
```

## Noise policy

Do not report formatting, import ordering, naming preferences, or style already
enforced by deterministic checks unless they cause a real defect.

## Verdict

- APPROVE
- REQUEST_CHANGES
- BLOCKED_BY_MISSING_EVIDENCE

The final verdict must be the last unformatted output line. The review wrapper
rejects all other endings and preserves any prior review file.
