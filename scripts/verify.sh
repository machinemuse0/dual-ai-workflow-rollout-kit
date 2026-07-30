#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

usage() {
  cat <<'USAGE'
Usage: ./scripts/verify.sh [--list|quick|full]

  --list  Print configured verification commands.
  quick   Run shell syntax and core offline integration tests.
  full    Run shell syntax, all offline integration tests, and JSON audit.
USAGE
}

print_commands() {
  cat <<'COMMANDS'
Quick commands:
  - bash -n bin/* templates/project/scripts/verify.sh tests/run.sh
  - tests/run.sh quick
Full-only commands:
  - tests/run.sh full
  - bin/aiwf-audit --format json .
COMMANDS
}

run_syntax() {
  local scripts=()
  while IFS= read -r script; do
    scripts+=("$script")
  done < <(find "$ROOT/bin" "$ROOT/templates/project/scripts" -type f | sort)
  scripts+=("$ROOT/tests/run.sh" "$ROOT/scripts/verify.sh")
  bash -n "${scripts[@]}"
}

mode="${1:-quick}"
case "$mode" in
  --list|list)
    print_commands
    ;;
  quick)
    run_syntax
    "$ROOT/tests/run.sh" quick
    ;;
  full)
    run_syntax
    "$ROOT/tests/run.sh" full
    "$ROOT/bin/aiwf-audit" --format json "$ROOT"
    ;;
  -h|--help|help)
    usage
    ;;
  *)
    usage >&2
    exit 64
    ;;
esac
