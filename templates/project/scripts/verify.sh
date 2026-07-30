#!/usr/bin/env bash
set -euo pipefail

# Customize these arrays during repository migration using commands already
# documented or configured by the project. Do not add network, production,
# destructive, financial, or on-chain side effects.
QUICK_COMMANDS=(
  # "example: formatter/lint/unit-test command"
)

FULL_COMMANDS=(
  # "example: integration/full-test command"
)

usage() {
  cat <<'USAGE'
Usage: ./scripts/verify.sh [--list|quick|full]

  --list  Print configured verification commands.
  quick   Run QUICK_COMMANDS.
  full    Run QUICK_COMMANDS, then FULL_COMMANDS.
USAGE
}

print_commands() {
  echo "Quick commands:"
  if [[ ${#QUICK_COMMANDS[@]} -eq 0 ]]; then
    echo "  [UNCONFIGURED]"
  else
    local cmd
    for cmd in "${QUICK_COMMANDS[@]}"; do echo "  - $cmd"; done
  fi

  echo "Full-only commands:"
  if [[ ${#FULL_COMMANDS[@]} -eq 0 ]]; then
    echo "  [NONE]"
  else
    local cmd
    for cmd in "${FULL_COMMANDS[@]}"; do echo "  - $cmd"; done
  fi
}

run_commands() {
  local label="$1"
  shift
  local commands=("$@")
  local cmd

  if [[ ${#commands[@]} -eq 0 ]]; then
    if [[ "$label" == "quick" ]]; then
      echo "ERROR: quick verification is not configured." >&2
      echo "Customize QUICK_COMMANDS in scripts/verify.sh." >&2
      exit 2
    fi
    echo "No $label-only commands configured; skipping."
    return 0
  fi

  for cmd in "${commands[@]}"; do
    echo "+ $cmd"
    /bin/bash -lc "$cmd"
  done
}

mode="${1:-quick}"
case "$mode" in
  --list|list)
    print_commands
    ;;
  quick)
    run_commands quick "${QUICK_COMMANDS[@]}"
    ;;
  full)
    run_commands quick "${QUICK_COMMANDS[@]}"
    run_commands full "${FULL_COMMANDS[@]}"
    ;;
  -h|--help|help)
    usage
    ;;
  *)
    usage >&2
    exit 64
    ;;
esac
