---
name: taste-review
description: Review work against the user's taste file before showing it. Use before presenting anything important (UI, PR text, a plan, a write-up), or when the user says "taste check", "review this against my taste", "would I like this".
---

# Taste review

The user's rejections follow rules. Most are written in `<person>/taste.md` (the person folder is listed under "This session" in the working agreement). Checking against them before showing work saves the user from rejecting the same thing twice.

## Steps

1. Read `<person>/corrections/taste-review.md` if it exists. Those are past corrections; follow them.
2. Read `<person>/taste.md` in full, including the rejections at the bottom. The newest rejections are the rules most likely to be broken again. If the file does not exist, say so and stop: there is nothing to review against yet.
3. Have a reviewer that did not make the work do the check, on a different model when a helper is available. The maker defends the work without noticing.
4. Give the reviewer the work itself, not a description of it. For UI that means the real page, opened and looked at.
5. The reviewer returns one verdict: **ship**, **fix** or **start over**.
6. For fix or start over, the reviewer quotes each rule that is broken, word for word from the taste file, and points at the exact place that breaks it.
7. The reviewer never rewrites the work. A rewrite hides which rule was broken and takes the decision away from the maker.
8. When the verdict is fix, the maker fixes it and the review runs again. When it is start over, go back to the brief, because the brief was wrong.
9. Tell the user the verdict in one line when showing the work.

## When the user rejects something that passed

Add one dated sentence to the Rejections section of the taste file saying why. That is the rule the file was missing.

## Checks before calling it done

- The verdict is one of the three words.
- Every finding quotes a rule that exists in the taste file. A finding with no rule is the reviewer's opinion, so label it as that.
- The reviewer changed nothing.

## Corrections

When the user corrects a taste review, add one dated line to `<person>/corrections/taste-review.md`. Corrections live there, not here, because this file is replaced when the plugin updates.
