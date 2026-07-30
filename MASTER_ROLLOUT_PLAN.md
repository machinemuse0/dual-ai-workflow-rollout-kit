# Codex × Claude Code 双引擎工程工作流 v1.0

> 适用目标：把现有本地 Git 项目逐个改造成可重复、可审计、可交叉审查的双 AI 工程环境；以后所有非微小需求均按同一套状态机执行。
>
> 核心纪律：**一个任务只有一个写入者；代码必须由另一厂商模型独立审查；完成与否由可执行验证决定。**

---

## 0. 最终决策摘要

本方案吸收了三份内部文档与既有方案中一致且高价值的部分：

- Claude Code 擅长需求澄清、长上下文探索、架构方案、UI/交互、风险建模和对抗性审查。
- Codex 擅长明确任务的快速实现、终端与脚本密集型工作、批量修改、测试闭环、精确修复和非交互自动化。
- 谁写代码，必须由另一模型审查；不能把自审当作独立审查。
- 两个模型并行写入时必须使用不同分支和 worktree，不能共享同一 checkout。
- 上下文通过 Git 中的任务文件、规格、diff、测试证据传递，不复制大段聊天记录。
- 规划争论和 review-fix 循环必须有上限，超出后由人决策或回到规格阶段。
- 一个模型连续两次修复同一问题失败时，切换到另一个模型做“第二根因假设”。

同时解决了内部方案之间的四个冲突：

1. **不固定“Claude 永远写、Codex 永远审”，也不固定反过来。**默认由 Claude 规划、Codex 实现、Claude 审查；但 UI、上下文极重的大型重构可由 Claude 写、Codex 审。路由依据任务特征和项目实测数据，而不是模型刻板印象。
2. **不再同时维护 `AI_CONTEXT.md`、`HANDOFF.md`、`CHANGES.log` 三套流水账。**统一为每个任务独立目录，长期项目上下文与短期任务上下文分离。
3. **不把 `CLAUDE.md` 与 `AGENTS.md` 做成两份手工镜像。**`AGENTS.md` 是共同入口，`CLAUDE.md` 使用 `@AGENTS.md` 导入后再追加 Claude 专属规则；避免漂移，也比软链接更便携。
4. **不承诺“零逻辑漏洞”“95% 边界覆盖”之类不可验证目标。**所有质量目标都转换成仓库真实可运行的验收命令、测试矩阵和风险门禁。

---

## 1. 组织模型：五个角色，不等于五个人

| 角色 | 默认承担者 | 核心职责 | 禁止事项 |
|---|---|---|---|
| Owner | 人 | 定目标、批准关键取舍、处理争议、最终合并 | 不替 Agent 做低价值机械工作 |
| Planner | Claude Code | 探索现状、澄清范围、写规格、列不变量与测试矩阵 | 未经批准不得修改业务代码 |
| Writer | Codex（默认） | 按批准规格实现、测试、调试、提交证据 | 不得自行扩大范围或重写验收标准 |
| Reviewer | 与 Writer 不同厂商的模型 | 独立审查 diff、构造反例、找回归与遗漏 | 不先看 Writer 的推理过程，不做风格噪音审查 |
| Verifier | CI / `scripts/verify.sh` | 给出确定性的 pass/fail | 不接受模型口头声称“已完成” |

### 1.1 默认路由

```text
Claude Plan → Codex Plan Challenge → Owner Gate
→ Codex Implement → Codex Self-check
→ Claude Independent Review → Codex Fix
→ Deterministic Verify → Owner Merge
```

### 1.2 可切换路由

```text
Claude Plan → Claude Implement → Codex Review → Claude Fix → Verify
```

适用：UI/交互、设计系统、需要持续保持大量跨文件语义的大型重构、Claude 已有明显更高历史成功率的任务。

### 1.3 双独立分析路由

```text
Claude Read-only Analysis ─┐
                           ├→ Owner/Lead 合并证据 → 单一 Writer 实现
Codex Read-only Analysis ──┘
```

适用：架构选型、安全审计、疑难根因、性能瓶颈、交易策略回测方法。

---

## 2. 任务路由矩阵

| 任务类型 | 默认 Planner | 默认 Writer | Reviewer | 备注 |
|---|---|---|---|---|
| 明确小修、CRUD、脚本、批量机械改动 | 可省略或 Codex 简版计划 | Codex | Claude（按风险抽检） | R0/R1 可走快速流 |
| 普通多文件功能 | Claude | Codex | Claude 新会话 | 默认主流程 |
| 模糊产品需求、协议设计 | Claude | Codex | Claude | Codex 先挑战计划 |
| UI、前端交互、设计系统 | Claude | Claude 或历史胜率更高者 | Codex | 仍需真实 UI 测试 |
| 精确 bug、编译错误、算法实现 | Claude/Codex 只读诊断 | Codex | Claude | 卡两轮后换模型 |
| 大规模重构/迁移 | Claude | 按子任务拆分，单子任务单 Writer | 对方模型 | 不允许双写同一文件集 |
| 性能优化、内存泄漏、并发 | 双模型独立诊断 | Codex | Claude | 必须有基线 benchmark/profile |
| 安全、链上合约、资金、签名 | Claude 威胁模型 + Codex 挑战 | Codex | Claude + 人工关键路径检查 | R3 强门禁 |
| 回测与预测市场研究 | Claude 方法学审查 | Codex 数据与实现 | Claude | 防未来函数、幸存者偏差、滑点遗漏 |
| 文档、ADR、发布说明 | Claude | Claude/Codex | 对方核验代码事实 | 文档不得脱离最终代码生成 |

---

## 3. 风险分级与门禁

### R0：文档/实验/无运行影响

示例：README、示例代码、内部研究笔记。

- 可由单 Agent 完成。
- 至少运行格式/链接检查或人工 diff。
- 可免第二模型 review，但不能免 Git diff。

### R1：低风险工程修改

示例：CLI 文案、普通测试、非关键脚本、小型纯函数。

- 单 Writer。
- 对方模型抽检或在合并前一次 review。
- 快速验证必须通过。

### R2：中风险功能

示例：API、数据库读写、索引器、dashboard、数据采集、回测引擎、云端 PoC。

- Claude 规格。
- Codex 计划挑战。
- 对方模型完整 review。
- quick + full verification。
- 必须给出回滚和可观测性。

### R3：高风险功能

示例：Move 合约、ZK verifier、钱包/签名、交易执行、DEX/撮合、生产数据库迁移、权限策略、含密钥与真实资金的自动化。

- 两模型独立方案或威胁模型。
- Owner 明确批准不变量后才能写代码。
- Writer 不得拥有生产密钥或自动发布权限。
- 两轮上限的交叉 review；至少一轮针对攻击路径与失败恢复。
- 需要更强验证：property/fuzz、回归向量、模拟环境、回滚演练、人工关键路径检查。
- 禁止 Agent 自动合并、自动部署、自动发交易。

---

## 4. 每个仓库的标准结构

```text
repo/
├── AGENTS.md                         # 两个模型的共同入口，保持短小
├── CLAUDE.md                         # @AGENTS.md + Claude 专属规则
├── CLAUDE.local.md                   # 本机私有，不提交
├── docs/
│   ├── ai/
│   │   ├── PROJECT_CONTEXT.md        # 稳定事实：目标、架构、领域约束
│   │   ├── WORKING_AGREEMENT.md      # 双模型工作协议
│   │   └── REVIEW_POLICY.md          # 只审工程风险，不审格式噪音
│   ├── decisions/                    # ADR/关键取舍
│   └── specs/                        # 长期规格；任务目录可引用
├── .ai/
│   ├── workflow.yaml                 # 机器可读的路由、风险与验证配置
│   ├── README.md
│   ├── templates/
│   │   ├── task.md
│   │   ├── plan.md
│   │   ├── implementation.md
│   │   ├── review.md
│   │   ├── resolution.md
│   │   └── evidence.md
│   ├── tasks/
│   │   └── TASK-YYYYMMDD-slug/
│   │       ├── task.md
│   │       ├── plan.md
│   │       ├── implementation.md
│   │       ├── reviews/
│   │       │   ├── claude.md
│   │       │   └── codex.md
│   │       ├── resolution.md
│   │       └── evidence.md
│   ├── runtime/                      # 不提交
│   ├── logs/                         # 不提交
│   └── tmp/                          # 不提交
└── scripts/
    └── verify.sh                     # quick/full 两档统一验证入口
```

### 4.1 为什么不使用单一全局 HANDOFF.md

单文件随着项目增长会混入旧任务、失败路径和过期决定，容易成为“上下文垃圾场”。本方案把信息分层：

- `PROJECT_CONTEXT.md`：稳定、长期、低频更新。
- `AGENTS.md`：短、强约束、每次会话加载。
- `.ai/tasks/<task>/`：当前任务完整证据，完成后仍可追溯。
- `docs/decisions/`：影响多个任务的长期架构决定。

### 4.2 `AGENTS.md` 与 `CLAUDE.md`

- `AGENTS.md` 包含共同规则、构建/测试命令、禁区、review 标准和文档索引。
- `CLAUDE.md` 第一行使用 `@AGENTS.md`，之后仅放 Claude 专属要求，例如“默认从 plan mode 开始”“审查时不得编辑”。
- 不手工复制两份同样的规则。
- 大型 monorepo 可在子目录加入更具体的 `AGENTS.md`/`AGENTS.override.md` 和 Claude path-scoped rules。

---

## 5. 任务状态机

```text
DRAFT
  ↓
TRIAGED
  ↓
PLANNED
  ↓
PLAN_CHALLENGED
  ↓
PLAN_APPROVED
  ↓
IN_PROGRESS
  ↓
SELF_CHECKED
  ↓
IN_REVIEW
  ├── CHANGES_REQUESTED → IN_PROGRESS
  └── APPROVED
         ↓
VERIFIED
  ↓
READY_TO_MERGE
  ↓
DONE
```

旁路状态：

- `BLOCKED`：缺少真实信息、环境或外部依赖。
- `CANCELLED`：Owner 主动停止。
- `NEEDS_REDESIGN`：同一核心问题两轮仍无法通过，回到 PLANNED。

任务文件中的 `status` 是唯一状态源，不以聊天列表中的“完成”作为状态。

---

## 6. 标准新需求工作流

### 阶段 A：创建任务与分级

运行：

```bash
aiwf-new-task <slug> <type> <risk>
```

Owner 在 `task.md` 写清：

- Goal / Why
- In Scope / Out of Scope
- Acceptance Criteria
- Constraints / Invariants
- Risk level
- 可触发的外部副作用
- 生产、资金、密钥、权限边界

### 阶段 B：Claude 只读规划

Claude 从 plan mode 开始，只读取任务、架构和相关代码，产出 `plan.md`：

- 当前行为与代码证据
- 方案 A/B 和取舍
- 推荐方案
- 文件/接口/数据流影响
- 错误与边界矩阵
- 回滚和可观测性
- 每条验收标准对应的验证方法

### 阶段 C：Codex 计划挑战

Codex 只读检查：

- 是否误解真实代码
- 是否有更小方案
- 是否漏文件、配置、数据迁移、兼容性
- 测试命令是否存在
- 验收是否可以自动判断
- 是否破坏已有 API/数据

输出 BLOCKING / NON-BLOCKING / ASSUMPTIONS / SUGGESTED_CHANGES。

### 阶段 D：Owner Gate

Owner 只确认：

1. 目标正确。
2. 非目标清楚。
3. 关键不变量正确。
4. 验收足以判断完成。
5. R3 的生产、资金、密钥边界正确。

### 阶段 E：创建 Writer worktree

```bash
aiwf-worktree TASK-YYYYMMDD-slug codex main
```

规则：

- 一个 worktree 只有一个 Writer。
- Reviewer 默认只读，不在 Writer worktree 中直接修代码。
- 两个 Agent 同时写不同子任务时，必须是不同 worktree、不同分支、文件所有权不重叠。

### 阶段 F：Writer 实现

Writer：

1. 读取批准的 task/plan。
2. 先运行 baseline 或相关测试。
3. 只修改范围内文件。
4. 先补可失败测试，再实现，或至少同步补测试。
5. 每个可回退阶段形成小 commit/checkpoint。
6. 运行 quick verify。
7. 查看完整 diff。
8. 写 `implementation.md`：修改、偏差、命令、已知限制、review focus。

### 阶段 G：独立交叉审查

Reviewer 开新会话，不读取 Writer 的推理过程，只看：

- `task.md`
- 批准的 `plan.md`
- base..HEAD diff
- 测试代码和验证证据
- 必要的架构文档

只报告：

- BLOCKER / HIGH / MEDIUM / LOW
- file:line
- 问题、证据、可复现反例
- 期望行为
- 最小修复建议

禁止：

- 纯命名、格式、个人风格意见（交给 lint/formatter）。
- 无代码证据的泛泛而谈。
- 未说明影响的“建议优化”。

### 阶段 H：处理意见

Writer 对每条 finding 标记：

- ACCEPTED
- REJECTED_WITH_EVIDENCE
- DEFERRED_WITH_OWNER_APPROVAL

标准任务只进行一次完整 review + 一次修复；只有 BLOCKER/HIGH 或 R3 才做针对性 recheck。若同一核心问题两轮仍未收敛，状态改为 `NEEDS_REDESIGN`。

### 阶段 I：确定性验证与合并

```bash
./scripts/verify.sh quick
./scripts/verify.sh full
```

合并前必须满足：

- Acceptance Criteria 全部有证据。
- 无未解决 BLOCKER/HIGH。
- baseline 已知失败没有被误算成本次回归。
- quick/full 结果记录在 `evidence.md`。
- diff 范围可审查，无无关重构。
- R2/R3 有回滚说明；R3 由 Owner 人工批准。

---

## 7. 五种可直接采用的工作模式

### 模式 1：快速流（R0/R1）

```text
Task → Codex Implement → Quick Verify → Diff Review → Merge
```

触发对方模型 review 的条件：跨模块、公共 API、测试缺失、超过约 200–300 行有效 diff、Owner 不熟悉该区域。

### 模式 2：标准流（默认）

```text
Claude Plan → Codex Challenge → Codex Implement
→ Claude Review → Codex Fix → Full Verify → Merge
```

### 模式 3：上下文/UI 主导流

```text
Claude Plan + Implement → Codex Review → Claude Fix → Verify
```

### 模式 4：双 Analyst 流

```text
Claude 独立分析 + Codex 独立分析
→ 按证据合并 → 选一个 Writer
```

争议规则：引用真实代码、测试、profile、协议规范的一方优先；最多三轮方案讨论，仍不收敛由 Owner 决策。

### 模式 5：卡死急救

当 Writer 针对同一症状连续两次失败：

1. 停止继续堆提示词。
2. 写 failure packet：症状、复现、日志、已试方案、为什么失败、相关文件、baseline。
3. 切换另一个模型，只要求提出不同根因假设和最小验证实验。
4. 验证根因后再选择 Writer。

---

## 8. 存量项目逐仓库改造总计划

### 8.1 总原则

- 先扫描、后改造；禁止一条命令批量修改全部仓库。
- 一次只改一个仓库，一仓库一个迁移分支和迁移 commit。
- 先低风险试点，再进入交易、链上和资金项目。
- 不因引入工作流而顺手重构业务代码。
- 迁移前后行为必须一致；已有失败要记录为 baseline，不得隐藏。

### 8.2 建议顺序

结合当前项目形态，建议：

1. **AgentOps Guard**：作为首个试点和后续度量平台；Python CLI、本地优先、测试与报告链路较完整。
2. **普通 Python 数据/工具项目**：验证模板对 uv/pytest/ruff/mypy 等组合的适配。
3. **Polymarket/Kalshi 研究与回测仓库**：加入数据泄露、费用、滑点、校准、样本外测试规则。
4. **AWS 视觉诊断 PoC**：加入云权限、成本、外部服务失败和本地 fallback 门禁。
5. **TradingView/MCP 与带写操作的自动化项目**：明确 read-only 与 mutation tool 的权限边界。
6. **Sui/Aptos/Move/ZK/DEX 项目**：最后迁移，按 R3 模式加入资产、权限、对象所有权、nullifier、签名和回滚不变量。
7. **真实交易执行或生产资金项目**：只有前面流程运行稳定并收集至少 10–20 个任务数据后再接入。

### 8.3 组合级阶段

#### Phase 0：安装工作流工具包

- 将本工具包保存到本地，例如 `~/dev/dual-ai-workflow-rollout-kit`。
- 把 `bin/` 加入 PATH，或使用绝对路径调用。
- 不修改任何业务仓库。

#### Phase 1：只读盘点

Codex 扫描指定项目根目录，生成：

- `portfolio/projects.yaml`
- `portfolio/rollout.md`
- 每仓库技术栈、状态、baseline 命令、风险级别、推荐顺序
- 不写入项目仓库

#### Phase 2：Pilot

在 AgentOps Guard：

- 创建迁移分支。
- 运行 baseline。
- 引入标准文件。
- 定制验证脚本。
- 用一个真实但中等规模任务走完完整流程。
- 收集人工介入时间、review findings、返工轮次。

#### Phase 3：批次迁移

- Batch A：R0/R1 工具与文档项目。
- Batch B：R2 服务、数据、回测、云 PoC。
- Batch C：R3 Move/ZK/交易/生产相关项目。
- 每个 batch 完成后修订模板，不在迁移中途让各仓库产生不同标准。

#### Phase 4：机械化门禁

当至少 5 个仓库稳定运行后：

- pre-commit/CI 运行 quick verify。
- PR/合并前运行 full verify。
- 可选接入 Codex read-only 自动 review；使用最小权限和独立凭据环境。
- Claude hooks 只用于确定性限制，不用自然语言规则替代强制门禁。

#### Phase 5：AgentOps Guard 度量

为每任务记录：

- task_id / type / risk
- planner / writer / reviewer
- first_pass_verify
- review findings（按 severity）
- rework loops
- human_attention_minutes
- context resets
- escaped defects
- token/session usage

采用 80% Champion / 20% Challenger 路由，逐步用真实项目数据决定谁更适合哪类任务。

---

## 9. 单仓库迁移 SOP

### Step 1：Preflight

- 确认是 Git 仓库。
- `git status --short` 必须干净；否则停止。
- 记录当前 branch/commit/remotes。
- 检查 secrets、`.env`、钱包、生产配置是否被 Git 忽略。
- 禁止网络、部署、数据库写入和资金操作。

### Step 2：Baseline

从 README、Makefile、package scripts、CI、Cargo/pyproject 等提取真实命令：

- setup/build
- format/lint/typecheck
- unit/integration/e2e
- benchmark/security

运行安全且本地可执行的 baseline，记录：

- pass/fail
- 失败是否已存在
- 运行时长
- 依赖的外部服务

### Step 3：仓库理解

生成 `PROJECT_CONTEXT.md`：

- 一句话目标
- 目录/模块图
- 核心入口和数据流
- 外部系统
- 高风险路径
- 已知约束
- 不可自动化操作

只写有代码或现有文档证据的事实；不确定项标为 UNKNOWN。

### Step 4：安装骨架

运行：

```bash
aiwf-bootstrap /path/to/repo
```

若仓库已有 `AGENTS.md`、`CLAUDE.md`、verify 脚本，工具不会覆盖，而把模板放入 migration proposals 供 Codex 合并。

### Step 5：项目化定制

Codex 必须：

- 合并已有规则，删除冲突与陈旧项。
- 保持 `AGENTS.md` 简短。
- 定制 `.ai/workflow.yaml`。
- 把真实命令写入 `scripts/verify.sh`。
- 为特殊目录写 scoped rules，而非把所有内容塞根文件。
- 在 `REVIEW_POLICY.md` 加入领域特有风险。

### Step 6：审计

```bash
aiwf-audit /path/to/repo
./scripts/verify.sh --list
./scripts/verify.sh quick
```

### Step 7：迁移 review

由 Claude 只读审查迁移 diff，重点：

- 文档是否与真实代码一致
- 是否误写危险命令
- 验证脚本是否会访问生产或修改数据
- 是否遗漏项目关键不变量
- 是否把大量无价值信息塞入启动上下文

### Step 8：迁移 commit

建议：

```text
chore(ai-workflow): add dual-agent development harness
```

只提交工作流基础设施；不要夹带业务改动。

### Step 9：真实任务烟雾测试

选一个 R1/R2 小任务完整走：task → plan → challenge → implement → review → verify。只有烟雾测试完成，该仓库状态才从 `installed` 改为 `operational`。

---

## 10. 每仓库迁移验收标准

- [ ] 根目录存在有效 `AGENTS.md`。
- [ ] `CLAUDE.md` 导入 `@AGENTS.md`，且无冲突规则。
- [ ] `PROJECT_CONTEXT.md` 有真实代码证据，不含猜测性架构。
- [ ] `WORKING_AGREEMENT.md` 明确一任务一 Writer。
- [ ] `REVIEW_POLICY.md` 禁止风格噪音，包含领域风险。
- [ ] `.ai/workflow.yaml` 已填写项目类型、风险、默认路由。
- [ ] `scripts/verify.sh --list` 无 TODO。
- [ ] quick verify 可运行并有稳定退出码。
- [ ] full verify 明确哪些命令本地可跑、哪些需外部环境。
- [ ] `.gitignore` 排除本地 runtime/log/tmp/私有说明。
- [ ] 不包含密钥、token、钱包材料或生产连接串。
- [ ] `aiwf-audit` 通过。
- [ ] 迁移 diff 经另一模型审查。
- [ ] 至少一个真实任务走通完整状态机。

---

## 11. 项目专属规则建议

### 11.1 AgentOps Guard

重点 review：

- session 归属是否准确
- retry 是否重复计费
- token/cache 语义是否因 provider 版本变化而误算
- raw prompt/code/output/env 是否可能泄露
- fixture 与 support bundle 是否充分脱敏
- offline 默认是否被破坏
- 扫描大目录的性能与内存上界

推荐路由：Claude 规格/隐私模型 → Codex 实现 → Claude 对抗审查。

### 11.2 Polymarket / Kalshi / Trading Research

强制验收：

- 无 look-ahead leakage
- market resolution 数据未提前进入特征
- 手续费、滑点、延迟、部分成交、撤单失败已建模
- 幸存者偏差与缺失市场处理明确
- train/validation/test 或 walk-forward 边界固定
- calibration 与 PnL 分开评估
- 回测可 deterministic replay
- 实盘执行与研究环境隔离

### 11.3 Sui / Aptos / Move / ZK / DEX

强制不变量：

- object ownership / capability 权限
- signer、admin、upgrade 权限边界
- nullifier/replay protection
- root/VK 更新与版本兼容
- public input 编码一致性
- TTL/epoch/time 边界
- amount/precision/overflow
- 失败原子性、幂等、恢复路径
- 测试向量与 verifier/prover 跨语言一致
- 任何真实资产操作均需人工批准

### 11.4 AWS 视觉诊断 PoC

重点：

- IAM 最小权限
- S3 数据边界与隐私
- Bedrock/外部模型失败与降级
- 本地 M5 fallback 可重复
- 成本上限与请求风暴保护
- 样本数据授权与日志脱敏

### 11.5 MCP / TradingView 写操作

- 默认 read-only allowlist。
- mutation tools 单独列出并逐次批准。
- 禁止 Agent 自动创建真实交易、删除告警/策略、修改生产 watchlist。
- 所有副作用命令先 dry-run 或在隔离账户验证。

---

## 12. Review 循环、并行与 WIP 限制

### 12.1 循环上限

- 普通任务：1 次完整 review + 1 次 fix + 必要的 targeted recheck。
- R3：最多 2 次完整 review。
- 方案辩论：最多 3 轮，以证据为准。
- 超出上限：Owner 决策或 `NEEDS_REDESIGN`，不得无限互相挑刺。

### 12.2 并行规则

允许并行：

- 两个只读调查。
- Writer 做 Task N，Reviewer 审 Task N-1，Planner 规划 Task N+1。
- 不同 worktree 中、文件所有权不重叠的子任务。

禁止并行：

- 两模型同时修改同一 checkout。
- 两模型同时修改同一文件集。
- Reviewer 边审边直接替 Writer 改代码，导致审查身份失效。

### 12.3 单人 Owner 的 WIP 上限

```text
1 个正在实现
1 个正在审查/修复
1 个已完成规格等待执行
```

超过此上限通常只会制造更多合并、验收和上下文切换负担。

---

## 13. 安全默认值

- Codex 自动化默认 `read-only`；写入任务使用 `workspace-write`，不使用 `danger-full-access`。
- Claude 规划与 review 使用 plan/read-only 工具集；不在非交互 review 中开放 Edit/Write。
- 网络默认关闭；安装依赖、访问外部服务需明确批准。
- 不把 `~/.codex/auth.json`、Claude 凭据、API key、`.env`、钱包助记词放入仓库或任务证据。
- CI 中的模型凭据与不受信任的项目构建步骤隔离。
- 不允许 Agent 自动 push 到受保护分支、merge、deploy、执行生产迁移或发链上交易。
- 任何 destructive command 必须有人确认，并优先使用 dry-run、备份和回滚点。

---

## 14. 度量与持续优化

不要按“哪个模型名气更大”固定分工。每 20–30 个任务复盘：

| 指标 | 定义 |
|---|---|
| First-pass verification | Writer 第一次提交即通过验证的比例 |
| Review yield | Reviewer 找到并被接受的真实问题数 |
| False-positive review rate | 被证据驳回的 finding 比例 |
| Rework loops | 从实现到可合并的往返次数 |
| Human attention | Owner 亲自处理的分钟数 |
| Scope accuracy | 是否出现范围外修改 |
| Escaped defects | 合并后 7/30 天发现的回归 |
| Recovery quality | 遇到失败能否形成有效根因实验 |
| Context efficiency | 是否因长上下文/重复读取导致浪费 |

路由策略：

- 80% 任务给当前 Champion。
- 20% 相似任务给 Challenger。
- 只在任务类型、风险和技术栈相近时比较。
- Token 不是首要 KPI；人工注意力和逃逸缺陷更重要。

---

## 15. 最终运行准则

1. 任何非微小需求先创建任务，不直接在聊天中开工。
2. 所有 task 必须有明确 scope、acceptance criteria 和 risk。
3. Planner 与 Writer 可以相同，但高风险任务应分离；Writer 与独立 Reviewer 必须不同厂商。
4. 一个任务只有一个 Writer。
5. 所有写入在独立分支/worktree 中进行。
6. Reviewer 使用新上下文，只看事实证据。
7. lint/format 交给工具，不浪费 review 带宽。
8. 一次完整 review 后修复；高风险才增加第二轮。
9. 两次失败后换模型提出新根因，而不是继续堆提示词。
10. 通过 `scripts/verify.sh` 和任务证据判断完成。
11. 人保留生产、资金、权限、合并与发布的最终控制权。
12. 重复出现的错误必须沉淀成测试、hook、规则或 skill，不能只靠下次提醒。


---

## 16. 外部实践带来的三条落地原则

### 16.1 OpenAI 的 agent-first / harness engineering

公开实践强调：真正扩展 Agent 产能的不是无限拉长 prompt，而是把边界、正确性、可复现性、测试和 review 机制做成仓库基础设施。其流程允许 Agent 自查、请求额外审查、响应反馈并持续闭环。

本方案的适配：

- 吸收“中央约束、局部自治”和多来源 review。
- 对单人 Owner 场景增加 review 轮次上限，避免无限互相挑刺。
- 把 `AGENTS.md`、任务状态机和 `verify.sh` 视作 harness，而不是附属文档。

### 16.2 Spotify 的跨仓库迁移经验

公开案例显示，大规模迁移的前提是统一的项目目录、所有权、构建方式和可自动判断的结果；先标准化组件和仓库元数据，Agent 才能安全地执行复杂语义迁移。

本方案的适配：

- 先做 `portfolio/projects.yaml`，不直接批量改仓库。
- 以仓库为最小迁移单元，一仓库一分支、一 commit、一烟雾任务。
- 先让各仓库拥有相同入口和验证协议，再考虑批量自动化。

### 16.3 Wiz 的大型代码迁移经验

公开案例中，大型迁移把大量时间投入测试和病理样本验证，而不是只计算生成代码的速度。

本方案的适配：

- 把 baseline、quick/full verify、回归向量和 reviewer 反例设为一等产物。
- 迁移速度不以“写了多少行”衡量，而以 first-pass verification、review yield 和 escaped defects 衡量。

这些公开案例属于厂商披露，不作为独立性能基准；本方案只抽取可复用的工程机制，并最终用用户自己的项目数据校准。
