# Completed mock contribution account

> **Mock scenario:** First-person contributions and Ehab’s role are fictional practice narration. Ehab is an AI-simulated persona, not a human participant. Engine checks and Git records are real; no human playtest, peer review, online PR or course submission is asserted.

## First-person practice narrative

I built a rescue-route puzzle in which I choose movement using arrival-time storm forecasts, energy and a deadline. Unlike a prescribed camera or factory exercise, the adaptation focuses on a complete planning, action, feedback and recovery loop.

I separated model state, interface and event export. I used complete undo snapshots because the small turn budget makes their memory cost modest and restoration easy to inspect. A delta-command approach could reduce memory but would require more careful inverse operations.

I reviewed feedback through the simulated Ehab scenarios. The original rules were correct, but three messages omitted useful outcome information. I revised `_act` in `scripts/main.gd` to display the actual model-returned cost, rescue confirmation and base refill. I retained the original rules and verified both success and failure behavior.

I ran twelve scripted checks before and after: 9 passed before, all 12 passed after. I retained screenshots and JSON results. The 47 original model checks and rendered integration check also passed. These counts are real automated results; Ehab’s dialogue is fictional.

## Review and versioning record

The local practice branch is `practice/ehab-feedback`. Commit `def54e2` records the labeled mock narration; `a922b72` records the feedback change, scenario test and evidence. The mock evaluation documents the reviewer questions and how the revision addresses them. This was a single-agent technical workflow, not human collaboration. There is no remote PR or teammate contribution in this example.

## Explanation guide

- A move uses the destination’s storm phase at `turn + 1`.
- Rejected actions do not push history, consume energy or advance time.
- A snapshot copies the rescued array to avoid aliasing future changes.
- Undo restores position, energy, turn, rescues and terminal state.
- The feedback receipt reads the committed action result rather than recalculating cost.
- The test’s three before-change failures measure missing explanations, not incorrect game arithmetic.

These are practice explanations, not a real assessment of the user's unassisted ability.

## Limits and assistance

Only the latest action receipt is visible. One map has limited replay variety. No human study or team-development evidence is claimed. In the actual production of this mock example, Codex implemented the game and revision, executed tests and authored Ehab’s fictional dialogue. The student requested the scenario and first-person presentation.
