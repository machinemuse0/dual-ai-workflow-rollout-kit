# 三份内部方案审阅与合并决策

## 1. `Codex_Claude_Dual_AI_Workflow_Guide.md`

### 采纳

- Claude 负责需求/架构、UI、文档和全局语义把控。
- Codex 负责底层逻辑、深度 Debug、测试和本地自动化。
- 需要显式的上下文交接协议。
- 批量重构前必须有 Git checkpoint。

### 调整

- “Claude 不适合底层 bug、Codex 不适合 UI”改为默认路由而非硬性禁令；具体项目以历史成功率决定。
- `AI_CONTEXT.md` 不作为永久单文件，拆为稳定项目上下文与每任务目录。
- “零逻辑漏洞”“覆盖至少 95% 边界情况”改为可执行验收和风险测试矩阵。
- 阶段五不允许 Reviewer 直接进行无边界“全局重构”，避免审查过程中扩大 diff。

## 2. `Claude-Codex-双神器协同工作流模板.md`

### 采纳

- Claude 想清楚/把关，Codex 快速执行/批量工作的 Driver–Worker 思路。
- Writer 与 Reviewer 必须跨模型。
- 任务按标准开发、并行分析、轻量任务分流。
- `HANDOFF.md` 中的目标、验收、决定、文件、检查和开放问题字段。
- Owner 只负责目标、分歧和最终合并。
- Skills、subagents 和 worktree 作为进阶能力。

### 调整

- 文档内部同时出现“Claude 规划、Codex 执行”和“Claude 规划并实施、Codex 审查”；最终方案改成按任务路由，默认 Codex Writer，但允许 Claude Writer。
- 不建议手工镜像 `CLAUDE.md` 与 `AGENTS.md`；使用 `CLAUDE.md` 导入 `@AGENTS.md`。
- 不使用单一长期 `HANDOFF.md`；字段保留到任务目录中的 `implementation.md`。
- “Codex 廉价刷量”不作为设计依据，因为用户已有两个会员，真正瓶颈是人工注意力和缺陷逃逸。

## 3. `dual-ai-workflow.md`

### 采纳

- “对抗性搭档”是整个工作流的核心。
- 双模型规划、交叉审查、worktree 隔离、卡死急救五类模式。
- 标准 review-fix 循环应限轮，规划争论最多三轮。
- Reviewer 禁止风格噪音，只关注 bug、回归、边界和测试。
- 同一模型连续两次失败后换模型，而不是继续叠加 prompt。
- Codex `exec` 适合只读审查和自动化 fan-out。

### 调整

- “Claude 主写 + Codex 收尾审”作为一种模式，而不是全局默认。
- 标准流程采用一次完整 review + 修复；但 BLOCKER/HIGH 和 R3 允许 targeted recheck 或第二轮完整 review。
- 不把 `AGENTS.md` 与 `CLAUDE.md` 默认做软链接；导入方式更便携，也允许 Claude 专属规则。
- CI 自动 review 作为第五阶段能力，不在迁移初期启用；凭据必须与不受信任构建步骤隔离。
- “放后台跑”不是流程依赖；工作流必须在没有后台自动化时仍然完整可执行。

## 4. 与原始方案合并后的最终模型

### 保留原始方案的强项

- Claude 规划、Codex 实现、Claude 对抗审查的默认流水线。
- 任务卡、规格、worktree、独立 review、确定性验证和归档。
- 高风险任务的威胁模型、不变量和人工门禁。
- AgentOps Guard 作为度量和路由优化平台。

### 新增的关键增强

- Writer 动态路由，不再固定品牌角色。
- 快速流、标准流、上下文/UI 流、双 Analyst 流、卡死急救五种模式。
- 标准 review 一轮、R3 最多两轮、规划最多三轮。
- `@AGENTS.md` 导入策略。
- 存量项目组合级盘点、分批迁移、Pilot 和 operational 烟雾测试。
- 可直接运行的 bootstrap/audit/new-task/worktree/review 脚本。
- 任务状态机与机器可读 `.ai/workflow.yaml`。

## 5. 最终不采用的做法

- 两个模型同时修改同一 checkout。
- 同一个模型完成实现后仅靠自审合并。
- 将所有项目一次性批量修改。
- 把聊天记录当作长期知识库。
- 无范围地进行“全局重构和清理”。
- 为追求并行度而突破 Owner 的 WIP 能力。
- 以 Token 用量低为唯一效率指标。
- 自动 push、merge、deploy、生产迁移或真实资金/链上操作。
