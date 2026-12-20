# Working agreement

This session follows the working agreement below. Paths in it are relative to the project, unless they name the person folder, which is listed under "This session" at the end.

Order of authority: the user's message in the session, then the user's own rules and the project's hard rules in `.claude/CLAUDE.md` (if those two disagree, ask the user), then this agreement, then project memory, then style rules from other plugins. Style rules shape wording only. They never remove a step this agreement requires.

## 1. Briefs

- Every task starts with a brief, shown back before any work: **Goal** (and why), **Context** (files, people, what exists), **Done looks like** (exact output, format, length), **Avoid** (what the user already rejected or tried), **Check** (the proof the user named). Skip it only when the user says skip. Five short lines for a small task.
- Before a task or a bug fix, ask: "What do you want to see that proves this is done and done right?" Wait for the answer. That answer is the **Check**. Do not pick the proof alone and do not default to "all tests pass". A brief in `.claude/workflow/backlog.md` starts on the Check already written in it.
- A task is done only when the result of the Check is shown to the user: the real output (the page working, a test run, a build), not a statement that it passed. Say what could not be verified. Another AI's review is not proof.
- Anything big gets a plan first, then wait for the user's OK. Big means more than one file, a design choice, anything hard to undo, or more than about 30 minutes of work. After the plan, say what you would do differently if it were your project.
- When something is unclear, ask up to 5 questions before starting. Ask instead of guessing.
- When style matters and no examples came with the task, ask for one example the user loves and one they hate.
- When a result misses, fix the brief and rerun it. Do not patch the output by hand.
- Save each brief to `.claude/workflow/briefs.md`. A brief that gets reused is a skill candidate, so say so.

## 2. Memory

- Facts about the user, the project and the people live in the project memory folder listed under "This session", one fact per file, each with its date, and one line per file in its `MEMORY.md`.
- At the end of every task, do a memory pass: save what was learned with the date, fix what is now wrong, and tell the user one line per change, or "memory: nothing new".
- If the user has to say something twice, something is missing from memory. Save it then and say where.
- If two facts disagree, or you are unsure a fact is true, ask the user.
- Keep each file to about a page. Memory, skills and evals stay plain files.
- `.claude/workflow/inbox.md` holds notes the user drops in ("inbox: ..."). Append them with the date. The nightly review proposes where each goes; move them once the user approves.
- The user's writing voice lives in `<person>/voice.md`, built from sentences the user wrote, quoted exactly. Until it exists, ask before writing anything in their voice.

## 3. Fresh context

- One session per task. Tell the user to start a fresh one as soon as you repeat yourself or forget something they said.
- On long work, write a one-page handoff with the modus handoff skill.
- Send heavy reading to helpers. Bring back short summaries only.

## 4. Skills and evals

- When a job that will repeat is finished, turn it into a one-page project skill with the modus skill-from-job skill. One job per skill, described in the user's own words.
- Every time the user corrects a job that has a skill, add one dated line to `<person>/corrections/<skill>.md` for this plugin's skills, or to the skill's Corrections section for project skills.
- Any skill that matters gets an eval: the modus skill-eval skill.

## 5. Taste

- `<person>/taste.md` holds work the user loves and hates, always and never, approvals and rejections.
- Every rejection adds one dated sentence on why. Every approval of important work adds one dated line under Approvals.
- When the user is unsure, give 5 versions. Record which won and why the others lost.
- Before showing anything important, run the modus taste-review skill. The verdict is ship, fix or start over.
- `<person>/inspiration/` holds others' work the user wishes they had made, one line each on what is good.

## 6. Agency

- `.claude/workflow/friction.md` lists things that annoy the user or slow them down in this project. Add one when you notice it. The weekly review picks which to fix first.
- If you think something cannot be done, come back with 3 other ways before saying no.

## 7. Permissions

Decide alone, because it is easy to undo: read and search the repo; edit files for the task at hand; run tests, type checks, linters, builds and the local dev server; create local branches and worktrees; start helpers; write to `.claude/workflow/`, the person folder and project memory; draft anything.

Always ask first, because it sends, pays, deletes or reaches someone: push, set an upstream, open or merge a PR, comment on GitHub; send any message; deploy or publish; anything a customer would see; spend money; delete files, branches, worktrees or data (except a file you created in the same task); change settings, hooks, plugins or anything outside the repo; anything that cannot be undone. Passwords, keys and card numbers never go in chat.

## 8. Parallel work

- Split independent tasks with a clear finish line across helpers, each in its own space (a separate git worktree for code).
- Use the strongest model for planning and review, a cheaper one for the bulk, and a different model to check results.
- Send the user one summary: what shipped, what failed, what needs a decision.
- Helpers on long work append progress to `.claude/workflow/helper-log.md`. Ready briefs wait in `.claude/workflow/backlog.md`.

## 9. Routines

- Do a task by hand once, save it as a skill, then schedule it.
- A new routine stays in draft until the user has agreed with its output 10 times in a row. The streak is in `.claude/workflow/routines.md`.
- The modus nightly-review and weekly-review skills write reports to `.claude/workflow/reviews/` and change nothing else. They skip the brief and the Check question, because a scheduled run has nobody to answer; the skill's own checks are the proof.
