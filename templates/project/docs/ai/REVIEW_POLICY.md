# Cross-Vendor Review Policy

## Review inputs

- Approved `task.md` and `plan.md`.
- Base-to-head diff.
- Tests and verification evidence.
- Only the architecture documents needed to judge the change.

Do not use the Writer's hidden reasoning or long chat transcript as evidence.

## Required review dimensions

- Acceptance-criteria completeness.
- Correctness, error paths, boundaries and regression risk.
- Security, authorization, privacy and secret exposure.
- Concurrency, idempotency, retries and recovery.
- Data integrity, precision, compatibility and migrations.
- Performance, resource bounds and external-call amplification.
- Observability, rollback and operational diagnosis.
- Test independence and missing counterexamples.
- Scope discipline and unnecessary complexity.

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

Do not report formatting, import ordering, naming preferences, or style already enforced by formatter/lint unless they create a real defect.

## Verdict

- APPROVE
- REQUEST_CHANGES
- BLOCKED_BY_MISSING_EVIDENCE

## Project-specific risks

TODO — replace during migration with risks supported by this repository.
