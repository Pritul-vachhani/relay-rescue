# Six Developed claim drafts — not yet submission-ready

Use the New Competency Claim form supplied by the course: https://forms.gle/kNXhtijZwd2YC8CT9 . Each section below maps to a separate claim. Publish the project and replace relative paths with direct `https://github.com/OWNER/REPO/blob/COMMIT/path` links. No repository URL is available yet. Never submit literal placeholders.

All six claim levels: **Developed**. Existing Mastered competencies do not need re-claiming for the A target. These drafts map to the general course definition; exact competency-specific requirements still need confirmation.

## 1. Debugging and Testing

**Project:** Relay Rescue, standalone turn-based rescue game.

**Where to examine:** `scripts/rescue_model.gd`, `tests/run_tests.gd`, `tests/ui_test.gd`, `evidence/test-results.json`, `evidence/ui-results.json`; add your diagnostic/fix/regression commit.

**What and why:** The project tests a changed gameplay problem: state restoration and arrival-phase hazards in a route-planning game. Tests check invalid actions are atomic, snapshots do not alias mutable state, survivor collection is undone, terminal states recover, and forecast cost uses the arrival turn. The model suite passes 47 checks, with a separate rendered UI integration check. To claim your competency, add the problem you personally investigated, evidence for its cause, your fix, and a regression check that would catch it.

**Individual contribution:** Pending student diagnostic and code/test contribution. Initial implementation and checks were performed by Codex.

**Assistance:** Codex provided the initial model, tests, diagnosis notes and executed checks; disclose any subsequent help specifically.

**Prepared to demonstrate:** Not attested. Select Yes only once you can explain a test's failure condition, reproduce the bug or diagnostic case, and modify the fix.

## 2. Code Standards and Review

**Project:** Relay Rescue.

**Where to examine:** `docs/ENGINEERING.md`, model/UI/log separation, and your actual review discussion plus before/after commit.

**What and why:** The code follows explicit ownership, naming, mutable-state copying and validation rules. Assistant inspection found clipped feedback and a keyboard focus risk, and the implementation was revised and checked. This is existing assisted evidence. Add a review you performed or received, what issue mattered, how your revision addressed it, and verification. A standards list alone is insufficient evidence of applying review.

**Individual contribution:** Pending actual student review and response/change.

**Assistance:** Codex authored the baseline and performed the initial technical review. Do not describe it as a peer's review.

**Prepared to demonstrate:** Not attested; be ready to explain the actual review finding and modified code.

## 3. Versioning and Team Development

**Project:** Relay Rescue development workflow.

**Where to examine:** Pending issue, feature branch commits, PR, real review comments, response and merge. `docs/ENGINEERING.md` provides the procedure, not evidence that it happened.

**What and why:** Describe a real contribution integrated through version control, the collaboration/interface issue it resolved, how review affected the change, and how integration was checked. Include a genuine conflict resolution only if one occurred. Do not claim a local initial commit demonstrates team development.

**Individual contribution:** Pending real student branch/PR/integration work. Confirm whether the instructor requires a teammate for this competency.

**Assistance:** Codex supplied workflow guidance and the project baseline. Name any real collaborators and distinguish their work.

**Prepared to demonstrate:** Not attested; demonstrate the relevant history, diff, review and integration.

## 4. Interaction Design

**Project:** Relay Rescue forecast and recovery interface.

**Where to examine:** `scripts/main.gd`, `evidence/gameplay.png`, `docs/PLAYER_EVALUATION.md`, and actual observation/revision evidence.

**What and why:** The UI presents arrival costs, immediate rejection explanations, persistent energy/turn/rescue state and recoverable undo. The layout revision moved forecasts onto action buttons so feedback remains visible. Add your own observed unfamiliar-user difficulty, design decision, implemented change and check. Source code and assistant inspection do not establish a user tryout.

**Individual contribution:** Pending student-led observation and design revision.

**Assistance:** Codex designed and implemented the initial interface and rendered tests. Identify your own later changes accurately.

**Prepared to demonstrate:** Not attested; show normal use, invalid input, and the observed usability issue and revision.

## 5. Interaction Loops

**Project:** Relay Rescue planning, action, feedback and recovery loop.

**Where to examine:** `rescue_model.gd` action/preview/undo, `main.gd` feedback and status rendering, winning-route demonstration, and your own loop evaluation/change.

**What and why:** The player observes storm timing and energy, chooses an action, sees consequences, revises with undo, and retries after a terminal result. The same rule function drives preview and execution; undo restores all dependent state. Add your own explanation of how a loop adaptation changes player decisions and how you verified that effect, including failure/recovery. A reachable win alone does not prove an effective interaction loop.

**Individual contribution:** Pending student-chosen adaptation and demonstration. Initial loop design was supplied by Codex.

**Assistance:** Codex provided the initial loop, implementation and technical verification.

**Prepared to demonstrate:** Not attested; show a decision-feedback-revision sequence and explain the player's changing information.

## 6. Evaluation and Iteration

**Project:** Relay Rescue evidence-driven revision.

**Where to examine:** `docs/PLAYER_EVALUATION.md`, real anonymous logs/notes, before/after implementation commits, and results. Existing layout screenshots and UI bounds measurement provide a limited technical example.

**What and why:** Assistant inspection observed clipped feedback in the first layout. Costs were moved onto buttons; revised feedback bottom measured 695 within a 760-pixel viewport. That establishes a technical layout correction, not a student-run player evaluation. Perform the proposed evaluation, identify an actual problem, revise it, and repeat the task. Report methods, observations, measured outcomes and remaining limitations honestly.

**Individual contribution:** Pending student-led evaluation, interpretation and iteration.

**Assistance:** Codex provided logging, protocol and the initial layout correction. Participant observations and student evaluation are not yet available.

**Prepared to demonstrate:** Not attested; be ready to trace a real observation to a change and its retest.
