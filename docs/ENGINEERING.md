# Completed technical review and local workflow

> **Mock scenario:** First-person contributions and Ehab’s role are fictional practice narration. Ehab is an AI-simulated persona, not a human participant. Engine checks and Git records are real; no human playtest, peer review, online PR or course submission is asserted.

## Standards

The model owns game state; the interface dispatches actions and renders results; the logger exports events. Snake-case names, typed model fields and explicit validation keep boundaries readable. Snapshots copy mutable arrays. Godot UID files are tracked; `.godot/` caches are excluded. Rule changes need model tests; interface changes need rendered checks.

## Actual technical findings

1. Initial layout clipped feedback and legend. Moving cost previews onto action buttons restored visible feedback; its bottom measured 695 in a 760-pixel viewport.
2. Keyboard focus could compete with game shortcuts. `_input` handles the shortcut once; the rendered integration test checks movement after focusing a button.
3. A test parse error required an explicit `Rect2` annotation. The corrected test ran successfully.
4. The simulated Ehab review motivated new assertions for cost, rescue and refill receipts. The old UI failed those three checks, although the model was correct. `_act` now uses `result.cost`, a before/after survivor comparison and base position to explain the accepted action. The same twelve tests all pass after the change.

## Mock reviewer exchange

**Ehab (fictional):** “Does the receipt calculate storm damage again?”

**My mock response:** “No. It reads the cost already returned by the action. This keeps the forecast, execution and receipt tied to the same rules.”

**Ehab (fictional):** “Does undo also remove a rescue?”

**My mock response:** “Yes. The scripted turn-eight rescue is undone to turn seven, restoring energy from 14 to 17 and rescues from one to zero.”

This exchange is authored simulation. It is not an independent peer review.

## Real local history

- `662cd6e`: AI-assisted initial implementation.
- `def54e2`: labeled fictional first-person documents.
- `practice/ehab-feedback`, `a922b72`: revised receipt, scripted scenarios, before/after measurements.
- Final documentation and local integration commits follow in `git log --graph --oneline --all`.

The branch supports inspection of a real scoped change. It does not demonstrate human teamwork, remote review or conflict resolution. No conflict was manufactured and no historic authorship was rewritten.

## Alternatives and remaining limitations

A transient popup risks disappearing; a full history panel consumes space. The persistent last-action receipt is compact but does not retain past messages. A larger project could use a collapsible event history. This mock review does not establish that any interface choice is optimal for human players.
