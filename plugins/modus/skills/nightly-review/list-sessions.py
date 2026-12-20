#!/usr/bin/env python3
"""Print what the user typed in this project's sessions since a given time.

Reads Claude Code transcripts (~/.claude/projects/<slug>*/*.jsonl) and Codex
transcripts (~/.codex/sessions/**/rollout-*.jsonl whose session cwd is inside
the project). For each user message it also prints the assistant text just
before it, so a correction can be read in context.

Usage: list-sessions.py <project path> <since: YYYY-MM-DD or YYYY-MM-DDTHH:MM>
"""
import glob
import json
import os
import re
import sys
from datetime import datetime

CUT = 400
REVIEW_PROMPTS = ("Run the nightly review", "Run the weekly review")
SKIP_PREFIXES = ("<", "# AGENTS.md instructions", "# Working agreement",
                 "This session is being continued", "Caveat:", "[Request interrupted")


def short(text):
    text = " ".join(text.split())
    return text if len(text) <= CUT else text[:CUT] + " [...]"


def typed(text):
    text = text.strip()
    return bool(text) and not text.startswith(SKIP_PREFIXES)


def parts(content, kinds):
    if isinstance(content, str):
        return content
    if isinstance(content, list):
        return "\n".join(p.get("text", "") for p in content
                         if isinstance(p, dict) and p.get("type") in kinds)
    return ""


def lines(path):
    with open(path, encoding="utf-8", errors="replace") as f:
        for line in f:
            try:
                yield json.loads(line)
            except ValueError:
                continue


def claude_turns(path):
    """Yield ("user"|"assistant", text) from a Claude Code transcript."""
    for d in lines(path):
        if d.get("isMeta") or d.get("isSidechain") or d.get("isCompactSummary"):
            continue
        msg = d.get("message") or {}
        if d.get("type") == "user":
            content = msg.get("content")
            if isinstance(content, list) and any(
                    isinstance(p, dict) and p.get("type") == "tool_result" for p in content):
                continue
            text = parts(content, ("text",))
            if typed(text):
                yield "user", text
        elif d.get("type") == "assistant":
            text = parts(msg.get("content"), ("text",))
            if text.strip():
                yield "assistant", text


def codex_meta(path):
    for d in lines(path):
        if d.get("type") == "session_meta":
            return d.get("payload") or {}
        return {}
    return {}


def codex_turns(path):
    """Yield ("user"|"assistant", text) from a Codex rollout transcript."""
    for d in lines(path):
        p = d.get("payload") or {}
        if d.get("type") != "response_item" or p.get("type") != "message":
            continue
        if p.get("role") == "user":
            for text in (parts([c], ("input_text",)) for c in p.get("content") or []):
                if typed(text):
                    yield "user", text
        elif p.get("role") == "assistant":
            text = parts(p.get("content"), ("output_text",))
            if text.strip():
                yield "assistant", text


def inside(path, project):
    path = os.path.realpath(path or "")
    return path == project or path.startswith(project + os.sep)


def sessions(project, since):
    slug = re.sub(r"[^A-Za-z0-9]", "-", project)
    home = os.path.expanduser("~")
    found = []
    for folder in glob.glob(os.path.join(home, ".claude", "projects", glob.escape(slug) + "*")):
        for path in glob.glob(os.path.join(folder, "*.jsonl")):
            if os.path.getmtime(path) >= since:
                found.append(("claude", path, claude_turns))
    codex_home = os.environ.get("CODEX_HOME") or os.path.join(home, ".codex")
    for path in glob.glob(os.path.join(codex_home, "sessions", "**", "rollout-*.jsonl"), recursive=True):
        if os.path.getmtime(path) < since:
            continue
        meta = codex_meta(path)
        if isinstance(meta.get("source"), dict):  # subagents and reviewers, not the user
            continue
        if inside(meta.get("cwd"), project):
            found.append(("codex", path, codex_turns))
    return sorted(found, key=lambda s: os.path.getmtime(s[1]))


def main():
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    project = os.path.realpath(sys.argv[1])
    since = datetime.fromisoformat(sys.argv[2]).timestamp()
    counts = {"claude": 0, "codex": 0}
    skipped = 0
    for tool, path, read in sessions(project, since):
        turns = list(read(path))
        users = [t for t in turns if t[0] == "user"]
        if not users:
            continue
        if users[0][1].strip().startswith(REVIEW_PROMPTS):
            skipped += 1
            continue
        counts[tool] += 1
        print(f"\n=== {tool} session: {path}")
        last = ""
        for role, text in turns:
            if role == "assistant":
                last = text
            else:
                if last:
                    print(f"  assistant before: {short(last)}")
                print(f"  USER: {short(text)}")
                last = ""
    print(f"\n--- sessions: claude {counts['claude']}, codex {counts['codex']}; "
          f"review sessions skipped: {skipped}")


if __name__ == "__main__":
    main()
