#!/usr/bin/env bash
#
# Advanced Context Management — Skill Installer
#
# Install all skills:
#   curl -fsSL https://raw.githubusercontent.com/amirosko/Advanced-Context-Management/main/install.sh | bash
#
# Install specific skills:
#   curl -fsSL https://raw.githubusercontent.com/amirosko/Advanced-Context-Management/main/install.sh | bash -s -- research plan
#
# Available skills: research, plan, implement, validate
#

set -euo pipefail

REPO_RAW="https://raw.githubusercontent.com/amirosko/Advanced-Context-Management/main"
ALL_SKILLS=("research" "plan" "implement" "validate")

# Map short names to skill directory names
declare -A SKILL_DIRS=(
  [research]="research-codebase"
  [plan]="plan-implementation"
  [implement]="implement-plan"
  [validate]="validate-implementation"
)

# Map short names to descriptions
declare -A SKILL_DESCS=(
  [research]="Explore and map your codebase with architecture diagrams"
  [plan]="Create phased implementation plans with success criteria"
  [implement]="Execute plans phase-by-phase with verification checkpoints"
  [validate]="Run all tests, check compliance, generate validation report"
)

# --- Helpers ---

print_header() {
  echo ""
  echo "  Advanced Context Management"
  echo "  Four-phase workflow for AI-assisted development"
  echo "  ───────────────────────────────────────────────"
  echo ""
}

print_usage() {
  echo "Usage:"
  echo "  install.sh                           Install all 4 skills"
  echo "  install.sh research plan             Install specific skills"
  echo "  install.sh --help                    Show this help message"
  echo ""
  echo "Available skills:"
  for skill in "${ALL_SKILLS[@]}"; do
    printf "  %-12s — %s\n" "$skill" "${SKILL_DESCS[$skill]}"
  done
  echo ""
}

# --- Main ---

print_header

if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
  print_usage
  exit 0
fi

# Determine which skills to install
if [[ $# -eq 0 ]]; then
  SKILLS=("${ALL_SKILLS[@]}")
  echo "  Installing all skills..."
else
  SKILLS=("$@")
  echo "  Installing selected skills: ${SKILLS[*]}"
fi

echo ""

# Download each skill
INSTALLED=0
FAILED=0

for skill in "${SKILLS[@]}"; do
  # Validate skill name
  if [[ -z "${SKILL_DIRS[$skill]+x}" ]]; then
    echo "  [skip] Unknown skill: $skill (available: ${ALL_SKILLS[*]})"
    FAILED=$((FAILED + 1))
    continue
  fi

  dir_name="${SKILL_DIRS[$skill]}"
  target_dir=".claude/skills/${dir_name}"

  # Create target directory
  mkdir -p "$target_dir"

  # Download
  if curl -fsSL "${REPO_RAW}/.claude/skills/${dir_name}/SKILL.md" -o "${target_dir}/SKILL.md" 2>/dev/null; then
    echo "  [ok]   ${skill} -> ${target_dir}/SKILL.md"
    INSTALLED=$((INSTALLED + 1))
  else
    echo "  [fail] ${skill} — download failed"
    rm -rf "$target_dir"
    FAILED=$((FAILED + 1))
  fi
done

echo ""

if [[ $INSTALLED -gt 0 ]]; then
  echo "  Installed ${INSTALLED} skill(s) to .claude/skills/"
  echo ""
  echo "  Usage in Claude Code:"
  echo "    /research   — Map and understand your codebase"
  echo "    /plan       — Design your implementation"
  echo "    /implement  — Execute phase by phase"
  echo "    /validate   — Verify everything works"
  echo ""
  echo "  Tip: Use /clear between phases to keep context fresh."
  echo ""
fi

if [[ $FAILED -gt 0 ]]; then
  echo "  ${FAILED} skill(s) failed to install. Check the skill names and try again."
  echo ""
  exit 1
fi
