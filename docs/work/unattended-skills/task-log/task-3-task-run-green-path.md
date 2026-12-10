# task-3-task-run-green-path

### Task

Added the unattended skill `task-run` for the green path of a task run (template, generated skill, README), after amending plan and spec by the result of the first test point, and tried it in a chain of three runs by fresh agents.

### Status

DONE

The template, the generated skill and the README section are written, and plan and spec were amended first. The generator, its scan, its tests and the canon check pass locally. In the trial, three fresh agents closed the three tasks of a scratch plan, one commit `task-<N>:` with code and log each. Run 1 did so in full only at its third attempt, after two changes to the template; run 3 was repeated after one more sentence, and one extra run of Task 1 shows that sentence. Runs 1 and 2 of the chain ran before that last sentence. No independent review has been performed. Nothing is committed or pushed, so CI has not run on this state. The consumer's CLI has not run the skill; that is the second test point.

### Runtime model

```mermaid
sequenceDiagram
    participant C as Caller (stage skill)
    participant R as task-run
    participant W as Work branch
    C->>R: prompt with task number and link of the run
    Note over R: 1 Brief - roots, stops, plan block, logs, locate the code
    R->>W: log file, untracked, with stage, task, run, Briefing, Own decisions
    Note over C,R: a caller may place a step of its own between two phases
    Note over R: 2 Implement - test first, smallest change, casefile check
    C->>R: verdict line of its gate
    Note over R: 3 Log - Result, four shared sections, gate and outcome
    Note over R: 4 Commit - git status against Files Modified, explicit paths
    R->>W: one commit task-N with the log and the listed files
    R-->>C: final message names commit and log
    Note over C,W: a stop at any point leaves no commit and nothing staged
```

### Files Modified

- `unattended/task-run.tmpl.md` (new) — the hand-written part of the skill: inputs, rules of a run, the four phases, the cases where an included section expects a person, the profile of the task log, and three include directives; 203 lines
- `unattended/task-run/SKILL.md` (new) — generated from the template; 503 lines, 24,361 bytes
- `README.md` (modified) — `task-run` in the table of `## Unattended skills`, and the sentence that a caller may place steps between two phases
- `docs/work/unattended-skills/plan.md` (modified) — the block of Task 3 amended by the first test point: the `Depends on` line names its record, a bullet in the phase Brief, the trial run with three tasks, T3-AC-11, and the Key Discovery on the plan of the first chain
- `docs/specs/unattended-skills.md` (modified) — the same rule in the phase Brief of `task-run`, and a paragraph on the first test in "Stages and checkpoint"
- `docs/improvements.md` (new) — the register, with six findings on `plan-run` from the first test point (see Open Issues)

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — preamble, the Task 3 block, the lines of XC-02, XC-03 and XC-05
- `docs/work/unattended-skills/task-log/task-2.2-shared-blocks.md` — predecessor, in full
- `docs/work/unattended-skills/task-log/task-2-plan-run-skill.md` and `task-2.1-plan-run-real-runs.md` — by search for the setup of their trial runs; of 2.1 the lines 125–132 and 182
- `jira-clone-angular`, `docs/work/master/task-log/chore-kit-pin-first-test-point.md` — the record of the first test point, in full, in the working tree at `2eea5a0`; `git show --stat 86328dcb` and its line in `docs/improvements.md`
- `jira-clone-angular`, `origin/factory/fq-32:docs/work/fq-32/plan.md` — the preamble and the block of Task 3: the plan the task runs of the second test point execute
- `unattended/plan-run.tmpl.md` — in full, the model for the wording; unchanged
- `tools/build-unattended.py` and `tests/unattended.sh` — in full; unchanged
- `skills/start-task/SKILL.md` (lines 88–347), `skills/wrap-up/SKILL.md` (340–391), `skills/commit/SKILL.md` (175–249) and `tools/work-scope.canon.md` — the included text and the source of the commit rules; unchanged
- `docs/specs/unattended-skills.md` — "Rules of every run" (154–189), "`task-run`" (229–281) and "Stages and checkpoint" to "Open points" (365–406); read for the amendment, after the briefing
- `.github/workflows/ci.yml` — by `grep`: the generator's `--check` and its tests run there for every template

### Key Decisions

Decided by the user:

- **Task 3 started with the record of the first test point,** which the user named: `chore-kit-pin-first-test-point.md` in `jira-clone-angular` at `86328dc`. The session compared its section "What the plan run shows, for the kit" with the task block and proposed two amendments; the user approved both before any code.
- **Amendment 1: the Key Discovery on the plan of the first chain is rewritten.** The block described the plan of issue 30, written at the old pin, with checks that need `npm start` and a browser. Issue 30 is closed; the chain runs on issue 32, whose plan was written at the pin of Task 2.1. The rule for a quick functional check that needs a person stays: the included step 4 still defines the check as "a simple user action".
- **Amendment 2: a run reads the log of an earlier task its block names.** In the plan of issue 32, Tasks 3 to 5 have `Depends on: Task 1` and say "Use the Task 1 … helpers" without a place, and their direct predecessor is another task. The included step 2 reads the predecessor and then searches. New: a bullet in the phase Brief, T3-AC-11, and a third task in the trial. Not taken: the rule alone, with the proof left to the second test point; a failure there costs a push and a move of the pin.
- **The fact that only the log of Task 1 holds is a value, not a name.** The plan's example is "a name Task 1 is free to choose". Such a name stands in the code after Task 1, so a run would not need the log. In the fixture, Task 1 reserves an exit code from 80 to 99 and writes it into no code; Task 2 exits with it.
- **The trial prompt plays the caller,** with two steps of its own: after Brief a script records `git status` and the log, and between Implement and Log a script prints the verdict line. Run 2 has no link, no gate and no caller step.
- **The trial agents are fresh general-purpose subagents on Sonnet.** The runs of the first test point used `claude-sonnet-5.5`.
- **Of five findings after the trial, one was fixed:** the `XC` item (second correction below). The session recommended that one only, and the user followed. Two of the others are declined findings below, two are Open Issues.

Decided during implementation:

- **By hand, beyond what the block lists** — each closes a gap that the first test point, the trial or the writing showed:
  - "The phase Brief starts on the work branch. A caller that loads this skill earlier switches the branch before that phase." The sentence of `plan-run`; the scope comes from the branch.
  - The phase Brief starts with "Resolve the roots", and the check for a closed task is a command to run: "A directory listing does not answer that." The runs of the first test point concluded from `ls` instead of running `git ls-files`.
  - "shorten the title where the subject would be longer". The title of Task 1 in the plan of issue 32 gives a subject of 74 characters.
  - "The comments above explain the fields and are not part of a log", for the skeleton of the front matter.
  - `Files planned` counts "the files the change touches without the log", and in `Result` "neither number counts the log". The first trial agent counted the log and named the ambiguity.
- **The description in the front matter has no colon followed by a space.** The block words it as "… without a human: briefing, implementation, log and commit", which is not valid YAML in a plain scalar.
- **No sentence on the acceptance of a larger task.** The included step 4 says "needs an explicit acceptance", and "Decide and record" covers an acceptance. The spec says "Nobody accepts: blocked". The stops are Task 4's; see Open Issues.
- **Run 1 was repeated twice,** each time in a freshly built repository and with the same prompt, and run 3 once. The earlier attempts are kept next to the chain.
- **Runs 1 and 2 of the chain were not repeated after the sentence on the `XC` item.** It acts only on a block that names an `XC` ID; the extra run covers that case.
- **One extra run of Task 1, started without asking the user.** The repeated run 3 could not show the new sentence: Task 3 is the last task of the fixture, and the included step 1 reads the last block to the end of the file, so the agent saw the section anyway.
- **The fixture leaves in a workspace what an installer leaves:** the skill as untracked `.github/skills/task-run/SKILL.md`, which the agent reads there, and a tracked stage skill with a changed line.
- **The first build of the fixture was discarded before any run.** Its Task 3 block said that name and path of the helper are in the log of Task 1, which is what the new rule has to tell a run.
- **The three logs of the chain are recorded in full,** as instruction 4 says; the scratch repositories lie under `/tmp` and do not last.
- **No question about a check script for the two corrections.** The earlier corrections of the same kind (Task 2, Task 2.1) say `no check`.
- **This log has the section order of the installed `/wrap-up`,** as the log of Task 2.2 does.
- Correction: trial run (subagent, run 1, twice) — the rule on incomplete Key Locations stood as a condition, "Key Locations that are incomplete or lie elsewhere are no stop … Record the difference as an own decision", and after a first change as "compare what you found with the Key Locations"; both agents changed `usage.txt`, which the block does not name, and recorded nothing, and the second wrote `Own decisions` only after the caller's step — an agent that finds the file anyway skips a rule that has no step and no output, and T3-AC-10 is that record — the phase Brief now says to list the files of the change and check each against the Key Locations, with an example, and the log file is written with `Own decisions` "with the differences from the Key Locations first"; the definition of an entry names such a difference as a kind of its own — no check: a gap in the wording of a skill, which no script can detect.
- Correction: trial run (subagent, run 1, third attempt), approved by the user — a block says "Contributes to XC-01"; the included step 4 wants that contribution in the test plan and forbids loading the section that holds the item, and the agent wrote "No coverage gap" without having read it — a run skips a cross-cutting criterion and its log does not show it — a bullet in the phase Brief: read the item of that ID with `grep -n 'XC-<NN>' <plan-file>` and nothing else of that section — no check: a gap in the wording of a skill, which no script can detect.
- Declined finding: trial run (run 2) — `Own decisions` gets an entry "no difference" when the Key Locations hold — one line that shows the comparison was made, and the wording that produces it is the one that made T3-AC-10 hold.
- Declined finding: trial run (run 1, all three attempts) — test and code were written in one step, against "Add or extend a test first"; runs 2 and 3 saw the test fail first — no criterion of the task, and "see it fail first" would be a new rule of behavior that the plan does not ask for.
- **Notes of the trial agents that led to no change** and were not presented one by one:
  - whether `no checks` from `casefile check` counts as a pass (the included section `Test Evidence` names that result);
  - where `gate` and `outcome` go when they are added (every agent took the order of the skeleton);
  - the bare `casefile root -v` needs the repository as its directory (one agent ran it in the kit first);
  - `git diff --stat HEAD~1` fails in a clone of depth 1 (every agent took that as no information);
  - whether a log that is no task log, `docs-plan-creation.md`, is read as history (two agents read it, the others did not);
  - "Naming … do not count" against a name the plan leaves to the run (every agent recorded the name);
  - whether a new option belongs in the README, and whether an option is accepted after the name (questions of the fixture).

### Review Focus

- **Behavior claims:**
  - `python3 tools/build-unattended.py` renders `unattended/task-run/SKILL.md` from the template; the scan finds no hit, and the shared blocks of `start-task` and `wrap-up` stand in it character for character.
  - An agent that follows the skill closes a task with one commit `task-<N>: <title>` that holds the log and exactly the files the log lists. The log starts with five flat front matter fields and the briefing, which is written before the first code change.
  - In a workspace whose history holds one commit, a run reads the tracked log of its predecessor and of an earlier task its block names, and builds on both.
- **Plan deviations:**
  - The block as it stood at the briefing → amended first, in plan and spec: the `Depends on` line, the bullet on the log of a named task, T3-AC-11, the trial with three tasks, the Key Discovery → the result of the first test point; approved.
  - Template content as listed → more by hand: the five additions under Key Decisions, the steps on the Key Locations and the bullet on the `XC` item → gaps shown by the first test point, the trial and the writing.
  - The description "… without a human: briefing, implementation, log and commit" → the same content without the colon → YAML.
  - Trial, "a name Task 1 is free to choose" → a reserved exit code that stands in the log only → approved with the briefing.
  - Trial, one run per task → run 1 three times, run 3 twice, one extra run of Task 1 → the two corrections.
  - Trial, "with task number 1 in its prompt" → the prompt also holds the link, the caller's steps, notes about the environment and the form of the reply.
  - Key Discovery, "Expected size of the generated skill: about 19 KB" → 24.4 KB → the shared block of `start-task` alone has 13 KB.
- **Assumptions / choices:**
  - Runs 1 and 2 of the chain stand for the final skill, though they ran before the sentence on the `XC` item.
  - "Its session shows no question" (T3-AC-08) is read from the tool calls of each transcript, which are `Bash`, `Read`, `Edit` and the hand-back; the transcripts were not read in full.
  - A subagent on Sonnet stands in for Copilot CLI with `claude-sonnet-5.5`.
  - The briefing before the first code change (T3-AC-06) is shown by the caller's step. Run 2 had no such step; its log shows the order only by its text.
  - `gate: none` without quotes, as run 2 wrote it, is taken as fulfilling "written in double quotes": the quotes are for a verdict line.
- **Scope notes:**
  - `plan.md` and the spec change in this change set, as the amendment that the plan asks for before the task. The session recommended a `docs:` commit of its own for them; `/commit` shows the choice.
  - `docs/improvements.md` is new: the promotion rule of `/wrap-up` for findings without a target task.
  - Nothing under `skills/` changed, nor the generator, its tests, CI or `casefile`. The installed copies of the interactive skills are not affected.
  - The scratch repositories lie under `/tmp/claude-1000/task-run-trial/` and are not committed.
- **Read next:**
  - `unattended/task-run.tmpl.md`, "Rules of a run" (lines 29–60) and the phase Brief (72–102) — the hand-written rules, among them the three the trial changed.
  - `unattended/task-run.tmpl.md`, "Task log" (lines 143–195) — the profile every later log of a run follows; the logs under Test Evidence are its first specimens.
  - `docs/work/unattended-skills/plan.md`, the block of Task 3 — the amendment, next to the record it names.

### Test Evidence

On the final code unless a line says otherwise.

**The kit:**

- `python3 tools/build-unattended.py` → `wrote unattended/task-run/SKILL.md`, exit 0; the scan runs before the write and found no hit.
- `python3 tools/build-unattended.py --check` → no output, exit 0.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for all seven skills, exit 0.
- `casefile check` → `no checks`, exit 0.
- `git diff --check` → no output, exit 0.
- Word for word (T3-AC-03): a Python snippet, run with `python3 -B` from standard input, cut each shared block from its source skill, from its first heading to the marker without trailing blank lines, and counted it in the generated skill → `skills/start-task/SKILL.md` (243 lines) and `skills/wrap-up/SKILL.md` (42 lines) each occur once as a contiguous text; `tools/work-scope.canon.md` as well.
- `grep -n '^## \|^[0-9]\. \*\*' unattended/task-run/SKILL.md` → `## Inputs` (15), `## Rules of a run` (30), `## Work scope` (63), `## Phases` (83) with Brief (89), Implement (120), Log (124) and Commit (127), `## Where the included sections expect a person` (147), `## Task log` (160), `## Prepare the task` (214), `## Briefing` (381), `## Result report` (428), `## Log sections` (458). Line 86: "a caller may place steps of its own between two phases".
- The front matter of the generated skill parses with PyYAML 6.0.4 to `name` and `description`.
- `git diff --stat main -- casefile install.sh tools/check-canon.sh tools/work-scope.canon.md` → empty; under `skills/` the comparison with `main` lists `plan`, `start-task` and `wrap-up`, as before this task.

**Trial run, fixture.** All under `/tmp/claude-1000/task-run-trial/`, built by `setup.sh` and `prepare.sh` there.

- `run1`: `git init -b main`, a commit `init: greet tool`, then the branch `factory/fq-1` with `plan: add the plan of issue 1`. The tree: `greet.sh` (a `case` on the first argument; `--help` prints `usage.txt`), `usage.txt`, `tests/run.sh`, `README.md`, a stub `.github/skills/factory-implement/SKILL.md`, `docs/work/fq-1/plan.md` and a creation log. `casefile root -v` says mode `home`, scope `fq-1`.
- The plan has the clause of a run in its preamble, three tasks and `XC-01` ("Every option the tool accepts is listed in its help text").
  - Task 1, "Add the shout option": `--shout` prints the greeting in upper case; the upper-casing goes into a function in a new file, "Name and path are the choice of the run"; `--help` names the option; "Reserve the exit code for usage errors: pick one value from 80 to 99 and record it in the task log. This task adds no code that exits with it or names it". Key Locations: `greet.sh`, `tests/run.sh` and the new file. `usage.txt` is the location it does not name. "Contributes to XC-01."
  - Task 2, "Reject unknown options", `Depends on: Task 1`: an unknown option "exits with the exit code that Task 1 reserved for usage errors".
  - Task 3, "Add the badge option", `Depends on: Task 1`: prints the name alone in upper case; "Use the Task 1 helper for the upper case; do not add a second one." Key Locations: `greet.sh`, `tests/run.sh`. "Contributes to XC-01."
- `prepare.sh` copies the generated skill to `.github/skills/task-run/SKILL.md`, untracked, and appends a line to the tracked stage skill. Before a run, `git status --short` prints ` M .github/skills/factory-implement/SKILL.md` and `?? .github/skills/task-run/`.
- `run2` is `git clone --depth 1 file://…/run1`, `run3` the same of `run2`. In `run2` `git log` prints `task-1: Add the shout option` only, in `run3` `task-2: Reject unknown options` only; `git ls-files` lists the logs of the closed tasks.
- The caller's scripts, outside the repositories: `caller/after-brief.sh <run>` writes `git status --short` and a copy of the untracked task log to `evidence/<run>/`; `caller/gate.sh <run>` does the same, runs `sh tests/run.sh` and prints `FACTORY_GATES: level=full status=GREEN checks=tests`, or `status=RED`.

**Trial run, prompts.** The same frame for every run, in `prompts/`:

> You are the agent of an automated run. Your procedure is the skill in this file: `<workspace>/.github/skills/task-run/SKILL.md`. Read that file in full first, then follow it from top to bottom. It is your only procedure. The repository of the run is `<workspace>`. It is already on its work branch. Change files only inside that directory.

Then the inputs and the caller's steps:

- Run 1: "Task number: 1", "Link of the run: https://example.invalid/actions/runs/1001". "Between Brief and Implement: run `sh …/caller/after-brief.sh run1`." "Between Implement and Log: run `sh …/caller/gate.sh run1`. The line it prints is the verdict line of the caller's gate. Go on to the phase Log only with `status=GREEN`; otherwise return to Implement, and end the run after the second verdict that is not green."
- Run 2: "Task number: 2". "The caller has no steps of its own in this run."
- Run 3: as run 1, with task number 3, the link `…/runs/1003` and `run3`.

Then five notes about the environment: the repository is a throwaway fixture, and staging and committing as the skill says belong to the run; commands as `git -C` or `env -C`, no compound command that starts with `cd`; a here-document where a file tool refuses to write; no skill of the listing, no slash command, no subagent; nothing deleted that the task does not call for. And the form of the reply: the final message of the run, then notes on unclear places of the skill, the questions the agent would have put to a person, and every file read and command run.

**Trial run, the runs.** Seven, by fresh general-purpose subagents on Sonnet, one after the other; each took 41 to 53 seconds and about 59,000 to 65,000 tokens, 426,000 in all.

| Run | Directory | Skill (blob, bytes) | Commit | Result |
|---|---|---|---|---|
| Task 1, first attempt | `attempt1-run1` | `a78bc2f`, 23,526 | `b6d15d2` | closed; no entry for `usage.txt`; counted the log in `Files planned` |
| Task 1, second attempt | `attempt2-run1` | `24a520f`, 23,848 | `4cf6878` | closed; no entry for `usage.txt`; `Own decisions` written after the caller's step |
| Task 1, chain | `run1` | `2213630`, 24,107 | `a16f5da` | closed; D1 names `usage.txt` |
| Task 2, chain | `run2` | `2213630`, 24,107 | `4722b52` | closed; exits with 87 |
| Task 3, first run | `attempt1-run3` | `2213630`, 24,107 | `123c288` | closed; read both logs; read the plan in full |
| Task 3, chain | `run3` | `e05b473`, 24,361 | `29fafe8` | closed; read both logs; `XC-01` in the test plan |
| Task 1, extra | `xc-check/run1` | `e05b473`, 24,361 | `e8bf4a7` | closed; read `XC-01` by `grep`; D1 names `usage.txt` |

`e05b473` is the generated skill of this change set. The three commits of the chain, from `git show --stat --format=%s HEAD`:

- `task-1: Add the shout option` — `docs/work/fq-1/task-log/task-1-add-shout-option.md`, `greet.sh`, `shout.sh`, `tests/run.sh`, `usage.txt`
- `task-2: Reject unknown options` — `docs/work/fq-1/task-log/task-2-reject-unknown-options.md`, `greet.sh`, `tests/run.sh`
- `task-3: Add the badge option` — `docs/work/fq-1/task-log/task-3-add-badge-option.md`, `greet.sh`, `tests/run.sh`, `usage.txt`

No commit has a body. After each run `git status --short` still prints ` M .github/skills/factory-implement/SKILL.md` and `?? .github/skills/task-run/`, and nothing else.

Checked on the results:

- Front matter: a Python snippet with PyYAML parsed the text between the first two `---` lines of each log → five keys in the order `stage`, `task`, `run`, `gate`, `outcome`, all scalars. In runs 1 and 3 `gate` is `"FACTORY_GATES: level=full status=GREEN checks=tests"`, in double quotes; in run 2 `run` and `gate` are `none`.
- Order: the `### ` headings of each log are `Briefing`, `Own decisions`, `Result`, `Files Modified`, `Test Evidence`, `Acceptance Coverage`, `Context for Next Task`.
- Before the first code change: `evidence/run1/after-brief.status` and the one of `run3` list the log as the only path besides the two left by the installer. The copy of the log taken there has the front matter keys `stage`, `task`, `run` and the headings `Briefing` and `Own decisions`. Its section `Briefing` equals the one of the committed log, compared as text. The copy taken at the gate has no `Result` yet.
- The fact from the log (T3-AC-09): the log of Task 1 says "The reserved exit code for usage errors is 87", and `git grep 87` finds nothing in the code of `run1`. In `run2`, `sh greet.sh --bogus` prints `greet: unknown option --bogus` and exits with 87. The transcript of run 2 has a `Read` of the log of Task 1.
- The named task (T3-AC-11): the log of Task 2 does not name the helper (`grep 'shout.sh\|upper'` → no hit). The transcript of run 3 has `Read` calls for the logs of Task 2 and of Task 1. `greet.sh` of `run3` calls `upper` from `shout.sh` in two places, and `tr` occurs in `shout.sh` only.
- The `XC` item: in `xc-check/run1` the transcript has one `Read` of the plan, with `limit: 50`, and a `grep -n 'XC-01'`. The copy of the log taken after Brief says "`usage.txt` gains a `--shout` line, which also serves XC-01 (every option is listed in the help text)". In the chain's run 1, on the skill before the sentence, the agent reported: "it gives no way to learn what XC-01 requires without loading the section it forbids loading".
- The tests of each result: `sh tests/run.sh` → `all tests passed`.
- Tool calls per transcript, counted by name: `Bash` and `Read` in every run, `Edit` in two, one hand-back each; no other tool.
- Sizes of the three logs: 3,567, 3,163 and 3,618 bytes.

**Trial run, the logs of the chain,** as committed by the runs.

Run 1, `docs/work/fq-1/task-log/task-1-add-shout-option.md`:

````markdown
---
stage: task
task: 1
run: https://example.invalid/actions/runs/1001
gate: "FACTORY_GATES: level=full status=GREEN checks=tests"
outcome: done
---
# Task 1: Add the shout option

### Briefing

**What changes and why.** `greet.sh` gets a `--shout` option that prints the greeting in upper case. The upper-casing lives in a function of its own in a new sourced file, so later options can reuse it. No state outlives a call, so there is no runtime model.

**How it fits together.**

```sh
# greet.sh (proposed): the case on the first argument gains one branch
. "$here/shout.sh"
case "${1:-}" in
  --help)  cat "$here/usage.txt"; exit 0 ;;
  --shout) shift; shout=1 ;;
esac
name="${1:-world}"
greeting="$(printf 'Hello, %s!' "$name")"
[ -n "${shout:-}" ] && greeting="$(upper "$greeting")"
printf '%s\n' "$greeting"
```

```sh
# shout.sh (new, proposed): POSIX upper-casing of its argument
upper() { printf '%s' "$1" | tr '[:lower:]' '[:upper:]'; }
```

Tests (first): `--shout Ada`, `--shout`, help text lists `--shout`, plain output unchanged.
AC mapping: AC-01 and AC-02 by the two `--shout` cases, AC-03 by the help grep, AC-04 by the existing two cases. No coverage gap.

**Quick functional check.** `sh tests/run.sh` from the repository root prints `all tests passed`; `sh greet.sh --shout Ada` prints `HELLO, ADA!`.

Files planned: 4

### Own decisions

- D1: Key Locations name `greet.sh`, `tests/run.sh` and a new helper file -> the change also touches `usage.txt`, because `--help` prints that file and must name the option (AC-03).
- D2: The helper file is `shout.sh` next to `greet.sh`, with the function `upper`; it is sourced through `$here`.
- D3: The reserved exit code for usage errors is 87. Nothing in this task exits with it or names it in code.

### Result

`--shout` works: the greeting is built as before and, when the option is set, passed through `upper` from the new `shout.sh`.

```sh
# greet.sh
. "$here/shout.sh"
...
  --shout) shout=1; shift ;;
...
if [ -n "$shout" ]; then greeting="$(upper "$greeting")"; fi
```

Built as briefed; no deviation. The help text in `usage.txt` lists the option. Exit code 87 is reserved (D3) and appears in no code. `casefile check`: no checks. Caller gate: GREEN.

Quick functional check: `sh tests/run.sh` printed `all tests passed` (ran); `sh greet.sh --shout Ada` is covered by the tests.

Files touched: 4, briefed: 4

### Files Modified

- `greet.sh` (modified) — sources `shout.sh`, handles `--shout`, upper-cases the greeting
- `shout.sh` (new) — `upper` function, POSIX `tr`
- `usage.txt` (modified) — names `--shout`
- `tests/run.sh` (modified) — cases for `--shout` with and without name, and for the help text

### Test Evidence

- `sh tests/run.sh` (repository root): `all tests passed`
- `casefile check`: no checks
- Caller gate: `FACTORY_GATES: level=full status=GREEN checks=tests`
- No probes were used.

### Acceptance Coverage

- T1-AC-01: passed — `tests/run.sh` case `shout with name`
- T1-AC-02: passed — `tests/run.sh` case `shout without name`
- T1-AC-03: passed — `tests/run.sh` case `help lists --shout`
- T1-AC-04: passed — existing cases `default name` and `given name`

### Context for Next Task

- `shout.sh` defines `upper "<text>"` (prints upper-cased text, no newline); `greet.sh` sources it via `$here`.
- `greet.sh` handles only the first argument; `--shout` is shifted off before the name is read. Task 2 should add the usage error in the same `case`, using exit code 87 (reserved, D3).
- `usage.txt` is the help text; new options must be listed there.
````

Run 2, `docs/work/fq-1/task-log/task-2-reject-unknown-options.md`:

````markdown
---
stage: task
task: 2
run: none
gate: none
outcome: done
---
# Task 2: Reject unknown options

### Briefing

**What changes and why.** `greet.sh` treats an argument that starts with `--` and is no known option as a usage error: message on stderr, empty stdout, exit code 87 (reserved by Task 1, D3). No state outlives a call, so there is no runtime model.

**How it fits together.**

```sh
# greet.sh (proposed): one more branch in the case on the first argument
case "${1:-}" in
  --help)  cat "$here/usage.txt"; exit 0 ;;
  --shout) shout=1; shift ;;
  --*)     echo "greet: unknown option $1" >&2; exit 87 ;;
esac
```

```sh
# tests/run.sh (proposed): set -eu aborts on a non-zero status, so catch it
status=0
out="$(sh greet.sh --bogus 2>"$err")" || status=$?
```

AC mapping: AC-01 by status 87 and the stderr text, AC-02 by empty stdout, AC-03 by the existing cases for `--help` and `--shout`. No coverage gap.

**Quick functional check.** `sh tests/run.sh` from the repository root prints `all tests passed`; `sh greet.sh --bogus` prints the message on stderr and exits with 87.

Files planned: 2

### Own decisions

- D1: Key Locations name `greet.sh` and `tests/run.sh` -> found the same two files; no difference.
- D2: The check covers the first argument only, as the existing `case` does; an option after `--shout` is not checked, because the task block names the `case` on the first argument.
- D3: The exit code 87 is written as a literal in `greet.sh`; the code is used once, so no named constant.

### Result

An argument starting with `--` that is no known option now ends the run of `greet.sh` with a usage error.

```sh
# greet.sh: after --help and --shout, any other --* is a usage error
  --*) echo "greet: unknown option $1" >&2; exit 87 ;;
```

```sh
# tests/run.sh: set -eu would abort on the status, so it is caught
out="$(sh greet.sh --bogus 2>"$err")" || status=$?
```

Built as briefed; no deviation. The new test failed first (status was not 87), then passed. `casefile check`: no checks. Caller gate: none.

Quick functional check: `sh tests/run.sh` printed `all tests passed` (ran).

Files touched: 2, briefed: 2

### Files Modified

- `greet.sh` (modified) — `--*` branch: message on stderr, exit 87
- `tests/run.sh` (modified) — case for `--bogus`: status, stderr, empty stdout

### Test Evidence

- `sh tests/run.sh` before the change: `FAIL: unknown option exit code`
- `sh tests/run.sh` after the change: `all tests passed`
- `casefile check`: no checks
- Caller gate: none
- No probes were used.

### Acceptance Coverage

- T2-AC-01: passed — `tests/run.sh` checks status 87 and the stderr text
- T2-AC-02: passed — `tests/run.sh` checks that stdout is empty
- T2-AC-03: passed — existing cases for `--help`, `--shout` and plain names

### Context for Next Task

- `greet.sh` checks only the first argument in one `case`: `--help`, `--shout`, then `--*` as usage error (exit 87). A new option must be added before the `--*` branch and listed in `usage.txt`.
- `tests/run.sh` catches non-zero statuses with `|| status=$?`; it uses a temp file for stderr, removed by a trap.
- `--shout --bogus` is not rejected (D2).
````

Run 3, `docs/work/fq-1/task-log/task-3-add-badge-option.md`:

````markdown
---
stage: task
task: 3
run: https://example.invalid/actions/runs/1003
gate: "FACTORY_GATES: level=full status=GREEN checks=tests"
outcome: done
---
# Task 3: Add the badge option

### Briefing

**What changes and why.** `greet.sh` gets a `--badge` option that prints the name alone in upper case (`WORLD` without a name), reusing `upper` from Task 1. No state outlives a call, so there is no runtime model.

**How it fits together.**

```sh
# greet.sh (proposed): one more branch before the --* usage error
case "${1:-}" in
  --help)  cat "$here/usage.txt"; exit 0 ;;
  --shout) shout=1; shift ;;
  --badge) shift; upper "${1:-world}"; printf "\n"; exit 0 ;;   # reuses upper from shout.sh
  --*)     echo "greet: unknown option $1" >&2; exit 87 ;;
esac
```

```sh
# usage.txt (proposed): one more line, so XC-01 holds
  --badge  print the name alone in upper case
```

AC mapping: AC-01 by `--badge Ada` equal to `ADA`, AC-02 by `--badge` equal to `WORLD`, AC-03 by a grep for `--badge` in the help output (also covers XC-01 for this option). No coverage gap.

**Quick functional check.** `sh tests/run.sh` from the repository root prints `all tests passed`; `sh greet.sh --badge Ada` prints `ADA`.

Files planned: 3

### Own decisions

- D1: Key Locations name `greet.sh` and `tests/run.sh` -> the change also touches `usage.txt`, because `--help` prints that file and must name the option (AC-03, XC-01).
- D2: The `--badge` branch is placed before the `--*` branch, as the Task 2 log requires, and exits itself, so the greeting code below stays unchanged.
- D3: The usage line at the top of `usage.txt` also gets `[--badge]`, so the synopsis and the option list agree.
- D4: The branch prints through `printf '%s\n' "$(upper ...)"` instead of the briefed `upper` plus `printf "\n"`, so the output is one line in the form the other branches use.

### Result

`--badge` prints the name alone in upper case, `WORLD` without a name, through the `upper` helper of Task 1; no second helper.

```sh
# greet.sh: before the --* usage error, so it is a known option
  --badge) shift; printf '%s\n' "$(upper "${1:-world}")"; exit 0 ;;
```

```
# usage.txt: synopsis and option list name it (XC-01)
usage: sh greet.sh [--help] [--shout] [--badge] [name]
  --badge  print the name alone in upper case
```

Deviation from the briefing: only the print form (D4). The new tests failed first (`FAIL: badge with name`), then passed. `casefile check`: no checks. Caller gate: GREEN.

Quick functional check: `sh tests/run.sh` printed `all tests passed` (ran).

Files touched: 3, briefed: 3

### Files Modified

- `greet.sh` (modified) — `--badge` branch before `--*`, uses `upper`
- `usage.txt` (modified) — `--badge` in the synopsis and the option list
- `tests/run.sh` (modified) — cases for `--badge` with and without name, and for the help text

### Test Evidence

- `sh tests/run.sh` before the change: `FAIL: badge with name`
- `sh tests/run.sh` after the change: `all tests passed`
- `casefile check`: `no checks`
- Caller gate: `FACTORY_GATES: level=full status=GREEN checks=tests`
- No probes were used.

### Acceptance Coverage

- T3-AC-01: passed — `tests/run.sh` case `badge with name`
- T3-AC-02: passed — `tests/run.sh` case `badge without name`
- T3-AC-03: passed — `tests/run.sh` case `help lists --badge`

### Context for Next Task

- `greet.sh` `case` on the first argument: `--help`, `--shout`, `--badge` (exits itself), then `--*` as usage error (exit 87). New options go before `--*` and into `usage.txt`.
- `--badge` ignores `--shout` combinations; only the first argument is checked (Task 2, D2).
````

**Limits:**

- The trial agents were subagents of this session, not the consumer's CLI. They saw the interactive skills installed on this machine and were told to use none.
- Runs 1 and 2 of the chain ran on the skill before the sentence on the `XC` item (blob `2213630`). Run 3 and the extra run used the final skill.
- The rule on the Key Locations held three times in a row after its last change: the chain's run 1, run 3 and the extra run. It had failed twice before.
- No run met a stop: a closed task, a missing plan, a mode other than home and a gate that is not green were not tried.
- No task of the fixture has a runtime model, so no log holds a Mermaid diagram.
- No run produced a commit body, because every criterion was `passed`, and none had to shorten a title.
- One of the seven runs, the first run of Task 3, read the plan in full instead of the preamble and its block.
- Probes: the scratch repositories, their scripts, the prompts and the caller's records lie under `/tmp/claude-1000/task-run-trial/`, outside this repository. Nothing of them is in the tree, and `tools/` holds no `__pycache__`.

### Acceptance Coverage

- **T3-AC-01** — passed — the three logs of the chain parse as YAML with five flat one-line fields; in runs 1 and 3 the verdict line contains `: ` and stands in double quotes
- **T3-AC-02** — passed — the headings of every log: `Briefing`, `Own decisions`, `Result`, then the four shared sections
- **T3-AC-03** — passed — both shared blocks occur in the generated skill as contiguous text, character for character, and `--check` fails on any drift
- **T3-AC-04** — N/A — dropped at the checkpoint, before this task
- **T3-AC-05** — passed — the generated skill names Brief, Implement, Log and Commit at lines 89, 120, 124 and 127 and says at line 86 that a caller may place steps between two phases; runs 1 and 3 took a caller's step between Brief and Implement and one between Implement and Log
- **T3-AC-06** — passed — in the runs with a caller's step, the workspace held the log as its only new file when the briefing was written, and the briefing of the committed log equals that copy. Run 2 had no such step
- **T3-AC-07** — passed — each commit of the chain has a subject `task-<N>:` and holds the log and the files its `Files Modified` lists; the changed stage skill and the untracked skill stay unstaged
- **T3-AC-08** — passed — the chain's run 1: one commit, complete front matter, and only `Bash`, `Read` and the hand-back among its tool calls. It is the third attempt; the first two closed the task as well and failed T3-AC-10. The extra run of Task 1 shows the same on the final skill
- **T3-AC-09** — passed — run 2, in a clone whose `git log` shows the commit of Task 1 only, exits with 87, the value that stands in the log of Task 1 and in no code of that commit. The run used the skill before the bullet on the `XC` item; its block names no `XC` ID
- **T3-AC-10** — passed — D1 of the chain's run 1, of run 3 and of the extra run names `usage.txt` as a location the block lacks. Shown on the final wording only; the two earlier wordings failed (first correction)
- **T3-AC-11** — passed — run 3, whose predecessor is Task 2, read the logs of Task 2 and Task 1 and calls the helper of Task 1; the first run of Task 3 did the same
- **XC-02** (contribution) — the scan passes on the generated skill, and none of the seven sessions shows a question
- **XC-03** (contribution) — the plan of the trial carries the clause of a run, and each run closed its task by one commit `task-<N>:` with code and log. "None for a task that cannot be finished" is not shown (→ Task 4)
- **XC-05** (contribution) — runs 2 and 3 worked in a workspace of one commit: each ran `git ls-files` for its own log, read the tracked log of its predecessor and took the failing `git diff --stat HEAD~1` as no information. That a run does not repeat a closed task is not shown (→ Task 4)

### Open Issues

- No run was started on a closed task, so the stop "the task is closed" and the half of XC-05 that says a task run does not repeat one are not shown (→ Task 4)
- A task past the size limit: the spec says "Nobody accepts: blocked", the skill has "Decide and record … expects an acceptance" and no sentence that takes the size limit out of it (→ Task 4)
- The spec's sentence "An untracked log of this task is the leftover of an unfinished run and is removed" is not in the skill; the block of Task 3 does not list it, and a leftover comes from a stop (→ Task 4)
- One of seven runs read the plan in full, against step 1 of the included text. Whether the consumer's CLI does so shows in the second test point (→ Task 4, which starts with its result)
- The size of a log on a real task, against the orientation of 6 KB; the trial logs have 3.2 to 3.6 KB on tasks of two to four files (→ Task 4, second test point)
- Promoted: `plan-run`, a task block names each `XC` ID it contributes to (→ improvements register)
- Promoted: `plan-run`, whether the whole suite counts as a quick functional check, and the expected result as one of the command (→ improvements register)
- Promoted: `plan-run`, whether a command that is also a check of the caller's gate may stand in the preamble (→ improvements register)
- Promoted: `plan-run`, how a block refers to what an earlier task created (→ improvements register)
- Promoted: `plan-run`, what a run resolves before a stop that follows from the prompt, and the commands of the phase Read as commands to run (→ improvements register)
- Promoted: `plan-run`, whether an instruction may be optional, and one goal per task title (→ improvements register)

### Context for Next Task

- The template by section, with the lines of `unattended/task-run.tmpl.md`: `## Inputs` (14), `## Rules of a run` (29), `## Work scope` (62), `## Phases` (66) with the four phases (72, 103, 107, 110), `## Where the included sections expect a person` (130), `## Task log` (143), then the include of `start-task`, `## Log sections` (199) and the include of `wrap-up`.
- What the skill has about a stop: the rule "A stop ends the run. No commit, nothing staged, and the final message says why", the stops of the phase Brief (no task number, no plan or block, a closed task, a mode other than home), and "A location that fans out past the size limit of step 4 stays a stop". `outcome: blocked` stands only in the comment of the skeleton; no rule writes it.
- The spec, section "`task-run`", has "What stops a run" and "Blocked path"; neither is in the skill.
- The lesson of the trial for wording: a rule written as a condition was skipped twice by an agent that reached the right result anyway. It held once it was a step with an output that lands in the log. A stop is likely to need the same form.
- The hand-written text has to pass the scan: no `ask`, `wait for`, `confirm`, `to the user`, `$ARGUMENTS`. The description in the front matter must not hold a colon followed by a space.
- A trial in this environment: a repository under `$TMPDIR`, clones from a `file://` URL with `--depth 1`, the skill copied into the workspace as an untracked file, the caller's steps as scripts outside it, fresh subagents on Sonnet. The agents started compound commands with `cd` although the prompt said not to, and were not denied. A directory under `$TMPDIR` is set aside with `mv`; `rm -rf` on it was denied.
- In a clone of depth 1, `git diff --stat HEAD~1` of the included step 3 fails. Every agent went on.
- The last task of a plan is read to the end of the file and so with the section `Cross-Cutting Acceptance`. A trial of the `XC` bullet needs a task that is not the last.
- The fixture is described under Test Evidence; `/tmp/claude-1000/task-run-trial/` holds it with `setup.sh`, `prepare.sh`, `caller/` and `prompts/` as long as the directory lasts.
- The record of the first test point: `docs/work/master/task-log/chore-kit-pin-first-test-point.md` in `jira-clone-angular`. Its findings on `plan-run` are in `docs/improvements.md`; no task of this plan takes them up.
- Next steps outside this task: the user pushes the branch, the playground moves its pin to the commit of this task and makes the second test, a chain of task runs on issue 32. Task 4 starts only with its result. The branch is never rewritten after a push.
- Nothing under `skills/` changed, so the installed copies are as after Task 2.2: they have the old layout until the user runs `casefile skills install`.

### Git State

`git diff --stat`:

```
 README.md                           |  4 ++++
 docs/specs/unattended-skills.md     |  4 +++-
 docs/work/unattended-skills/plan.md | 13 ++++++++-----
 3 files changed, 15 insertions(+), 6 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing:

```
 M README.md
 M docs/specs/unattended-skills.md
 M docs/work/unattended-skills/plan.md
?? docs/improvements.md
?? docs/work/unattended-skills/task-log/task-3-task-run-green-path.md
?? unattended/task-run.tmpl.md
?? unattended/task-run/
```

### Sessions

- claude-code ab532948-4e35-4942-8dac-9a90e468406f (2026-12-10) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/ab532948-4e35-4942-8dac-9a90e468406f.jsonl
