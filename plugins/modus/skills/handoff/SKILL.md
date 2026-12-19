---
name: handoff
description: Write a one-page handoff so a fresh session can pick up long work. Use when the user says "write a handoff", "hand this off", "new session", "continue in a fresh session", or when the session is long, you repeat yourself, or you forget something the user said.
---

# Handoff

A long session loses track of early decisions. A fresh session with one good page does better than an old session with everything. The page must let a new session continue without asking the user what was already answered.

## Steps

1. Read `<person>/corrections/handoff.md` if it exists (the person folder is listed under "This session" in the working agreement). Those are past corrections; follow them.
2. Write to `.claude/workflow/handoffs/<task-slug>.md` and put the date on the first line. Create the folder if it is missing. One file per task with no date in the name, so a later handoff for the same task overwrites the old one and nobody reads a stale copy.
3. Fill these sections, in this order. One page means about 600 words: count them before calling it done, because a long handoff gets skimmed. Cut repeated reasons, long quotes and old state first; keep the next step, the branch and what is not verified.
   - **Goal.** What the user wants and why, in two lines. Copy it from the brief so the goal does not drift.
   - **Decided, and why.** Each decision with its reason. Without the reason the next session reopens the question.
   - **Done.** What is finished, with the proof for each item (test run, page checked). Say what was not verified.
   - **Left.** The remaining steps in order, each with what done looks like.
   - **Key files.** Paths with line numbers, plus the branch and worktree. State whether anything is committed.
   - **What did not work.** Each dead end with one line on why, so the next session does not repeat it.
   - **The user's rules for this task.** Anything the user said that is not yet in memory or the agreement.
4. Copy facts from the session, not from recall. Reread the decision in the transcript when unsure. A wrong handoff is worse than none.
5. Tell the user the path and give the one line to paste into the new session: `Read .claude/workflow/handoffs/<file> and continue.`

## Checks before calling it done

- A reader with no access to this session could start the next step from the page alone.
- About 600 words or fewer.
- Every decision has its reason.
- Uncommitted work and the branch name are stated.
- Nothing in it is a guess. Unknowns are marked as unknown.

## Corrections

When the user corrects a handoff, add one dated line to `<person>/corrections/handoff.md`. Corrections live there, not here, because this file is replaced when the plugin updates.
