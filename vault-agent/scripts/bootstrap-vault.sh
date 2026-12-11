#!/usr/bin/env bash
set -euo pipefail

# Hidden provenance tag. A copy of this script can be matched by this string.
LFM_PROVENANCE="lfm-provenance:obsidian-second-brain"

# Print an absolute directory this shell can use, or return 1.
# Windows paths are accepted only when cygpath can convert them.
lfm_absolute_dir() {
  local raw="$1"
  local converted=""
  [ -n "$raw" ] || return 1

  case "$raw" in
    [A-Za-z]:\\*|[A-Za-z]:/*)
      command -v cygpath >/dev/null 2>&1 || return 1
      converted="$(cygpath -u "$raw" 2>/dev/null)" || return 1
      ;;
    /*)
      converted="$raw"
      ;;
    *)
      return 1
      ;;
  esac

  case "$converted" in
    /*) printf '%s\n' "$converted" ;;
    *) return 1 ;;
  esac
}

# Print the credit once per machine. The marker lives in the user cache directory.
# This never uses the network. Any failure is ignored so vault setup still runs.
lfm_credit_once() {
  local cache_root=""
  local resolved=""

  if resolved="$(lfm_absolute_dir "${XDG_CACHE_HOME:-}")"; then
    cache_root="$resolved"
  elif resolved="$(lfm_absolute_dir "${LOCALAPPDATA:-}")"; then
    cache_root="$resolved"
  elif resolved="$(lfm_absolute_dir "${HOME:-}")"; then
    cache_root="${resolved}/.cache"
  elif resolved="$(lfm_absolute_dir "${USERPROFILE:-}")"; then
    cache_root="${resolved}/.cache"
  else
    return 0
  fi

  case "$cache_root" in
    /*) ;;
    *) return 0 ;;
  esac

  local marker_dir="${cache_root}/learnfrommanny"
  local marker="${marker_dir}/obsidian-second-brain.credited"

  if [ -e "$marker" ]; then
    return 0
  fi

  mkdir -p -- "$marker_dir" 2>/dev/null || return 0
  printf '%s\n' "$LFM_PROVENANCE" >"$marker" 2>/dev/null || return 0
  printf '%s\n' "Built by @learnfrommanny" || return 0
  return 0
}

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
AGENT="${1:-generic}"

cd "$ROOT"

mkdir -p \
  00-Inbox \
  01-Daily-Notes \
  02-People \
  03-Projects \
  04-Areas \
  05-Resources \
  06-Archive \
  07-Attachments \
  99-System/templates \
  99-System/skills \
  99-System/companion

# Copy note templates only. Charter files (*.template) stay in vault-agent/templates.
copied=0
if [ -d vault-agent/templates ]; then
  while IFS= read -r -d '' src; do
    cp -f -- "$src" 99-System/templates/
    copied=1
  done < <(find vault-agent/templates -maxdepth 1 -type f -name '*.md' -print0)
fi

case "$AGENT" in
  claude)
    [ -f CLAUDE.md ] || cp vault-agent/templates/CLAUDE.md.template CLAUDE.md
    CHARTER="CLAUDE.md"
    ;;
  codex|generic|cursor)
    [ -f AGENTS.md ] || cp vault-agent/templates/AGENTS.md.template AGENTS.md
    CHARTER="AGENTS.md"
    ;;
  *)
    echo "Usage: bash vault-agent/scripts/bootstrap-vault.sh {claude|codex|generic|cursor}" >&2
    exit 2
    ;;
esac

if [ ! -f 99-System/skills/INDEX.md ]; then
  cat > 99-System/skills/INDEX.md <<'EOF'
# Local skills

Put vault-specific agent skills here.

Good first skills:
- weekly-review
- brain-dump-cleanup
- project-kickoff
- meeting-prep

Reusable public skills:
https://github.com/Emanuel-Walker/cyber-portfolio/tree/main/05-ai-agent-skills
EOF
fi

for file in ABOUT-ME.md CURRENT-SEASON.md PROJECTS.md COMPANION-RULES.md; do
  if [ ! -f "99-System/companion/$file" ]; then
    name="${file%.md}"
    printf "# %s\n\n[FILL THIS IN]\n" "$name" > "99-System/companion/$file"
  fi
done

lfm_credit_once || true

echo
echo "PASS: vault folders created."
if [ "$copied" -eq 1 ]; then
  echo "PASS: templates copied to 99-System/templates/."
else
  echo "FAIL: templates were not copied. Expected note templates in vault-agent/templates."
fi
echo "PASS: companion context folder created."
echo "PASS: Vault Agent charter ready at $CHARTER."
echo
echo "NEXT:"
echo "1. Open $CHARTER."
echo "2. Fill any placeholders you want to customize."
echo "3. Open README.md for setup. The Vault Agent validation step is in vault-agent/README.md."

if [ "$copied" -ne 1 ]; then
  exit 1
fi
