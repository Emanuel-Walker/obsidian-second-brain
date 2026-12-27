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
case "$AGENT" in
  claude) CHARTER="CLAUDE.md" ;;
  codex|generic|cursor) CHARTER="AGENTS.md" ;;
  *) echo "Expected claude, codex, generic or cursor." >&2; exit 2 ;;
esac

src=vault-agent/templates
notes=(book-notes.md brain-dump.md daily-note.md idea-incubator.md meeting-note.md person-note.md project-kickoff.md weekly-review.md)
for note in "${notes[@]}" "$CHARTER.template"; do
  if [ ! -s "$src/$note" ] || [ -L "$src/$note" ]; then
    echo "Missing or invalid $src/$note. Extract a fresh copy of the project." >&2
    exit 1
  fi
done

for dir in 99-System 99-System/{templates,skills,companion}; do
  if [ -L "$dir" ]; then
    echo "Refusing to write through a symbolic link at $dir." >&2
    exit 1
  fi
done
set -C

mkdir -p \
  00-Inbox \
  01-Daily-Notes \
  02-People \
  03-Projects \
  04-Areas \
  05-Resources \
  06-Archive \
  07-Attachments \
  08-AI-History \
  09-Dreams \
  10-Study \
  99-MOC \
  99-System/templates \
  99-System/skills \
  99-System/companion \
  Legacy

install_missing() {
  if [ -L "$2" ] || { [ -e "$2" ] && [ ! -f "$2" ]; }; then
    echo "Expected a regular file at $2." >&2
    exit 1
  fi
  if [ ! -e "$2" ]; then
    cat "$1" > "$2"
  fi
}

for note in "${notes[@]}"; do
  install_missing "$src/$note" "99-System/templates/$note"
done
install_missing "$src/$CHARTER.template" "$CHARTER"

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
https://github.com/Emanuel-Walker/obsidian-second-brain/tree/main/vault-agent/templates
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
echo "PASS: 8 note templates ready in 99-System/templates/. Existing files preserved."
echo "PASS: companion context folder created."
echo "PASS: Vault Agent charter ready at $CHARTER."
echo
echo "NEXT:"
echo "1. Open $CHARTER."
echo "2. Fill any placeholders you want to customize."
echo "3. Open this folder as a vault in Obsidian and continue with Step 3 in README.md."

# ------------------------------------------------------------
# Romans Road (Berean Standard Bible, public domain)
# Romans 3:23 for all have sinned and fall short of the glory of God.
# Romans 6:23 For the wages of sin is death, but the gift of God is eternal life in Christ Jesus our Lord.
# Romans 5:8 But God proves His love for us in this: While we were still sinners, Christ died for us.
# Romans 10:9 that if you confess with your mouth, "Jesus is Lord," and believe in your heart that God raised Him from the dead, you will be saved.
#
# A prayer you can pray
# Lord Jesus, I know that I am a sinner, and I ask for your forgiveness. I believe you died for my sins and rose from the dead. Today, I turn from my sins and invite you to come into my heart and life. Today, I receive the Holy Spirit as my guide and I confess you as my Lord and Savior. Thank you for the gift of eternal life. In Jesus' name, amen.
# ------------------------------------------------------------
