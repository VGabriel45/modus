#!/bin/sh
# Prints the working agreement as session context: the core rules, the person's
# own rules, and where this project's and this person's files are.
# Plain stdout from a SessionStart hook becomes context, in Claude Code and in
# Codex. Claude Code caps it at 10,000 characters, so the hook warns past 9,500.
set -eu

root="${CLAUDE_PLUGIN_ROOT:?}"

input=""
[ -t 0 ] || input=$(cat)
field() {
  printf '%s' "$input" | sed -n "s/.*\"$1\"[[:space:]]*:[[:space:]]*\"\([^\"]*\)\".*/\1/p" | head -n 1
}

# Codex passes a transcript under its sessions folder; Claude Code does not.
tool="claude"
case "$(field transcript_path)" in
  */sessions/*/rollout-*) tool="codex" ;;
esac

# The project is the folder the session started in.
project="${CLAUDE_PROJECT_DIR:-}"
[ -n "$project" ] || project=$(field cwd)
[ -n "$project" ] || project=$(pwd)

person="${CLAUDE_PLUGIN_OPTION_PERSON_DIR:-${CLAUDE_PLUGIN_OPTION_person_dir:-}}"
[ -n "$person" ] || person="$HOME/Documents/modus/me"
case "$person" in
  "~") person="$HOME" ;;
  "~"/*) person="$HOME/${person#\~/}" ;;
esac

workflow="$project/.claude/workflow"
rules="$project/.claude/CLAUDE.md"

# Project memory is Claude Code's folder for this project. Codex shares it when
# it exists, so both tools keep one memory; otherwise it lives in the person folder.
slug=$(printf '%s' "$project" | sed 's/[^A-Za-z0-9]/-/g')
memory="$HOME/.claude/projects/$slug/memory"
if [ "$tool" = "codex" ] && [ ! -d "$memory" ]; then
  memory="$person/memory/$slug"
fi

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
  echo "- Project memory folder: \`$memory\` ($(state "$memory"))."
  echo "- Project hard rules: \`$rules\` ($(state "$rules"))."
  echo "- Plugin folder (templates): \`$root\`."
  if [ ! -e "$workflow" ] || [ ! -e "$person" ]; then
    echo "- Setup is not finished here. Tell the user once, at the start, to run the modus setup skill. Until then, follow the agreement and create files only when a rule needs them."
  fi
  if [ -f "$person/rules.md" ]; then
    echo
    echo "## The user's own rules (from \`$person/rules.md\`)"
    echo
    cat "$person/rules.md"
  fi
  # Claude Code loads the hard rules itself; Codex does not.
  if [ "$tool" = "codex" ] && [ -f "$rules" ]; then
    echo
    echo "## The project's hard rules (from \`$rules\`)"
    echo
    cat "$rules"
  fi
)

length=$(printf '%s' "$output" | wc -m | tr -d ' ')
if [ "$tool" = "claude" ] && [ "$length" -gt 9500 ]; then
  output="Note: this working agreement is $length characters, near the 10,000 limit where Claude Code cuts it to a preview. Tell the user to shorten \`$person/rules.md\`.

$output"
fi

printf '%s\n' "$output"
