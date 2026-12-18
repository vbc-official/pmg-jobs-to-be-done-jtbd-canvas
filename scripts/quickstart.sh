#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="255"
SKILL_SLUG="pmg-jobs-to-be-done-jtbd-canvas"
REPO_URL="https://github.com/vbc-official/pmg-jobs-to-be-done-jtbd-canvas.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Customer Segment & Trigger Event" "Who is experiencing the struggle and what specific event triggers the search for a new solution."
  printf '  - %s: %s\n' "Qualitative Interview or Support Data" "Recent win/loss notes, onboarding interviews, or churn feedback describing switching moments."
  printf '  - %s: %s\n' "Current Alternatives Hired" "Tools, manual processes, or workarounds users rely on today."
  printf '  - %s: %s\n' "Product Scope" "Whether the canvas covers the whole product or a specific workflow module."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Solution-agnostic JTBD Core Job Statement and sequential Job Map."
  printf '%s\n' "2. [ ] Functional, Emotional, and Social job breakdown table."
  printf '%s\n' "3. [ ] Four Forces of Progress diagram/table (Push, Pull, Anxiety, Habit) with mitigation actions."
  printf '%s\n' "4. [ ] Prioritized list of underserved desired outcomes linked to roadmap or onboarding initiatives."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
