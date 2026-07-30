# Independent Review — TASK-20260730-rollout-kit-hardening

- Reviewer: claude
- Writer vendor: codex
- Reviewer vendor: claude (独立会话，只读；未修改任何仓库文件，验证临时文件全部位于会话 scratchpad)
- Base: main (482bc14)
- Head: e11f85c
- Review mode: read-only fresh context
- Date: 2026-07-30

## 独立验证

- 复跑 `./scripts/verify.sh quick`：42 checks 通过。
- 复跑 `./scripts/verify.sh full`：57 checks 通过，JSON audit `failures=0`，与 evidence.md 完全一致。
- 全程无网络、无真实模型 CLI；临时仓库全部位于会话 scratchpad（TMPDIR 重定向）。
- Claude wrapper 的 `--tools Read,Grep,Glob`、`--permission-mode plan` 已对照本机安装的 Claude CLI help 验证有效，排除一个潜在 CLI 兼容性疑点。

## Findings

### Finding 1

- Severity: MEDIUM
- Location: bin/aiwf-task-state:203-208 与 bin/aiwf-audit:248
- Problem: 合法转换 `BLOCKED → CANCELLED` 后 `status_before_block` 不清空，audit 随即硬性 FAIL。
- Evidence or counterexample: 临时仓库实测：`DRAFT→BLOCKED→CANCELLED` 后 frontmatter 为 `status: CANCELLED` / `status_before_block: DRAFT`，`aiwf-audit` 输出 `FAIL: ... retains status_before_block outside BLOCKED`，failures=1。同一套件的两个工具互相矛盾；任何从 BLOCKED 取消的真实任务都会永久使 audit 失败并阻断 operational 判定，且按流程不允许手改 task.md 修复。
- Expected behavior: 所有离开 BLOCKED 的合法转换（而不仅是 `--resume`）都应把 `status_before_block` 复位为 `null`，或 audit 对终态豁免该检查。
- Minimal fix direction: `aiwf-task-state` 中 `new_before_block` 逻辑改为 `[[ "$current" == "BLOCKED" && "$requested_state" != "BLOCKED" ]] && new_before_block="null"`，并补一条回归测试。

### Finding 2

- Severity: MEDIUM
- Location: bin/aiwf-review-claude:44、bin/aiwf-review-codex:44
- Problem: 厂商独立性守卫只排斥 `writer == 本厂商`，不校验 writer 字段有效性；模板默认值 `TBD` 可通过检查。
- Evidence or counterexample: `.ai/templates/task.md` 渲染后 `writer: TBD`；若任务元数据未填写而实际由 Claude 写码，`aiwf-review-claude` 的 `[[ "$writer" != "claude" ]]` 判真，自审通过。这正是 PROJECT_CONTEXT.md 列出的高风险路径 "Allowing two agents from the same vendor to satisfy independent review"。
- Expected behavior: wrapper 作为独立性强制点，应要求 writer 已明确记录为 `codex` 或 `claude`，否则拒绝。
- Minimal fix direction: 在两个 wrapper 中增加 `case "$writer" in codex|claude) ;; *) exit 7 ;; esac`。

### Finding 3

- Severity: MEDIUM
- Location: tests/run.sh:282-348
- Problem: review wrapper 的核心安全属性——同厂商 Writer 被拒——没有任何测试；干树校验、`IN_REVIEW` 状态校验、Finding 1 的 `BLOCKED→CANCELLED` 路径同样无覆盖。另外 `expect_failure` 只断言非零退出，不区分失败原因，预期失败可能被错误原因掩盖。
- Evidence or counterexample: `test_review_wrappers` 仅覆盖 approve/fail/invalid 三种 fake CLI 行为，均为异厂商组合；全文件无 `writer claude` + `aiwf-review-claude` 的拒绝用例。
- Expected behavior: 对每条强制守卫（同厂商、脏树、错误状态）至少有一条否定用例，且关键否定用例断言错误信息。
- Minimal fix direction: 增加 `prepare_review_repo same-vendor claude claude` + `expect_failure`，并在关键用例后用 `assert_file_contains "$TEST_ROOT/last.out"` 校验 ERROR 文案。

### Finding 4

- Severity: LOW
- Location: bin/aiwf-review-claude:103、bin/aiwf-review-codex:100
- Problem: verdict 提取只去除 `\r`，末尾含空格/制表符的 `APPROVE ` 会被判为非法 verdict。
- Evidence or counterexample: `printf 'APPROVE \n' | awk ...` 实测输出 `[APPROVE ]`，case 匹配失败，exit 9。失败方向安全（保留旧 review），但真实 CLI 输出常带尾随空白，会造成伪失败。
- Expected behavior: 对尾随空白容错。
- Minimal fix direction: `sub(/[[:space:]]+$/, "", line)`。

### Finding 5

- Severity: LOW
- Location: .ai/tasks/TASK-20260730-rollout-kit-hardening/transitions.jsonl:2,5
- Problem: 本任务自身的转换历史含非法边 `DRAFT→PLANNED`（跳过 TRIAGED），且时间戳非单调（21:10:00 之后出现 21:08:43），说明早期记录是手写而非工具产生；audit 不校验历史合法性，无法发现。
- Evidence or counterexample: 与 `aiwf-task-state` 的 `DRAFT:TRIAGED|TRIAGED:PLANNED` 边表直接矛盾。
- Expected behavior: 试点任务的历史应可被自身状态机重放；或在 resolution.md 记录手工迁移说明。
- Minimal fix direction: 追加一条说明性记录或修正日志；可选：audit 增加历史边合法性检查。

### Finding 6

- Severity: LOW
- Location: bin/aiwf-review-codex:95
- Problem: `codex exec --ephemeral --sandbox read-only` 无法在本环境验证（codex 未安装），而测试 fake CLI 忽略所有 flag，真实 flag 拼写错误只会在首次真实审查时暴露（失败方向安全）。
- Evidence or counterexample: `command -v codex` 为空；claude 侧同类 flag 已验证，codex 侧无对应证据。
- Expected behavior: 对固定版本的 codex CLI 做一次真实 `--help` 核对并在 evidence 记录版本号。
- Minimal fix direction: 在 pilot 前运行 `codex exec --help` 核对并记录。

## Acceptance-criteria audit

| Criterion | Satisfied? | Evidence / gap |
|---|---:|---|
| 既有 CLI 调用保持兼容、新接口有文档 | PASS | diff 确认旧调用形态（位置参数、既有 flag）全部保留；`--dry-run`/`--format json`/`aiwf-task-state` 均写入 README；temp-repo 测试覆盖旧形态 |
| dry-run 非变更、bootstrap 幂等 | PASS | tests/run.sh:160-197 验证；reviewer 复跑通过；代码审查确认 dry-run 分支不写目标仓库 |
| audit 文本/JSON 稳定、拒绝不完整配置 | PASS（带 Finding 1 假阳性缺陷） | 复跑 JSON `failures=0`；未配置模板被拒的测试通过 |
| 状态机合法边、human gate、block/resume、终态 | PASS（带 Finding 1） | 全路径、gate 拒绝、resume 清元数据、DONE 终态测试均复跑通过；BLOCKED→CANCELLED 元数据缺陷除外 |
| review wrapper 失败保留旧产物、测试不用真实 CLI | PASS | fail/invalid 用例保留 sentinel；fake CLI 经 PATH 注入，无网络 |
| `verify.sh quick`/`full` 离线通过 | PASS | reviewer 独立复跑：quick 42、full 57、audit failures=0 |
| Claude 交叉审查无未解决 BLOCKER/HIGH | PASS | 本审查即证据：0 BLOCKER、0 HIGH；3 MEDIUM 待一轮修复 |
| AgentOps Guard 保持 117 基线、smoke task 后才 operational | FAIL（未开始） | 试点未执行，evidence.md 标注 pending；`.ai/workflow.yaml` status 正确保持 `installed`，门禁未被绕过 |

## 结论

工程质量总体扎实：dry-run/幂等、原子写、干树强制、fake-CLI 测试隔离均真实有效，且证据可独立复现。但 Finding 1 是已复现的功能缺陷，位于本次任务的核心交付物（状态机与 audit 的一致性）上；Finding 2 削弱了套件最重要的安全不变量；两者修复成本低，应在标准流程允许的一轮修复周期内解决，随后做针对性 recheck。AgentOps Guard 试点（验收标准 8）保持为后续 release gate。

## Verdict

CHANGES_REQUESTED
