---
name: skill-from-job
description: Turn a finished job that will repeat into a one-page skill. Use when the user says "make this a skill", "save this as a skill", "I'll do this again", or when the same kind of job shows up a second time.
---

# Skill from a finished job

A skill is the job written down right after it went well, while the corrections are still fresh. It is ready when a fresh session can do the job from the skill alone.

## Steps

1. Read `<person>/corrections/skill-from-job.md` if it exists (the person folder is listed under "This session" in the working agreement). Those are past corrections; follow them.
2. Confirm it is one job. If the description needs "and", split it into two skills, because a skill that does two jobs triggers on the wrong one.
3. Collect the user's own words for the job from this session and past ones. The description must use them, since the skill loads by matching what the user types.
4. Write `.claude/skills/<name>/SKILL.md` in the project, about one page, with these parts:
   - **Description** in the frontmatter: what the job is and the phrases the user uses to ask for it.
   - **When to use it**, and when not to.
   - **Steps in order.** Put the reason inside each step. A rule without a reason gets dropped the first time it is inconvenient.
   - **Checks before calling it done.**
   - **Corrections.** Every mistake the user corrected on this job, one line each, with the date.
5. Pick a name no plugin skill already uses, so the two never collide.
6. Add supporting files only when they earn their place: 2 or 3 examples of great output the user actually used, a template, or a script.
7. Follow the user's rules and the project's hard rules. A skill never pushes, opens a PR or adds attribution lines by itself.
8. Test it. Start a helper with no context from this session, give it only the skill and a real input, and compare the result with what the user accepted. If it fails, the skill is missing something. Fix the skill, not the output.
9. Tell the user the path and ask whether this skill matters enough for an eval (`/working-agreement:skill-eval`).

## After that

Add one dated line to the new skill's Corrections section every time the user corrects that job. If the same correction appears twice, move it up into the steps.

## Checks before calling it done

- One job only.
- The description contains phrases the user really used.
- Every step has its reason.
- A fresh helper did the job from the skill alone.

## Corrections

When the user corrects how a skill was made, add one dated line to `<person>/corrections/skill-from-job.md`. Corrections live there, not here, because this file is replaced when the plugin updates.
