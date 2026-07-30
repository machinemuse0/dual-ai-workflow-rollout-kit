# Codex Prompt：改造完成后的新需求执行入口

> 使用方式：在已完成迁移的仓库中，把需求填入 `REQUEST`，然后交给 Codex。该 Prompt 会强制它先路由，不会默认直接写代码。

```text
REQUEST:
<在这里写新需求、bug、研究任务或重构目标>

你必须遵循本仓库的 AGENTS.md、CLAUDE.md 引用的共同规则、docs/ai/WORKING_AGREEMENT.md、docs/ai/REVIEW_POLICY.md 和 .ai/workflow.yaml。

第一步不是写代码，而是完成 Intake/Triage：
1. 判断任务 type：feature/bug/refactor/research/migration/security/performance/docs。
2. 判断风险 R0/R1/R2/R3，并给出证据。
3. 建议 Planner、Writer、Reviewer 路由。
4. 判断是否需要 Claude 先规划；R2/R3 默认需要。
5. 识别生产、资金、权限、密钥、数据库、链上或外部副作用。
6. 把需求转成可验证的 acceptance criteria、in scope、out of scope、constraints/invariants。

然后：
- 若任务不是 R0 且尚无任务目录，使用 aiwf-new-task 创建任务。
- 更新 task.md，但不得擅自批准方案。
- 使用 aiwf-task-state 执行合法状态转换；PLAN_APPROVED 和
  READY_TO_MERGE 必须由 human actor 记录。
- 若需要 Claude 规划，输出一条完整的 Claude plan-mode 指令，并停止写业务代码。
- 若任务可直接由 Codex 执行，必须先确认 Writer worktree、baseline 和验证命令，然后实施。
- 完成实现后写 implementation.md、运行 quick verify、检查 diff，并停止等待另一模型独立 review。
- 不能把自审当成最终 review。
- 不 push、不 merge、不 deploy、不执行生产或真实资金操作。

任何情况下，只要验收标准、关键不变量或副作用不清楚，就把状态设为 BLOCKED 或要求 Planner 补规格，不能靠猜测继续实现。
```
