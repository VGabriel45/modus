---
name: weekly-review
description: Weekly check of this project's memory, its friction list and the corrections trend. Use when the user says "weekly review", "check memory", "what's stale", "which annoyance should we fix", or when the scheduled task runs.
---

# Weekly review

Keeps memory true, picks the next annoyance to fix, and shows whether the working agreement is helping.

**It changes nothing.** The only file it writes is its own report. It asks before any change to memory.

## Steps

1. Read `<person>/corrections/weekly-review.md` if it exists (the person folder is listed under "This session" in the working agreement). Those are past corrections; follow them.
2. Read every file in the project memory folder listed under "This session". If there are many, send this reading to a helper on a cheaper model and bring back a short summary.
3. List, with the file name and a short exact quote for each:
   - **Contradictions.** Two facts that disagree. The user decides which is right.
   - **Stale.** Status of finished work, "deferred" items older than 30 days, old branch names, dated one-off events.
   - **Duplicates.** Two files that say the same thing.
4. Check a claim against the repo only when it is cheap (does the branch exist, is the file tracked). Say which claims were checked. An unchecked flag is still useful, but the user must know it is unchecked.
5. Read `.claude/workflow/friction.md`. Suggest which item to fix first and why, with a rough size. One pick, not a ranking, so the user can say yes or no.
6. Add up the week's nightly reports in `.claude/workflow/reviews/`: corrections per day and asked-twice per day. Compare with the baseline. On the first run, compute the baseline from the transcripts of the two weeks before the agreement started in this project (the oldest file in `.claude/workflow/`), using the method and script of the modus nightly-review skill, and save it in the report.
7. On the first run of each month, read the last 20 approvals and rejections (the Approvals and Rejections sections of `<person>/taste.md`, the corrections in the nightly reports, the agreement log in `.claude/workflow/routines.md`). If there are fewer than 20, say how many there were. Tell the user which rules they seem to follow but have not written down, with the evidence for each.
8. Flag any memory file longer than about a page and suggest a split.
9. Write the report to `.claude/workflow/reviews/<YYYY-MM-DD>-weekly.md` with sections: Contradictions, Stale, Duplicates, Friction pick, Corrections trend, Unwritten rules (monthly), Coverage.
10. Number every item so the user can answer "1 yes, 2 no".

## Checks before calling it done

- Only the report file was written.
- Every item names its file and quotes it.
- The friction section has exactly one pick.
- The trend has numbers and a baseline, or says plainly why not.

## Draft mode

This routine is in draft until the user has agreed with 10 reports in a row. The streak is in `.claude/workflow/routines.md` and only an interactive session updates it.

## Corrections

When the user corrects a weekly review, add one dated line to `<person>/corrections/weekly-review.md`. Corrections live there, not here, because this file is replaced when the plugin updates.
