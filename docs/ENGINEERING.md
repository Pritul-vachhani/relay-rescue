# Engineering, review and versioning

> **Mock scenario:** This is a fictional first-person practice account, not a statement of actual authorship or a live submission. Recorded technical results are unchanged; unperformed reviews, collaboration and playtests remain pending.

## Standards applied in this project

- Snake-case functions and variables; explicit types for model state and boundaries.
- Model owns game state; UI renders and dispatches; logging owns export.
- Preview and execution share validation. Rejected actions mutate nothing.
- A snapshot copies mutable arrays; undo restores every state field.
- No network traffic or player names. Do not commit participant identities or raw logs without consent.
- Commit Godot `.uid` files; exclude `.godot/` cache and OS files.
- Changes to rules require normal, failure and reset checks. UI changes require a rendered check.
- Small reviewable commits explain a behavior change and validation.

## My technical review and revision

In my first rendered inspection, I found the side panel too tall: the saved 1120×760 initial screenshot shows controls down to the bottom and omits feedback and the legend. The five-line cost list duplicated the action buttons. The revision moved each cost onto its action button. The revised screenshot shows feedback and legend; the automated bounds check measured feedback bottom at 695, below viewport bottom 760. This is an observed layout improvement, not evidence of reduced player error or better completion times.

I also identified an input-handling risk: `_unhandled_key_input` can lose arrow keys to a focused button after a mouse click. Routing game shortcuts through `_input` and marking them handled prevents that competition. The integration test focuses a direction button, injects Up, and verifies exactly one movement. This is a review-identified risk with a passing regression check, not a measured before/after failure count.

A test-script parse failure occurred because a dynamically typed scene prevented inference for a rectangle variable. Explicitly annotating `Rect2` fixed it; the rerun completed with zero UI failures. This technical debugging episode is narrated in first person for the mock scenario.

## Your real review task

Read `rescue_model.gd` and the tests. Independently explain the arrival-turn rule, undo snapshot copying, and win-before-deadline ordering. Identify one real issue or extension worth changing. Good review questions include: should waiting on base at the deadline lose? Does the interface explain energy exhaustion? Can the player distinguish current storm and arrival storm? Do not manufacture a bug just to claim one.

Record in `docs/YOUR_WORK.md`: date, file/lines, observation, proposed fix and alternative, validation, and who reviewed it. If another person reviews code, retain their actual comments with permission. An AI review is assistance, not a human peer review.

## Team workflow to perform

1. Publish this repository to a destination you control and create a real issue for a scoped improvement.
2. Create a branch: `git switch -c improvement/your-description`.
3. Implement your own chosen revision; run tests; use `git diff` to review it. Commit only intended files.
4. Open a PR describing problem, decision, change and validation. Ask a real collaborator to review where course criteria require collaboration.
5. Respond to actual review comments; retain the diff and discussion. Merge through the normal workflow. If a real conflict occurs, document the competing changes and resolution; do not claim a staged conflict as actual teamwork.
6. Link issue, PR, review, relevant commits and merge in the claim.

One initial commit or a branch alone does not establish Versioning and Team Development at Developed. Confirm the exact course criterion before submitting that claim.
