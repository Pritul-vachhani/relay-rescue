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

## Assistance and contribution

Codex proposed, designed, and implemented the game, tests, and interface revisions. Codex ran the technical checks and carried out the feature branch and merge. Pritul supplied the course criteria, directed the competency goals, edited the scenario reporting and documentation, and prepared the submission.

## Automated evaluation

Ehab was a fictional persona used to frame scripted scenarios. No human playtest or peer review took place as part of this work. The before-and-after runs passed 9 of 12 checks and 12 of 12 checks, respectively. All 47 model checks passed, and the rendered UI check reported no failures.

See the [evaluation report](docs/PLAYER_EVALUATION.md) and [engineering notes](docs/ENGINEERING.md).
