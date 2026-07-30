#!/usr/bin/env bash
set -euo pipefail

MODE="${1:-full}"
case "$MODE" in
  quick|full) ;;
  *)
    echo "Usage: tests/run.sh [quick|full]" >&2
    exit 64
    ;;
esac

KIT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BIN="$KIT_ROOT/bin"
TEST_ROOT="$(mktemp -d "${TMPDIR:-/tmp}/aiwf-tests.XXXXXX")"
PASS_COUNT=0

cleanup() {
  rm -rf "$TEST_ROOT"
}
trap cleanup EXIT

pass() {
  PASS_COUNT=$((PASS_COUNT + 1))
  printf 'PASS: %s\n' "$1"
}

fail() {
  printf 'FAIL: %s\n' "$1" >&2
  exit 1
}

expect_success() {
  local label="$1"
  shift
  if "$@" > "$TEST_ROOT/last.out" 2>&1; then
    pass "$label"
  else
    sed -n '1,120p' "$TEST_ROOT/last.out" >&2
    fail "$label"
  fi
}

expect_failure() {
  local label="$1"
  shift
  if "$@" > "$TEST_ROOT/last.out" 2>&1; then
    sed -n '1,120p' "$TEST_ROOT/last.out" >&2
    fail "$label (unexpected success)"
  else
    pass "$label"
  fi
}

assert_file_contains() {
  local label="$1"
  local file="$2"
  local expected="$3"
  if grep -Fq "$expected" "$file"; then
    pass "$label"
  else
    fail "$label ($expected not found in $file)"
  fi
}

new_repo() {
  local name="$1"
  local repo="$TEST_ROOT/$name"
  mkdir -p "$repo"
  git -C "$repo" init -b main >/dev/null
  git -C "$repo" -c user.name=AIWF-Test -c user.email=test@example.invalid \
    commit --allow-empty -m init >/dev/null
  printf '%s\n' "$repo"
}

commit_all() {
  local repo="$1"
  local message="$2"
  git -C "$repo" add .
  git -C "$repo" -c user.name=AIWF-Test -c user.email=test@example.invalid \
    commit -m "$message" >/dev/null
}

configure_repo() {
  local repo="$1"
  cat > "$repo/docs/ai/PROJECT_CONTEXT.md" <<'EOF'
# Project Context

Evidence-backed test fixture project.
EOF
  cat > "$repo/docs/ai/REVIEW_POLICY.md" <<'EOF'
# Review Policy

Review correctness, safety, tests, and rollback evidence.
EOF
  cat > "$repo/scripts/verify.sh" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
case "${1:---list}" in
  --list|list)
    echo "Quick commands:"
    echo "  - true"
    echo "Full-only commands:"
    echo "  - true"
    ;;
  quick|full)
    true
    ;;
  *)
    exit 64
    ;;
esac
EOF
  chmod +x "$repo/scripts/verify.sh"
}

task_file_set() {
  local file="$1"
  local writer="$2"
  local status="$3"
  local tmp="$file.tmp"
  awk -v writer="$writer" -v status="$status" '
    /^writer: / { print "writer: " writer; next }
    /^status: / { print "status: " status; next }
    { print }
  ' "$file" > "$tmp"
  mv "$tmp" "$file"
}

prepare_review_repo() {
  local name="$1"
  local writer="$2"
  local reviewer="$3"
  local repo
  repo="$(new_repo "$name")"
  git -C "$repo" branch review-base
  "$BIN/aiwf-bootstrap" "$repo" >/dev/null
  configure_repo "$repo"
  (
    cd "$repo"
    "$BIN/aiwf-new-task" review-smoke docs R1 >/dev/null
  )
  local task="TASK-$(date '+%Y%m%d')-review-smoke"
  task_file_set "$repo/.ai/tasks/$task/task.md" "$writer" "IN_REVIEW"
  printf 'writer change\n' > "$repo/change.txt"
  printf 'sentinel old review\n' > "$repo/.ai/tasks/$task/reviews/$reviewer.md"
  commit_all "$repo" "writer change"
  printf '%s\n' "$repo"
}

test_shell_syntax() {
  local scripts=()
  while IFS= read -r script; do
    scripts+=("$script")
  done < <(find "$BIN" "$KIT_ROOT/templates/project/scripts" -type f | sort)
  scripts+=("$KIT_ROOT/tests/run.sh")
  expect_success "all shell entrypoints pass bash -n" bash -n "${scripts[@]}"
}

test_bootstrap() {
  local dry_repo
  dry_repo="$(new_repo dry-run)"
  expect_success "bootstrap dry-run succeeds" "$BIN/aiwf-bootstrap" --dry-run "$dry_repo"
  [[ ! -e "$dry_repo/AGENTS.md" ]] || fail "bootstrap dry-run mutated target"
  [[ -z "$(git -C "$dry_repo" status --porcelain)" ]] || fail "bootstrap dry-run dirtied target"
  pass "bootstrap dry-run is non-mutating"

  local repo
  repo="$(new_repo bootstrap)"
  expect_success "bootstrap installs scaffold" "$BIN/aiwf-bootstrap" "$repo"
  [[ -f "$repo/AGENTS.md" && -x "$repo/scripts/verify.sh" ]] || fail "bootstrap scaffold incomplete"
  pass "bootstrap installed required files"
  commit_all "$repo" "bootstrap"
  expect_success "bootstrap re-run succeeds" "$BIN/aiwf-bootstrap" "$repo"
  [[ -z "$(git -C "$repo" status --porcelain)" ]] || fail "bootstrap re-run was not idempotent"
  pass "bootstrap re-run is idempotent"

  local existing_repo
  existing_repo="$(new_repo existing-file)"
  printf 'keep me\n' > "$existing_repo/AGENTS.md"
  commit_all "$existing_repo" "existing agent rules"
  expect_success "bootstrap preserves an existing file" "$BIN/aiwf-bootstrap" "$existing_repo"
  assert_file_contains "existing AGENTS.md is preserved" "$existing_repo/AGENTS.md" "keep me"
  [[ -f "$existing_repo/.ai/migration-proposals/AGENTS.md.template" ]] ||
    fail "bootstrap did not create AGENTS proposal"
  pass "bootstrap creates a migration proposal"

  local dirty_repo
  dirty_repo="$(new_repo dirty)"
  printf 'dirty\n' > "$dirty_repo/dirty.txt"
  expect_failure "bootstrap rejects a dirty repository" "$BIN/aiwf-bootstrap" "$dirty_repo"

  local special_repo
  special_repo="$(new_repo 'repo&name')"
  expect_success "bootstrap handles sed replacement characters" "$BIN/aiwf-bootstrap" "$special_repo"
  assert_file_contains "special project name is rendered exactly" "$special_repo/AGENTS.md" "repo&name"
}

test_audit() {
  local repo
  repo="$(new_repo audit)"
  "$BIN/aiwf-bootstrap" "$repo" >/dev/null
  expect_failure "audit rejects unconfigured templates" "$BIN/aiwf-audit" "$repo"
  configure_repo "$repo"
  expect_success "audit accepts configured installed project" "$BIN/aiwf-audit" "$repo"
  expect_success "audit emits stable JSON" "$BIN/aiwf-audit" --format json "$repo"
  assert_file_contains "audit JSON reports zero failures" "$TEST_ROOT/last.out" '"failures":0'
  expect_failure "audit rejects invalid output format" "$BIN/aiwf-audit" --format yaml "$repo"
}

test_task_and_state() {
  local repo
  repo="$(new_repo task-state)"
  "$BIN/aiwf-bootstrap" "$repo" >/dev/null
  configure_repo "$repo"

  expect_failure "new-task rejects invalid type" bash -c "cd '$repo' && '$BIN/aiwf-new-task' bad nope R1"
  expect_failure "new-task rejects invalid risk" bash -c "cd '$repo' && '$BIN/aiwf-new-task' bad docs R9"
  expect_success "new-task creates a valid task" bash -c "cd '$repo' && '$BIN/aiwf-new-task' state-smoke docs R1"
  local task="TASK-$(date '+%Y%m%d')-state-smoke"
  local task_dir="$repo/.ai/tasks/$task"
  [[ -f "$task_dir/transitions.jsonl" ]] || fail "new task has no transitions log"
  pass "new-task creates transitions.jsonl"
  expect_success "state query reports DRAFT" bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$task'"
  assert_file_contains "state query output is DRAFT" "$TEST_ROOT/last.out" "DRAFT"
  expect_failure "state machine rejects skipped approval" \
    bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$task' PLAN_APPROVED --actor human"

  expect_success "DRAFT to TRIAGED" bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$task' TRIAGED --actor human"
  expect_success "TRIAGED to PLANNED" bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$task' PLANNED --actor claude"
  expect_success "PLANNED to PLAN_CHALLENGED" bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$task' PLAN_CHALLENGED --actor codex"
  expect_failure "PLAN_APPROVED rejects model actor" \
    bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$task' PLAN_APPROVED --actor codex"
  expect_success "PLAN_APPROVED accepts human actor" \
    bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$task' PLAN_APPROVED --actor human"
  expect_success "PLAN_APPROVED to IN_PROGRESS" \
    bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$task' IN_PROGRESS --actor codex"
  expect_success "task can enter BLOCKED with reason" \
    bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$task' BLOCKED --actor codex --reason 'fixture blocker'"
  expect_success "BLOCKED task resumes to prior state" \
    bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$task' --resume --actor human --reason 'fixture resolved'"
  assert_file_contains "resume clears blocking metadata" "$task_dir/task.md" "status_before_block: null"

  expect_success "new-task creates cancellation fixture" \
    bash -c "cd '$repo' && '$BIN/aiwf-new-task' cancel-smoke docs R1"
  local cancel_task="TASK-$(date '+%Y%m%d')-cancel-smoke"
  local cancel_dir="$repo/.ai/tasks/$cancel_task"
  expect_success "DRAFT task can enter BLOCKED before cancellation" \
    bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$cancel_task' BLOCKED --actor codex --reason 'cancel fixture blocker'"
  expect_success "BLOCKED task can be cancelled" \
    bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$cancel_task' CANCELLED --actor human --reason 'fixture cancelled'"
  assert_file_contains "cancellation clears blocking metadata" \
    "$cancel_dir/task.md" "status_before_block: null"
  expect_success "audit accepts BLOCKED to CANCELLED metadata" "$BIN/aiwf-audit" "$repo"

  expect_success "IN_PROGRESS to SELF_CHECKED" \
    bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$task' SELF_CHECKED --actor codex"
  expect_success "SELF_CHECKED to IN_REVIEW" \
    bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$task' IN_REVIEW --actor codex"
  expect_success "IN_REVIEW to APPROVED" \
    bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$task' APPROVED --actor claude"
  expect_success "APPROVED to VERIFIED" \
    bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$task' VERIFIED --actor ci"
  expect_failure "READY_TO_MERGE rejects model actor" \
    bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$task' READY_TO_MERGE --actor codex"
  expect_success "READY_TO_MERGE accepts human actor" \
    bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$task' READY_TO_MERGE --actor human"
  expect_success "R1 task reaches DONE" \
    bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$task' DONE --actor codex"
  expect_failure "DONE is terminal" \
    bash -c "cd '$repo' && '$BIN/aiwf-task-state' '$task' BLOCKED --actor human --reason impossible"
}

test_worktree() {
  local repo
  repo="$(new_repo worktree)"
  "$BIN/aiwf-bootstrap" "$repo" >/dev/null
  configure_repo "$repo"
  (
    cd "$repo"
    "$BIN/aiwf-new-task" worktree-smoke bug R1 >/dev/null
  )
  commit_all "$repo" "workflow task"
  local task="TASK-$(date '+%Y%m%d')-worktree-smoke"
  expect_failure "worktree rejects missing task" \
    bash -c "cd '$repo' && '$BIN/aiwf-worktree' TASK-$(date '+%Y%m%d')-missing codex main"
  expect_failure "worktree rejects missing base" \
    bash -c "cd '$repo' && '$BIN/aiwf-worktree' '$task' codex missing-base"
  expect_success "worktree creates isolated Writer checkout" \
    bash -c "cd '$repo' && '$BIN/aiwf-worktree' '$task' codex main"
  expect_failure "worktree rejects duplicate branch/path" \
    bash -c "cd '$repo' && '$BIN/aiwf-worktree' '$task' codex main"
}

test_review_wrappers() {
  local fake_bin="$TEST_ROOT/fake-bin"
  mkdir -p "$fake_bin"
  cat > "$fake_bin/claude" <<'EOF'
#!/usr/bin/env bash
case "${FAKE_REVIEW_MODE:-approve}" in
  approve)
    printf '# Fake Claude Review\n\nAPPROVE\n'
    ;;
  invalid)
    printf '# Fake Claude Review\n\nMAYBE\n'
    ;;
  whitespace)
    printf '# Fake Claude Review\n\nAPPROVE \t\r\n'
    ;;
  fail)
    exit 23
    ;;
esac
EOF
  cat > "$fake_bin/codex" <<'EOF'
#!/usr/bin/env bash
case "${FAKE_REVIEW_MODE:-approve}" in
  approve)
    printf '# Fake Codex Review\n\nAPPROVE\n'
    ;;
  invalid)
    printf '# Fake Codex Review\n\nMAYBE\n'
    ;;
  fail)
    exit 23
    ;;
esac
EOF
  chmod +x "$fake_bin/claude" "$fake_bin/codex"

  local task="TASK-$(date '+%Y%m%d')-review-smoke"

  local success_repo
  success_repo="$(prepare_review_repo review-success codex claude)"
  expect_success "Claude wrapper accepts atomic valid review" \
    env PATH="$fake_bin:$PATH" FAKE_REVIEW_MODE=approve \
    bash -c "cd '$success_repo' && '$BIN/aiwf-review-claude' '$task' review-base"
  assert_file_contains "Claude review replaced sentinel" \
    "$success_repo/.ai/tasks/$task/reviews/claude.md" "APPROVE"

  local failure_repo
  failure_repo="$(prepare_review_repo review-failure codex claude)"
  expect_failure "Claude wrapper reports CLI failure" \
    env PATH="$fake_bin:$PATH" FAKE_REVIEW_MODE=fail \
    bash -c "cd '$failure_repo' && '$BIN/aiwf-review-claude' '$task' review-base"
  assert_file_contains "failed Claude review preserves old artifact" \
    "$failure_repo/.ai/tasks/$task/reviews/claude.md" "sentinel old review"

  local invalid_repo
  invalid_repo="$(prepare_review_repo review-invalid codex claude)"
  expect_failure "Claude wrapper rejects invalid verdict" \
    env PATH="$fake_bin:$PATH" FAKE_REVIEW_MODE=invalid \
    bash -c "cd '$invalid_repo' && '$BIN/aiwf-review-claude' '$task' review-base"
  assert_file_contains "invalid Claude review preserves old artifact" \
    "$invalid_repo/.ai/tasks/$task/reviews/claude.md" "sentinel old review"

  local whitespace_repo
  whitespace_repo="$(prepare_review_repo review-whitespace codex claude)"
  expect_success "Claude wrapper accepts trailing verdict whitespace" \
    env PATH="$fake_bin:$PATH" FAKE_REVIEW_MODE=whitespace \
    bash -c "cd '$whitespace_repo' && '$BIN/aiwf-review-claude' '$task' review-base"
  assert_file_contains "whitespace verdict replaces sentinel" \
    "$whitespace_repo/.ai/tasks/$task/reviews/claude.md" "APPROVE"

  local same_vendor_claude_repo
  same_vendor_claude_repo="$(prepare_review_repo review-self-claude claude claude)"
  expect_failure "Claude wrapper rejects a Claude Writer" \
    env PATH="$fake_bin:$PATH" FAKE_REVIEW_MODE=approve \
    bash -c "cd '$same_vendor_claude_repo' && '$BIN/aiwf-review-claude' '$task' review-base"
  assert_file_contains "Claude self-review reports the independence error" \
    "$TEST_ROOT/last.out" "Claude cannot independently review a Claude Writer"
  assert_file_contains "rejected Claude self-review preserves old artifact" \
    "$same_vendor_claude_repo/.ai/tasks/$task/reviews/claude.md" "sentinel old review"

  local unknown_writer_repo
  unknown_writer_repo="$(prepare_review_repo review-unknown-writer TBD claude)"
  expect_failure "Claude wrapper rejects an unassigned Writer" \
    env PATH="$fake_bin:$PATH" FAKE_REVIEW_MODE=approve \
    bash -c "cd '$unknown_writer_repo' && '$BIN/aiwf-review-claude' '$task' review-base"
  assert_file_contains "unknown Writer reports the metadata error" \
    "$TEST_ROOT/last.out" "task writer must be codex or claude"

  local dirty_review_repo
  dirty_review_repo="$(prepare_review_repo review-dirty codex claude)"
  printf 'uncommitted review input\n' >> "$dirty_review_repo/change.txt"
  expect_failure "Claude wrapper rejects an uncommitted Writer diff" \
    env PATH="$fake_bin:$PATH" FAKE_REVIEW_MODE=approve \
    bash -c "cd '$dirty_review_repo' && '$BIN/aiwf-review-claude' '$task' review-base"
  assert_file_contains "dirty review reports the clean-worktree error" \
    "$TEST_ROOT/last.out" "review requires a clean worktree"
  assert_file_contains "dirty review preserves old artifact" \
    "$dirty_review_repo/.ai/tasks/$task/reviews/claude.md" "sentinel old review"

  local wrong_state_repo
  wrong_state_repo="$(prepare_review_repo review-wrong-state codex claude)"
  task_file_set "$wrong_state_repo/.ai/tasks/$task/task.md" "codex" "SELF_CHECKED"
  commit_all "$wrong_state_repo" "leave review state"
  expect_failure "Claude wrapper rejects a task outside IN_REVIEW" \
    env PATH="$fake_bin:$PATH" FAKE_REVIEW_MODE=approve \
    bash -c "cd '$wrong_state_repo' && '$BIN/aiwf-review-claude' '$task' review-base"
  assert_file_contains "wrong review state reports the state error" \
    "$TEST_ROOT/last.out" "task must be IN_REVIEW"

  local codex_repo
  codex_repo="$(prepare_review_repo codex-success claude codex)"
  expect_success "Codex wrapper accepts other-vendor review" \
    env PATH="$fake_bin:$PATH" FAKE_REVIEW_MODE=approve \
    bash -c "cd '$codex_repo' && '$BIN/aiwf-review-codex' '$task' review-base"
  assert_file_contains "Codex review replaced sentinel" \
    "$codex_repo/.ai/tasks/$task/reviews/codex.md" "APPROVE"

  local same_vendor_codex_repo
  same_vendor_codex_repo="$(prepare_review_repo review-self-codex codex codex)"
  expect_failure "Codex wrapper rejects a Codex Writer" \
    env PATH="$fake_bin:$PATH" FAKE_REVIEW_MODE=approve \
    bash -c "cd '$same_vendor_codex_repo' && '$BIN/aiwf-review-codex' '$task' review-base"
  assert_file_contains "Codex self-review reports the independence error" \
    "$TEST_ROOT/last.out" "Codex cannot independently review a Codex Writer"
}

test_manifest() {
  assert_file_contains "manifest lists task-state command" "$KIT_ROOT/MANIFEST.md" "bin/aiwf-task-state"
  assert_file_contains "manifest lists duplicate template" "$KIT_ROOT/MANIFEST.md" "portfolio/duplicates.template.md"
  assert_file_contains "README documents audit JSON" "$KIT_ROOT/README.md" "aiwf-audit --format json"
}

test_shell_syntax
test_bootstrap
test_audit
test_task_and_state

if [[ "$MODE" == "full" ]]; then
  test_worktree
  test_review_wrappers
  test_manifest
fi

printf 'All %s tests passed (%d checks).\n' "$MODE" "$PASS_COUNT"
