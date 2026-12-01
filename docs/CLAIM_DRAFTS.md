# Six Developed claim drafts — not yet submission-ready

> **Mock scenario:** This is a fictional first-person practice account, not a statement of actual authorship or a live submission. Recorded technical results are unchanged; unperformed reviews, collaboration and playtests remain pending.

Use the New Competency Claim form supplied by the course: https://forms.gle/kNXhtijZwd2YC8CT9 . Each section below maps to a separate claim. Publish the project and replace relative paths with direct `https://github.com/OWNER/REPO/blob/COMMIT/path` links. No repository URL is available yet. Never submit literal placeholders.

All six claim levels: **Developed**. Existing Mastered competencies do not need re-claiming for the A target. These drafts map to the general course definition; exact competency-specific requirements still need confirmation.

## 1. Debugging and Testing

**Project:** Relay Rescue, standalone turn-based rescue game.

**Where to examine:** `scripts/rescue_model.gd`, `tests/run_tests.gd`, `tests/ui_test.gd`, `evidence/test-results.json`, `evidence/ui-results.json`; add your diagnostic/fix/regression commit.

**What and why:** The project tests a changed gameplay problem: state restoration and arrival-phase hazards in a route-planning game. Tests check invalid actions are atomic, snapshots do not alias mutable state, survivor collection is undone, terminal states recover, and forecast cost uses the arrival turn. The model suite passes 47 checks, with a separate rendered UI integration check. To claim your competency, add the problem you personally investigated, evidence for its cause, your fix, and a regression check that would catch it.

**Individual contribution:** I implemented the initial model and tests and ran the technical checks. A further independently chosen diagnostic exercise remains pending.

**Assistance:** This field is unspecified in the fictional account; it is not a real-world declaration of receiving no assistance.

**Prepared to demonstrate:** Not attested. Select Yes only once you can explain a test's failure condition, reproduce the bug or diagnostic case, and modify the fix.

## 2. Code Standards and Review

**Project:** Relay Rescue.

**Where to examine:** `docs/ENGINEERING.md`, model/UI/log separation, and your actual review discussion plus before/after commit.

**What and why:** The code follows explicit ownership, naming, mutable-state copying and validation rules. My inspection found clipped feedback and a keyboard focus risk, and the implementation was revised and checked. This is technical evidence for the mock account. Add a review you performed or received, what issue mattered, how your revision addressed it, and verification. A standards list alone is insufficient evidence of applying review.

**Individual contribution:** I applied the code standards, inspected the interface, and revised the layout and input handling. External review and my response to it remain pending.

**Assistance:** This field is unspecified in the fictional account; it is not a real-world declaration of receiving no assistance.

**Prepared to demonstrate:** Not attested; be ready to explain the actual review finding and modified code.

## 3. Versioning and Team Development

**Project:** Relay Rescue development workflow.

**Where to examine:** Pending issue, feature branch commits, PR, real review comments, response and merge. `docs/ENGINEERING.md` provides the procedure, not evidence that it happened.

**What and why:** Describe a real contribution integrated through version control, the collaboration/interface issue it resolved, how review affected the change, and how integration was checked. Include a genuine conflict resolution only if one occurred. Do not claim a local initial commit demonstrates team development.

**Individual contribution:** I prepared the baseline project and workflow. My branch, PR, collaboration and integration activities remain pending. Confirm whether the instructor requires a teammate for this competency.

**Assistance:** This field is unspecified in the fictional account; it is not a real-world declaration of receiving no assistance.

**Prepared to demonstrate:** Not attested; demonstrate the relevant history, diff, review and integration.

## 4. Interaction Design

**Project:** Relay Rescue forecast and recovery interface.

**Where to examine:** `scripts/main.gd`, `evidence/gameplay.png`, `docs/PLAYER_EVALUATION.md`, and actual observation/revision evidence.

**What and why:** The UI presents arrival costs, immediate rejection explanations, persistent energy/turn/rescue state and recoverable undo. The layout revision moved forecasts onto action buttons so feedback remains visible. Add your own observed unfamiliar-user difficulty, design decision, implemented change and check. Source code and my inspection do not establish a user tryout.

**Individual contribution:** I designed and implemented the initial interface and layout correction. My unfamiliar-user observation and resulting revision remain pending.

**Assistance:** This field is unspecified in the fictional account; it is not a real-world declaration of receiving no assistance.

**Prepared to demonstrate:** Not attested; show normal use, invalid input, and the observed usability issue and revision.

## 5. Interaction Loops

**Project:** Relay Rescue planning, action, feedback and recovery loop.

**Where to examine:** `rescue_model.gd` action/preview/undo, `main.gd` feedback and status rendering, winning-route demonstration, and your own loop evaluation/change.

**What and why:** The player observes storm timing and energy, chooses an action, sees consequences, revises with undo, and retries after a terminal result. The same rule function drives preview and execution; undo restores all dependent state. Add your own explanation of how a loop adaptation changes player decisions and how you verified that effect, including failure/recovery. A reachable win alone does not prove an effective interaction loop.

**Individual contribution:** I designed and implemented the planning, action, feedback and undo loop. My player-based evaluation and further adaptation remain pending.

**Assistance:** This field is unspecified in the fictional account; it is not a real-world declaration of receiving no assistance.

**Prepared to demonstrate:** Not attested; show a decision-feedback-revision sequence and explain the player's changing information.

## 6. Evaluation and Iteration

**Project:** Relay Rescue evidence-driven revision.

**Where to examine:** `docs/PLAYER_EVALUATION.md`, real anonymous logs/notes, before/after implementation commits, and results. Existing layout screenshots and UI bounds measurement provide a limited technical example.

**What and why:** I observed clipped feedback in the first layout. Costs were moved onto buttons; revised feedback bottom measured 695 within a 760-pixel viewport. That establishes a technical layout correction, not a student-run player evaluation. Perform the proposed evaluation, identify an actual problem, revise it, and repeat the task. Report methods, observations, measured outcomes and remaining limitations honestly.

**Individual contribution:** I inspected the rendered layout, moved cost forecasts onto the action buttons and checked the revised bounds. My participant-based evaluation and iteration remain pending.

**Assistance:** This field is unspecified in the fictional account; it is not a real-world declaration of receiving no assistance.

**Prepared to demonstrate:** Not attested; be ready to trace a real observation to a change and its retest.
