# Codex Prompt：本地项目组合只读盘点

> 使用方式：在一个独立的“项目管理仓库”中运行 Codex，将下面整段作为任务。先替换 `PROJECT_ROOTS`。

```text
你是本地软件项目组合的迁移负责人。目标是为 Claude Code + Codex 双引擎工作流建立只读项目清单和迁移顺序。

PROJECT_ROOTS:
- /ABSOLUTE/PATH/TO/PROJECTS
- /ANOTHER/ROOT/IF/NEEDED

工作规则：
1. 本阶段绝对禁止修改 PROJECT_ROOTS 下任何业务仓库。
2. 不安装依赖，不运行会写数据库、访问生产、发布、交易、链上写入或修改云资源的命令。
3. 只读取 Git 元数据、README、构建清单、CI、Makefile、脚本入口和少量关键源码。
4. 不读取或输出密钥、.env 内容、助记词、auth.json、云凭据、钱包材料。
5. 遇到不确定信息写 UNKNOWN，不猜测。
6. 不自动清理 dirty worktree，不 checkout，不 pull，不 fetch，不创建分支。
7. 工作产物只写到当前管理仓库的 portfolio/ 目录。

任务：

A. 仓库发现
- 在 PROJECT_ROOTS 下发现 Git 仓库，包括 .git 目录或 worktree 的 .git 文件。
- 排除 node_modules、target、.venv、vendor、build、dist、缓存和嵌套依赖目录。
- 去重 worktree 与同一主仓库，标明主路径和 linked worktree。

B. 每仓库提取以下字段
- id
- name
- absolute_path
- remote_url（可脱敏；不要输出 token）
- default_branch（无法确认则 UNKNOWN）
- current_branch
- dirty: true/false
- last_commit_date
- status: active/maintenance/archive/unknown
- languages
- frameworks
- package_managers
- build_files
- ci_files
- documented_setup_commands
- documented_verify_commands
- probable_quick_verify
- probable_full_verify
- external_dependencies
- side_effects
- secret_risk
- production_risk
- financial_or_onchain_risk
- migration_risk: R0/R1/R2/R3
- migration_reason
- existing_ai_files: AGENTS.md/CLAUDE.md/.claude/.codex/other
- existing_workflow_conflicts
- recommended_batch
- recommended_pilot_task
- unknowns

C. 风险规则
- R0：文档、实验、无运行影响。
- R1：普通工具、纯函数、低副作用 CLI。
- R2：API、数据库读写、数据采集、索引器、回测、云 PoC。
- R3：交易执行、钱包/签名、Move/ZK/DEX、生产迁移、权限、真实资金、链上写入。
- 存在真实资金、生产凭据或不可逆副作用时至少 R3。

D. 输出
1. portfolio/projects.yaml：机器可读项目清单。
2. portfolio/rollout.md：
   - 总览与风险分布
   - 建议的 pilot
   - Batch A/B/C 顺序
   - 每仓库迁移前置条件
   - 需要 Owner 明确确认的 UNKNOWN
3. portfolio/duplicates.md：重复 clone、worktree、疑似废弃副本。
4. portfolio/inventory-evidence.md：你实际读取过的文件和命令，禁止粘贴敏感内容。

E. 推荐顺序原则
- 优先选择活跃、测试较完整、低到中风险、可本地验证的项目做 pilot。
- AgentOps Guard 若存在，优先评估为 pilot，因为后续可用于度量双 Agent 工作流。
- 研究/回测项目在普通工具之后。
- MCP 写操作、Move/ZK/DEX、真实交易执行和生产资金项目最后迁移。

F. 完成前自查
- git diff 只能包含当前管理仓库下的 portfolio/ 文件。
- 明确列出未访问的仓库与原因。
- 不得声称某命令可用，除非它来自仓库文件或已安全运行。
- 最终给出下一步只改造一个仓库的推荐命令，不执行该改造。
```

