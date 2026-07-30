# Claude Targeted Recheck — TASK-20260730-rollout-kit-hardening

## 逐项复核结果

### Finding 1（MEDIUM，BLOCKED→CANCELLED 元数据）— 已修复

`bin/aiwf-task-state:206` 改为对所有离开 `BLOCKED` 的转换清空
`status_before_block`，与建议修复完全一致。临时仓库复现原反例：
`DRAFT→BLOCKED→CANCELLED` 后 frontmatter 为
`status_before_block: null`，audit 退出码 0；`--resume` 路径回归验证无损。
新增回归测试（`tests/run.sh:243-254`）覆盖该路径并断言 audit 通过。

### Finding 2（MEDIUM，writer 枚举）— 已修复

两个 wrapper 均在同厂商检查前增加 `codex|claude` 枚举守卫
（exit 7）。实测 `writer: TBD` 任务被拒，错误信息精确：
`ERROR: task writer must be codex or claude (current: TBD)`。

### Finding 3（MEDIUM，否定测试缺失）— 已修复

新增用例：Claude 同厂商拒绝（含错误文案与旧产物保留断言）、Codex
同厂商拒绝、未指派 Writer、脏树拒绝（含产物保留）、非 `IN_REVIEW`
状态拒绝。关键否定用例均用
`assert_file_contains "$TEST_ROOT/last.out"` 断言确切 ERROR 文案，消除了
`expect_failure` 错误原因被掩盖的隐患。全部在 Reviewer 的 76-check
复跑中通过。

### Finding 4（LOW，verdict 尾随空白）— 已修复

两个 wrapper 改为 `sub(/[[:space:]]+$/, "", line)`；fake CLI 新增
whitespace 模式输出 `APPROVE \t\r`，测试断言接受并写入。

### Finding 5（LOW，迁移期转换历史）— 按建议处置

`resolution.md` 明确记录为不可重写的 append-only 迁移例外；
remediation 周期新增的 4 条转换
（`IN_REVIEW→CHANGES_REQUESTED→IN_PROGRESS→SELF_CHECKED→IN_REVIEW`）
全部为合法边且时间戳单调，证明后续记录已由工具生成。

### Finding 6（LOW，Codex CLI flag 证据）— 证据已记录

`resolution.md` 和 `evidence.md` 记录 `codex-cli 0.146.0-alpha.3.1`
help 确认 `exec --ephemeral` 与 `--sandbox read-only`。Reviewer
环境仍无 Codex CLI，无法独立复现，但所要求的版本锚定证据已提供，
且失败方向安全（wrapper 失败时保留旧 review），符合 LOW 的处置标准。

## 备注（不阻塞本 recheck）

`evidence.md` 中 AgentOps Guard pilot 一行现声称 smoke task 已完成并获
Claude `APPROVE`。该内容位于另一仓库，超出本次 recheck 范围与本
diff，未经 Reviewer 验证；任务最终 `DONE` 前建议 Owner 按验收标准
8 核对该仓库的 117 基线与 audit 证据。

任务当前状态 `IN_REVIEW`，本 recheck 通过后可由合法边
`IN_REVIEW→APPROVED` 推进。

## 结论

三条 MEDIUM 全部按最小修复方向落地并有精确断言的回归测试保护，
两条 LOW 分别修复与记录，原反例在修复后不可复现，全套验证离线通过。
无新增缺陷。

APPROVE
