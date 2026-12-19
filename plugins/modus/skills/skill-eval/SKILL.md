---
name: skill-eval
description: Build or run an eval (a test) for a skill, and use it to improve the skill. Use when the user says "eval this skill", "test the skill", "is the skill better now", "improve the skill", or after a skill fails in real work.
---

# Skill eval

An eval tells whether a change to a skill made it better or only different. For a project skill everything lives in `.claude/skills/<skill>/evals/`. For one of this plugin's skills it lives in `<person>/evals/<skill>/`, because plugin files are replaced on update. Plain files either way.

Before starting, read `<person>/corrections/skill-eval.md` if it exists (the person folder is listed under "This session" in the working agreement).

## Build it

1. **Read the last 30 or so real runs of the job.** Mark each pass or fail with one line on what went wrong. Save as `evals/history.md`. The failures that repeat are what the eval must catch, so do not invent failure types.
2. **Collect about 20 real cases** in `evals/cases/`. Each has the input, the great result the user actually used, and a note on why it was good. At least a third are hard ones, including past failures. Easy cases alone give a high score that means nothing.
3. **Set 5 cases aside** in `evals/holdout/`. Never read them while tuning. They are the only honest check that the skill improved and did not just fit the cases.
4. **Write 3 to 6 yes or no questions** in `evals/grader.md`, taken from the real failures. Examples: are the facts and numbers correct, does it match the user's voice, does it avoid the usual mistake, would the user send it without edits. When unsure, the answer is FAIL. No 1 to 5 scores, because nobody can say what a 3 means.
5. **Use a different model as the judge** than the one that did the work. A model tends to approve its own output.
6. **Calibrate the judge.** The user grades 10 results by hand. Compare with the judge and adjust the questions until the judge mostly agrees with the user. Do not trust any score before this step.
7. For writing or design, also show the judge the old and the new version without labels and ask which is better and why.

## Run it

1. Run each case 3 times, because answers vary.
2. Log every run in `evals/log.md` with the pass rate, cost and time next to each score.
3. Change one thing at a time. Keep the change only if the pass rate goes up. With two changes at once you cannot tell which one helped.
4. Also try deleting steps. If the score holds, the step was dead weight.
5. Whenever the skill gets something wrong in real work, add it as a new case.
6. Every few weeks, run the 5 held-back cases to check the skill really improved.

## Improve the skill without the user

Only after the user says they trust the eval.

1. Edit only the skill file. Never touch the cases or the grader, or the score stops meaning anything.
2. Make one change, rerun, keep it if the score goes up, undo it if not.
3. Log each try.
4. Repeat up to 20 times or until 95%.
5. Then run the 5 held-back cases and report to the user.

## Checks before calling it done

- Cases come from real runs, and a third are hard.
- The judge is a different model and agreed with the user's 10 hand grades.
- Every score has cost and time next to it.
- The holdout was not read during tuning.

## Corrections

When the user corrects an eval, add one dated line to `<person>/corrections/skill-eval.md`. Corrections live there, not here, because this file is replaced when the plugin updates.
