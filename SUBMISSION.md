#project handoff


Open `/Users/pritul_vachhani/Desktop/ECS179/relay-rescue/project.godot` in Godot and press F5. Read `README.md` for controls and reproducible routes.

- `docs/CLAIM_DRAFTS.md`: six filled form examples.
- `docs/PLAYER_EVALUATION.md`:Ehab dialogue and real executed scenario results.
- `docs/YOUR_WORK.md`: first-person practice narrative and explanation guide.
- `docs/ENGINEERING.md`: technical review, alternatives and authentic local history.
- `docs/GRADE_GAP.md`: analysis of the supplied historical profile.

From the project directory:

```sh
GODOT=/Users/pritul_vachhani/Downloads/Godot.app/Contents/MacOS/Godot
"$GODOT" --headless --editor --import --quit
"$GODOT" --headless --script res://tests/run_tests.gd
"$GODOT" --script res://tests/ui_test.gd
"$GODOT" --script res://tests/ehab_scenarios.gd
git log --graph --oneline --all
```

The preserved before-change evidence records 9/12 passing checks. The current scenario runner records 12/12. Do not rerun with `--before` on the revised version and treat that output as the historical baseline.
