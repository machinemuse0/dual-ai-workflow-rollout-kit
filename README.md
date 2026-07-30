# Dual AI Workflow Rollout Kit

这是一套用于把本地 Git 项目逐个迁移到 **Claude Code + Codex 双引擎工作流** 的本地工具包。

当前版本：`1.0.0-rc.1`。运行时只依赖 Bash、Git 和常见 POSIX
命令；自动化测试不会调用真实 Codex/Claude、网络或生产服务。

## 包含内容

- `MASTER_ROLLOUT_PLAN.md`：完整规则、任务路由、风险门禁、存量项目迁移 SOP。
- `CODEX_PORTFOLIO_INVENTORY_PROMPT.md`：让 Codex 只读盘点本地仓库并生成迁移顺序。
- `CODEX_SINGLE_REPO_MIGRATION_PROMPT.md`：让 Codex 改造单个仓库的最终提示词。
- `CODEX_NEW_REQUIREMENT_PROMPT.md`：仓库改造完成后，所有新需求的执行提示词。
- `bin/`：安装、审计、创建任务、创建 worktree、交叉审查脚本。
- `templates/project/`：每个项目要安装的标准目录和模板。
- `portfolio/`：项目清单与批次迁移模板。

## 安装

```bash
KIT="$HOME/dev/dual-ai-workflow-rollout-kit"
export PATH="$KIT/bin:$PATH"
```

可将 PATH 设置写入 `~/.zshrc`。

## 推荐首次执行顺序

### 1. 先做只读项目盘点

把 `CODEX_PORTFOLIO_INVENTORY_PROMPT.md` 中的项目根目录替换为你的真实目录，然后在一个独立的管理仓库中运行 Codex。该阶段不得修改业务仓库。

### 2. 选 AgentOps Guard 做 Pilot

```bash
cd /path/to/agentops-guard
git status --short
# 确保干净后建立迁移分支
git switch -c chore/dual-ai-workflow-v1

aiwf-bootstrap .
```

随后把 `CODEX_SINGLE_REPO_MIGRATION_PROMPT.md` 交给 Codex，让它合并已有规则、定制验证命令并完成审计。

### 3. 审计

```bash
aiwf-audit .
aiwf-audit --format json .
./scripts/verify.sh --list
./scripts/verify.sh quick
```

### 4. 用真实小任务走完整流程

```bash
aiwf-new-task retry-accounting-fix bug R2
aiwf-task-state TASK-YYYYMMDD-retry-accounting-fix TRIAGED --actor human
aiwf-worktree TASK-YYYYMMDD-retry-accounting-fix codex main
```

之后按 `MASTER_ROLLOUT_PLAN.md` 执行规划、实现、交叉审查和验证。

## 重要安全默认值

- 脚本不会自动覆盖已有 `AGENTS.md`、`CLAUDE.md`、`scripts/verify.sh`。
- 存在同名文件时，模板会放入 `.ai/migration-proposals/`，由 Codex 基于真实项目合并。
- `aiwf-bootstrap --dry-run` 只报告动作，不修改目标仓库。
- 重复运行 bootstrap 对相同文件保持幂等，不覆盖已有 proposal。
- 工作区不干净时，`aiwf-bootstrap` 默认停止。
- review wrapper 只接受干净、已提交的 Writer diff，并原子保存合法 verdict。
- 工具包不自动 push、merge、deploy、安装依赖、访问生产环境或执行资金操作。
- 不要对所有仓库一次性批量写入；一次迁移一个仓库。

## 任务状态

查询或更新任务状态：

```bash
aiwf-task-state TASK-YYYYMMDD-slug
aiwf-task-state TASK-YYYYMMDD-slug PLANNED --actor claude
aiwf-task-state TASK-YYYYMMDD-slug BLOCKED --actor codex --reason "missing fixture"
aiwf-task-state TASK-YYYYMMDD-slug --resume --actor human --reason "fixture supplied"
```

命令会校验状态机、Owner gate 和 R3 最终批准，并把每次转换追加到
`transitions.jsonl`。`task.md` 中的 `status` 仍是唯一当前状态源。

## 工具包自身验证

```bash
./scripts/verify.sh --list
./scripts/verify.sh quick
./scripts/verify.sh full
bin/aiwf-audit --format json .
```

测试只使用临时 Git 仓库与 fake model CLI。

## 最小成功标准

一个项目只有同时满足以下条件才算 `operational`：

1. `aiwf-audit` 通过。
2. quick/full verify 已定制且可运行。
3. 迁移 diff 已由另一模型审查。
4. 至少一个真实任务完整走完 task → plan → implement → cross-review → verify。
