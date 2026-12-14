#!/bin/sh
# Prints the working agreement as session context: the core rules, the person's
# own rules, and where this project's and this person's files are.
# Plain stdout from a SessionStart hook becomes context. Claude Code caps it at
# 10,000 characters, so the hook warns when the text grows past 9,500.
set -eu

root="${CLAUDE_PLUGIN_ROOT:?}"

# The project is the folder the session started in.
project="${CLAUDE_PROJECT_DIR:-}"
if [ -z "$project" ]; then
  project=$(sed -n 's/.*"cwd"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1)
fi
[ -n "$project" ] || project=$(pwd)

person="${CLAUDE_PLUGIN_OPTION_PERSON_DIR:-${CLAUDE_PLUGIN_OPTION_person_dir:-}}"
[ -n "$person" ] || person="$HOME/Documents/working-agreement/me"
case "$person" in
  "~") person="$HOME" ;;
  "~"/*) person="$HOME/${person#\~/}" ;;
esac

workflow="$project/.claude/workflow"

state() {
  if [ -e "$1" ]; then echo "exists"; else echo "missing"; fi
}

output=$(
  cat "$root/agreement/core.md"
  echo
  echo "## This session"
  echo
  echo "- Project workflow folder: \`$workflow\` ($(state "$workflow"))."
  echo "- Person folder: \`$person\` ($(state "$person"))."
  echo "- Project hard rules: \`$project/.claude/CLAUDE.md\` ($(state "$project/.claude/CLAUDE.md"))."
  echo "- Plugin folder (templates): \`$root\`."
  if [ ! -e "$workflow" ] || [ ! -e "$person" ]; then
    echo "- Setup is not finished here. Tell the user once, at the start, to run \`/working-agreement:setup\`. Until then, follow the agreement and create files only when a rule needs them."
  fi
  if [ -f "$person/rules.md" ]; then
    echo
    echo "## The user's own rules (from \`$person/rules.md\`)"
    echo
    cat "$person/rules.md"
  fi
)

length=$(printf '%s' "$output" | wc -m | tr -d ' ')
if [ "$length" -gt 9500 ]; then
  output="Note to Claude: this working agreement is $length characters, near the 10,000 limit where Claude Code cuts it to a preview. Tell the user to shorten \`$person/rules.md\`.

$output"
fi

printf '%s\n' "$output"
