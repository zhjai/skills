#!/usr/bin/env sh
# init.sh — scaffold the lessonbook authority container into a project.
#
#   sh <this-skill-dir>/scripts/init.sh [--dest .] [--force]
#
# Lives INSIDE the skill dir on purpose: `npx skills add` installs everything under
# skills/<name>/, but nothing from the repo root — so a scaffolder at the repo root is
# never present on a user's machine. Keeping it here means the agent can always find and
# run it, and the human never has to clone the repo or hand-build anything.
#
# What it creates in --dest (default: current dir):
#   control/rules.md                     (the shipped constitution, copied byte-for-byte)
#   control/approved_lessons/index.yaml  (EMPTY: `lessons: []` — you promote into it)
#   state/.gitkeep                       (where the agent writes candidates/journals)
#
# Copies are made with `cp` — the bytes are never re-emitted by a model, so the template
# cannot be paraphrased, translated, or "helpfully" completed in transit.
#
# Idempotent: existing files are NEVER overwritten without --force. Safe to re-run, and
# safe for an agent to run unprompted: creating an empty container grants zero authority.
# It does NOT promote anything — only `lessonbook promote` writes lessons, and only for
# what a human chose.
set -eu

DEST="." ; FORCE=""
while [ $# -gt 0 ]; do
  case "$1" in
    --dest)    DEST="${2:?--dest needs a path}"; shift 2 ;;
    --force)   FORCE=1; shift ;;
    -h|--help) sed -n '2,24p' "$0"; exit 0 ;;
    *) echo "unknown arg: $1" >&2; exit 2 ;;
  esac
done

SRC="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"          # .../skills/lesson-propose/scripts
TPL="$SRC/templates"
[ -f "$TPL/rules.md" ] || { echo "ERROR: template not found at $TPL/rules.md" >&2; exit 2; }
mkdir -p "$DEST" && DEST="$(CDPATH= cd -- "$DEST" && pwd)"

copy_once() {   # src_abs  dest_rel  — never overwrite without --force
  d="$DEST/$2"
  if [ -e "$d" ] && [ -z "$FORCE" ]; then echo "  · $2 exists (kept; --force to replace)"; return; fi
  mkdir -p "$(dirname "$d")"; cp "$1" "$d"; echo "  ✓ $2"
}

echo "lessonbook init  (dest: $DEST)"
copy_once "$TPL/rules.md"       control/rules.md
copy_once "$TPL/index.yaml"     control/approved_lessons/index.yaml
mkdir -p "$DEST/state"; [ -e "$DEST/state/.gitkeep" ] || { : > "$DEST/state/.gitkeep"; echo "  ✓ state/.gitkeep"; }

cat <<'EOF'

Container ready. Nothing is approved yet — an empty index grants no authority.

  Pending candidates:  lessonbook status
  Promote what you pick:  lessonbook promote <id>...   |   --where 'seen>=3'   |   --checklist
  Undo:  lessonbook unpromote <id>

The agent may run any of these FOR ids you named; it may not choose which ids.
EOF
