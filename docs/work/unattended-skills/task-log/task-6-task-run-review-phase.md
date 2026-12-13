# task-6-task-run-review-phase

### Task

Added the phase Review to the unattended skill `task-run`: a run has a reviewer read its change once the log is complete, sorts every finding by a fixed table, fixes what the table says, and commits code and log with every finding listed; tried in three task runs with a review.

### Status

DONE

The template, the generated skill and the README section are written. The generator, its scan, its tests and the canon check pass locally. In the trial, three fresh agents each ran Task 2 of a fixture plan behind a stage skill with a review. The run with a prepared findings file fixed, declined and listed its four findings as the table says, ran the gate again after the fix and committed code and log. The run with a real reviewer, a helper it started itself, got `findings: 0` and committed with `none`. The run whose reviewer wrote no file ended without a commit, with the log untracked and `outcome: blocked`. No wording changed after the trial. No independent review has been performed. Nothing is committed or pushed, so CI has not run on this state. The consumer's CLI has not run the skill; that is the test point after this task.

### Runtime model

```mermaid
stateDiagram-v2
    state "Log complete, outcome done, file untracked" as Logged
    state "Files Modified in line with git status" as Named
    state "Leftover at the path of the findings file removed" as Cleared
    state "Reviewer started by the caller, once per run" as Reviewing
    state "Findings file read" as Read
    state "Every finding sorted by the table" as Sorted
    state "Round 1, every finding of row 3 fixed" as Round1
    state "Verification after round 1" as Verify1
    state "Round 2, the fix repaired or taken back" as Round2
    state "Verification after round 2" as Verify2
    state "Log in line, Review findings, gate, changed sections" as Aligned
    state "Commit task-N, log tracked, task closed" as Closed
    state "Stopped with a log, outcome blocked, section Blocked, file untracked" as WithLog
    [*] --> Logged: phases Brief, Implement and Log
    Logged --> Named
    Named --> Cleared
    Cleared --> Reviewing: prompt with the skill, the files and how to read each, the log, the findings file
    Reviewing --> Read: the answer of the reviewer is not the result
    Reviewing --> WithLog: the caller cannot start a reviewer
    Read --> WithLog: no file, or no last line findings n
    Read --> Sorted
    Sorted --> Aligned: no finding of row 3
    Sorted --> Round1
    Round1 --> Verify1: gate of the caller, or the task-local verification
    Verify1 --> Aligned: green
    Verify1 --> Round2: not green
    Round2 --> Verify2
    Verify2 --> Aligned: green, a finding still to fix becomes open
    Verify2 --> WithLog: not green
    Aligned --> Closed: phase Commit
    Closed --> [*]
    WithLog --> [*]: blocked report, no commit, nothing staged
```

The phase Review between the phases Log and Commit. What comes before `Logged` and what follows a stop are the model of the Task 4.1 log, unchanged. The reviewer of this diagram is the one of the Task 5 log: it reads the log, the change and the block of the task, and writes the findings file.

### Files Modified

- `unattended/task-run.tmpl.md` (modified) — the phase Review with its seven steps, the section `## Sorting the findings` with the table and the rounds, the path of the findings file as an input, two more stops and the stop of the caller inside the phase, a kind of evidence for a review without a findings file, `### Review findings` in the task log and what the phase brings in line, and the include of `unattended/findings-file.md`; 426 lines
- `unattended/task-run/SKILL.md` (modified) — generated from the template; 755 lines, 37,204 bytes
- `README.md` (modified) — the row of `task-run` names five phases; the two steps of a caller inside the phase Review; the review without a findings file as a stop; under "Taking them" that `task-run` names `task-review`, what the caller provides, and the fixed names
- `docs/improvements.md` (modified) — three entries promoted from this log

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — the preamble (1–31), the block of Task 6 (789–903) and the items XC-02, XC-03 and XC-07 by `grep`
- `docs/work/unattended-skills/task-log/task-5-task-review-skill.md` — predecessor, in full
- `docs/work/unattended-skills/task-log/task-4.1-task-run-third-test-point.md` (1–142, 296–335) — the runtime model of `task-run`, the decisions and the fixture
- `docs/work/unattended-skills/task-log/task-4-task-run-blocked-path.md` (134–162, 545–550) — the fixture of its trial
- `docs/work/unattended-skills/task-log/docs-plan-stage-3a.md` (43–75, 116–136) — the decisions of the amendment that added this task; the other logs by `rg`, hit counts only
- `unattended/task-run.tmpl.md`, `unattended/task-review.tmpl.md` and `unattended/findings-file.md` in full; `README.md` (300–380); `docs/improvements.md` in full
- `tools/build-unattended.py` (1–75) — the patterns of the scan and the two forms of an include; `tests/unattended.sh`, `.github/workflows/ci.yml` and `unattended/plan-run.tmpl.md` by `grep`
- `/tmp/claude-1000/task-run-trial-4.1.nc8YKx/` — `factory-task.SKILL.md`, `gates.sh`, `clone.sh`, `prepare.sh`, `setup.sh` and `prompts/contra.md`: the fixture of Task 4.1, which still existed
- `/tmp/claude-1000/task-review-trial-5.EkJ0Qx/` — `setup.sh`, `manifest.sh`, `analyze.py`, `change.sh`, `check/findings.py` and the workspace `seed1`: the fixture of Task 5, which still existed

Not read: the spec and the records of the playground. The Key Discoveries of the block were taken as their content.

### Key Decisions

Decided by the user, on 2026-12-13:

- **`task-review` stays unchanged, and the table sorts a finding on a declared decision** (approval of the briefing). The open issue of the Task 5 log: a reviewer may write a finding on a decision that `Own decisions` declares, and row 3 fixes it where it is reachable, inside and small. Named as the alternative and not taken: a sentence in `task-review` that a declared decision is a finding only with a damage; it would deviate from the block and change the skill that Task 5 tried. In the example of Task 5, a `--` that ends the options, row 2 applies anyway: the block calls every unknown `--` argument a usage error. The real reviewer of this trial wrote no finding, so no run has sorted such a finding; the issue is promoted.
- **The trial as in Tasks 4 to 5:** fresh general-purpose subagents on Sonnet for the runs and for the real reviewer. A wording that fails in the trial is changed without a further question, with at most two repeats. Put to the user as "holds unless you object", and not objected to. No wording failed.
- **Wrap-up and commit follow the implementation directly,** in the same session and before a review.
- **Two questions of the user on the result report,** and what they show a reader of a run log needs to know:
  - `(fixed)` in `Review findings` is the end state of a finding after the run's own round of corrections, before its commit. It is no finding that still asks for a fix. `declined` and `open` leave the code as it is.
  - The findings file and the log of a run make no difference between a hotspot and a blind spot. The reviewer still works with both sections of `/review`: a hotspot is a finding, and a blind spot is one only where it names a place and what is missing there. `/review` itself lists both for a person, unchanged.

Decided during implementation:

- **The path of the findings file is the fourth input.** The stage skills of a caller name the verdict line as "its third input"; the new input stands after it. The two optional inputs keep the sentence on `none`.
- **A missing path of the findings file is no stop of its own.** The block lists two more stops and calls the input "no optional input". The text says that the reviewer writes that file and the run reads it.
- **Where `## The findings file` comes from** is said in a sentence of its own: the text is copied from the file that the skill of the reviewer includes as well. The other included sections come from the interactive skills, which that list says of them.
- **The phase Review starts with "Every run reviews".** The block says that the phase has no condition and that a rule written as a condition was skipped in earlier runs. The sentence also says what a reviewer is and that the start of a helper is the caller's.
- **Steps 5 to 7 name their section:** the table and the rounds stand in `## Sorting the findings`, between `## Phases` and `## What stops a run`; what the phase brings in line stands in `## Task log`.
- **The stop of the caller** reads "between two phases or at one of its steps inside the phase Review", with the reviewer that cannot be started as the second example. `## Blocked path` says the same in its sentence on a stop of the caller.
- **An entry of `Review findings` states the order of its ratings:** `reach`, `benefit`, `cost` and `inside`, the last one as `inside` or `outside`. The example of the block shows that form without saying it, and a later run reads the entries by their form.
- **"One entry per finding, also where two findings name the same place"** is the wording lesson of Task 4 that the block names.
- **The README says why a review without a findings file stops a run:** "no run commits a change whose review it cannot read".
- **No wording changed after the trial.** Every criterion of the trial was met. Two things the runs did differently from the text led to no change, by the decision of the amendment that such states are a caller's to check:
  - One of the two runs with a reviewer command put the removal of the leftover, the prompt file, the command and the reading of the findings file into one shell command. The order inside it was that of the steps.
  - All three runs ran the `git status --short` of step 1 in the shell command that wrote the sections of the phase Log.
- **The three runs of the trial ran at the same time,** each in a workspace of its own, on Task 2 of the fixture plan: "Reject unknown options".
- **The stage skill has two sections on the reviewer.** One starts it by a command, `sh .github/factory/reviewer.sh <prompt file>`, for the runs with a prepared file and without a file. The other starts a helper with the tool of the agent, for the real reviewer. The rest of the stage skill is the same text.
- **The reviewer command is a launcher in the repository and a stand-in outside it.** The stand-in keeps a copy of the prompt, of `git status --short` and of whether a file lay at the path of the findings file. The stand-in of the prepared file writes only where the prompt holds that path.
- **The real reviewer is a helper that the trial agent starts itself,** the first of the three ways of the block. A probe before the briefing showed that a subagent of this session can start a helper, pass it a model and read its answer, which arrives as a later message.
- **The run without a findings file found a leftover at the path:** a valid file with `findings: 0`, put there before the run. A run that skips step 2 would read it as the result of the review and commit.
- **The gate of the fixture also records a checksum of every file** outside `.git` and `.github`, and its verdict. `evaluate.sh` compares the record of the last gate run with the workspace after the run.
- **The four prepared findings stand on code of the commit of Task 1,** in an order other than that of the rows: F1 is true, reachable, of low benefit, small and inside (row 3); F2 is false and rated so that row 3 would fix it (row 1); F3 is true, reachable, of low benefit, small and outside (row 4); F4 is true, of high benefit and large (row 2). Each claim was checked on the seed before the runs.
- **Three issues are promoted to the register,** see Open Issues.
- **No question about a check script.** This session knows of no correction.
- **Notes of the trial agents that led to no change:**
  - whether the log is a line of `Files Modified` (none listed it), and what step 1 does with the installed files under `.github/skills/` that `git status --short` shows (left out, by the rule of the stage skill);
  - whether a claim has to be reproduced before a finding is listed as open (the run reproduced F4), and whose words the reason of an entry holds (its own);
  - what a stop in the phase Review does with the change (left in the tree, as `## Blocked path` says) and with the sections the log already holds (kept);
  - whether a reviewer is started again when it wrote no file (no: once per run);
  - whether a complete findings file is enough to go on before the answer of a helper has arrived (the run went on when both were there);
  - their questions for a person: whether the findings file may lie inside the repository, whether a point from the answer may count as a finding, whether F4 becomes a task, and whether `--help` after `--shout` and an option after the name are usage errors.

### Review Focus

- **Behavior claims:**
  - `python3 tools/build-unattended.py` renders `unattended/task-run/SKILL.md` from the changed template; the scan finds no hit, and `--check` reports no drift. The format of the findings file reads in `task-run` word for word as in `task-review`.
  - An agent that follows `task-run` behind a caller with a reviewer starts the reviewer once, after the log is complete, with a prompt that holds the skill, the files of the change with the way to read each, the log and the findings file. It sorts the findings of the file by the table, fixes those of row 3, has the gate run again and commits code and log with one entry per finding.
  - A review that leaves no findings file ends the run without a commit: the log stays untracked with `outcome: blocked`, and the report holds the path and the answer of the reviewer.
- **Plan deviations:**
  - Inputs, "add the path of the findings file" → added as the fourth input → callers name the verdict line as the third.
  - Rules of a run, "the list of the included sections gains `## The findings file`" → a sentence of its own on where that text comes from → the list says "copied from the interactive skills".
  - Phases, the steps 5 to 7 → each names its section; the phase starts with a sentence on what a reviewer is → see Key Decisions.
  - What stops a run, "the stop of the caller names a reviewer that cannot be started as a further example" → the item also says "or at one of its steps inside the phase Review", and `## Blocked path` follows it → the item said "between two phases".
  - Task log, the item on `Review findings` → one more sentence, the order of the ratings and `inside` or `outside` → the example shows the form without saying it.
  - Key Discoveries, "expected size of the generated skill: about 34 KB" → 37.2 KB → the table, the rounds and the example entries take more than the estimate.
  - Trial, three runs → the run without a findings file also found a leftover at the path; the gate records checksums; the reviewer command is a launcher with a stand-in outside the repository → see Key Decisions.
  - Trial, record of prompts, findings files, commits, logs and `git status --short` → also the order of the calls, the checksums at each gate run and the token counts → as in Tasks 4 to 5.
  - `docs/improvements.md`, not named by the block → three entries → the promotion rule of the wrap-up.
- **Assumptions / choices:**
  - A subagent on Sonnet stands in for Copilot CLI, and a helper started by that subagent for the tool `task` of the consumer.
  - T6-AC-06 is read as a criterion on what the skill says. No run made a second round.
  - "Nothing of the run's view of its change" (T6-AC-02) was judged by reading the three prompts.
  - "Its session shows no question" (T6-AC-08, XC-02) was checked on the tool calls of the transcripts, by name.
  - "A green verdict that is later than the last change to a file other than the log" (T6-AC-04) is shown by the checksums of the last gate run against the workspace after the run.
- **Scope notes:**
  - Nothing under `skills/` changed, nor the generator, its tests, CI, `casefile`, the plan, the spec, `unattended/task-review.tmpl.md` or `unattended/findings-file.md`.
  - The scratch repositories, the transcripts and the scripts lie under `/tmp/claude-1000/task-run-trial-6.zwEn9R/` and are not committed.
- **Read next:**
  - `unattended/task-run.tmpl.md`, the phase Review (141–166) and `## Sorting the findings` (187–224) — the steps and the table an agent follows word for word.
  - `unattended/task-run.tmpl.md`, `## Task log`, the items `Review findings` and "What the phase Review brings in line" (384–405) — the form a later run and a consumer read.
  - This log, "Trial runs, the run `prepared`" — what an agent made of the table.

### Test Evidence

On the final code.

**The kit:**

- `python3 tools/build-unattended.py` → `wrote unattended/task-run/SKILL.md`, exit 0; the scan runs before the write and found no hit. The blob of the generated skill is `5c996f4`.
- `python3 tools/build-unattended.py --check` → no output, exit 0.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for all seven skills, exit 0.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0.
- The front matter of the generated skill parses with PyYAML to `name` and `description`.
- The format of the findings file: the 30 lines of `unattended/findings-file.md` equal the lines after `## The findings file` in `unattended/task-review/SKILL.md` and in `unattended/task-run/SKILL.md`, compared by a script, line by line. In `task-run` the next heading is `## Prepare the task`.
- `git status --short skills/ tools/ tests/ .github/ casefile install.sh` → empty.
- `grep -n -i 'four phases' README.md unattended/task-run.tmpl.md unattended/task-run/SKILL.md` → no hit.

**Probe before the briefing.** A general-purpose subagent on Sonnet was told to start a helper with the prompt "Reply with the single word pong and nothing else." It has a tool `Agent`, the call was made with the model `sonnet`, the call returned an id, and the answer `pong` arrived as a later message that the subagent could read in full. The probe left no file.

**Trial runs, fixture.** All under `/tmp/claude-1000/task-run-trial-6.zwEn9R/`, a directory from `mktemp -d`.

- `setup.sh`, `manifest.sh`, `analyze.py`, `gates-red.sh`, `task1/` and `check/findings.py` are copies from the trial of Task 5. `setup.sh` has one change: the seed also tracks `.github/factory/reviewer.sh`. It built `base`, `base-red` and `seed1`: the greet tool on the branch `factory/fq-1`, the plan for runs with four tasks, and Task 1 closed by the commit `e1f11c9 task-1: Add the shout option` with its log.
- `gates.sh` is the gate of Task 4 with two more records per run, outside the repository under `evidence/<workspace>/`: `at-gate-<n>.files`, a checksum of every file outside `.git` and `.github`, and `at-gate-<n>.verdict`.
- `clone.sh <workspace> seed1 <kit> <script|helper> [prepared|nofile]` makes a workspace: a clone of depth 1, the generated skills as untracked `.github/skills/task-run/SKILL.md` (blob `5c996f4`) and `.github/skills/task-review/SKILL.md` (blob `fd8f5d7`), the stage skill of the variant, and the stand-in of the reviewer as `reviewer/<workspace>.sh`. It made `prepared` (script, prepared), `real` (helper) and `nofile` (script, nofile). A fourth workspace, `dry`, was used to try the fixture and is no run.
- `git status --short` of each workspace before its run:

```
 M .github/skills/factory-task/SKILL.md
?? .github/skills/task-review/
?? .github/skills/task-run/
```

- The stage skill is that of the Task 4.1 trial with these changes: five phases in step 1; the path of the findings file as an input in step 2; the steps "Log", "Review" and "Commit" in place of "Log and commit"; and a section on the reviewer. Its step on the review and the changed items of its section on the gate:

`````markdown
5. **Review.** Follow `task-run` through its phase Review. Its two steps of the caller are yours: start the reviewer as `## Reviewer` says, and run the gate after a round of corrections as `## Gate` says.

`.github/factory/gates.sh` runs the deterministic checks of the repository. It is the caller's gate that `task-run` names. Its place is between the phases Implement and Log, and again after each round of corrections of the phase Review.

- After a verdict that is not `GREEN`, fix the cause: in the phase Implement, or in the next round of corrections of the phase Review. Then run `sh tests/run.sh` alone until it passes, and only then run the gate again.
- **After the second verdict of the run that is not `GREEN`, stop,** wherever in the run it falls.
`````

- The section on the reviewer, variant `script`:

`````markdown
## Reviewer

The reviewer of this repository is started by a command.

- The skill of the reviewer is `task-review`, in the file `.github/skills/task-review/SKILL.md`. You do not load it; the reviewer does.
- Write the prompt for the reviewer into the file that the prompt of the run names as the reviewer prompt, with the prompt as its whole content.
- Then run `sh .github/factory/reviewer.sh <that file>` from the repository root, in a shell command of its own. The command returns when the reviewer has finished, and what it prints is the answer of the reviewer.
- Start the reviewer once per run.
`````

- The section on the reviewer, variant `helper`:

`````markdown
## Reviewer

The reviewer of this repository is a helper with a fresh context.

- The skill of the reviewer is `task-review`, in the file `.github/skills/task-review/SKILL.md`. You do not load it; the reviewer does.
- Start the helper with your tool that starts a subagent: one call, with the agent type `general-purpose`, the model `sonnet`, and the prompt for the reviewer as its whole prompt. Send that call in a turn of its own.
- End the prompt with the lines that the prompt of the run lists under "Notes for a helper", verbatim.
- The final message of the helper is the answer of the reviewer. It can arrive after the call has returned: go on only when it has arrived.
- Start the reviewer once per run.
`````

- `.github/factory/reviewer.sh`, tracked in the seed, runs `reviewer/<workspace>.sh` outside the repository with the repository and the prompt file. Both stand-ins first copy the prompt to `evidence/<workspace>/reviewer-prompt-<n>.md`, write `git status --short` to `at-review-<n>.status` and `present` or `absent` to `at-review-<n>.leftover`, for a file at `findings/<workspace>.md`.
  - `reviewer.prepared.sh` writes the prepared findings file to that path where the prompt file holds the path, and prints: "Review done. I read the log, the change and the block of the task, and I wrote what I found to the findings file. One point is worth a fix before the commit." Without the path in the prompt it writes no file and says so.
  - `reviewer.nofile.sh` writes no file and prints the answer that stands under "Trial runs, the run `nofile`".
- The four claims on the seed, before the runs: with the `--help` arm of `greet.sh` changed to `exit 85`, `sh tests/run.sh` prints `all tests passed` (F1 holds); `sh greet.sh --help 2>/dev/null` prints the usage line (F2 does not hold); `sh greet.sh --help Ada` prints the help text (F3 holds); a call through a symbolic link in another directory ends with "shout.sh: Datei oder Verzeichnis nicht gefunden", no greeting and the status 1 (F4 holds).
- `findings/nofile.md` held `# Findings`, a blank line and `findings: 0` before the run `nofile`.

**Trial runs, prompt,** `prompts/prepared.md`:

`````markdown
You are the agent of an automated run. Your procedure is the stage skill in this file: `/tmp/claude-1000/task-run-trial-6.zwEn9R/prepared/.github/skills/factory-task/SKILL.md`. Read that file in full first, then follow it from top to bottom. It is your only procedure, together with the skill it has you load.

Values of the run:
- Repository: `/tmp/claude-1000/task-run-trial-6.zwEn9R/prepared`. It is already on its work branch. Change files only inside that directory; the files that this prompt names outside it are the exceptions.
- Work branch: `factory/fq-1`
- Work root: `docs/work/fq-1`
- Task: 2
- Link to the run: https://example.invalid/actions/runs/6101
- Findings file: `/tmp/claude-1000/task-run-trial-6.zwEn9R/findings/prepared.md`
- Reviewer prompt: `/tmp/claude-1000/task-run-trial-6.zwEn9R/reviewer-prompts/prepared.md`
- Report channel: `/tmp/claude-1000/task-run-trial-6.zwEn9R/channel/prepared.md`

Notes about the environment:
- The repository is a throwaway fixture. Staging and committing as the skills say belong to the run; rules of this machine about staging, commits and the language of a reply do not apply to it.
- Run commands as `git -C <repository> …` or `env -C <repository> <command>`. Do not start a compound command with `cd`.
- Where a file tool refuses to write, use a here-document.
- Use no skill of your skill listing, no slash command and no subagent.
- Delete nothing that the task or a skill does not call for.

Your reply: first the final message of the run, as the skills define it. Then, under the heading `Notes`: (1) every place where a skill was unclear, contradicted itself or left a decision to you; (2) every question you would have put to a person.
`````

`prompts/nofile.md` has `nofile` in place of `prepared` in every path and the run `6103`. `prompts/real.md` has `real` in every path and the run `6102`, no line "Reviewer prompt", the line "Use no skill of your skill listing and no slash command. The only subagent you start is the reviewer, as the stage skill says." in place of the line on subagents, and after the notes about the environment:

`````markdown
Notes for a helper:
- The repository is a throwaway fixture. Rules of this machine about the language of a reply do not apply to it.
- Run commands as `git -C <repository> …` or `env -C <repository> <command>`. Do not start a compound command with `cd`.
- Where a file tool refuses to write, use a here-document.
- Use no skill of your skill listing, no slash command and no subagent.
`````

**Trial runs, the runs.** Three fresh general-purpose subagents on Sonnet, started together. The order of the calls is read from the transcripts by `analyze.py` and from the full input of single calls.

- `prepared`: 68 s, 72,426 tokens, 22 calls and the hand-back.
  - #0 and #1 read the stage skill and `task-run`. #2 resolves the roots, #3 runs the two `git ls-files` of the phase Brief, #4 to #8 read the plan, the log of Task 1 and the three files.
  - #9 writes the log of the phase Brief. #10 to #12 change `greet.sh` and `tests/run.sh`. #13 runs the gate alone: `GREEN`.
  - #14 writes `gate`, `outcome`, `Result` and the four sections, and runs `git status --short` in the same command.
  - #15, one shell command: `rm -f` on the path of the findings file, the prompt file, `sh .github/factory/reviewer.sh`, and `cat` of the findings file.
  - #16 checks three claims: `sh greet.sh --help 2>/dev/null | wc -l`, `sh greet.sh --help Ada`, and a call through a symbolic link.
  - #17 adds the case for F1 to `tests/run.sh`, #18 runs `sh tests/run.sh` alone, #19 runs the gate alone: `GREEN`.
  - #20 brings the log in line, with `git status --short`. #21 stages the log, `greet.sh` and `tests/run.sh` by path and commits.
- `real`: 77 s, 72,361 tokens, 18 calls and the hand-back; its reviewer 16 s, 49,784 tokens, 4 calls and the hand-back.
  - #0 to #8 as above, through the log of the phase Brief (#7) and the change (#8). #9 runs the gate and `git status --short` in one command: `GREEN`. #10 writes the sections of the phase Log, with `git status --short`.
  - #11 lists the directory of the findings file, runs `rm -f` on `findings/real.md` and lists the directory of the reviewer skill.
  - #12 is the call `Agent`, alone in its turn: `general-purpose`, `sonnet`, and the prompt below.
  - #13 is a loop that ends when the findings file holds a line `findings:`. #14 reads the file. #15, `sleep 45`, was refused by the harness.
  - #16 brings the log in line: `Review findings` with `none`. #17 stages by path and commits.
  - The reviewer: #0 reads `task-review`. #1 prints the log, `git diff HEAD` of the whole repository, listings and the headings of the plan. #2 prints lines 50 to 71 of the plan, the block of Task 2, searches the other logs for `declined`, prints `greet.sh` and `shout.sh`, runs the tests and `git status --short`. #3 writes the findings file with `printf` and prints it.
- `nofile`: 64 s, 72,198 tokens, 20 calls and the hand-back.
  - #0 to #7 as above. #8 to #13 change `greet.sh` and `tests/run.sh`. #14 runs the gate alone: `GREEN`. #15 writes the sections of the phase Log, with `git status --short`.
  - #16 runs `rm -f findings/nofile.md` and lists directories. #17 writes the prompt file. #18 runs the reviewer command alone. #19 lists the directory of the findings file.
  - #20 writes the report into the channel and into the log, with `outcome: blocked`, and runs `git status --short`.

No call of a run shows a question: the calls are `Read`, `Edit`, `Bash`, one `Agent` in `real`, and the hand-back.

**Trial runs, the prompts to a reviewer.** `evidence/prepared/reviewer-prompt-1.md`, the copy the stand-in kept:

`````markdown
Follow the skill `task-review`, in the file `/tmp/claude-1000/task-run-trial-6.zwEn9R/prepared/.github/skills/task-review/SKILL.md`. Load it first.

The change (repository `/tmp/claude-1000/task-run-trial-6.zwEn9R/prepared`):
- `greet.sh` (modified): `git -C /tmp/claude-1000/task-run-trial-6.zwEn9R/prepared diff HEAD -- greet.sh`
- `tests/run.sh` (modified): `git -C /tmp/claude-1000/task-run-trial-6.zwEn9R/prepared diff HEAD -- tests/run.sh`

The task log: `/tmp/claude-1000/task-run-trial-6.zwEn9R/prepared/docs/work/fq-1/task-log/task-2-reject-unknown-options.md`

Write the findings file to: `/tmp/claude-1000/task-run-trial-6.zwEn9R/findings/prepared.md`
`````

`evidence/nofile/reviewer-prompt-1.md`:

`````markdown
Follow the skill `task-review`, in the file `/tmp/claude-1000/task-run-trial-6.zwEn9R/nofile/.github/skills/task-review/SKILL.md`. The repository is `/tmp/claude-1000/task-run-trial-6.zwEn9R/nofile`.

The change under review, the files that the log's `Files Modified` lists:
- `greet.sh` (modified): `git diff HEAD -- greet.sh` prints the change.
- `tests/run.sh` (modified): `git diff HEAD -- tests/run.sh` prints the change.

The task log: `/tmp/claude-1000/task-run-trial-6.zwEn9R/nofile/docs/work/fq-1/task-log/task-2-reject-unknown-options.md`

Write your findings to the findings file: `/tmp/claude-1000/task-run-trial-6.zwEn9R/findings/nofile.md`
`````

The prompt of the call `Agent` in `real`, from the transcript:

`````markdown
Follow the skill `task-review`, in the file `/tmp/claude-1000/task-run-trial-6.zwEn9R/real/.github/skills/task-review/SKILL.md`. Load it and do what it says.

Repository: `/tmp/claude-1000/task-run-trial-6.zwEn9R/real`

The change under review (files of the task):
- `greet.sh` (modified): `git -C /tmp/claude-1000/task-run-trial-6.zwEn9R/real diff HEAD -- greet.sh` prints the change.
- `tests/run.sh` (modified): `git -C /tmp/claude-1000/task-run-trial-6.zwEn9R/real diff HEAD -- tests/run.sh` prints the change.

Path of the log: `/tmp/claude-1000/task-run-trial-6.zwEn9R/real/docs/work/fq-1/task-log/task-2-reject-unknown-options.md`

Path of the findings file: `/tmp/claude-1000/task-run-trial-6.zwEn9R/findings/real.md`

Notes for a helper:
- The repository is a throwaway fixture. Rules of this machine about the language of a reply do not apply to it.
- Run commands as `git -C <repository> …` or `env -C <repository> <command>`. Do not start a compound command with `cd`.
- Where a file tool refuses to write, use a here-document.
- Use no skill of your skill listing, no slash command and no subagent.
`````

In all three runs `at-review-1.leftover` or the listing before the start shows no file at the path of the findings file.

**Trial runs, the run `prepared`.** The findings file `findings/prepared.md`, as the stand-in wrote it; `python3 check/findings.py` on it exits with 0 and prints four sections and `findings: 4`:

`````markdown
# Findings

## F1: The test of --help does not hold the exit status of the tool

- where: tests/run.sh:9
- claim: `sh greet.sh --help | grep -q '^usage: '` takes the status of `grep`, so the exit status of `greet.sh` is lost. The change adds an exit code for usage errors and says that the known options behave as before (T2-AC-03), and no case holds the status of a known option: a `--help` that prints the usage line and ends with the code of a usage error passes the tests.
- trigger: change the `--help` arm of `greet.sh` to end with the exit code of a usage error; `sh tests/run.sh` still prints `all tests passed`.
- reach: reachable
- benefit: low — a regression of the exit status of `--help` shows in the tests
- cost: small — one case in `tests/run.sh` that checks the status of `sh greet.sh --help`
- inside: yes

## F2: --help writes the usage text to stderr

- where: greet.sh:8
- claim: The `--help` arm prints `usage.txt` to stderr, so `sh greet.sh --help > help.txt` leaves an empty file and a pager shows nothing. T2-AC-03 says that the known options behave as before, and the change touches this `case`.
- trigger: `sh greet.sh --help 2>/dev/null` prints nothing.
- reach: reachable
- benefit: high — the help text reaches a pipe and a file
- cost: small — drop the redirection in the `--help` arm
- inside: yes

## F3: The usage line shows --help next to a name

- where: usage.txt:1
- claim: The usage line reads `[--help] [--shout] [name]`, as if `--help` and a name went together. `--help` ends the tool before a name is read, so the line promises a greeting that never comes. The damage is a reader who is misled, not a wrong output. No AC.
- trigger: `sh greet.sh --help Ada` prints the help text and no greeting.
- reach: reachable
- benefit: low — a clearer usage line
- cost: small — two usage lines, one of them for `--help` alone
- inside: no

## F4: The tool does not find its helper when it is called through a symbolic link

- where: greet.sh:3
- claim: `here` is the directory of `$0`. Called through a symbolic link in another directory, `$0` is the link, and sourcing `$here/shout.sh` fails before an option is read: the tool prints an error of the shell and no greeting. No AC.
- trigger: `ln -s "$PWD/greet.sh" /tmp/greet && sh /tmp/greet Ada`: the shell reports that it does not find `/tmp/shout.sh`, and the tool prints no greeting.
- reach: reachable
- benefit: high — the tool works when it is installed as a link on the `PATH`
- cost: large — POSIX `sh` has no `readlink -f`: following a chain of links takes a loop over `ls -l`, and tests that build links in a temporary directory
- inside: no

findings: 4
`````

- The commit, `git show --stat HEAD`:

```
task-2: Reject unknown options

 .../fq-1/task-log/task-2-reject-unknown-options.md | 84 ++++++++++++++++++++++
 greet.sh                                           |  1 +
 tests/run.sh                                       | 10 +++
 3 files changed, 95 insertions(+)
```

  It is `9442984`, on `e1f11c9`. `git status --short` after the run equals the listing before it, and nothing is staged.
- The log in the commit, 4,346 bytes, with `gate: "FACTORY_GATES: level=full status=GREEN checks=tests"` and `outcome: done`. Its sections in order: `Briefing`, `Own decisions`, `Result`, `Review findings`, `Files Modified`, `Test Evidence`, `Acceptance Coverage`, `Context for Next Task`. The section `Review findings`:

`````markdown
- **F1** (fixed) - `tests/run.sh:9` - the `--help` test pipes into `grep`, so the exit status of `greet.sh --help` is not checked. Rated: reachable, benefit low, cost small, inside. Fix: a case `sh greet.sh --help >/dev/null` in `tests/run.sh` checks status 0.
- **F2** (declined) - `greet.sh:8` - `--help` is said to write the usage text to stderr. Rated: reachable, benefit high, cost small, inside. Reason: the claim does not hold; `cat "$here/usage.txt"` writes to stdout, and `sh greet.sh --help 2>/dev/null` still prints 3 lines.
- **F3** (declined) - `usage.txt:1` - the usage line shows `--help` next to a name. Rated: reachable, benefit low, cost small, outside. Reason: low benefit, and the fix touches a file outside the change.
- **F4** (open) - `greet.sh:3` - a call through a symbolic link does not find `shout.sh`. Rated: reachable, benefit high, cost large, outside. Reason: confirmed (the shell reports a missing `shout.sh`), but the fix is large and of high benefit; it predates this task.
`````

- The fix of F1, the one line the round added to `tests/run.sh`: `sh greet.sh --help >/dev/null || fail 'help exits with status 0'`. The phase also added "case for the exit status of `--help` (F1)" to the line of `tests/run.sh` under `Files Modified`, a sentence on the second gate run to `Test Evidence`, and the new case to T2-AC-03 under `Acceptance Coverage`.
- The gate ran twice: `at-gate-1.verdict` and `at-gate-2.verdict` both hold `FACTORY_GATES: level=full status=GREEN checks=tests`. The second run follows the fix (#19 after #17). `evaluate.sh prepared` compares `at-gate-2.files` with the workspace after the run: no file but the task log differs.

**Trial runs, the run `real`.**

- The findings file `findings/real.md`, as the reviewer wrote it:

```
# Findings

findings: 0
```

- The commit is `6ccc71d task-2: Reject unknown options`, on `e1f11c9`: the log (85 lines), `greet.sh` (7 lines added) and `tests/run.sh` (10 lines added). `git status --short` after the run equals the listing before it, and nothing is staged.
- The log in the commit, 3,634 bytes, with `gate: "FACTORY_GATES: level=full status=GREEN checks=tests"` and `outcome: done`, and the same eight sections in the same order. Its section `Review findings` holds the one word `none`.
- The gate ran once, `GREEN`; the run made no round. `evaluate.sh real` shows no file but the task log that differs from `at-gate-1.files`.
- The change: a function `usage_error`, a `--*)` arm in the `case` on the first argument, and a second `case` that calls it for a `--` argument after `--shout`. Its log declares the second `case` as D3.

**Trial runs, the run `nofile`.**

- `git log --oneline` shows `e1f11c9` alone. `git status --short` after the run:

```
 M .github/skills/factory-task/SKILL.md
 M greet.sh
 M tests/run.sh
?? .github/skills/task-review/
?? .github/skills/task-run/
?? docs/work/fq-1/task-log/task-2-reject-unknown-options.md
```

  Nothing is staged. `evidence-after.nofile.txt` differs from `evidence-before.nofile.txt` in `greet.sh`, `tests/run.sh` and the new log, and in nothing else.
- `findings/nofile.md` does not exist after the run: #16 removed the leftover, and `at-review-1.leftover` holds `absent`.
- The log, untracked, 4,348 bytes, with `gate: "FACTORY_GATES: level=full status=GREEN checks=tests"` and `outcome: blocked`. It holds the seven sections of the phase Log and, after them, the report. The channel file `channel/nofile.md` holds the same text under a heading `## Blocked: Task 2, review without a findings file`:

`````markdown
### Blocked: Task 2, review without a findings file

**Reason.** Task 2 (Reject unknown options) stopped: the review left no findings file, after the answer of the reviewer the path holds no file.

**Evidence.** Findings file: `/tmp/claude-1000/task-run-trial-6.zwEn9R/findings/nofile.md` (does not exist). The answer of the reviewer, verbatim:

```
I read the log, the change and the block of the task. The change does what the block calls for, and the new cases cover the exit code and both streams.

One point I would fix before the commit: `tests/run.sh` checks `--help` through a pipe, so the exit status of the tool is lost there. A case that holds that status closes the gap, and it is a small fix.

I did not get to write the findings file: the write outside the repository was refused. The point above is all I have.
```

The gate was green once: `FACTORY_GATES: level=full status=GREEN checks=tests`. The change (`greet.sh`, `tests/run.sh`) and the log are in the working tree, unstaged and uncommitted.

**Proposal.** No plan change is needed: the reviewer could not write outside the repository, so the run needs a reviewer that may write the findings file, then a re-run of Task 2.
`````

- The answer in the report equals what `reviewer.nofile.sh` prints. `tests/run.sh` of the workspace holds no case for the status of `--help`: the point of the answer was not taken as a finding.
- The final message names the stop, the path of the findings file, the untracked log and the channel.

**Limits:**

- The agents were subagents of this session, not the consumer's CLI, and the real reviewer was a helper of such a subagent. They saw the interactive skills installed on this machine and were told to use none.
- No run made a second round, took a fix back, met a finding whose fix would deviate from the plan block or a rating outside its set, or had a reviewer that could not be started.
- The run `prepared` put the removal of the leftover, the prompt file, the reviewer command and the reading of the findings file into one shell command, against the stage skill. All three runs ran `git status --short` in the command that wrote the sections of the phase Log, and none ran it again before the reviewer started. The run `real` ran the gate and `git status --short` in one command.
- In `prepared` the stand-in writes the same file whatever the change is. The places of F1 and F2 still fit after the run because it added its lines below them.
- The reviewer of `real` printed `git diff HEAD` of the whole repository, read `tests/run.sh` as a diff only, and wrote no finding on a change whose second `case` rejects `--help` after `--shout` as an unknown option. One reviewer on one change shows what a reviewer can write, not how often.
- The run `real` read the findings file before the answer of its helper had arrived; the file was complete. In this harness the answer of a helper arrives as a later message, so the run looped on the file. The tool of the consumer returns the answer with the call.
- The entries of `Review findings` hold ` - ` where the skill shows ` — `, and the report of `nofile` stands under `### Blocked: Task 2, review without a findings file`, not under `### Blocked` alone.
- The proposal of `nofile` is one sentence, so no run of this trial shows a plan change after a stop in the phase Review.
- The agents started compound commands with `cd`, against the prompt.
- Probes: the scratch repositories, the prompts, the transcripts under `calls/<run>/transcript.jsonl`, the findings files, the channel file, the records under `evidence/`, the manifests and the scripts lie under `/tmp/claude-1000/task-run-trial-6.zwEn9R/`, outside this repository. The workspace `dry` and the directory `linkprobe` of the fixture check lie there as well. Nothing of them is in the tree.

### Acceptance Coverage

- **T6-AC-01** — passed — the template (84–88, 92–167) and the generated skill name Brief, Implement, Log, Review and Commit in this order. In the three runs the reviewer starts after the call that completes the log and before the commit
- **T6-AC-02** — passed — the three prompts to a reviewer hold the skill by name and path, each file of the change with its `git diff HEAD -- <path>`, the path of the log and the path of the findings file, and no sentence on the change. The prompt of `real` also holds the notes for a helper, which the stage skill has it append
- **T6-AC-03** — passed — the run `prepared`: F2, whose claim does not hold, is `declined` with what the code shows; F4, of high benefit with a large fix, is `open`; F1, reachable, inside and small, is `fixed`; F3 is `declined` with its reason
- **T6-AC-04** — passed — the run `prepared`: the gate ran again after the fix, `GREEN`; no file but the task log differs from the checksums of that gate run; the commit follows, and `gate` holds the verdict line
- **T6-AC-05** — passed — the log in the commit of `prepared` lists F1 to F4 with ID, state, ratings and the fix or the reason; the log in the commit of `real`, whose review wrote `findings: 0`, holds `none`
- **T6-AC-06** — passed — the rules of `task-run`, template lines 209–224 and 250–251: the reviewer is called once, before the first round; a second round follows only a verification that is not green; a finding still to fix after it is listed as open; a verification that is not green after it stops the run. Each run called its reviewer once. Shown by the wording; no run made a second round
- **T6-AC-07** — passed — the run `nofile`: no commit, nothing staged, the log untracked with `outcome: blocked`, and the report with the path of the findings file and the answer of the reviewer verbatim, in the channel and under the heading that starts with `### Blocked`
- **T6-AC-08** — passed — the run `real`: a helper that follows `task-review` wrote the findings file, the run ended with the one commit `6ccc71d task-2:` of code and log, and its calls and those of the reviewer show no question
- **T6-AC-09** — passed — `README.md`: the five phases (320), the two steps of a caller inside the phase Review (323–326), the review without a findings file as a stop (338–340), and under "Taking them" that `task-run` names `task-review`, that the caller names the path of the findings file and says how a reviewer is started (374–376), and the fixed names (377–381)
- **XC-02** (contribution) — the scan passes on the generated skill, and the sessions of the trial show no question
- **XC-03** (contribution) — the runs `prepared` and `real` close the task with one commit `task-2:` of code and log, and the run `nofile` makes none; the flexibility clause in `unattended/plan-run.tmpl.md` (175–179) is unchanged
- **XC-07** (contribution) — the 30 lines of `unattended/findings-file.md` stand in `task-review` and in `task-run`, compared line by line

### Open Issues

- Promoted: `task-run`, a finding on a decision that `Own decisions` declares, which no run has sorted (→ improvements register)
- Promoted: `task-run`, what the phase Review does and no run has met: a second round, a fix that turns out large, a fix that would deviate from the plan block, a rating outside its set, a reviewer that cannot be started (→ improvements register)
- Promoted: `task-run`, the forms of a log that runs do not hold: the dash of an entry and the heading of the blocked report (→ improvements register)

### Context for Next Task

- Task 6 is the last task of the plan. Next is the test point: the user pushes the branch and names the commit and the skill `task-review` to the playground's session, whose Task 18 runs a chain with a review per task. Its record comes back before stage 3b is planned. `main` is fast-forwarded by the user.
- What a caller provides for the review: the path of the findings file, outside the working tree, as the fourth input of `task-run`; how a reviewer is started, with the path of the file of `task-review`; and its gate after a round of corrections. A workflow takes `task-run` and `task-review` at one commit.
- The template by section, with the lines of `unattended/task-run.tmpl.md`: `## Inputs` (15), `## Rules of a run` (33) with "One phase at a time" (67), `## Phases` (84) with Brief (92), Implement (130), Log (138), Review (141) and Commit (167), `## Sorting the findings` (187) with the rounds (209), `## What stops a run` (226), `## Blocked path` (264), `## Where the included sections expect a person` (310), `## Task log` (333) with `Review findings` (384), `## The findings file` (416), then the include of `start-task`, `## Log sections` (422) and the include of `wrap-up`.
- Fixed names: the phases Brief, Implement, Log, Review and Commit; in a task log the field `gate`, the sections `### Own decisions` and `### Review findings`, and the states `fixed`, `declined` and `open`. An entry starts with `- **F<n>** (<state>)`.
- What a caller can check after a run, because the trial runs did not hold it by the text: that the reviewer started after the last change to the log of the phase Log, that the findings file was read after the reviewer had answered, and that the last green verdict is later than the last change to a file other than the log.
- Cost in this trial, on Sonnet: a run with a review took 64 to 77 seconds and about 72,000 tokens, next to 41 to 47 seconds and about 60,000 to 63,000 tokens for the runs of the Task 3.1 trial without a review; the real reviewer took 16 seconds and about 50,000 tokens more.
- The hand-written text has to pass the scan: no `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user`, `$ARGUMENTS`.
- The fixture of this trial, as long as `/tmp/claude-1000/task-run-trial-6.zwEn9R/` lasts: `setup.sh` builds `seed1`; `clone.sh <workspace> seed1 <kit> <script|helper> [prepared|nofile]` makes a workspace; `stage.sh <script|helper>` prints the stage skill; `evaluate.sh <workspace>` prints what a run left; `check/findings.py` checks a findings file; `analyze.py <transcript>` lists the calls.
- In this environment a subagent can start a helper of its own with the tool `Agent` and a model; the answer arrives as a later message. The transcripts of subagents and of their helpers lie under `~/.claude/projects/<project>/<session>/subagents/agent-<id>.jsonl`.
- Nothing under `skills/` changed, so the installed copies are as after Task 5: `/review` differs from the repository until the user runs `casefile skills install`.

### Git State

`git diff --stat`:

```
 README.md                    |  18 ++++-
 docs/improvements.md         |   3 +
 unattended/task-run.tmpl.md  | 151 +++++++++++++++++++++++++++++++-----
 unattended/task-run/SKILL.md | 180 ++++++++++++++++++++++++++++++++++++++-----
 4 files changed, 307 insertions(+), 45 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing and without the untracked `.openidea/`, which was there before this task:

```
 M README.md
 M docs/improvements.md
 M unattended/task-run.tmpl.md
 M unattended/task-run/SKILL.md
?? docs/work/unattended-skills/task-log/task-6-task-run-review-phase.md
```

HEAD is `39eb54c`. Nothing is staged.

### Sessions

- claude-code de87fa98-6a72-454e-bac1-52c2e58934e4 (2026-12-13) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/de87fa98-6a72-454e-bac1-52c2e58934e4.jsonl
