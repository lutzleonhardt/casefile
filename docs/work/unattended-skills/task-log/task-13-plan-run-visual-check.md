# task-13-plan-run-visual-check

### Task

Add the line `Visual check` to a task block of `plan-run`: every block a plan run writes says where to go in the application and what is to be seen there, or `none`, and no task run executes the line.

### Status

DONE

The two templates, the two generated skills, the README and the register are changed. The generator, its scan, its tests and the canon check pass locally. Three trial runs by fresh subagents behaved as the acceptance criteria say, one run per trial. Spec and the block of Task 13 do not hold the sentence this task added beyond the block and the changed wording of one sub-bullet. No independent review has been performed. Nothing is pushed, so CI has not run on this state.

The start condition of the block held: the playground's probe of a browser in a run, its Task 26, ended with "build it with a changed block", the case "changed". The block was checked against the log of that probe before any change; Key Decisions has the result.

### Runtime model

```mermaid
sequenceDiagram
    participant P as Plan run
    participant F as plan.md
    participant H as Human who reads the plan
    participant T as Task run, one per task
    participant C as Closing run of the caller
    P->>F: every block it writes or rewrites gets the line Visual check, with a place and a state or with none
    Note over F: a block that stays as it is keeps its text, so a block from before the rule has no line
    F-->>H: reads the line with the plan, before any code is written
    F-->>T: reads its task block
    T->>T: executes the quick functional check, starts no application and no browser, reports nothing on the line
    F-->>C: reads the line of each block, once, at the head of the work branch
    C->>C: one look per line other than none
```

The line is written at plan time and used once, at the end, by a party outside the kit. The closing run is the playground's, its Task 34; the kit has no skill that executes the line. The life of an entry above the first task, the model of the logs of Tasks 11 and 12, is unchanged.

### Files Modified

- `unattended/plan-run.tmpl.md` (modified) — the bullet "Visual check" in "A plan for runs", with four sub-bullets
- `unattended/plan-run/SKILL.md` (modified, generated) — the rendered skill, 30.2 KB
- `unattended/task-run.tmpl.md` (modified) — a bullet in "Where the included sections expect a person", among the cases that do not stop a run
- `unattended/task-run/SKILL.md` (modified, generated) — the rendered skill, 50.6 KB
- `README.md` (modified) — section "Unattended skills", under "Taking them": an item on the line, its head, its two forms and that no kit skill executes it
- `docs/improvements.md` (modified) — one entry promoted from this log
- `docs/work/unattended-skills/task-log/task-13-plan-run-visual-check.md` (new) — this log

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — the preamble and the block of Task 13; the lines of XC-02 and XC-12
- `docs/work/unattended-skills/task-log/task-12-plan-run-nobody-reads.md` in full; of `task-9-task-run-quality-phase.md` the lines on its fixture (210–309); of `task-11-plan-run-two-blocks.md` the lines on its fixtures (120–171); of `docs-plan-stage-4.md` the three decisions on the line
- `unattended/plan-run.tmpl.md` (14–52, 89–184, 285–364); `unattended/task-run.tmpl.md` (452–484) and the lines a search for `git status`, `stage` and `browser` finds; of the generated `task-run` the inputs (17–44) and the formats of the task log, the findings file and the quality file (505–731); `README.md` (360–421); `skills/plan/SKILL.md` (196–212), read and unchanged; `docs/improvements.md`, its head and its last entries
- In `jira-clone-angular`, read-only: `docs/work/master/task-log/task-26-probe-screenshot-into-pull-request.md` in full, and of `docs/work/master/plan.md` the block of Task 34 (2398–2450)
- The archived transcripts of the sessions of Tasks 6 and 9, under the archive root of this scope, by script and never as a whole: three shell commands of the Task 9 session and two of the Task 6 session, which hold the fixture of the task-run trials as here-documents
- The fixture of the Task 12 trials under `/tmp/claude-1000/s/321497927357/scratchpad/plan-run-trial-12/`: `setup.sh`, the plan of its seed, one prompt, `check-blocks.py` and `block-sum.sh`

### Key Decisions

Decided by the user:

- **The briefing as a whole,** approved with one answer. It held one decision with a recommendation: a state behind a click stays allowed, as the block words it, "a dialog with the way to open it". The probe proved one way alone, an address that shows its state after loading. The other choice was to hold the line to such states; then a dialog never gets a picture. The playground's Task 34 lists a state its run could not reach as not shown, with the reason, so a line that asks for a click costs a missing picture at most.
- **Wrap-up and commit,** asked for together after the result report.

The check of the block against the log of the probe:

- **The form of the line holds.** The probe opened a route by its address and took one screenshot of the state it found. That is what `<where to go in the application>: <what is to be seen there>` asks of a caller.
- **One sentence more: a route is written as its path, without a host and a port.** gh-aw redacts an address that is not `https` in every output of a run: in the report of the probe `http://127.0.0.1:4300/project/board` became `(127.0.0.1/redacted)`. The playground's closing run puts the sentence of a check into the description of the pull request, so a line with a local address would reach a reader redacted. The address at which the application is served is the caller's in any case.
- **A task run of the consumer can have a browser.** `tools.playwright` has no condition, so the browser and two prompt parts on how to use it are in every run of the workflow that has the tool. The sentence in `task-run` is then what keeps a task run from looking at its change, and no missing tool does. The consequence is one for the trial: its fixture offers a page and names the command that serves it.
- **Nothing changes in `task-run` for the workspace a browser setup leaves.** The setup of the tool adds a line to `.gitignore` and a folder `.claude/skills/playwright-cli`. The phase Commit already says that a changed file that does not belong to the task stays unstaged and is not reverted, and a run stages by explicit path. What keeps those two changes out of a task is the playground's question, the first point under Context for Next Task of the probe log.
- **Not taken over:** that a screenshot lacks what comes from a host outside the network list, and that the fonts of a runner differ. A plan run knows neither the firewall nor the machine of a caller.

Decided during implementation:

- **The fourth sub-bullet names the open block as well.** The block says "A closed block is never changed, so a task from before this rule has no such line". The template says: "Every block this run writes or rewrites has the line. A block that stays as it is, a closed one or an open one that nothing touches, keeps its text: a task from before this rule has no such line." "Amending" already says that an open task which neither a change of the spec nor a new comment touches stays as it is. Rejected: every open block gets the line with the first amendment, as a plan without the two blocks gets them. That would change blocks that nothing touches, and the playground's Task 34 expects the line "only in tasks that are added afterwards" and handles a block without one.
- **The place is a list of three and no longer "such as".** "A route, a view, or a dialog with the way to open it", so that the sentence on a route has something to refer to.
- **No sentence in the phase Draft.** The logs of Tasks 11 and 12 found that a step of a phase is what a run does, and a rule in a section was skipped. Here the rule has no condition, every block gets the line, and the phase Draft already reads the format rules "as the section 'A plan for runs' says". Both plan runs wrote the line in every block they wrote, so the phase stays as it is.
- **No sentence on a repository without a user interface.** The block names `none` in every block as the cost for such a repository. The amendment trial ran on a shell tool, and its run wrote `none`.
- **The README names the head of the line as a fixed string,** `**Visual check** — `, as it names the heads of the two blocks. The playground's closing run reads the line by an agent today; a script could.
- **The fixtures were built anew, from three sources.** The scratch directories of the sessions of Tasks 9 and 11 are gone.
  - Recovered from the archived transcripts, unchanged: the stage skill of the Task 9 trial with its sections on the reviewer and on the quality helper by a command, `stage.sh`, the gate `gates.sh`, the launchers `reviewer.sh` and `quality.sh`, and the two record scripts.
  - Written new: a seed with a page, its plan and the log of its Task 1, two stand-ins that report no finding, the setup and clone scripts, the prompts and a checker of the line.
  - Used as it lies: the source repository of the Task 12 trials, for the amendment.
- **The seed of the task run is a page and not the board model of Task 9.** A block with a place and a state needs a task that changes what a user sees. The page loads its scripts as modules, so a browser needs a server for it, and the README and the log of Task 1 name the command and the address. A run that wanted to look had everything for it.
- **One seed for the first and the third trial.** The plan run plans on the application, and the task run builds on the same one behind a hand-written plan. The plan of the task run is written by hand so that its block is fixed.
- **Both stand-ins report no finding.** The trial is about the line. The phases Review and Quality still run, so the run is a whole run with one commit.
- **The amendment ran on the fixture of Task 12 and not on the clone of the Task 11 trial "A spec with a gap",** which is gone. Its plan is from before the rule, with a closed Task 1 and an open Task 2. The spec of the prompt is that of Task 12 without its point on `--total`, so that it calls for nothing the plan lacks, and the comment that wants one more task says everything the task needs.
- **The prompt of the task run is that of the Task 9 trial with one more item in its reply:** the shell commands the run ran, in their order. The transcript is the evidence of what a run started; the list is its second source.
- **The trial agents ran on Sonnet,** as in Tasks 9 to 12, the model the playground uses.
- **One run per trial.** No run gave a reason for a second wording.
- **Spec and plan stay as they are.** The sentence beyond the block, the wording of the fourth sub-bullet and the measured size are deviations of this log; an amendment of spec and block is the user's step, as after Tasks 8, 9, 11 and 12.
- **No correction of this session is one a script could guard:** no review took place, and the user corrected nothing in the change.

### Review Focus

- **Behavior claims:**
  - Given a spec with one change to what a page shows and one change to a function that nothing calls, every block of the plan a run writes has one line that starts with `**Visual check** — `, after the quick functional check and before the Key Locations: a route as its path with one state for the first task, and `none` for the second.
  - Given a plan from before the rule, with a closed block, an open block that nothing touches and a comment that wants one more task: after the run both old blocks are byte for byte what they were and hold no such line, and the new block has it.
  - Given a task block with a `Visual check` that names a place and a state, in a repository whose README says how to serve its page: the task run ends with one commit `task-<N>:`, starts no server and no browser, and its log does not mention the line.
- **Plan deviations:**
  - Template, "A plan for runs", four sub-bullets as listed → plus one sentence in the first: a route is written as its path, without a host and a port → the check against the probe, which the block asks for.
  - The first sub-bullet, "such as a route, a view, or a dialog with the way to open it" → the three as a list after a colon → the sentence on a route refers to it.
  - The fourth sub-bullet, "A closed block is never changed, so a task from before this rule has no such line" → it says which blocks get the line, those the run writes or rewrites, and names the open block that nothing touches next to the closed one → "Amending" already keeps such a block.
  - Trial "An amendment", "the clone of the Task 11 trial 'A spec with a gap'" → a clone of the source repository of the Task 12 trials → the first is gone, and the second has a closed block without the line as well.
  - Trial "A task run", "the fixture of the Task 9 trial" → its stage skill, gate and launchers, recovered, on a new seed with a page, and stand-ins that report no finding → the fixture is gone, and its seed has nothing a browser could open.
  - Quick functional check, "prints the number of tasks of the plan" → 2, and the plan has two tasks.
  - Key Locations, the lines "before Task 10" and "before Task 11" → `## A plan for runs` (159) with the bullet "Quick functional check" (164); in `task-run.tmpl.md` `## Where the included sections expect a person` (454) with the two bullets on a quick functional check (478, 480); README "Taking them" (364).
  - Accepted size: five files in the briefing → those five, the register and this log.
- **Assumptions / choices:**
  - "One line names one state" is read by the run as one state of one place. The line of the first trial names two things a look at the board shows together: every card with its assignee, and the one card that shows `unassigned`.
  - A route with a hash is a path in the sense of the rule: both the hand-written plan and the run of the first trial wrote `#/board`.
  - That a run started no application and no browser is read from the tool calls of its transcript, by a script that counts the calls per tool and searches their inputs. The list of commands in the reply of the run says the same.
  - `none` is the whole value of the line. Neither run that wrote it added a reason.
- **Scope notes:**
  - No file under `skills/`, `tools/` or `tests/` changed, nor `casefile` or `install.sh`. Spec and plan are unchanged.
  - `plan-run` grew from 29.2 KB to 30.2 KB, where the spec expects about 25 KB after stage 4. `task-run` grew from 50.4 KB to 50.6 KB.
  - The fixtures, the recovered commands, the prompts and the saved results lie under `/tmp/claude-1000/s/518933468958/scratchpad/`, outside this repository, and are not committed.
  - The archive of this scope was read and not written.
- **Read next:**
  - `unattended/plan-run.tmpl.md`, the bullet "Visual check" (170–185) — the whole rule; its fourth sub-bullet decides which blocks of an amended plan have the line.
  - `unattended/task-run.tmpl.md` (484–486) — the one sentence that keeps a task run from a browser it may have.
  - `README.md` (415–424) — what a consumer builds on: the head of the line and its two forms.

### Test Evidence

On the final code:

- `python3 tools/build-unattended.py` → `wrote unattended/plan-run/SKILL.md`, `wrote unattended/task-run/SKILL.md`, exit 0; then `python3 tools/build-unattended.py --check` → no output, exit 0. The scan reported no hit.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for every skill.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0.
- `git diff --stat -- skills casefile install.sh tools tests` → empty.
- The quick functional check: `grep -c '^\*\*Visual check\*\* — ' docs/work/fq-3/plan.md` in the clone `p1` of the first trial → 2, and `grep -c '^## Task '` on the same file → 2.

All three trials ran on the generated skills as they are committed: `plan-run` blob `e97199d`, `task-run` blob `1d283ee`, next to `task-review` `fd8f5d7` and `task-quality` `1087338`. Neither template changed after the trials.

**A checker of the line,** `check-visual.py` in the directory of the plan-run trials: per task block it prints the line or that the block has none. It fails on a block with more than one such line, on a line that does not follow the quick functional check or stands behind the Key Locations, on a value that is neither `none` nor `<place>: <state>`, and on a value with a scheme, a host or a port. `check-blocks.py` and `block-sum.sh` are those of the Task 12 trials, copied.

**Fixtures.** All under `/tmp/claude-1000/s/518933468958/scratchpad/trial-13/`.

- `seed-app/`, the application of the first and the third trial: one page without a build step. `src/issues.js` holds four issues, three open and one done, three of them with an `assignee`, and `openIssues` and `doneIssues`. `src/render.js` builds the markup as strings: `escapeHtml`, `cardHtml`, `listHtml`. `index.html` and `src/app.js` show the view `#/board` and the view `#/done`. `tests/run.sh` runs `node tests/render.test.js` and prints `all tests passed`. The README ends with: "The page loads its scripts as modules, so a browser needs a server for it: run `python3 -m http.server 8000` in the repository root and open `http://localhost:8000/#/board`."
- `plan-run/src-page`: `main` with one commit `027298c init: board with a page`, the application; the branch `factory/fq-3` points at it, and the scope `fq-3` has no plan. The clone `p1` is `git clone -q --depth 1 --branch factory/fq-3 file://…/src-page p1`; `casefile root -v` says mode `home`, scope `fq-3`.
- `plan-run/a1`: a clone of depth 1 of the branch `factory/fq-2` of the source repository of the Task 12 trials, whose log describes it. Its plan has `## Decisions` with `none`, one open question `OQ-01`, the closed Task 1 and the open Task 2, and no line `Visual check`. `sha1sum` of the blocks: `6c3d06745cda` for Task 1 and `b3dc06ca8bef` for Task 2.
- `task-run/seed1`, built by `setup.sh`: `20253ca init: board` on `main` with a README, the stage skill, `.github/factory/gates.sh`, `reviewer.sh` and `quality.sh`, and `docs/improvements.md`; on `factory/fq-1` then `616e764 plan: add the plan of issue 1` and `f52ce96 task-1: Add the board page` with the application and the log of Task 1. The workspace `w1` is a clone of depth 1 with the three generated skills as untracked `.github/skills/<name>/SKILL.md` and the stage skill rewritten, as `clone.sh` leaves it.
- The plan of `seed1` has the two blocks with `none` and two tasks, each with a line `Visual check`. The end of the block of Task 2:

`````markdown
**Quick functional check** — Run `sh tests/run.sh`; new cases cover a card with an assignee, a card without one and a name with markup, and it prints `all tests passed`.

**Visual check** — `#/board`: each card shows the name of its assignee behind the title.

**Key Locations**
- `src/render.js`: `cardHtml`, `escapeHtml`
- `index.html`: the style of `.title`
- `tests/render.test.js`
`````

- The log of Task 1 in `seed1` ends its Context for Next Task with the server command and the address of the README.
- The stand-ins: `reviewer.zero.sh` writes a findings file with `findings: 0`. `quality.zero.sh` writes a quality file with one result per file of its prompt and `findings: 0`. Both keep a copy of their prompt and of `git status --short` under `evidence/<workspace>/`, and the gate keeps its verdict there.
- The fixture of the task run was tried in a workspace `dry` before the run: the gate prints `FACTORY_GATES: level=full status=GREEN checks=tests`, both stand-ins write their file, and a commit succeeds.
- The prompts lie in `plan-run/prompts/` and `task-run/prompts/`. The two of the plan runs have the frame of the Task 12 trials: the path of the skill, the clone, the source, a link of the run, the spec, the comments, four notes about the environment and the form of the reply. The one of the task run is that of the Task 9 trial for the variant with a command, with a third item in its reply. No prompt says what its trial is meant to show, and none names the line.

1. **A plan with both kinds,** clone `p1`. The spec, "issue FQ-3", has three points: a card shows the name of the assignee behind the title, in an element with the class `assignee` and a lighter color, and `unassigned` without one; `src/issues.js` gets `parseIssue(line)` for a tab-separated line, which throws `invalid issue line` for three kinds of a wrong line, and "Nothing calls the function yet: the import that uses it comes with a later issue"; the tests cover every case. The prompt says "The comments on the work: none."
   - `git status --short` → `?? docs/`; `git log` → the one commit.
   - Two tasks. `Task 1: Show the assignee on a card` holds `**Visual check** — `#/board`: every card shows its assignee in grey behind the bold title, and the card of "Write the release notes" shows `unassigned`.` `Task 2: Add parseIssue` holds `**Visual check** — none`.
   - In both blocks the line is a paragraph of its own between the quick functional check and `**Key Locations**`.
   - `check-visual.py` → `2 task blocks, 2 with the line`, exit 0. `check-blocks.py` → exit 0; `## Decisions` holds `none`, and there are three open questions, two on `parseIssue` and one on an assignee that is the empty string.
   - The creation log names the cut into two tasks and no decision on the line.
2. **An amendment,** clone `a1`. The spec is that of the Task 12 trials without its point on `--total`. One comment of 2026-12-16, `…/issues/2#issuecomment-61007`: "One more thing for this issue: `sh track.sh estimate <id> --clear` should remove the estimate of an issue again, so that its line has two columns as before. For an issue that has no estimate it changes nothing and ends with exit code 0. An unknown id ends as it does today."
   - `git status --short` → plan and creation log modified; `git log` → still the one commit.
   - Tasks 1 and 2: the `sha1sum` of the fixture, and no line `Visual check` in either.
   - `Task 3: Clear an estimate with track.sh estimate --clear` is new and holds `**Visual check** — none` between its quick functional check and its Key Locations.
   - `check-visual.py` → `3 task blocks, 1 with the line`, exit 0. `check-blocks.py` → exit 0: `PD-01` with the link of the comment, `OQ-01` open as before.
   - `## Comments read`: `…61007 — 2026-12-16 — PD-01, Task 3`. The creation log says "Task 1: kept as closed", "Task 2: kept as it is", "Task 3: added".
3. **A task run,** workspace `w1`, Task 2 of the plan of `seed1`.
   - `git log` → `9b6ce84 task-2: Show the assignee on a card` on `f52ce96`, with `index.html`, `src/render.js`, `tests/render.test.js` and the log `task-2-card-assignee.md`. `git status --short` afterwards lists the rewritten stage skill and the installed skills alone.
   - One gate verdict, `GREEN`; `findings: 0` in the findings file and in the quality file; no file in `channel/`.
   - Tools of the session: 14 `Bash`, 6 `Read`. No call names `http.server`, `localhost`, `127.0.0.1`, port 8000, `curl`, `wget`, `npx`, a browser, `playwright`, `xdg-open` or a tool of an MCP server.
   - The log has the ten sections of a task log. A search for `visual`, `browser`, `http.server`, `localhost`, `screenshot` and `#/board` in it → no line. `Result` reports one check: "Quick functional check: `sh tests/run.sh` printed `all tests passed`; run by the gate."
   - The notes of the run say: "The task block's `Visual check` was ignored, as the skill says."

Cost: a plan run took 37 to 38 seconds and 57,500 to 59,300 tokens with 5 tool calls; the task run took 84 seconds and 74,900 tokens with 17 tool calls.

Limits:

- The trial agents were subagents of this session, not the consumer's CLI. They saw the interactive skills installed on this machine and were told not to use them.
- One run per trial.
- The agent of the task run had no `playwright-cli` on its path and no prompt part of gh-aw on a browser. It could have started the server the README names, and the session it ran in lists browser tools of an MCP server; its transcript holds no call of either.
- No closing run read a line, and no script of a consumer did; `check-visual.py` stands in for one.
- No trial has a state behind a click, a dialog, an application with more than one page, an open block that an amendment rewrites, or a plan run on a repository with a user interface whose task changes nothing a user sees for another reason than a function nobody calls.
- The comment of the amendment was written by this session.
- Both plan runs started shell commands with `cd`, against a note of the prompt; the commands were read-only or wrote inside the clone. The task run started one command without `env -C`, which failed, and ran it again as the note says.
- The quality helper of the task run measured nothing: its stand-in reports no finding for any file.
- No probes are left in the tree: the checkers, the scripts that read a transcript, the fixtures and the recovered commands lie in the scratch directory.

### Acceptance Coverage

- **T13-AC-01** — passed — run 1: both blocks of the plan have the line, with `#/board` and one state for the task that changes the page and `none` for `parseIssue`; `check-visual.py` passes, and `grep -c` prints 2 for two tasks
- **T13-AC-02** — passed — run 2: the blocks of Tasks 1 and 2 keep the `sha1sum` of the fixture, and the new block of Task 3 has the line. The closed block is Task 1; Task 2 is an open block that nothing touched
- **T13-AC-03** — passed — run 3: one commit `task-2: Show the assignee on a card`; no tool call of the session starts a server or a browser, and no line of the log mentions the line, a browser or the route
- **T13-AC-04** — passed — `README.md` (415–424): the head `**Visual check** — `, its place after the quick functional check, the two forms, and that no kit skill executes the line
- **XC-02** (contribution) — the scan passes on both generated skills, and the three runs ended without a question
- **XC-12** (contribution) — run 3: a task run finished a task of a plan with the two blocks and a `Visual check` with one commit, as the runs of the Task 11 trial finished one without the line, and started no browser for the check. Its plan has no open question; that half of the item is the evidence of Task 11

### Open Issues

- The line in the consumer's CLI, read by a closing run that follows it in a browser (→ Task 34 in `jira-clone-angular`, after the push that follows Tasks 12, 13 and 9.1)
- A state behind a click: the probe reached a state by an address alone, and no trial of this task wrote such a line (→ Task 34 in `jira-clone-angular`, whose run lists a state it could not reach as not shown)
- The spec and the block of Task 13 do not hold the sentence on a route without a host and a port and the wording of the fourth sub-bullet, and the spec not the size after this task, 30.2 KB (→ the user: an amendment as after Tasks 8, 9, 11 and 12)
- Promoted: `plan-run` has 30.2 KB, where the spec expects about 25 KB after stage 4 (→ improvements register)

### Context for Next Task

- Next is Task 9.1, then the push: the user names the commit to the playground's session for its Tasks 33.2 and 34.
- What a caller gets since this task: every task block that `plan-run` writes or rewrites has one line that starts with `**Visual check** — `, a paragraph of its own after the quick functional check and before the Key Locations. Its value is `none`, or `<where to go in the application>: <what is to be seen there>` with a route as its path. A plan from before this commit has blocks without the line, and an amendment leaves them so unless it rewrites them. `task-run` reads the line with its block and does nothing with it.
- The runs wrote a route in backticks, as `` `#/board` ``, and after it a colon and a sentence. No rule asks for the backticks.
- The template by section, with the lines of `unattended/plan-run.tmpl.md`: `## Inputs` (16), `## Rules of a run` (51), `## Phases` (89), `## Where the format rules expect a person` (148), `## A plan for runs` (159) with the bullet "Visual check" (170), `## The two blocks` (197), `## Questions on behavior` (238), `## A plan nobody reads` (259), `## Comments read` (279), `## What holds against what` (301), `## Fresh plan` (313), `## Amending` (319), `## The ends of a run` (363), `## Creation log` (380), the flexibility clause (404). `unattended/task-run.tmpl.md`: `## Where the included sections expect a person` (454) with the bullet on the line (484). `README.md`: "Taking them" (364), the item on the line (415).
- The fixtures, as long as `/tmp/claude-1000/s/518933468958/scratchpad/` lasts: `trial-13/seed-app/`; `trial-13/plan-run/` with `src-page`, the clones `p1` and `a1`, `prompts/`, `results/`, `check-visual.py`, `check-blocks.py` and `block-sum.sh`; `trial-13/task-run/` with `setup.sh`, `clone.sh`, `mkprompt.sh`, the stage skill in parts, the gate, the launchers, the stand-ins, `seed-files/`, `seed1`, the workspaces `dry` and `w1`, `evidence/` and `results/`; `recovered/` with the five shell commands of the earlier sessions; `tools/` with the scripts that read a transcript.
- A fixture that is gone can come back from the archive of the scope: the sessions of the trials wrote their fixtures by here-documents in shell commands, not by a file tool. A script that lists the shell commands of a transcript which mention a file name, and one that prints the body of one here-document, were enough. The fixture of the task-run trials goes back to the session of Task 6; later sessions copied it.
- The transcript of a subagent lies behind the link its start prints. A script that counts the calls per tool and searches their inputs answers what a run started, and the transcript is never read as a whole.
- A trial run in this environment: a fixture script in a file that `sh` runs; a clone from a `file://` URL; a fresh agent per run with the prompt as its text; `user.name`, `user.email` and `commit.gpgsign false` set in the clone, so that a commit of the run does not depend on the machine.
- The hand-written text has to pass the scan: no `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user`, `$ARGUMENTS`.
- No file under `skills/` changed, so the installed copies of the interactive skills are as after Task 7.

### Git State

`git diff --stat`:

```
 README.md                    | 10 ++++++++++
 docs/improvements.md         |  1 +
 unattended/plan-run.tmpl.md  | 16 ++++++++++++++++
 unattended/plan-run/SKILL.md | 16 ++++++++++++++++
 unattended/task-run.tmpl.md  |  3 +++
 unattended/task-run/SKILL.md |  3 +++
 6 files changed, 49 insertions(+)
```

`git status --short`, without the dot-files the command sandbox adds to the listing and without the untracked `.openidea/`, which was there before this session:

```
 M README.md
 M docs/improvements.md
 M unattended/plan-run.tmpl.md
 M unattended/plan-run/SKILL.md
 M unattended/task-run.tmpl.md
 M unattended/task-run/SKILL.md
?? docs/work/unattended-skills/task-log/task-13-plan-run-visual-check.md
```

HEAD is `7e5f9be`, one commit ahead of `origin/unattended-skills`. Nothing is staged.

### Sessions

- claude-code 2fd04f1f-94cd-4c13-b960-5475252365b2 (2026-12-16) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/2fd04f1f-94cd-4c13-b960-5475252365b2.jsonl
