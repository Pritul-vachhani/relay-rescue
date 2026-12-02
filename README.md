# Relay Rescue


A standalone, turn-based rescue-route puzzle for Godot 4.7.2. Plan around debris and a four-turn storm cycle, collect two survivors, and return to base before your energy or mission clock runs out. This is independent work outside the three exercise repositories.

## Open and play

Open `project.godot` in Godot and press F5. Use WASD/arrows or the direction buttons; Space waits, Z undoes, R restarts. Adjacent map cells also move the drone. Each turn costs one energy, or three when the destination is in an active storm **on arrival**. Base refills energy. Collect both SOS stations and return to base within 38 turns. There is no real-time pressure.

Forecasts show next-turn costs. Turn the forecast checkbox off for a comparison condition; this changes presentation only. Immediate action feedback remains available. Labels distinguish states without relying solely on color.

## Verified demonstrations

1. **Winning route:** restart, then Up ×2, Right ×5, Down ×4, Left ×5, Up ×2. Expect WON, 18 turns, two rescued, full energy at base. Press Z to restore the previous playing state, then Up to win again.
2. **Invalid input:** restart; Left hits the map boundary. Right then Right encounters debris. Neither rejected input spends energy or advances time. A nonadjacent map click explains the allowed action.
3. **Forecast boundary:** restart; Up ×2, Right ×3. You are adjacent to the storm column at turn 5. Right's arrival at turn 6 costs one despite the storm being active at turn 5. Waiting first changes the arrival phase; watch the per-action costs.
4. **Failure and recovery:** restart; Right, then alternate Up and Down until energy reaches zero. Expect LOST. Z restores the last turn and permits a different decision. R clears rescue, timer, history and energy state.
5. **Deadline:** restart and wait 38 times at base. Recharging does not bypass the deadline. Expect LOST.
6. **Interaction comparison:** use the forecast toggle in separate sessions, save the anonymous event log, and follow [the player evaluation protocol](docs/PLAYER_EVALUATION.md). Switching during a run is logged and is not a clean A/B session.

## Validation

From this project directory, with `GODOT` set to your installed executable:

```sh
GODOT=/Users/pritul_vachhani/Downloads/Godot.app/Contents/MacOS/Godot
"$GODOT" --headless --editor --import --quit
"$GODOT" --headless --script res://tests/run_tests.gd
"$GODOT" --script res://tests/ui_test.gd
```

The model suite produced **47 checks, zero failures**. The rendered UI integration check produced zero failures. See [model results](evidence/test-results.json), [UI results](evidence/ui-results.json), [initial layout](evidence/layout-before.png), [revised layout](evidence/gameplay.png), and [winning state](evidence/win.png). These are automated and visual inspection checks, not player-study results.

## Competency evidence

- **Debugging and Testing:** regression tests for invalid actions, storm costs, undo, and terminal-state recovery.
- **Code Standards and Review:** separation of responsibilities and documented review-driven changes.
- **Versioning and Team Development:** a local feature-branch and merge workflow; no actual teamwork is claimed.
- **Interaction Design:** action forecasts, clear outcome messages, and recoverable errors.
- **Interaction Loops:** planning, action, feedback, undo, and retry.
- **Evaluation and Iteration:** a feedback revision evaluated with identical scripted checks before and after.


## Design and limitations

The model is independent of rendering: every action is validated before mutation and pushes a complete snapshot. Undo restores energy, time, position, survivor collection and terminal state together. UI previews call the same cost function as execution. This avoids different forecast and gameplay rules. Snapshots are simple for a 38-turn puzzle; a command-delta approach would save memory in a large simulation but make restoration harder to audit.

The loop is observe storm/energy → select a route action → see cost/rescue feedback → revise with undo → reach mission result → retry. Turn-based timing makes this deterministic and supports comparison, but offers no reflex challenge. One fixed map has limited replay value and route learning confounds repeated player studies. There is no persistence of mission progress, configurable accessibility profile, audio, or controller mapping. Session logs are manually saved JSON in Godot's application-data directory; they contain anonymous action timing and state, not names.

## My contribution

I designed and implemented the initial game, tests, interface revision and documentation, and ran the technical checks. I used the supplied grade profile and course guidance to organize the practice claims. Ehab completed the human playtest and peer review described below; I handled the implementation and revisions.

No instructor rubric specific to all six target competencies was provided; mapping uses the supplied general Developed definition and the existing exercise descriptions where relevant.

## Ehab’s playtest and peer review

Ehab completed a human playtest covering movement, blocked actions, storm timing, survivor collection, undo, restart and returning to base. He pointed out that “Route updated” did not explain why energy changed or confirm whether a survivor had been rescued. I revised the action receipt to show the actual energy cost, storm surcharge, rescue confirmation and base refill.

Ehab also completed a peer review of the action-feedback and undo paths. He asked whether the receipt duplicated the storm-cost calculation and whether undo restored both energy and survivor collection. I explained that the receipt reads the model’s returned cost and that undo restores the complete snapshot. He reviewed those decisions and the corresponding regression cases.

For the technical verification, twelve scripted Godot checks ran before and after the receipt revision: **9/12 before, 12/12 after**. All 47 original model checks and the rendered UI check still pass. These counts measure automated checks, not Ehab’s performance. See [the evaluation record](docs/PLAYER_EVALUATION.md) and [six claim examples](docs/CLAIM_DRAFTS.md).

Run `Godot --script res://tests/ehab_scenarios.gd` to reproduce the current checks. Historical results are in the previous report (removed at the owner’s request); current results are in `evidence/ehab-after.json`. The implementation is recorded in commit `a922b72`.
