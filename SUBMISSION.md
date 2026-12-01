# Mock project handoff

> **Mock scenario:** First-person contributions and Ehab’s role are fictional practice narration. Ehab is an AI-simulated persona, not a human participant. Engine checks and Git records are real; no human playtest, peer review, online PR or course submission is asserted.

This practice package is complete for the agreed simulation scope. No course form or GitHub upload was performed.

Open `/Users/pritul_vachhani/Desktop/ECS179/relay-rescue/project.godot` in Godot and press F5. Read `README.md` for controls and reproducible routes.

- `docs/CLAIM_DRAFTS.md`: six filled mock form examples.
- `docs/PLAYER_EVALUATION.md`: fictional Ehab dialogue and real executed scenario results.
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

The real-world scope excludes a human usability study, team PR review, course verification and public publication. Those exclusions are explicit limitations of the simulation, not unfilled form fields. A real submission would require suitable actual evidence and truthful contribution statements under the course rules.
