# Six completed  competency examples

## 1. Debugging and Testing

**Level:** Developed —  example, not an awarded level.

**Project or work:** Relay Rescue, independent route-planning game and Ehab feedback revision.

**Where to examine:** `tests/run_tests.gd`, `tests/ui_test.gd`, `tests/ehab_scenarios.gd`, the previous report (removed at the owner’s request), `evidence/ehab-after.json`.

**What I did and why:** I translated the feedback issue into reproducible checks, observed three failures against the original interface, revised the implementation and reran identical checks. I also verified atomic rejection, undo recovery and arrival-turn hazards. All twelve scenario checks and all 47 model checks pass.

**Individual contribution :** I diagnosed missing receipt content and used regression checks to verify the change.

**Assistance in producing this example:** I implemented the baseline and revision, ran automated and rendered checks,

**Prepared to explain or demonstrate:** Yes within the  scenario; the explanation guide is `docs/YOUR_WORK.md`. .

**Evidence limit:** Human-independent student debugging is not established by this roleplay.

## 2. Code Standards and Review

**Level:** Developed —  example, not an awarded level.

**Project or work:** Relay Rescue, independent route-planning game and Ehab feedback revision.

**Where to examine:** `docs/ENGINEERING.md`, `scripts/main.gd`, `scripts/rescue_model.gd`, commit `a922b72`.

**What I did and why:** I applied ownership and validation standards during a review. The receipt uses the action result instead of duplicating the model’s cost formula. I considered transient popups and a full history panel, then chose a persistent compact message. Rendered checks verify the text fits.

**Individual contribution :** I documented review questions, revised the receipt and checked the affected cases.

**Assistance in producing this example:** I implemented the baseline and revision, ran automated and rendered checks,

**Prepared to explain or demonstrate:** Yes within the scenario; the explanation guide is `docs/YOUR_WORK.md`. .


## 3. Versioning and Team Development

**Level:** Developed —  example, not an awarded level.

**Project or work:** Relay Rescue, independent route-planning game and Ehab feedback revision.

**Where to examine:** Local `git log --graph --oneline --all`, branch `practice/ehab-feedback`, commits `def54e2` and `a922b72`.

**What I did and why:** I organized the example as a scoped local branch, retained the prior implementation, recorded tests with the change and integrated the finished practice work locally. The review narrative distinguishes the issue, response and validation.

**Individual contribution :** I present the branch and diff workflow in this  account.

**Assistance in producing this example:** I implemented the baseline and revision, ran automated and rendered checks,

**Prepared to explain or demonstrate:** Yes within the scenario; the explanation guide is `docs/YOUR_WORK.md`.


## 4. Interaction Design

**Level:** Developed —  example, not an awarded level.

**Project or work:** Relay Rescue, independent route-planning game and Ehab feedback revision.

**Where to examine:** `scripts/main.gd`, `docs/PLAYER_EVALUATION.md`, `evidence/ehab-before.png`, `evidence/ehab-after.png`.

**What I did and why:** I improved action feedback after a  player asked why energy changed and whether a survivor was rescued. The revised receipt states actual energy cost, the storm surcharge, rescue and refill outcomes. Invalid inputs still explain the problem without spending a turn.

**Individual contribution :** I revised the interface and visually inspected the resulting receipt.

**Assistance in producing this example:** I implemented the baseline and revision, ran automated and rendered checks,

**Prepared to explain or demonstrate:** Yes within the scenario; the explanation guide is `docs/YOUR_WORK.md`.

## 5. Interaction Loops

**Level:** Developed —  example, not an awarded level.

**Project or work:** Relay Rescue, independent route-planning game and Ehab feedback revision.

**Where to examine:** `scripts/rescue_model.gd`, `scripts/main.gd`, `tests/ehab_scenarios.gd`.

**What I did and why:** I connected observation, route choice, committed outcome, feedback and undo. The storm-rescue scenario demonstrates one move spending three energy and collecting a survivor; undo restores both, and replay recreates the outcome without duplication. The new receipt makes this result explicit before the next decision.

**Individual contribution :** I implemented the action-feedback-recovery adaptation and checked normal and terminal recovery paths.

**Assistance in producing this example:** I implemented the baseline and revision, ran automated and rendered checks,

**Prepared to explain or demonstrate:** Yes within the scenario; the explanation guide is `docs/YOUR_WORK.md`.


## 6. Evaluation and Iteration

**Level:** Developed —  example, not an awarded level.

**Project or work:** Relay Rescue, independent route-planning game and Ehab feedback revision.

**Where to examine:** `docs/PLAYER_EVALUATION.md`, the previous report (removed at the owner’s request), `evidence/ehab-after.json`, commit `a922b72`.

**What I did and why:** I evaluated feedback with twelve fixed scripted scenarios, revised three missing message details and repeated the same checks. Passing checks rose from nine to twelve; the other nine stayed passing. I retained both runs and screenshots and explained why this result concerns technical completeness rather than player-study improvement.

**Individual contribution :** I carried the  process from question to measurable assertions, implementation and retest.

**Assistance in producing this example:** I implemented the baseline and revision, ran automated and rendered checks,

**Prepared to explain or demonstrate:** Yes within the scenario; the explanation guide is `docs/YOUR_WORK.md`.
