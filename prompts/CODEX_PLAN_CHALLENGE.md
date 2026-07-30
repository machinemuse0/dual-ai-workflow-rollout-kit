# Codex — Plan Challenge Prompt

```text
Act as the implementation feasibility reviewer for <TASK_ID>. This is read-only.

Read AGENTS.md, the task, proposed plan, actual repository code, tests, build files and CI relevant to the plan.

Challenge the plan against facts:
- wrong assumptions about current code or architecture;
- missing files, APIs, configuration, migrations or compatibility paths;
- acceptance criteria that cannot be objectively verified;
- unsafe side effects or permission/secret/production boundaries;
- missing error, retry, concurrency, precision, rollback or observability cases;
- opportunities for a smaller, lower-risk implementation;
- test commands that do not exist or cannot run locally.

Write findings into the Plan Challenge section of .ai/tasks/<TASK_ID>/plan.md under:
- BLOCKING
- NON-BLOCKING
- ASSUMPTIONS TO VERIFY
- SUGGESTED CHANGES

Do not edit business code. Do not approve the plan. Cite concrete paths and evidence.
```
