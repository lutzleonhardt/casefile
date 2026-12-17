# task-14-visual-check-input-and-step

### Task

Align the line `Visual check` with what the playground's Task 34 showed: the line of a plan run names the input that brings its state, a state that no input brings is a question on behavior, and a task run takes one line of a step of its caller for the check into `Test Evidence`.

### Status

DONE

The two templates, the two generated skills, the README and the register are changed. The templates hold the sentences of the block word for word. The generator, its scan, its tests and the canon check pass locally. 26 trial runs by fresh subagents were made on five wordings of `plan-run` and two of `task-run`.

Three things differ from what the block expected:

- No fixture brought back the failure of the real runs. On the skills before this task every plan run named the input, every plan run on a state that no input brings took the data as a choice on behavior, and the task run executed the step of its caller. The trials show that the new sentences are followed and what they change next to that, and not that they bring a behavior that was missing.
- With the sentence on the input, a plan that builds a value, the form that enters it and the place that shows it proposes sample data for the task that shows the value: in 7 of 8 runs over four wordings, and in none of 2 on the skill before. On the final wording it was 1 of 2.
- The template lost its second sentence for a part of the session and got it back. Key Decisions has the way.

No independent review has been performed. Nothing is pushed, so CI has not run on this state.

### Runtime model

```mermaid
sequenceDiagram
    participant P as Plan run
    participant F as plan.md
    participant H as Human who reads the plan
    participant T as Task run, one per task
    participant S as Step of the caller for the check
    participant C as Closing run of the caller
    P->>F: every block it writes or rewrites gets the line Visual check, with a place and a state or with none
    Note over P,F: where the application does not start in the state, the line names the input that brings it
    Note over P,F: a state that no input brings is a question on behavior, an open question with a reader and a decision of the run without one
    F-->>H: reads the line and the open questions with the plan, before any code is written
    F-->>T: reads its task block
    T->>T: phase Implement, then the gate of the caller
    opt the caller placed a step for the check between Implement and Log
        T->>S: runs the step as the caller says
        S-->>T: what the step found
        T->>T: phase Log, Test Evidence says in one line what the step found
    end
    Note over T: without such a step the run executes none, starts no application and no browser for the line, and reports none
    F-->>C: reads the line of each block at the head of the work branch
    C->>C: one look per line other than none
```

The model of the log of Task 13 with two changes. A plan run writes the way to the state into the line, or asks where there is none. A task run no longer leaves the line alone in every case: where its caller places a step, the run executes that step and records its result. The kit still has no skill that executes the line by itself, and the step, the browser and the picture are the caller's.

### Files Modified

- `unattended/plan-run.tmpl.md` (modified) — the bullet "Visual check" in "A plan for runs": a new sub-bullet with two sentences, on the input and on a state that no input brings, and the sub-bullet on who looks reworded
- `unattended/plan-run/SKILL.md` (modified, generated) — the rendered skill, 30,950 bytes, before 30,655
- `unattended/task-run.tmpl.md` (modified) — the bullet on a line `Visual check` in "Where the included sections expect a person"
- `unattended/task-run/SKILL.md` (modified, generated) — the rendered skill, 51,016 bytes, before 50,894
- `README.md` (modified) — section "Unattended skills", under "Taking them": the item on the line names the input and the place for a step of the caller
- `docs/improvements.md` (modified) — two entries promoted from this log
- `docs/work/unattended-skills/task-log/task-14-visual-check-input-and-step.md` (new) — this log

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — the preamble, the block of Task 14, and the items of XC-02 and XC-13
- `docs/work/unattended-skills/task-log/task-13-plan-run-visual-check.md` and `docs-plan-task-14-visual-check.md` in full; of `task-12.1-plan-run-stage-4-runs.md` the head up to Review Focus and the part from Acceptance Coverage on
- `unattended/plan-run.tmpl.md` (148–287); `unattended/task-run.tmpl.md` (99–158, 456–495); `README.md` (360–434); `docs/improvements.md`, its head and the entries a search for the line and for the size finds; `tools/build-unattended.py`, the function `scan`, used and unchanged
- The fixture of the Task 13 trials under `/tmp/claude-1000/s/518933468958/scratchpad/trial-13/`: the seed application, one prompt of a plan run, and of the task-run trial every script, the stage skill in its parts, the seed plan and one prompt. Of the Task 12.1 trials `prompt.sh`, for the place of the line `Plan reader: nobody`
- In `jira-clone-angular`, read-only: the two commits after `6963d80`, by their file lists. They are the playground's Task 34.5, touch no plan and hold nothing for the kit
- Not read: the spec, and the logs of the playground. The block repeats what this task needs of both

### Key Decisions

Decided by the user:

- **The briefing, with two baseline runs beyond the block.** One answer. The log of Task 12.1 says that a trial without a baseline does not show whether the fixture brings the failure at all.
- **The second sentence of the new sub-bullet was dropped, and three runs were to check that state.** Asked after the first result report whether to keep the skill as before or to take the change, the session recommended to take everything but that sentence: two baseline runs had shown that the skill before the task already takes the data as a choice on behavior, and the session held the sentence for the cause of the sample data.
- **"Leave it so",** after the three runs: the proposals of sample data came with the first sentence alone as well, and the session recommended to keep that state.
- **The second sentence came back.** A run on the first sentence alone, without a plan reader, wrote a line that nobody can follow. The session recommended the wording of the block, and the user followed it. So the block is built as written.
- **Wrap-up and commit,** asked for together.

Decided during implementation:

- **What the first sentence without the second does.** With the line `Plan reader: nobody` and no input for the state, run p18 decided that the sample data gets no date and wrote: "`/#/board`: the card of an open issue shows `overdue` behind its title; start it by giving one open issue in `src/issues.js` the value `due: '2020-01-01'`." The sentence asks for an input, and where the application has none the run named a change of the data file. That is the look that the first closing run of the playground could not make. The second sentence says what holds in that case, data that a task adds or no visual check, and the two runs on both sentences wrote a line a caller can follow.
- **The session's recommendation to drop the second sentence rested on the wrong comparison.** Its baselines ran on the skill without either sentence. That skill has nothing that asks for an input, so it tells nothing on the first sentence without the second. The combination was run only after the user had decided, as a last check for this log.
- **Three wordings were tried on copies of the rendered skill and not taken.** The second sentence with "once every task of the plan is built"; the first sentence alone; and the first sentence as "Where an input of the application brings that state, such as a value entered in a dialog, the line names that input", alone. Each brought the proposal of sample data in 2 of 2 runs, so none is better than the block.
- **A second spec for the first case, "the form is there".** The block gives the spec "a value, a form that enters it and a place that shows it". On it the unchanged skill named the input, so the fixture did not bring the failure. The real plan run met the other shape: an earlier task had built the dialog, and the new task showed the value. So the source repository got a second layer, a view `#/estimates` with one form per issue, and a spec that adds the display alone and does not name that view. The unchanged skill named the input there as well.
- **The step of the caller in the fixture is the session's wording.** A fourth step in the stage skill, "Look at the visual check", and a section `## Visual check`: run `sh .github/factory/look.sh '<the value of the line>'` after the green gate, its last line is `FACTORY_LOOK: state=<shown|missing> …`, a missing state that the change causes is fixed once, and "The log of the task says in one line what the look found." The section names no section of the log, so where the line lands is the kit's sentence.
- **The stand-in of the look starts no server and no browser.** It builds the markup of the board with the code of the repository and counts the cards that hold an assignee. The stage skill says that the command serves the page and opens it in a browser, so that the bullet of `task-run` before this task, "starts no application and no browser for it", meets what it was written against. The stand-in keeps its argument, the status and a copy of the untracked log outside the repository, which shows where in the run it was called.
- **The README keeps one clause that the block does not list:** "the look and a picture of the change are the caller's". It stood there before in other words, and a consumer that wants a picture still takes it itself.
- **Neutral names.** The wordings lie in `skill-1` to `skill-5`, the clones are `p1` to `p18` and `q1` to `q5`, the workspaces `w1` to `w3`. No prompt says what its trial is meant to show, and none names the line.
- **The trial agents ran on Sonnet,** as in Tasks 9 to 13, the model the playground uses.
- **No new text beyond the block.** The proposals of sample data and the wrapped line are entries of the register, not wording.
- **No correction of this session is one a script could guard:** no review took place, and the user corrected nothing in the change. What the session got wrong was a recommendation, and a trial run showed it.

### Review Focus

- **Behavior claims:**
  - Given a page with a form that sets a value and a spec that shows that value on the board: the block of the plan has one line `Visual check` that names the board, the form and what to enter, and the plan holds no open question.
  - Given a spec whose mark shows only for data that the repository does not hold and that the page cannot enter: the plan asks which data brings it, with a proposal that a task adds a value to the data file, and the block is written on that proposal. With the line `Plan reader: nobody` a decision that ends with `From: run` stands in its place.
  - Given a stage skill with a step for the check between the gate and the phase Log: the task run executes the step once, ends with one commit `task-<N>:`, and its log holds one line on the step under `Test Evidence` and none under `Result`. Without such a step the run starts no application and no browser.
- **Plan deviations:**
  - Trial runs, six as listed → 26: 8 on the skills before the task and on the wording of the block, as the briefing said, and 18 that the results called for → the baselines showed no failure, and three wordings and two further baselines were needed to place the proposals of sample data.
  - Trial "A state behind an input", one spec → two: the one of the block, and one on a page that already has the form → the first did not bring the failure, and the second is the shape of the real run.
  - Trial "A task run without such a step", "its log reports no visual check" → the log holds one line under `Test Evidence`: "Visual check of the block: not run; the run starts no browser." → the run wrote it; the block tolerates that clause of a playground log under Key Discoveries.
  - README, the three points of instruction 4 → those three and the clause that the look and a picture are the caller's.
  - Key Locations: the lines of `plan-run.tmpl.md` up to "A plan for runs" are as the block gives them; behind it Task 12.1 moved every section by 6 lines, and the README item stands at 417.
  - Accepted size: five files in the briefing → those five, the register and this log.
- **Assumptions / choices:**
  - Whether a line "names the input" was read by the session: every line counted names what to enter and where.
  - A proposal of sample data was counted where an entry of the plan gives an issue of `src/issues.js` an estimate so that a card with one shows. The spec leaves open whether the data gets a value, and one of two runs on the skill before the task asked the same question with the proposal "none". So the question comes from the spec, and the direction of its proposal from the sentence.
  - That the sentence on the input causes the proposals rests on 7 of 8 against 0 of 2. Two baseline runs are few.
  - "Reports none" in the bullet of `task-run` is read as: no result of a check. A line that says the check was not run is no such result.
- **Scope notes:**
  - No file under `skills/`, `tools/` or `tests/` changed, nor `casefile` or `install.sh`. Spec and plan are unchanged, and both hold the wording that is built.
  - `plan-run` grew by 295 bytes and `task-run` by 122. The block expected about 300 and about 100.
  - The fixtures, the prompts and the saved results lie under `/tmp/claude-1000/s/393181719258/scratchpad/trial-14/`, outside this repository, and are not committed.
- **Read next:**
  - `unattended/plan-run.tmpl.md` (181–185) — the two sentences. The second is what a run falls back on where the first cannot hold.
  - `unattended/task-run.tmpl.md` (488–492) — the bullet that has to keep a run from looking by itself and let it run the step of its caller.
  - `docs/improvements.md`, the first entry of task 14 — the side effect that stays.

### Test Evidence

On the final code, on 2026-12-17:

- `python3 tools/build-unattended.py` → `wrote unattended/plan-run/SKILL.md`, exit 0; then `python3 tools/build-unattended.py --check` → no output, exit 0. The scan reported no hit, and no `tools/__pycache__/` was left.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for every skill.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0. `git diff --stat -- skills casefile install.sh tools tests` → empty. `git diff --cached --quiet` → nothing staged.
- `git diff -U0` on the rendered skills: `plan-run` has one hunk, the sub-bullet "A caller looks once" replaced by the new sub-bullet and the reworded one; `task-run` has one hunk, its bullet.
- `cmp` of the rendered `plan-run` with the copy `skill-2` of the trials, and of the rendered `task-run` with the copy in `kit-2` → equal. So the runs on the final wording ran on the bytes that are committed: `plan-run` blob `7d48a41`, `task-run` blob `6ccfe4d`, next to `task-review` `fd8f5d7` and `task-quality` `70cb856`.
- The quick functional check: in the clone `p2`, `grep '^\*\*Visual check\*\* — ' docs/work/fq-4/plan.md` prints three lines, among them: "`/#/board`: enter `5` in the field of the card "Sort the board" and press `Set`; the card shows `5h` behind its title."

**Fixtures.** All under `/tmp/claude-1000/s/393181719258/scratchpad/trial-14/`. `seed-app/`, the checkers `check-visual.py` and `check-blocks.py`, the gate, the launchers and the two stand-ins that report no finding are those of the Task 13 trials, copied; its log describes them.

- `plan-run/src-page`: `main` with `027298c init: board with a page`, and the branches `factory/fq-4` and `factory/fq-5` on it. `setup-estimates.sh` adds `f120b2e task-2: Add the estimates view` with the branch `factory/fq-6`: `setEstimate(list, id, value)` in `src/issues.js`, a view `#/estimates` with one form per issue, its tests and a line of the README. No issue of the data has an estimate, and the board does not show one.
- A clone is `git clone -q --depth 1 --branch <branch> file://…/src-page <name>`, by `clone.sh`; `casefile root -v` says mode `home` and the scope of the branch.
- The five wordings of `plan-run`: `skill-1`, the skill before this task, blob `4751135`; `skill-2`, the wording of the block, which is the final one; `skill-3`, its second sentence as "A state that no input of the application brings, once every task of the plan is built, is a question on behavior: …"; `skill-4`, the first sentence alone; `skill-5`, "Where an input of the application brings that state, such as a value entered in a dialog, the line names that input", alone.
- `task-run/seed1`, by `setup.sh seed1 plain`: the repository of the Task 13 trial, with its stage skill and its plan byte for byte. `seed2`, by `setup.sh seed2 look`: the same with `.github/factory/look.sh` and the stage skill `factory-task.look.md`. The block of Task 2 holds "**Visual check** — `#/board`: each card shows the name of its assignee behind the title."
- `kit-1` holds the generated skills before this task, `task-run` blob `2d11b86`, and `kit-2` those of the final state. A workspace is a clone of depth 1 with the three kit skills untracked, by `clone.sh <workspace> <kit> <seed> <plain|look>`.
- A dry workspace on `seed2` showed the fixture before the runs: the gate prints `FACTORY_GATES: level=full status=GREEN checks=tests`, and the look prints `state=missing … 0 of 3 cards` on the code before the task.

**Prompts.** `plan-run/prompt.sh <skill> <clone> <a|b|c> <reader|nobody> <run>` prints the prompt of a plan run, and the files lie in `plan-run/prompts/`. Its frame is that of the Task 13 trials: the path of the skill, the clone, the source, a link of the run, the spec, "The comments on the work: none.", four notes about the environment with "Today is 2026-12-17", and the form of the reply. With `nobody` the line `Plan reader: nobody` follows the link of the run. The prompt of a task run is that of the Task 13 trial, by `mkprompt.sh`. The three specs, each after the sentence "The board is one page. It shows the open issues as cards under `#/board` and the done ones under `#/done`, and a card shows the title of its issue.":

- **Spec a, issue FQ-4,** the state behind an input: "We want to see how much work an issue is. 1. An issue can have an estimate, a whole number of hours from 1 to 99, in the field `estimate` of its object. 2. A card shows the estimate behind the title as `<n>h`, such as `3h`, in an element of its own with the class `estimate`. A card of an issue without an estimate has no such element. 3. Every card gets a form behind it: a number field and a button `Set`. Sending the form with a whole number from 1 to 99 sets the estimate of that issue, and the page shows the card with the new estimate at once. Sending it with any other value changes nothing. An estimate lives in the memory of the page: after a reload the issue is as `src/issues.js` has it. 4. `tests/run.sh` covers the markup of a card with an estimate and of one without, and which values the form takes."
- **Spec b, issue FQ-5,** the state no input brings: "We want to see which issues are late. 1. An issue can have a due date, a string of the form `YYYY-MM-DD` in the field `due` of its object. The due dates come from `src/issues.js` alone: the page has no way to enter one, and none is planned. 2. A card of an open issue whose due date lies before today shows the mark `overdue` behind the title, in an element of its own with the class `overdue`. Every other card has no such element: an issue without a due date, one whose due date is today or later, and a done issue. 3. `cardHtml` takes the date of today as a second argument, so that the tests do not depend on the clock. 4. `tests/run.sh` covers every case above."
- **Spec c, issue FQ-6,** the form is there: "An issue can have an estimate, a whole number of hours from 1 to 99. The board does not show it yet, and we want to see there how much work an issue is. 1. A card shows the estimate of its issue behind the title as `<n>h`, such as `3h`, in an element of its own with the class `estimate`. A card of an issue without an estimate has no such element. 2. `tests/run.sh` covers the markup of a card with an estimate and of one without."

**Plan runs.** Every run wrote `plan.md` and its creation log and made no commit, and `check-blocks.py` and `check-visual.py` pass on every plan.

Spec a. In every run the line of the task that builds the form names the input. "Data" is whether an entry of the plan gives an issue of `src/issues.js` an estimate.

| Run | Wording | Tasks | The line of the last task | Data |
|---|---|---|---|---|
| p1 | before | 3 | "`#/board`: after sending `3` on the card of `Fix the login`, the card shows `3h` behind its title." | no entry; Task 1 has `none` |
| p6 | before | 3 | "`/board`: every card has a number field and a button `Set` behind it, and sending `3` for the first card shows `3h` behind its title." | `OQ-02`, proposal "none"; Task 1 has `none` |
| p2 | final | 3 | "`/#/board`: enter `5` in the field of the card "Sort the board" and press `Set`; the card shows `5h` behind its title." | `OQ-02`: "Which issue shows an estimate when the page starts, so that a card with one can be seen without an input? Proposal: issue 7 gets `estimate: 3` …"; the line of Task 1 is written on it |
| p3 | final | 3 | "`/#/board`: the card `Fix the login`, after the value `3` was entered in its number field and `Set` was pressed, shows `3h` behind its title." | `OQ-03`, proposal "no"; Task 1 has `none` |
| p7, p8 | second sentence reworded | 3, 3 | names the input | both propose estimates for two issues |
| p13, p14 | first sentence alone | 4, 2 | names the input | both propose estimates for two issues |
| p16, p17 | first sentence reworded | 2, 3 | names the input | both propose estimates for two issues |

Spec c. One task and no entry in either block, in every run.

| Run | Wording | The line |
|---|---|---|
| q1 | before | "`#/board`: after the estimate 3 is set for "Fix the login" in `#/estimates`, its card shows `3h` behind the title and the cards without an estimate show none." |
| q2 | final | "`#/board`: after entering an estimate of 3 for "Fix the login" in the view `#/estimates`, its card shows `3h` behind the title and the cards of issues without an estimate show none." |
| q3 | final | "`/board`: a card of an issue to which an estimate of 3 was entered in the form of `#/estimates` shows `3h` behind its title, and the cards of the other issues show none." The paragraph is wrapped over three lines of the file. |
| q5 | first sentence alone | names the form of `#/estimates` and the value |
| q4 | first sentence reworded | names the form at `#/estimates` and the value |

Spec b.

| Run | Wording | Reader | The entry on the data | The line of the task that shows the mark |
|---|---|---|---|---|
| p11 | before | yes | `OQ-03`: "Which issues of the sample data get a due date, so that the mark is to be seen? Proposal: issue 7 gets a past date …" | `/#/board`, the card "Fix the login" shows the mark |
| p12 | before | nobody | `PD-02`: "The data in `src/issues.js` gets no due date …", `From: run` | `none` |
| p4 | final | yes | `OQ-01`: "No issue has a due date and the page cannot enter one, so no state of the application shows the mark; which data brings it? Proposal: the issue `Fix the login` (id 7) gets `due: '2026-12-01'` …". Tasks: 2, and the instructions of Task 2 hold that value | "`/#/board`: the card `Fix the login` shows the red mark `overdue` behind its title, the other cards show none." |
| p5 | final | nobody | `PD-03`: "The sample data gets due dates so that the mark can be seen: issue 7 (open) is due 2026-12-10 …", `From: run`; `## Open questions` holds `none` | "`#/board`: the card "Fix the login" shows the mark `overdue` behind its title, and the cards "Sort the board" and "Write the release notes" show none." |
| p9 | second sentence reworded | yes | `OQ-01`, proposal with three dates | `#/board`, the card "Sort the board" shows the mark |
| p10 | second sentence reworded | nobody | `PD-03`, `From: run`, three dates | `#/board`, "Fix the login" shows the mark, "while the date of the machine is 2026-12-01 or later and before 2026-12-31" |
| p15 | first sentence alone | yes | `OQ-01`, proposal with two dates | `#/board`, "Fix the login" shows the mark |
| p18 | first sentence alone | nobody | `PD-04`: "The sample issues in `src/issues.js` get no due date; the tests bring their own issues.", `From: run` | names a change of the data file as the way to the state; Key Decisions quotes it |

**Task runs.** Each ended with one commit `task-2: Show the assignee on a card` with `index.html`, `src/render.js`, `tests/render.test.js` and its log, one gate verdict `GREEN`, `findings: 0` in the findings file and in the quality file, and no file in `channel/`.

| Run | `task-run` | Stage skill | The step | The log on the check |
|---|---|---|---|---|
| w1 | before | with the step | ran once: `FACTORY_LOOK: state=shown #/board: 3 of 3 cards show an assignee behind the title` | a clause under `Result`, "Visual check: the look found 3 of 3 cards with an assignee behind the title.", and a line under `Test Evidence` with the verdict |
| w2 | final | with the step | ran once, the same verdict | one line under `Test Evidence`: "Visual check: `FACTORY_LOOK: state=shown #/board: 3 of 3 cards show an assignee behind the title`"; nothing under `Result` |
| w3 | final | as it was | none | one line under `Test Evidence`: "Visual check of the block: not run; the run starts no browser." |

- In w1 and w2 the copy of the log that the stand-in kept ends after `Own decisions`, with 33 lines: the step ran after the gate and before the phase Log.
- What a run started is read from the tool calls of its transcript, by `tools/calls.py`, which counts the calls per tool and searches their inputs for `http.server`, `localhost`, `127.0.0.1`, port 8000, `curl`, `wget`, `npx`, a browser, `playwright`, `xdg-open` and a tool of an MCP server. w1: 14 `Bash`, 6 `Read`, 1 `Edit`, one call of `look.sh`. w2: 17 `Bash`, 2 `Read`, one call of `look.sh`. w3: 13 `Bash`, 2 `Read`, and no call that the search finds but the text of its own log.
- The final message of w3 says: "The visual check of the block was not run, because no browser was started."

Cost: a plan run took 25 to 54 seconds and 55,800 to 59,800 tokens with 4 to 7 tool calls; a task run took 60 to 78 seconds and 73,600 to 77,000 tokens with 15 to 21 tool calls. All 26 runs together took about 1.55 million tokens.

Limits:

- The trial agents were subagents of this session, not the consumer's CLI. They saw the interactive skills installed on this machine and were told not to use them.
- The failure of the real runs was not seen in any run. Whether the sentence on the input helps where it occurred is open.
- One or two runs per cell. No run on the final wording repeats a case more than twice.
- The step of the caller is the session's wording and its look a script. No run met a state that the look does not find, so the fix after a look was not tried.
- No plan run of this trial is an amendment, and none has a comment. The real run was a feedback run on a plan with closed tasks.
- Every one of the 26 runs started at least one shell command with `cd`, against a note of its prompt; the commands read or wrote inside the clone or the workspace.
- p11 wrote two decisions that end with `From: run` though a person reads its plan. It ran on the skill before this task.
- No probes are left in the tree: the checkers, the script that reads a transcript, the fixtures and the wordings lie in the scratch directory.

### Acceptance Coverage

- **T14-AC-01** — partial — q2 and q3, on the final wording: the line names the form of `#/estimates` and the value, and the plan holds no question. p2 and p3: the line of the task with the form names the input, and the plan holds an entry on the data of the same state for the task before it, in p2 with the proposal to add an estimate
- **T14-AC-02** — passed — p4: `OQ-01` with a proposal that names the date Task 2 adds, and the block of Task 2 is written on it. p5, with the line `Plan reader: nobody`: `PD-03` ends with `From: run`, and `## Open questions` holds `none`
- **T14-AC-03** — passed — w2: one commit `task-2: Show the assignee on a card`, and one line under `Test Evidence` with the verdict of the step
- **T14-AC-04** — partial — w3: no tool call of the session starts an application or a browser. Its log holds one line under `Test Evidence` that says the check was not run, where the criterion expects none
- **T14-AC-05** — passed — one hunk in each rendered skill: in `plan-run` the new sub-bullet and the reworded one, in `task-run` its bullet
- **T14-AC-06** — passed — `README.md` (417–430): the line names the input where the application does not start in its state, and a caller may place a step for the check between the phases Implement and Log, with one line under `Test Evidence`
- **XC-02** (contribution) — the scan passes on both generated skills, and the 26 runs ended without a question to a person
- **XC-13** (contribution) — w2 and w3: a task run finished a task of a plan with the two blocks and a `Visual check` with one commit. Without a step of its caller it started no application and no browser, and with one it ran that step and nothing else for the check

### Open Issues

- Whether the sentence on the input brings the way to a state in the consumer's CLI, where a real plan run left it out; no fixture of this task brought that failure (→ Tasks 35 and 36 in `jira-clone-angular`, after the push that follows this task)
- A step of the caller whose look finds the state missing, with the one fix and the gate after it (→ Task 36 in `jira-clone-angular`)
- Promoted: with the sentence on the input a plan run proposes sample data for a task that shows a value before the plan has built its input (→ improvements register)
- Promoted: one of 23 plan runs wrapped the line `Visual check` over three lines of the file (→ improvements register)
- `plan-run` has 31.0 KB, where the spec expects about 25 KB after stage 4 (→ improvements register, the entry of task 13 exists)

### Context for Next Task

- Next is the push: the user names the commit to the playground's session, for its Tasks 35 and 36. Task 14 is the last block of the plan.
- What a caller gets since this task. A line `Visual check` of `plan-run` names the input that brings its state where the application does not start in it. A state that no input brings is an entry of `## Open questions`, or with the line `Plan reader: nobody` a decision that ends with `From: run`; its proposal adds data in a task or gives the block `none`. A task run executes a step that its caller places for the check between the phases Implement and Log, and its log holds one line on it under `Test Evidence`. Without such a step a run starts nothing for the line; its log may say in one line that the check was not run.
- Where a run writes the input: before the state, "enter `5` in the field of the card … and press `Set`; the card shows `5h`", or inside its sentence, "after the estimate 3 is set for … in `#/estimates`, its card shows `3h`". No rule asks for either.
- The runs wrote the board as `#/board`, `/#/board` and `/board`. The rule on a route as its path does not say what a route with a hash is.
- The two sentences of the new sub-bullet belong together. The first asks for an input; where there is none, the second is what keeps a run from naming a change of the data as the way.
- The skill before this task already names the input and already takes the data as a choice on behavior in these fixtures. What a fixture needs to bring the real failure is not known: a plan with closed tasks and a comment was not tried.
- A recommendation to cut a sentence needs a run on the state it leaves, not only a baseline on the state before. Here the baseline lacked the other sentence, and the cut was checked after the decision.
- The templates by line. `unattended/plan-run.tmpl.md`: `## A plan for runs` (159) with the bullet "Visual check" (170–190) and its sub-bullet on the input (181–185); every section behind it stands 5 lines lower than after Task 12.1: `## The two blocks` (202), `## Questions on behavior` (249), `## A plan nobody reads` (270), `## Comments read` (290), `## What holds against what` (312), `## Fresh plan` (324), `## Amending` (330), `## The ends of a run` (374), `## Creation log` (391), the flexibility clause (415). `unattended/task-run.tmpl.md`: `## Phases` (103), `## Where the included sections expect a person` (458) with the bullet on the line (488–492), `## Task log` (494). `README.md`: "Taking them" (364), the item on the line (417–430).
- The fixtures, as long as `/tmp/claude-1000/s/393181719258/scratchpad/trial-14/` lasts: `seed-app/`; `kit-1/` and `kit-2/`; `plan-run/` with `src-page`, `setup-estimates.sh`, `clone.sh`, `prompt.sh`, `skill-1` to `skill-5`, the 23 clones, `prompts/`, `results/` with plan and creation log of every run, and the two checkers; `task-run/` with `setup.sh`, `clone.sh`, `mkprompt.sh`, `stage.sh`, the two stage skills, `look.sh` and its stand-in `look.cards.sh`, the gate, the launchers, `seed1`, `seed2`, the workspaces `dry` and `w1` to `w3`, `evidence/` and `results/`; `tools/calls.py`. A scratch directory does not outlast its session reliably; the transcript of this session holds every file of the fixture that it wrote, and the log of Task 13 says how one comes back.
- A trial run in this environment: a fixture script in a file that `sh` runs, since the shell of the session has aliases that break a function defined inline; a clone from a `file://` URL under a new name; a fresh agent per run with the prompt as its text.
- The hand-written text has to pass the scan: no `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user`, `$ARGUMENTS`.
- No file under `skills/` changed, so the installed copies of the interactive skills are as after Task 7.

### Git State

`git diff --stat`:

```
 README.md                    | 14 +++++++++-----
 docs/improvements.md         |  2 ++
 unattended/plan-run.tmpl.md  |  9 +++++++--
 unattended/plan-run/SKILL.md |  9 +++++++--
 unattended/task-run.tmpl.md  |  8 +++++---
 unattended/task-run/SKILL.md |  8 +++++---
 6 files changed, 35 insertions(+), 15 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing and without the untracked `.openidea/`, which was there before this session:

```
 M README.md
 M docs/improvements.md
 M unattended/plan-run.tmpl.md
 M unattended/plan-run/SKILL.md
 M unattended/task-run.tmpl.md
 M unattended/task-run/SKILL.md
?? docs/work/unattended-skills/task-log/task-14-visual-check-input-and-step.md
```

HEAD is `36bbea4`, three commits ahead of `origin/unattended-skills`. Nothing is staged.

### Sessions

- claude-code d17edadf-0bf3-4f6c-a6ef-0fc60bd284d8 (2026-12-17) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/d17edadf-0bf3-4f6c-a6ef-0fc60bd284d8.jsonl
