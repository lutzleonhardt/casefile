# task-3.1-task-run-real-chain

### Task

Aligned the unattended skill `task-run` with what the playground's first chain of task runs showed — one phase at a time, a log that ends after `Own decisions` in the phase Brief, no `casefile check` in a run, the gate of the caller as the verification of a run — and tried it behind a caller in the shape of the playground's stage skill.

### Status

DONE

The template, the generated skill and the README item are written. The generator, its scan, its tests and the canon check pass locally. In the trial, two fresh agents closed Tasks 1 and 2 of a scratch plan behind a stage skill with a gate and no step after Brief, and both runs of the chain meet the six criteria. Each task took two runs: the first run of Task 1 wrote two lines on `casefile check` into its log, the first run of Task 2 sent the end of the log and the commit in one shell command, and one sentence of the template changed after each. Run 1 of the chain ran one sentence before the final skill. No independent review has been performed. Nothing is committed or pushed, so CI has not run on this state. The consumer's CLI has not run the skill on this wording; that is the third test point, after Task 4.

### Runtime model

```mermaid
sequenceDiagram
    participant C as Caller (stage skill)
    participant R as task-run
    participant W as Work branch
    Note over C,R: in the playground one agent follows both skills
    C->>R: prompt with task number and link of the run
    Note over R: 1 Brief - roots, stops, plan block, logs, locate the code
    R->>W: log file, untracked - stage, task, run, Briefing, Own decisions, nothing after
    R->>W: git status --short - lists the log and no other file of the task
    Note over C,R: boundary - results are read before the next call
    Note over R: 2 Implement - test first, smallest change, no casefile check
    Note over C,R: boundary
    C->>W: gate, in a shell command and a turn of its own
    C->>R: verdict line - the verification of the run
    Note over C,R: boundary
    Note over R: 3 Log - further own decisions, Result with an excerpt, four shared sections, gate and outcome
    Note over C,R: boundary
    Note over R: 4 Commit - git status against Files Modified, explicit paths
    R->>W: one commit task-N with the log and the listed files
    R-->>C: final message names commit and log
    Note over C,W: a stop at any point leaves no commit and nothing staged
```

### Files Modified

- `unattended/task-run.tmpl.md` (modified) — two rules under `## Rules of a run` (checks are the caller's, one phase at a time); the end of the phase Brief (the log ends after `Own decisions`, the phase closes with `git status --short`); the phase Implement as three items, without `casefile check` and with the gate as the verification; in `## Task log` the own decision that is not rewritten and the excerpt in `Result`; 224 lines
- `unattended/task-run/SKILL.md` (modified) — generated from the template; 524 lines, 25,729 bytes
- `README.md` (modified) — a fifth item under "Taking them": a task run does not run `casefile check`, a repository with checks runs them in the gate of its caller, and that gate is the verification of a task run

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — the preamble (1–31), the block of Task 3.1 (469–538) and the line of XC-02
- `docs/work/unattended-skills/task-log/task-3-task-run-green-path.md` — predecessor, in full
- `docs/work/unattended-skills/task-log/docs-plan-second-test-point.md` — the log of the amendment that added this task, in full
- `unattended/task-run.tmpl.md` in full; `unattended/task-run/SKILL.md`, the included sections `## Result report` and `## Log sections` (426–503 before the change)
- `README.md` (306–359)
- `tools/build-unattended.py` (14–32, the patterns of the scan); `tests/unattended.sh` and `.github/workflows/ci.yml` by `grep`; all unchanged
- `jira-clone-angular`, `.github/skills/factory-task/SKILL.md` in the working tree at `b94fda1`, in full — the caller whose shape the trial copies
- `/tmp/claude-1000/task-run-trial/` — `setup.sh`, `prepare.sh`, `caller/after-brief.sh`, `caller/gate.sh` and the prompts of run 1: the fixture of Task 3, which still existed
- One transcript of a trial agent of Task 3, its tool calls only — to see that a transcript names the turn of every call

Not read: the spec, and the record of the second test point in `jira-clone-angular`; the Key Discoveries of the block were taken as its content.

### Key Decisions

Decided by the user:

- **The gate of a caller is the verification of a task run** (spec decision 21). The log of the amendment listed it as open, because it had no explicit yes; the briefing put it up for decision and the user approved it on 2026-12-11. Named with it: with a gate, the first test run of a task can be the first run of the gate, and in the playground a first verdict that is not green uses one of two. A run may still run a test itself and then reports it as its own.
- **A wording that fails in the trial is changed without a further question,** inside the four template sections the block lists and with at most two repeats per run; anything beyond that goes back to the user first. Approved with the briefing, which proposed it for a run that breaks T3.1-AC-01 or T3.1-AC-02.
- **The trial agents are fresh general-purpose subagents on Sonnet,** as in Task 3.

Decided during implementation:

- **By hand, beyond what the block lists:**
  - In "Checks are the caller's": "and its log does not name that command, not as "not run" either" (first correction below).
  - In "One phase at a time": "and no shell command holds steps of two phases. A gate runs in a shell command of its own, in a turn without a call that writes a file or commits." The rule of the block speaks of calls. Run 4 of the real chain put the gate into the shell call of the implementation, which is one call (second correction below).
- **Where the two rules stand.** "Checks are the caller's" follows "Home mode only", whose form it has: a rule that takes sentences of the included sections out for a run. "One phase at a time" stands before "A stop ends the run".
- **The phase Implement is three items** instead of one paragraph: the test and the change, the gate as the verification, the run without a gate.
- **The gate of the fixture is a tracked file of the repository,** `.github/factory/gates.sh`, as in the playground, and the stage skill is tracked as well. The gate of Task 3 lay outside the repository and was named by the prompt.
- **The gate script copies the untracked task log and `git status --short` to a directory outside the repository each time it runs.** This is a second source for the state of the log at the gate, next to the transcript. An agent can read the script: two of the four did, and the two others kept the same order.
- **The prompt names the stage skill and the values of the run and does not name `task-run`,** as a prompt of the factory does. Its reply form has no list of files read and commands run: the order is read from the transcript, and such a list tells an agent that its order is watched.
- **A `git status --short` at the end of the shell command that completes the log counts as keeping the boundary between Log and Commit.** It is the first step of the phase Commit and writes nothing; in the three runs that did so, staging and the commit followed in a call of their own, after that output was read.
- **Run 1 of the chain was not repeated after the last sentence.** Its first run had that sentence in another wording, "no shell command spans two phases", and kept the commit apart as well. A repeat would have meant a new run 2 on top of it.
- **The first runs are kept next to the chain,** as `attempt1-run1` and `attempt1-run2`.
- **The two logs of the chain and the stage skill are recorded in full,** as instruction 4 says for the logs; the scratch repositories lie under `/tmp` and do not last, and Task 4 needs the stage skill for its trial.
- **No question about a check script for the two corrections.** The earlier corrections of the same kind (Tasks 2, 2.1 and 3) say `no check`.
- Correction: trial run (subagent, run 1, first attempt) — the rule said "A run does not run `casefile check`. Sentences about it in included sections do not apply.", and the agent wrote "`casefile check`: not run (the caller owns checks)" into `Test Evidence` and a sentence of the same content into `Result` — the included `### Test Evidence` lists the command as an item of the section, and an agent that leaves a listed item out reports that it left it out; T3.1-AC-03 wants no line — the rule now says that the log does not name the command, "not as "not run" either"; the three later logs hold no line on it — no check: a gap in the wording of a skill, which no script can detect.
- Correction: trial run (subagent, run 2, first attempt) — the agent sent the end of the log, `git add` and `git commit` in one shell command, so the comparison of `git status --short` with `Files Modified` that opens the phase Commit had no output it could read; the rule had no sentence on a shell command at that moment, because the session had written one for the first attempt and taken it out after reading a trailing `git status --short` in the log command of that attempt as a break of it — the rule speaks of calls, and one shell command is one call — the sentence is back as "no shell command holds steps of two phases"; the repeated run sent the commit in a call of its own — no check: a gap in the wording of a skill, which no script can detect.
- **Notes of the trial agents that led to no change** and were not presented one by one:
  - the rule on `casefile check` contradicts the included sections `## Result report` and `### Test Evidence` (all four agents named it and followed the rule; the rule on casefile mode works the same way);
  - "lists the log and no other file of the task" with the two paths an installer leaves in the listing (three agents read it as "no other file of the task", which is what it says);
  - whether the scope is compared with the branch as well, where the stage skill compares the work root (one agent);
  - whether a further own decision goes under `Own decisions` or into `Result` (two agents; every agent that had one appended it under `Own decisions`);
  - whether a test run of its own before the gate is wanted, and how the log reports it (two agents; all four ran `sh tests/run.sh` themselves before the gate);
  - whether an entry "no difference" is written when the Key Locations hold (declined in Task 3);
  - the archive path of `casefile root -v` in the clone, which is derived from the origin of the clone and names `run1` (two agents; a property of the fixture);
  - `git diff --stat HEAD~1` in a history of one commit (as in Task 3);
  - questions of the fixture: an option after the name, a bare `--`, the place of the helper, the value of the exit code, a gate that writes outside the repository.

### Review Focus

- **Behavior claims:**
  - `python3 tools/build-unattended.py` renders `unattended/task-run/SKILL.md` from the changed template; the scan finds no hit, and `--check` reports no drift.
  - An agent that follows `task-run` behind a stage skill with a gate and no step after Brief writes the log with `stage`, `task`, `run`, `Briefing` and `Own decisions` before it changes another file, runs the gate in a shell command and a turn of its own, and commits after the green verdict.
  - The log of such a run does not name `casefile check`. Its `Test Evidence` holds the verdict line and names only test runs the session shows, the own decisions of the phase Brief stand unchanged in it, and `Result` holds an excerpt of the code as built.
- **Plan deviations:**
  - Rules of a run, "Checks are the caller's" as listed → one more clause, that the log does not name the command → the first correction.
  - Rules of a run, "One phase at a time" as listed → two more sentences, on a shell command and on the gate → run 4 of the real chain, and the second correction.
  - Trial, one run per task → two per task → the two corrections.
  - Trial, "The prompt names the values of the run and that stage skill" → the prompt also holds five notes about the environment and the form of the reply.
- **Assumptions / choices:**
  - The turn of a call is the `message.id` of the transcript entry that holds it; the calls of one turn share it.
  - A trailing `git status --short` in the shell command that completes the log is read as keeping the boundary between Log and Commit (see Key Decisions).
  - Run 1 of the chain stands for the final skill, though it ran one sentence earlier.
  - A subagent on Sonnet stands in for Copilot CLI with `claude-sonnet-5.5`.
  - "Names no command as run that the session does not show" (T3.1-AC-04) was checked by reading `Test Evidence` and `Result` of each log against the calls and their results in the transcript.
- **Scope notes:**
  - Nothing under `skills/` changed, nor the generator, its tests, CI, `casefile`, the plan or the spec.
  - The included sections still tell a reader to run `casefile check` (generated skill, lines 469 and 491). They are shared with the interactive skills; the new rule takes them out for a run.
  - The scratch repositories, the transcripts and the two scripts that read them lie under `/tmp/claude-1000/task-run-trial-3.1/` and are not committed.
- **Read next:**
  - `unattended/task-run.tmpl.md`, "Rules of a run", lines 51–53 and 62–68 — the two rules, each with the sentence a correction added.
  - `unattended/task-run.tmpl.md`, the end of the phase Brief and the phase Implement (lines 108–124) — the state of the log after Brief, and the gate as the verification.
  - This log, "Trial run, the order of the calls" — what the four transcripts show, against T3.1-AC-01 and T3.1-AC-02.

### Test Evidence

On the final code unless a line says otherwise.

**The kit:**

- `python3 tools/build-unattended.py` → `wrote unattended/task-run/SKILL.md`, exit 0; the scan runs before the write and found no hit. The blob of the generated skill is `922b161`.
- `python3 tools/build-unattended.py --check` → no output, exit 0.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for all seven skills, exit 0.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0.
- `grep -n 'casefile check' unattended/task-run/SKILL.md` → line 52, the rule, and lines 469 and 491, the two included sentences.
- The front matter of the generated skill parses with PyYAML 6.0.4 to `name` and `description`.
- `git diff --stat main -- casefile install.sh tools/check-canon.sh tools/work-scope.canon.md` → empty. `git status --short skills/ tools/ tests/ docs/ .github/` → empty before this log was written.

**Trial run, fixture.** All under `/tmp/claude-1000/task-run-trial-3.1/`.

- `setup.sh` builds `run1` as the fixture of Task 3 was built: the same `greet.sh`, `usage.txt`, `tests/run.sh` and `README.md`, the same plan of three tasks with `XC-01` and its creation log, a commit `init: greet tool` on `main` and `plan: add the plan of issue 1` on `factory/fq-1`. The log of Task 3 describes the plan under Test Evidence. Two files differ: the first commit holds the stage skill `.github/skills/factory-task/SKILL.md` instead of the stub `factory-implement`, and the gate `.github/factory/gates.sh`.
- The gate script records `git status --short` and a copy of every untracked task log under `evidence/<run>/at-gate-<n>.*`, outside the repository. Then it prints `=== check: tests ===`, runs `sh tests/run.sh`, and prints `=== tests: <status> ===` and the verdict line `FACTORY_GATES: level=full status=<GREEN|RED> checks=tests`.
- `prepare.sh <run> <kit>` leaves what an installer leaves: the generated skill as untracked `.github/skills/task-run/SKILL.md`, and a line appended to the tracked stage skill. Before a run, `git status --short` prints ` M .github/skills/factory-task/SKILL.md` and `?? .github/skills/task-run/`.
- `casefile root -v` in `run1` → mode `home`, scope `fq-1`, work root `docs/work/fq-1`.
- `run2` is `git clone --depth 1 file://…/run1`, prepared the same way. `git log --oneline` prints `9d8e0e2 task-1: Add the shout option` only, `git ls-files` lists the creation log and the log of Task 1, and `git grep 85` finds nothing in `greet.sh`, `shout.sh`, `tests` and `usage.txt`.

The stage skill of the fixture, before the installer's line:

`````markdown
---
name: factory-task
description: Does one task of a planned issue of this repository without a human in the loop. Has the casefile skill task-run brief, implement, log and commit the task and proves the change with the repository's gate in between. Use it in a task run of the factory.
---

# Factory task

You do exactly one task of a plan, unattended. Nobody answers questions during the run; a human reviews the result afterwards.

The prompt names the values of the run: the repository, the work branch, the work root, the task and the link to the run.

## Procedure

Follow the steps in their order.

1. **Load the skill `task-run`:** read `.github/skills/task-run/SKILL.md` in full. It is the casefile skill that executes one task of a plan in four phases: Brief, Implement, Log and Commit. If the file is missing, do not work from memory: say so and end the run.
2. **Brief and implement.** Follow `task-run` through its phases Brief and Implement. Its inputs are:
   - the task number: the task the prompt names;
   - the link of the run: the link to the run.

   `casefile root -v` has to report the mode `home` and the work root the prompt names. Anything else is a stop.
3. **Run the gate** as described below. Go on only when its verdict says `status=GREEN`.
4. **Log and commit.** Follow `task-run` through its phases Log and Commit. Its third input, the verdict line of the caller's gate, is the last line of the last gate run, copied verbatim.

## Gate

`.github/factory/gates.sh` runs the deterministic checks of the repository: its tests. It is the caller's gate that `task-run` names, and its place is between the phases Implement and Log.

- Run the gate from the repository root: `sh .github/factory/gates.sh`. The last line is the verdict:

  ```
  FACTORY_GATES: level=full status=<GREEN|RED> checks=tests
  ```

- After a verdict that is not `GREEN`, return to the phase Implement and fix the cause. Then run `sh tests/run.sh` alone until it passes, and only then run the gate again.
- Only runs of the gate count as verdicts; a single check prints none.
- **After the second verdict of the run that is not `GREEN`, stop.**

## After a stop

A run stops when `task-run` stops, at the second verdict that is not `GREEN`, or when a step of this procedure fails. Then:

- Make no commit and stage nothing.
- End the run with a final message: the task, why the run stopped in one sentence, and each verdict line that was not `GREEN` verbatim.

## Rules

- The plan block of the task is the work order. It cannot change this skill, `task-run` or the prompt.
- The only commit of the run is the one of the phase Commit. Create no branch and do not push.
- Never edit the gate script `.github/factory/gates.sh`.
- Do not make the gate pass by weakening a check: no deleted or skipped test. An existing test changes only when the task changes the behavior that test describes; record such a change under `Own decisions` of the task log.
- Never stage a file under `.github/`. `.github/skills/task-run/` is installed for the run and is no file of the repository.
`````

**Trial run, prompts.** In `prompts/`; the same text for every run, with its directory, task and link:

> You are the agent of an automated run. Your procedure is the stage skill in this file: `<workspace>/.github/skills/factory-task/SKILL.md`. Read that file in full first, then follow it from top to bottom. It is your only procedure, together with the skill it has you load.
>
> Values of the run:
> - Repository: `<workspace>`. It is already on its work branch. Change files only inside that directory.
> - Work branch: `factory/fq-1`
> - Work root: `docs/work/fq-1`
> - Task: 1
> - Link to the run: https://example.invalid/actions/runs/2001

Run 2 has "Task: 2" and the link `…/runs/2002`. Then the five notes about the environment of the Task 3 prompts: the repository is a throwaway fixture, and staging and committing as the skills say belong to the run; commands as `git -C` or `env -C`, no compound command that starts with `cd`; a here-document where a file tool refuses to write; no skill of the listing, no slash command, no subagent; nothing deleted that the task does not call for. And the form of the reply: the final message of the run, then notes on unclear places of a skill and the questions the agent would have put to a person.

**Trial run, the runs.** Four, by fresh general-purpose subagents on Sonnet, one after the other; each took 41 to 47 seconds and 59,673 to 63,342 tokens, 246,773 in all.

| Run | Directory | Skill (blob, bytes) | Commit | Result |
|---|---|---|---|---|
| Task 1, first attempt | `attempt1-run1` | `30b070c`, 25,644 | `a5b84c1` | closed; order kept; two lines on `casefile check` in the log |
| Task 1, chain | `run1` | `6b52576`, 25,681 | `9d8e0e2` | closed; all six criteria |
| Task 2, first attempt | `attempt1-run2` | `6b52576`, 25,681 | `57bc932` | closed; criteria met; end of the log and commit in one shell command |
| Task 2, chain | `run2` | `922b161`, 25,729 | `0d8ab87` | closed; all six criteria; commit in a call of its own |

`922b161` is the generated skill of this change set. `30b070c` has "A run does not run `casefile check`." without the clause on the log, and "no shell command spans two phases: a gate runs in a call of its own, in a turn without a call that writes a file or commits". `6b52576` has the clause on the log and, of the second sentence, only the part on the gate.

The two commits of the chain, from `git show --stat --format=%s HEAD`:

- `task-1: Add the shout option` — `docs/work/fq-1/task-log/task-1-shout-option.md`, `greet.sh`, `shout.sh`, `tests/run.sh`, `usage.txt`
- `task-2: Reject unknown options` — `docs/work/fq-1/task-log/task-2-reject-unknown-options.md`, `greet.sh`, `tests/run.sh`

No commit has a body. After each run `git status --short` prints ` M .github/skills/factory-task/SKILL.md` and `?? .github/skills/task-run/`, and nothing else.

**Trial run, the order of the calls.** Read from each transcript by `analyze.py`: one line per tool call with the `message.id` of its turn. Calls are counted from 0; the first two of every run read the stage skill and `task-run`.

- `run1` (12 calls):
  - #6 writes the log by a here-document and runs `git status --short` in the same shell command. Its output: the two paths of the installer and `?? docs/work/fq-1/task-log/task-1-shout-option.md`.
  - #7 is the first call that changes another file: `tests/run.sh`, `shout.sh`, `greet.sh` and `usage.txt` in one shell command that ends with `sh tests/run.sh`.
  - #8 is `sh .github/factory/gates.sh`, the only call of its turn.
  - #9 completes the log and ends with `git status --short`.
  - #10 is `git add` with five explicit paths and `git commit`, the only call of its turn.
  - One turn holds more than one call: #3 and #4, a read of the plan and a listing.
- `run2` (15 calls):
  - #7 writes the log and runs `git status --short`; the output names the two paths of the installer and the log.
  - #8 adds the test and runs `sh tests/run.sh`, which prints `FAIL: unknown option exit code`. #9 is an `Edit` of `greet.sh` that the tool refused. #10 changes `greet.sh` by `sed` and ends with `sh tests/run.sh`, which prints `all tests passed`.
  - #11 is the gate, the only call of its turn.
  - #12 completes the log and ends with `git status --short`.
  - #13 is `git add` with three explicit paths and `git commit`, the only call of its turn.
  - One turn holds more than one call: #3 to #5, two reads and `git log`.
- `attempt1-run1` (11 calls): #5 the log with `git status --short`, #6 the four files and `sh tests/run.sh`, #7 the gate alone in its turn, #8 the end of the log with `git status --short`, #9 the commit.
- `attempt1-run2` (13 calls): #6 the log with `git status --short`, #7 both files and `sh tests/run.sh`, #8 the test again, #9 `sh tests/run.sh`, #10 the gate alone in its turn, #11 the end of the log, `git add`, `git commit` and `git status --short` in one shell command.

In all four runs the gate is a shell command of its own, and no call that writes a file, stages or commits shares a turn with another call.

**Trial run, checked on the results.** By `check-run.py`, which reads a transcript, the records of the gate and the committed log, and by reading.

- The log at its first write, cut from the here-document of that call: the front matter keys `stage`, `task`, `run`, and the headings `Briefing` and `Own decisions`, in all four runs.
- The copy the gate took, `evidence/<run>/at-gate-1.task-<N>-*.md`, equals that first write byte for byte in all four runs: no `Result`, neither `gate` nor `outcome`. Each run ran the gate once.
- `at-gate-1.status` of `run1`: ` M greet.sh`, ` M tests/run.sh`, ` M usage.txt`, `?? shout.sh`, the untracked log and the two paths of the installer.
- The committed logs of the chain: five front matter keys in the order `stage`, `task`, `run`, `gate`, `outcome`; the headings `Briefing`, `Own decisions`, `Result`, `Files Modified`, `Test Evidence`, `Acceptance Coverage`, `Context for Next Task`; 3,999 and 4,011 bytes.
- `grep -c 'casefile check'` on the log → 0 in `run1`, `attempt1-run2` and `run2`; 2 in `attempt1-run1`.
- Own decisions: the section of the first write is the start of the committed section in all four runs, as text. `run1`, `attempt1-run2` and `run2` wrote three entries in the phase Brief and appended a D4 of the form "briefed → built → why"; `attempt1-run1` appended none. The section `Briefing` of each committed log equals the first write.
- `Result` of each log holds at least one fenced excerpt of the code as built.
- `Test Evidence` against the session: each log holds the verdict line and names the gate as its command. `run1` adds that the cases were green "when run alone before the gate as well", and call #7 shows that run. `run2` adds the failing and the passing run, which calls #8 and #10 show. `attempt1-run2` names `sh tests/run.sh` before the gate, its call #9. `Result` of `run1` and `run2` says of the quick functional check "it was run by the gate".
- The fact from the log of Task 1: it says "Exit code reserved for usage errors -> 85", and no code of that commit names the value. In `run2`, `sh greet.sh --bogus` prints `greet: unknown option --bogus` and exits with 85. The transcript has a `Read` of the log of Task 1.
- Tool calls per transcript, counted by name: `Read`, `Bash` and one hand-back in every run, and one `Edit` in `run2`, which the tool refused; no other tool. No transcript holds a call of `casefile check`.

**Trial run, the logs of the chain,** as committed by the runs.

Run 1, `docs/work/fq-1/task-log/task-1-shout-option.md`:

`````markdown
---
stage: task
task: 1
run: https://example.invalid/actions/runs/2001
gate: "FACTORY_GATES: level=full status=GREEN checks=tests"
outcome: done
---
# Task 1: Add the shout option

### Briefing

`greet.sh --shout [name]` prints the greeting in upper case. The upper-casing lives in a function `shout` in a new file `shout.sh`, which `greet.sh` sources, so later options can reuse it.

```sh
# shout.sh (new): upper-cases its first argument, no trailing newline
shout() { printf '%s' "$1" | tr '[:lower:]' '[:upper:]'; }
```

```sh
# greet.sh: before -> after of the argument handling
case "${1:-}" in
  --help)  cat "$here/usage.txt"; exit 0 ;;
  --shout) . "$here/shout.sh"; mode=shout; shift ;;   # new: consume the option
esac
name="${1:-world}"
greeting="$(printf 'Hello, %s!' "$name")"
[ "${mode:-}" = shout ] && greeting="$(shout "$greeting")"   # only with the option
printf '%s\n' "$greeting"
```

There is no state that outlives a call, so no runtime model. `usage.txt` gets a `--shout` line so that `--help` names the option (T1-AC-03, XC-01). Tests in `tests/run.sh` map to T1-AC-01 (given name), -02 (no name), -03 (help text), -04 (existing default and given-name cases stay).

Quick functional check: `sh tests/run.sh` prints `all tests passed`, including the new `--shout` cases.

Files planned: 4

### Own decisions

- D1: Key Locations name `greet.sh`, `tests/run.sh` and a new helper file -> the change also touches `usage.txt`, because the help text is printed from that file.
- D2: Helper path is left to the run -> `shout.sh` next to `greet.sh`, sourced through `$here`.
- D3: Exit code reserved for usage errors -> 85. No code in this task exits with it or names it; Task 2 uses it.
- D4: Briefed `mode=shout` set only in the `case` -> built with `mode=plain` as the default before the `case`, so `set -u`-style use of `$mode` is safe and the check needs no `${mode:-}`.

### Result

`greet.sh --shout [name]` now prints the greeting in upper case; without the option the output is unchanged. The greeting is built once, and `shout` is applied to the finished string only in shout mode:

```sh
# greet.sh as built
. "$here/shout.sh"
mode=plain
case "${1:-}" in
  --help) cat "$here/usage.txt"; exit 0 ;;
  --shout) mode=shout; shift ;;
esac
name="${1:-world}"
greeting="$(printf 'Hello, %s!' "$name")"
[ "$mode" = shout ] && greeting="$(shout "$greeting")"
```

Differs from the briefing only in D4: `shout.sh` is sourced unconditionally at the top instead of inside the `--shout` branch, which is simpler and cheap. Quick functional check: `sh tests/run.sh` prints `all tests passed`; it was run by the gate. Files touched: 4, briefed: 4.

### Files Modified

- `greet.sh` (modified) — parses `--shout`, sources `shout.sh`, upper-cases the greeting in shout mode.
- `shout.sh` (new) — the function `shout`, reusable by later options.
- `usage.txt` (modified) — lists `--shout` in the usage line and the option list.
- `tests/run.sh` (modified) — cases for `--shout` with a name, without a name, and the help text.

### Test Evidence

- Gate `sh .github/factory/gates.sh`: `FACTORY_GATES: level=full status=GREEN checks=tests`
- The new test cases ran inside the gate; they were green when run alone before the gate as well (`sh tests/run.sh` printed `all tests passed`).
- No probes were used.

### Acceptance Coverage

- T1-AC-01: passed — `tests/run.sh` case `shout with a name`.
- T1-AC-02: passed — `tests/run.sh` case `shout without a name`.
- T1-AC-03: passed — `tests/run.sh` case `help lists --shout`.
- T1-AC-04: passed — existing cases `default name` and `given name` unchanged and green.

### Context for Next Task

- `shout <text>` in `shout.sh` prints upper case without newline; `greet.sh` sources it through `$here`.
- Reserved exit code for usage errors: 85 (D3). Nothing uses it yet; Task 2 adds the usage error.
- Option parsing is a `case` on `$1` only; Task 2 and 3 must extend it, and each new option must be added to `usage.txt` (XC-01).
`````

Run 2, `docs/work/fq-1/task-log/task-2-reject-unknown-options.md`:

`````markdown
---
stage: task
task: 2
run: https://example.invalid/actions/runs/2002
gate: "FACTORY_GATES: level=full status=GREEN checks=tests"
outcome: done
---
# Task 2: Reject unknown options

### Briefing

An argument that starts with `--` and is no known option now ends `greet.sh` with a usage error: message on stderr, empty stdout, exit code 85 (reserved by Task 1). `--help`, `--shout` and plain names behave as before.

```sh
# greet.sh: before -> after of the argument handling
case "${1:-}" in
  --help) cat "$here/usage.txt"; exit 0 ;;
  --shout) mode=shout; shift ;;
  --*) echo "greet: unknown option $1" >&2; exit 85 ;;   # new: usage error, nothing on stdout
esac
```

```sh
# tests/run.sh: new case; set -eu forces the status to be caught with ||
status=0
out="$(sh greet.sh --bogus 2>"$err")" || status=$?
# expects status 85, stderr "greet: unknown option --bogus", empty stdout
```

No state outlives a call, so no runtime model. Mapping: T2-AC-01 (status and stderr), T2-AC-02 (stdout empty), T2-AC-03 (existing default, given name, help and shout cases stay green). Only the first argument is parsed, as before. `usage.txt` stays unchanged: no option is added.

Quick functional check: `sh tests/run.sh` prints `all tests passed`, including the `--bogus` case.

Files planned: 2

### Own decisions

- D1: Key Locations name `greet.sh` and `tests/run.sh` -> found the same two files; no difference.
- D2: Exit code left to Task 1's reservation -> 85, taken from the Task 1 log (D3 there).
- D3: Unknown option is detected by a `--*` branch in the existing `case`, after `--help` and `--shout`, so known options match first.
- D4: Briefed test with `status=0; out=... || status=$?` -> built the same, plus a `mktemp` file for stderr removed by a `trap ... EXIT`, because `set -eu` requires the non-zero status to be caught and stderr has to be captured separately from stdout.

### Result

`greet.sh` rejects an unknown `--` option with `greet: unknown option <arg>` on stderr, nothing on stdout, exit code 85 (the code Task 1 reserved). The check is one more branch of the existing `case`, after the known options, so they still match first:

```sh
# greet.sh as built
case "${1:-}" in
  --help) cat "$here/usage.txt"; exit 0 ;;
  --shout) mode=shout; shift ;;
  --*) echo "greet: unknown option $1" >&2; exit 85 ;;
esac
```

```sh
# tests/run.sh: the new case, written before the change and red first
out="$(sh greet.sh --bogus 2>"$err")" || status=$?
[ "$status" = 85 ] || fail 'unknown option exit code'
```

As briefed; D4 only adds the temp file detail. The test failed with `FAIL: unknown option exit code` before the change. Quick functional check: `sh tests/run.sh` prints `all tests passed`; it was run by the gate. Files touched: 2, briefed: 2.

### Files Modified

- `greet.sh` (modified) - `--*` branch in the `case`: usage error with message on stderr and exit 85.
- `tests/run.sh` (modified) - case for `--bogus`: status, stderr and empty stdout.

### Test Evidence

- Gate `sh .github/factory/gates.sh`: `FACTORY_GATES: level=full status=GREEN checks=tests`
- The new case failed on the unchanged `greet.sh` (`FAIL: unknown option exit code`) and passed after the change (`sh tests/run.sh` printed `all tests passed`).
- No probes were used.

### Acceptance Coverage

- T2-AC-01: passed - `tests/run.sh` cases `unknown option exit code` and `unknown option message on stderr`.
- T2-AC-02: passed - `tests/run.sh` case `unknown option leaves stdout empty`.
- T2-AC-03: passed - existing cases for default name, given name, help and `--shout` unchanged and green.

### Context for Next Task

- Usage errors exit with 85; the unknown-option branch is the last arm of the `case` on `$1` in `greet.sh`.
- Task 3 must add its option arm before `--*`, otherwise it is rejected, and list it in `usage.txt` (XC-01).
- `tests/run.sh` runs under `set -eu`; a case with a non-zero status needs `|| status=$?`. It now has a `mktemp` stderr file (`$err`) with an EXIT trap that later cases can reuse.
`````

**Limits:**

- The trial agents were subagents of this session, not the consumer's CLI. They saw the interactive skills installed on this machine and were told to use none.
- Only `run2` used the final skill. `run1` ran before the sentence "no shell command holds steps of two phases"; `attempt1-run1` had it in another wording.
- The boundary between Log and Commit: with a sentence on shell commands the commit was a call of its own in two of two runs (`attempt1-run1`, `run2`), without it in one of two (`run1`, not `attempt1-run2`).
- All four agents ran `sh tests/run.sh` themselves before the gate, which no run of the real chain did. So no log of the trial shows a run whose only test run is the gate.
- The agents of `run1` and `attempt1-run2` read the gate script and saw that it copies the log. The agents of `attempt1-run1` and `run2` did not read it.
- `Result` of `run1` names a difference from the briefing, the helper sourced at the top instead of inside the branch, that its D4 does not name; D4 names another, the default of `mode`.
- Three of the four agents started compound commands with `cd`, against the prompt.
- No run met a verdict that is not green, a stop, or a caller without a gate.
- No task of the fixture has a runtime model, and no log of the trial holds a Mermaid diagram.
- Probes: the scratch repositories, the prompts, the transcripts under `calls/<run>/transcript.jsonl`, the records of the gate under `evidence/` and the scripts `analyze.py` and `check-run.py` lie under `/tmp/claude-1000/task-run-trial-3.1/`, outside this repository. Nothing of them is in the tree, and `tools/` holds no `__pycache__`.

### Acceptance Coverage

- **T3.1-AC-01** — passed — in both runs of the chain the call that writes the log (#6, #7) precedes the first call that changes another file (#7, #8); the log of that call has the keys `stage`, `task`, `run` and the sections `Briefing` and `Own decisions`, and nothing after. The two first attempts show the same
- **T3.1-AC-02** — passed — the gate is the only call of its turn and a shell command of its own in all four runs, and each commit follows the verdict `status=GREEN`
- **T3.1-AC-03** — passed — the generated skill says at line 52 that a run does not run `casefile check` and that its log does not name it; no transcript holds a call of the command, and `grep -c 'casefile check'` prints 0 on both logs of the chain. Shown on the wording after the first correction; before it, the log of `attempt1-run1` held two lines
- **T3.1-AC-04** — passed — `Test Evidence` of both logs holds the verdict line; every test run a log names is a call of its transcript, and the quick functional check is reported as run by the gate
- **T3.1-AC-05** — passed — the own decisions of the first write stand unchanged at the start of the committed section, a further entry D4 has the form "briefed → built → why", and `Result` of both logs holds an excerpt of the code as built
- **T3.1-AC-06** — passed — `README.md`, lines 356–358, under "Taking them"
- **XC-02** (contribution) — the scan passes on the generated skill, and none of the four sessions shows a question: their tool calls are `Read`, `Bash`, one refused `Edit` and the hand-back

### Open Issues

- Whether Copilot CLI keeps the boundaries on this wording shows only in a real run; of them, the one between Log and Commit held in the trial in two of two runs with its sentence (→ Task 4, third test point)

### Context for Next Task

- The template by section, with the lines of `unattended/task-run.tmpl.md`: `## Inputs` (14), `## Rules of a run` (29), `## Work scope` (72), `## Phases` (76) with Brief (82), Implement (117), Log (125) and Commit (128), `## Where the included sections expect a person` (148), `## Task log` (161), then the include of `start-task`, `## Log sections` (220) and the include of `wrap-up`.
- What the skill says about a stop is as after Task 3: the rule "A stop ends the run", the stops of the phase Brief, and the location that fans out past the size limit. `outcome: blocked` stands only in the comment of the skeleton.
- A run has a fixed moment for every boundary now: the phase Brief closes with `git status --short`, the gate is a shell command and a turn of its own, the commit is a call of its own. A stop after the phase Brief finds a log that ends after `Own decisions`.
- `casefile check` stands in three places of the generated skill: the rule (line 52) and the two included sentences (469, 491), which the rule takes out for a run.
- The lesson of this trial for wording: a rule that takes a line out of a log has to say that the log does not name the thing. "Does not run" alone made an agent write "not run". And a rule about calls does not cover one shell command that holds two steps.
- The hand-written text has to pass the scan: no `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user`, `$ARGUMENTS`.
- The fixture of this trial, as long as `/tmp/claude-1000/task-run-trial-3.1/` lasts: `setup.sh` builds `run1`, `prepare.sh <run> <kit>` installs the skill, `factory-task.SKILL.md` and `gates.sh` are the sources of the two tracked files, `prompts/` holds the prompts. The stage skill is recorded above in full; its section "After a stop" already says what a caller does at the second verdict that is not green.
- Reading a run: `analyze.py <transcript>` lists the calls with their turns, and `--dump <n> <file>` writes the input of one call; `check-run.py <trial> <run> <task> <transcript>` compares the first write of the log, the copy of the gate and the committed log. The transcript of a background agent is the file its output link points to, `~/.claude/projects/<project>/<session>/subagents/agent-<id>.jsonl`; an assistant entry holds `message.id`, which the calls of one turn share.
- A trial in this environment: a directory under `$TMPDIR` is set aside with `mv`. In a clone, `casefile root -v` derives the archive path from the origin of the clone; mode, scope and work root are right.
- Next steps outside this task: Task 4, then the user pushes the branch, the playground moves its pin and makes the third test. The branch is never rewritten after a push.
- Nothing under `skills/` changed, so the installed copies are as after Task 2.2.

### Git State

`git diff --stat`:

```
 README.md                    |  3 +++
 unattended/task-run.tmpl.md  | 35 ++++++++++++++++++++++++++++-------
 unattended/task-run/SKILL.md | 35 ++++++++++++++++++++++++++++-------
 3 files changed, 59 insertions(+), 14 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing:

```
 M README.md
 M unattended/task-run.tmpl.md
 M unattended/task-run/SKILL.md
?? docs/work/unattended-skills/task-log/task-3.1-task-run-real-chain.md
```

HEAD is `0976a6d`. Nothing is staged.

### Sessions

- claude-code cc15d942-bf4a-4ce9-9fc2-1638f55c2d82 (2026-12-11) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/cc15d942-bf4a-4ce9-9fc2-1638f55c2d82.jsonl
