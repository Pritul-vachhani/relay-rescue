# Ehab: completed simulated playtest and iteration

> **Mock scenario:** First-person contributions and Ehab’s role are fictional practice narration. Ehab is an AI-simulated persona, not a human participant. Engine checks and Git records are real; no human playtest, peer review, online PR or course submission is asserted.

Date: December 1, 2026. Human participants: **0**. Method: scripted Godot scenarios plus assistant visual inspection. This is a completed mock evaluation, not an unfamiliar-human study. No human timing, ratings, consent or learning outcomes are claimed.

## Persona feedback — fictional dialogue

**Ehab:** “When I cross into the storm, I want to know why my energy changed. The message only says ‘Route updated.’ Did I also rescue the person?”

**My response in the mock scenario:** “I will show the cost actually charged, identify a storm surcharge, confirm the rescue, and explain a refill at base. I will keep the rule calculation in the model so the message cannot use a different cost formula.”

**Ehab, simulated follow-up:** “The receipt now tells me what happened in that turn. I can undo and compare the restored energy and rescue state.”

These statements are authored roleplay, not quotes collected from a person. The corresponding system behaviors below were actually executed.

## Procedure and observed technical results

Run `Godot --script res://tests/ehab_scenarios.gd` from the project directory. The script loads the rendered game, dispatches actions, checks feedback/state, and captures a screenshot. It does not model human cognition.

| Scripted scenario | Before | After |
|---|---|---|
| Map boundary rejection without advancing | Pass | Pass |
| Debris rejection without advancing | Pass | Pass |
| Storm arrival on turn 8 costs three | Pass | Pass |
| Receipt explains actual storm cost | Fail | Pass |
| Receipt confirms survivor collection | Fail | Pass |
| Undo restores turn, energy and rescue together | Pass | Pass |
| Replay does not duplicate survivor | Pass | Pass |
| Receipt fits viewport | Pass | Pass |
| Reference route wins in 18 turns | Pass | Pass |
| Receipt explains base refill | Fail | Pass |
| Deadline ends waiting at base | Pass | Pass |
| Undo recovers deadline loss | Pass | Pass |

Before: **9/12 pass**. After: **12/12 pass**. Original model suite: **47/47 pass**. Existing rendered UI integration check: **zero failures**.

At the storm checkpoint, turn 8 has 14 energy and one survivor. Undo returns to turn 7 with 17 energy and zero survivors. Repeating the move restores the checkpoint. The revised message is: “Spent 3 energy (storm on arrival). Survivor rescued. Route updated.”

## Decision and evaluation

I chose a persistent action receipt instead of transient popups or a long event-history panel. Popups could disappear before inspection; a history panel would crowd this small window. The receipt uses `result.cost` from the model, compares survivor count before/after, and checks whether the destination is base. It adds information without changing movement or energy rules.

The identical 12 checks were run before and after the revision. The three improvements measure message content, not player comprehension. Test assertions were not weakened. The first run intentionally fails the new desired-feedback assertions against the old implementation; it is preserved as evidence, not represented as a passing historical run.

## Evidence and limits

- `evidence/ehab-before.json` and `ehab-before.png`: executed original behavior.
- `evidence/ehab-after.json` and `ehab-after.png`: executed revised behavior.
- `tests/ehab_scenarios.gd`: reproducible scenario definitions.
- Commit `a922b72`: implementation, tests and captured results.

This evaluation supports technical feedback completeness and regression safety. It does not establish usability for an unfamiliar person, better completion time, reduced confusion in a population, enjoyment, or a verified course competency. Fixed routes and a single map also limit generalization. A future real study would require actual participants and observations; none are part of this mock package.
