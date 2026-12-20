---
name: setup
description: Set up the working agreement in this project and the user's personal folder. Use when the user says "set up the working agreement", "setup", "set this project up", or when the working agreement says setup is not finished here.
---

# Setup

Creates the files the working agreement expects, so the rules have somewhere to write. It never overwrites a file that exists, because those files hold the user's history.

## Steps

1. Find the paths. The project is the git top level (`git rev-parse --show-toplevel`), or the session folder outside git. The person folder and the plugin folder are listed under "This session" in the working agreement. Templates are in `<plugin folder>/templates/`.
2. Project files. Create `.claude/workflow/` and copy in every file from `templates/project/` that is missing: `briefs.md`, `backlog.md`, `inbox.md`, `friction.md`, `routines.md`. Skip any that exist and say so.
3. Keep them out of git. Run `git check-ignore -q .claude/workflow/briefs.md`. If it is not ignored, ask the user whether to add `.claude/workflow/` to `.git/info/exclude`. That file is local, so the team's `.gitignore` stays untouched. Do it only on a yes.
4. Project hard rules. If `.claude/CLAUDE.md` is missing, ask the user up to 5 questions about rules that must always hold in this project (which folders may be edited, the package manager, money or data safety, UI rules), then write it from `templates/project/CLAUDE.md` with their answers. If it exists, leave it alone; if it has no "Hard rules" section, offer to add one. If `.claude/CLAUDE.md` is tracked by git, it is shared with the team: say so before writing anything personal in it.
5. Person folder, only on the first project. Create it and copy in what is missing from `templates/person/`: `rules.md`, `taste.md`, and the empty folders `corrections/`, `inspiration/` and `evals/`. Then ask the user for their rules that hold in every project (for example: when the assistant may commit or push, attribution lines in commits, reply length) and write them into `rules.md`. Keep `rules.md` under 2,500 characters, because it loads into every session. `voice.md` is made later, from the user's real sentences, not now.
6. Worktrees. If this is a linked worktree (`git rev-parse --git-common-dir` is not inside this folder), offer to symlink `.claude/workflow` and `.claude/CLAUDE.md` from the main checkout, so both share one history. Create links only; never replace a file.
7. Routines. Offer to schedule the two reviews for this project and do it only on a yes: a daily task named `<project>-nightly-review` with the prompt "Run the nightly review", and a Monday task named `<project>-weekly-review` with the prompt "Run the weekly review", both started in the project folder. Schedule them in one tool only, because each review reads both Claude Code and Codex sessions: ask which tool should run them if the user has both. Use that tool's scheduling if this session has it (scheduled tasks in the Claude app, automations in Codex in the ChatGPT app); otherwise tell the user how to add them there. Add both rows to `.claude/workflow/routines.md` with streak 0 of 10.
8. Report one line per thing created, linked, skipped or declined. Tell the user to start a new session so the agreement reloads with setup finished.

## Checks before calling it done

- No existing file was changed or replaced.
- Every action outside `.claude/workflow/` and the person folder had the user's yes.
- A new session's "This session" block would show both folders as existing.

## Corrections

When the user corrects setup, add one dated line to `<person>/corrections/setup.md`. Corrections live there, not here, because this file is replaced when the plugin updates.
