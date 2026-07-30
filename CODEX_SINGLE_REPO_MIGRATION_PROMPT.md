# Codex Prompt：单仓库双 AI 工作流改造

> 使用方式：先在目标仓库创建专用迁移分支，再把下面整段交给 Codex。`KIT_PATH` 替换为本工具包绝对路径。

```text
你是此 Git 仓库的 AI 工程工作流迁移负责人。你的任务不是重构业务，而是把当前仓库改造成可由 Claude Code + Codex 协同开发、交叉审查、确定性验证的项目。

KIT_PATH=/ABSOLUTE/PATH/TO/dual-ai-workflow-rollout-kit
TARGET_REPO=当前工作目录

必须遵守：
1. 先阅读 KIT_PATH/MASTER_ROLLOUT_PLAN.md 和 KIT_PATH/README.md。
2. 当前 Git 工作区必须干净；若不干净，停止并报告，不清理、不 stash、不覆盖。
3. 只在当前迁移分支工作；禁止 push、merge、deploy、发布、生产迁移、链上交易或真实资金操作。
4. 默认不访问网络，不安装/升级依赖。确需网络时先停止并说明原因。
5. 不读取或输出密钥、.env 内容、钱包材料、auth.json、云凭据。
6. 不改业务行为，不借机重构，不修 unrelated failure。
7. 不覆盖已有 AGENTS.md、CLAUDE.md、verify 脚本；必须先理解并合并。
8. 所有未知信息标为 UNKNOWN，不凭经验补全。

执行阶段：

PHASE 1 — Preflight
- 输出当前 repo root、branch、HEAD、git status。
- 检查是否存在 nested repo、submodule、linked worktree。
- 列出已有 AI 配置：AGENTS.md、CLAUDE.md、CLAUDE.local.md、.claude、.codex、其他 agent rules。
- 列出敏感/生产路径，但不得读取秘密内容。
- 若当前分支是 main/master 或受保护分支，停止并要求使用迁移分支。

PHASE 2 — Baseline discovery
- 从 README、Makefile、Justfile、Taskfile、package scripts、pyproject、Cargo、Go、Move、CI 等提取真实 setup/build/test/lint/typecheck 命令。
- 先只列命令及其来源。
- 只运行安全、本地、无副作用且依赖已存在的 baseline。
- 把已存在失败与本次引入失败区分开。
- 将结果写入 .ai/migration/baseline.md。

PHASE 3 — Repository understanding
- 读取足够代码后，生成 docs/ai/PROJECT_CONTEXT.md：
  * 项目目标
  * 技术栈
  * 目录与核心模块
  * 主要入口和数据流
  * 外部依赖
  * 高风险路径
  * 已知约束
  * 明确禁止自动执行的操作
  * UNKNOWN
- 每个重要事实引用真实文件路径；不要写空泛架构描述。

PHASE 4 — Install scaffold
- 运行："$KIT_PATH/bin/aiwf-bootstrap" .
- 检查 .ai/migration-proposals/ 中是否存在未自动合并的模板。
- 将已有规则与模板整合成最终文件：
  * AGENTS.md：共同入口，短小、具体、可验证。
  * CLAUDE.md：首行 @AGENTS.md，之后只写 Claude 专属 plan/review 规则。
  * docs/ai/WORKING_AGREEMENT.md
  * docs/ai/REVIEW_POLICY.md
  * .ai/workflow.yaml
  * scripts/verify.sh
- 不保留互相矛盾的旧规则。
- 不使用手工镜像的两份规则。

PHASE 5 — Customize verification
- 根据仓库真实命令定制 scripts/verify.sh 的 QUICK_COMMANDS 与 FULL_COMMANDS。
- quick 应快速、离线、无副作用，适合每次修改。
- full 可更慢，但仍不得访问生产或造成外部写入。
- 外部服务依赖必须显式跳过并解释，不得伪造通过。
- format/lint/typecheck/test 使用仓库已有工具；不要擅自引入新工具。
- scripts/verify.sh --list 不得保留 TODO。

PHASE 6 — Domain review policy
根据项目类型，把领域风险加入 docs/ai/REVIEW_POLICY.md：
- AgentOps/日志：隐私、重复计费、session 归属、离线默认。
- 回测/预测市场：未来函数、幸存者偏差、费用、滑点、延迟、部分成交、样本外验证。
- Move/ZK/DEX：权限、对象所有权、nullifier、replay、root/VK、精度、失败原子性、真实资产边界。
- AWS/云：IAM、数据隐私、成本上限、外部服务失败、降级。
- MCP/TradingView：read-only 与 mutation tools 分离、所有副作用需人工批准。
仅加入与本仓库实际相关的规则。

PHASE 7 — Audit and verify
运行：
- "$KIT_PATH/bin/aiwf-audit" .
- ./scripts/verify.sh --list
- ./scripts/verify.sh quick
- 在安全且可本地运行时执行 ./scripts/verify.sh full
把输出摘要写入 .ai/migration/evidence.md。

PHASE 8 — Self review
- 检查完整 git diff。
- 确认只包含工作流基础设施和必要文档，不含业务改动。
- 检查不存在 secret、绝对个人路径、生产连接串、auth token。
- 检查 AGENTS.md 与 CLAUDE.md 无冲突。
- 检查所有命令来自仓库事实且无危险副作用。
- 写 .ai/migration/handoff.md：
  * files changed
  * baseline before/after
  * decisions
  * unknowns
  * reviewer focus
  * remaining manual actions

PHASE 9 — Stop for cross-vendor review
- 不执行 merge/push。
- 不把迁移标记为 operational。
- 最终输出一条给 Claude Code 的只读 review 指令，让 Claude 审查本次迁移 diff。
- 只有另一模型 review 通过且一个真实任务走完整流程后，项目才可标记 operational。

完成定义：
- aiwf-audit 通过，或明确列出不能通过的真实阻塞。
- verify.sh 已项目化，不能只有占位符。
- git diff 无业务行为修改。
- baseline 结果可追溯。
- 所有 UNKNOWN 与人工动作明确。
```

