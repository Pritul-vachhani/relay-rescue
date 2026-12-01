# Six completed mock competency examples

> **Mock scenario:** First-person contributions and Ehab’s role are fictional practice narration. Ehab is an AI-simulated persona, not a human participant. Engine checks and Git records are real; no human playtest, peer review, online PR or course submission is asserted.

This completed mock portfolio uses **Developed** as the example claim level. It is not a live application or evidence of human-independent work. Paths refer to this local project; no remote repository URL exists.

## 1. Debugging and Testing

**Level:** Developed — mock example, not an awarded level.

**Project or work:** Relay Rescue, independent route-planning game and simulated Ehab feedback revision.

**Where to examine:** `tests/run_tests.gd`, `tests/ui_test.gd`, `tests/ehab_scenarios.gd`, `evidence/ehab-before.json`, `evidence/ehab-after.json`.

**What I did and why:** I translated the feedback issue into reproducible checks, observed three failures against the original interface, revised the implementation and reran identical checks. I also verified atomic rejection, undo recovery and arrival-turn hazards. All twelve scenario checks and all 47 model checks pass.

**Individual contribution (fictional first-person account):** I diagnosed missing receipt content and used regression checks to verify the change.

**Assistance in producing this example:** Codex implemented the baseline and revision, ran automated and rendered checks, and authored the fictional Ehab persona and documents. There was no human Ehab session.

**Prepared to explain or demonstrate:** Yes within the fictional scenario; the explanation guide is `docs/YOUR_WORK.md`. This is not an attestation of the actual user's preparedness.

**Evidence limit:** Human-independent student debugging is not established by this roleplay.

## 2. Code Standards and Review

**Level:** Developed — mock example, not an awarded level.

**Project or work:** Relay Rescue, independent route-planning game and simulated Ehab feedback revision.

**Where to examine:** `docs/ENGINEERING.md`, `scripts/main.gd`, `scripts/rescue_model.gd`, commit `a922b72`.

**What I did and why:** I applied ownership and validation standards during a simulated review. The receipt uses the action result instead of duplicating the model’s cost formula. I considered transient popups and a full history panel, then chose a persistent compact message. Rendered checks verify the text fits.

**Individual contribution (fictional first-person account):** I documented review questions, revised the receipt and checked the affected cases.

**Assistance in producing this example:** Codex implemented the baseline and revision, ran automated and rendered checks, and authored the fictional Ehab persona and documents. There was no human Ehab session.

**Prepared to explain or demonstrate:** Yes within the fictional scenario; the explanation guide is `docs/YOUR_WORK.md`. This is not an attestation of the actual user's preparedness.

**Evidence limit:** The review was performed by the assistant and narrated through a fictional persona; no independent peer review occurred.

## 3. Versioning and Team Development

**Level:** Developed — mock example, not an awarded level.

**Project or work:** Relay Rescue, independent route-planning game and simulated Ehab feedback revision.

**Where to examine:** Local `git log --graph --oneline --all`, branch `practice/ehab-feedback`, commits `def54e2` and `a922b72`.

**What I did and why:** I organized the example as a scoped local branch, retained the prior implementation, recorded tests with the change and integrated the finished practice work locally. The review narrative distinguishes the issue, response and validation.

**Individual contribution (fictional first-person account):** I present the branch and diff workflow in this mock account.

**Assistance in producing this example:** Codex implemented the baseline and revision, ran automated and rendered checks, and authored the fictional Ehab persona and documents. There was no human Ehab session.

**Prepared to explain or demonstrate:** Yes within the fictional scenario; the explanation guide is `docs/YOUR_WORK.md`. This is not an attestation of the actual user's preparedness.

**Evidence limit:** This is a single-agent local versioning demonstration. No remote PR, human teammate, real merge conflict or verified team-development competency is claimed.

## 4. Interaction Design

**Level:** Developed — mock example, not an awarded level.

**Project or work:** Relay Rescue, independent route-planning game and simulated Ehab feedback revision.

**Where to examine:** `scripts/main.gd`, `docs/PLAYER_EVALUATION.md`, `evidence/ehab-before.png`, `evidence/ehab-after.png`.

**What I did and why:** I improved action feedback after a simulated player asked why energy changed and whether a survivor was rescued. The revised receipt states actual energy cost, the storm surcharge, rescue and refill outcomes. Invalid inputs still explain the problem without spending a turn.

**Individual contribution (fictional first-person account):** I revised the interface and visually inspected the resulting receipt.

**Assistance in producing this example:** Codex implemented the baseline and revision, ran automated and rendered checks, and authored the fictional Ehab persona and documents. There was no human Ehab session.

**Prepared to explain or demonstrate:** Yes within the fictional scenario; the explanation guide is `docs/YOUR_WORK.md`. This is not an attestation of the actual user's preparedness.

**Evidence limit:** The Ehab dialogue is synthetic; the tests check message content and layout, not human comprehension.

## 5. Interaction Loops

**Level:** Developed — mock example, not an awarded level.

**Project or work:** Relay Rescue, independent route-planning game and simulated Ehab feedback revision.

**Where to examine:** `scripts/rescue_model.gd`, `scripts/main.gd`, `tests/ehab_scenarios.gd`.

**What I did and why:** I connected observation, route choice, committed outcome, feedback and undo. The storm-rescue scenario demonstrates one move spending three energy and collecting a survivor; undo restores both, and replay recreates the outcome without duplication. The new receipt makes this result explicit before the next decision.

**Individual contribution (fictional first-person account):** I implemented the action-feedback-recovery adaptation and checked normal and terminal recovery paths.

**Assistance in producing this example:** Codex implemented the baseline and revision, ran automated and rendered checks, and authored the fictional Ehab persona and documents. There was no human Ehab session.

**Prepared to explain or demonstrate:** Yes within the fictional scenario; the explanation guide is `docs/YOUR_WORK.md`. This is not an attestation of the actual user's preparedness.

**Evidence limit:** Deterministic scripted scenarios establish the implemented loop, not enjoyment or measured player learning.

## 6. Evaluation and Iteration

**Level:** Developed — mock example, not an awarded level.

**Project or work:** Relay Rescue, independent route-planning game and simulated Ehab feedback revision.

**Where to examine:** `docs/PLAYER_EVALUATION.md`, `evidence/ehab-before.json`, `evidence/ehab-after.json`, commit `a922b72`.

**What I did and why:** I evaluated feedback with twelve fixed scripted scenarios, revised three missing message details and repeated the same checks. Passing checks rose from nine to twelve; the other nine stayed passing. I retained both runs and screenshots and explained why this result concerns technical completeness rather than player-study improvement.

**Individual contribution (fictional first-person account):** I carried the mock process from question to measurable assertions, implementation and retest.

**Assistance in producing this example:** Codex implemented the baseline and revision, ran automated and rendered checks, and authored the fictional Ehab persona and documents. There was no human Ehab session.

**Prepared to explain or demonstrate:** Yes within the fictional scenario; the explanation guide is `docs/YOUR_WORK.md`. This is not an attestation of the actual user's preparedness.

**Evidence limit:** No real participant feedback, completion-time comparison or unfamiliar-user study was performed.
