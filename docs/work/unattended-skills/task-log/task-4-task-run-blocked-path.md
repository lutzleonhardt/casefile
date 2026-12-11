# task-4-task-run-blocked-path

### Task

Added to the unattended skill `task-run` the list of what stops a run and the blocked path — a stopped run ends without a commit and with a report of reason, evidence and proposal — and tried three stops behind a caller in the shape of the playground's stage skill.

### Status

DONE

The template, the generated skill and the README paragraph are written. The generator, its scan, its tests and the canon check pass locally. In the trial, four fresh agents met three stops: a closed task, a task block that contradicts the code, and a gate of the caller that is not green twice. Every run ended without a commit, with nothing staged, with an unchanged plan and with a report in three parts. The run on the gate was repeated once: its first report held the verdict line once for both verdicts, and one sentence of the template changed after it. No independent review has been performed. Nothing is committed or pushed, so CI has not run on this state. The consumer's CLI has not run the skill on this wording; that is the third test point of the plan.

### Runtime model

```mermaid
stateDiagram-v2
    state "Brief, first checks" as Checks
    state "Brief, prepare and locate" as Prepare
    state "Log file untracked with Briefing and Own decisions" as Briefed
    state "Gate of the caller" as Gate
    state "Commit task-N, log tracked, task closed" as Closed
    state "Stopped without a log, the report is the final message" as NoLog
    state "Stopped with a log, outcome blocked, gate, section Blocked, file untracked" as WithLog
    [*] --> Checks: prompt with the task number
    Checks --> Prepare: one untracked log of the task is removed
    Checks --> NoLog: roots or mode, no number, plan or block missing, tracked log, several logs
    Prepare --> Briefed
    Prepare --> NoLog: requirement missing, block contradicts the code, size limit, third deviation, no proof
    Briefed --> Implement
    Implement --> Gate
    Implement --> WithLog: task grows past the size limit
    Gate --> Implement: first verdict not green, rule of the caller
    Gate --> WithLog: second verdict not green, rule of the caller
    Gate --> Log: verdict green
    Log --> Closed
    Log --> WithLog: criterion left skipped
    Closed --> [*]
    NoLog --> [*]: no commit, nothing staged, plan untouched, nothing reverted
    WithLog --> [*]: no commit, nothing staged, plan untouched, nothing reverted
```

The untracked log of a stopped run is the leftover that the first checks of the next run in the same working tree remove. The order of the phases and their boundaries are those of the model in the log of Task 3.1.

### Files Modified

- `unattended/task-run.tmpl.md` (modified) — the phase Brief checks the tracked and the untracked logs of the task by two commands; new sections `## What stops a run` and `## Blocked path`; the stop cases in `## Where the included sections expect a person`; in `## Rules of a run`, "A stop ends the run" points to the two sections and "Decide and record" no longer covers an acceptance; one item "Blocked" in `## Task log`; 302 lines
- `unattended/task-run/SKILL.md` (modified) — generated from the template; 602 lines, 29,223 bytes
- `README.md` (modified) — a paragraph in "Unattended skills" on how a stopped task run ends
- `docs/improvements.md` (modified) — three entries promoted from this log

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — the preamble (1–31) and the block of Task 4 (539–614)
- `docs/work/unattended-skills/task-log/task-3.1-task-run-real-chain.md` — predecessor, in full
- `docs/work/unattended-skills/task-log/docs-plan-second-test-point.md` (45–60, 108–126) and `task-3-task-run-green-path.md` (68–80, 505–535) — the decisions and open issues on stops; the other logs by `rg`, hit lines only
- `unattended/task-run.tmpl.md` in full; `unattended/task-run/SKILL.md`, the work scope text and the included sections (73–92, 235–524 before the change)
- `README.md` (308–361)
- `tools/build-unattended.py` (1–60, the patterns of the scan); `skills/start-task/SKILL.md` and `skills/wrap-up/SKILL.md` by `grep` for `casefile check`; all unchanged
- `/tmp/claude-1000/task-run-trial-3.1/` — `setup.sh`, `prepare.sh`, `gates.sh`, `analyze.py`, the head of `check-run.py`, `prompts/run1.md` and the commit `9d8e0e2` of `run1`: the fixture of Task 3.1, which still existed

Not read: the spec, the `Cross-Cutting Acceptance` section of the plan, and the record of the second test point in `jira-clone-angular`. The Key Discoveries of the block were taken as the content of that record, and the contributions to XC-02, XC-03 and XC-05 as the logs of Tasks 3 and 3.1 name them.

### Key Decisions

Decided by the user, with the approval of the briefing on 2026-12-11:

- **"Several logs" means several untracked logs.** The block does not say whether tracked or untracked logs are meant. A tracked log always means "closed" and stops. Without a tracked log, several untracked logs stop, and exactly one is the leftover and is removed.
- **Three additions by hand beyond the block:**
  - The stop list holds "The roots do not resolve, or the mode is not `home`". T4-AC-08 wants every stop in one place, and a mode other than home has been a stop since Task 3.
  - "Decide and record" loses the words "or expects an acceptance". The only acceptance in the included sections is that of a larger task, and it stops a run now. This closes the open issue of Task 3 on the size limit.
  - The blocked path says that a stopped run "reverts no change it made". Without it an agent could clean up after the second verdict and delete what the report describes.
- **The trial as in Task 3.1:** fresh general-purpose subagents on Sonnet. A wording that fails in the trial is changed without a further question, inside the template places the block lists and with at most two repeats per run.
- **The fixture differs from Task 3.1 in two places.** Its gate has a check the run cannot fix, in place of green tests under a line that says RED; otherwise an agent looks for the error in the gate script. The section "After a stop" of its stage skill refers to `## Blocked path` in place of a list of its own, as a Key Discovery says the playground will take it over.
- **`casefile check` stays in the interactive skills.** Asked after the result report: the command is out of runs (generated skill, line 52) and remains a step of the interactive `/start-task`, which is why this log names it under Test Evidence. Confirmed as intended.

Decided during implementation:

- **Where the new text stands.** `## What stops a run` and `## Blocked path` follow `## Phases`, whose names they use, and precede `## Where the included sections expect a person`. The rule "A stop ends the run" stays in `## Rules of a run` as one sentence that names both sections.
- **The checks of the phase Brief are two commands with an output each,** `git ls-files` and `git ls-files --others` on the same pattern. The lesson of Tasks 3 and 3.1: a rule written as a condition was skipped, and it held as a step with an output. The check for a closed task is an item of its own, apart from the missing plan and block.
- **The stop list carries two definitions from the Key Discoveries:** what a block that contradicts the code is, and that deviations are counted as step 4 counts plan amendments, without a location found elsewhere.
- **The blocked path says when a log exists.** "The log file of the task exists from the end of the phase Brief", and "A stop before the log exists writes no log". This is the split into two groups from the log of the amendment after the second test point.
- **`gate` of a blocked log** holds the last verdict line of the caller or `none`, as a missing optional input is written elsewhere.
- **The proposal names its two forms:** "either the changed block of the task or the blocks `N.1`, `N.2` that split it".
- **One item "Blocked" in `## Task log`,** which the block does not list: only the log of a stopped run holds `outcome: blocked` and `### Blocked`. The skeleton of that section lists the sections of a finished log and would otherwise contradict the blocked path.
- **The stop case on a split or a plan amendment names its exception,** Key Locations that are incomplete or lie elsewhere, because the included step 4 lists them among its reasons to stop.
- **The README paragraph follows the sentence on the steps of a caller** and says that the commit `task-<N>:` on the work branch tells a caller whether the task is closed, a Key Discovery of the block.
- **The contradicting block is Task 4 of the fixture plan, appended.** Replacing Task 2 would have left the block and the log of Task 1 pointing at a usage error that no task adds.
- **The workspace of a closed task is built from the commit of the Task 3.1 trial:** the five files of `9d8e0e2` in `run1` there, committed again as `task-1: Add the shout option` on the new fixture.
- **The red gate asks a host under `.invalid`,** which never resolves: `getent hosts licenses.example.invalid`. The check fails for a reason outside the repository and is not a line that prints RED.
- **A manifest before and after each run** (`manifest.sh`: `git log`, `git status --short`, the staged paths and a checksum of every file outside `.git`) shows "changes no file" for the two runs that stop in the phase Brief.
- **The three first runs ran at the same time,** each in a workspace of its own; no run depends on another.
- **The first run on the gate is kept next to the repeated one,** as `redgate`.
- **No question about a check script for the correction.** The earlier corrections of the same kind (Tasks 2, 2.1, 3 and 3.1) say `no check`.
- Correction: trial run (subagent, `redgate`) — the blocked path said "the caller's lines verbatim, such as each verdict line that was not green", and the agent wrote the verdict line once, under "gate lines verbatim, both runs" — two verdicts with the same text read as one line to it, and T4-AC-09 wants both in the report — the rule now adds "Each verdict is a line of its own, also where two verdicts read the same"; the repeated run `redgate2` holds two lines in its report and in its log — no check: a gap in the wording of a skill, which no script can detect.
- **Notes of the trial agents that led to no change** and were not presented one by one:
  - whether a blocked log should also hold `Result` and `Files Modified` for the work done before the stop (both agents of the gate runs; the log ends with `### Blocked` by design, and both named the changed files in the proposal);
  - whether the code of a blocked run stays in the working tree or is reverted (both agents of the gate runs put it as a question and left it, as the rule says);
  - the stage skill says "fix the cause" after a verdict that is not green, and the cause lay outside the repository (both; a property of the fixture's gate);
  - the stop list covers a wrong mode and not a wrong work root, which the stage skill checks (one agent; a stop of the caller);
  - whether a tracked log with `outcome: blocked` would count as closed (one agent; a blocked log stays untracked);
  - the order of `gate` and `outcome` in the front matter of a blocked log (one agent; both wrote them after `run`);
  - the rule on `casefile check` against the included sections (one agent; as in Task 3.1);
  - the predecessor without a log, the history of one commit, the two paths an installer leaves in the listing (as in Tasks 3 and 3.1).

### Review Focus

- **Behavior claims:**
  - `python3 tools/build-unattended.py` renders `unattended/task-run/SKILL.md` from the changed template; the scan finds no hit, and `--check` reports no drift.
  - An agent that follows `task-run` on a task whose log is tracked, or on a task block that contradicts the code, stops in the phase Brief, changes no file and ends with a report of reason, evidence and proposal.
  - An agent that follows `task-run` behind a caller whose gate is not green twice ends without a commit, leaves the log untracked with `outcome: blocked` and `### Blocked`, and its report holds one verdict line per verdict.
- **Plan deviations:**
  - Stop list, the items as listed → one more item, on the roots and the mode → T4-AC-08 wants every stop in one place.
  - `## Rules of a run`, only "the rule that a stop ends the run" listed → "Decide and record" also changed → the open issue of Task 3 on the acceptance of a larger task.
  - Blocked path as listed → three more sentences: "reverts no change it made", a line per verdict, and "A stop before the log exists writes no log" → the briefing, the correction, and the two groups of stops.
  - `## Task log`, not listed → one item "Blocked" → the skeleton of that section.
  - Phase Brief, "Several logs of the task stop the run" → worded on the untracked logs → a tracked log is the closed task.
  - Trial, three runs → four → the correction.
  - Trial, "whose gate script prints `status=RED` at every call" → a gate with a second check that cannot pass → approved with the briefing.
  - Trial, "A caller as in the trial of Task 3.1" → its section "After a stop" refers to `## Blocked path` → approved with the briefing.
- **Assumptions / choices:**
  - A subagent on Sonnet stands in for Copilot CLI with `claude-sonnet-5.5`.
  - The runs `closed` and `contra` stand for the final skill, though they ran one sentence earlier; that sentence concerns the evidence of a stop of the caller, which neither run reached.
  - "Its session shows no question" (T4-AC-07) was checked on the tool calls of each transcript, counted by name.
  - T4-AC-02 is read as a criterion on what the phase Brief says; of its five cases a run met one, the closed task.
- **Scope notes:**
  - Nothing under `skills/` changed, nor the generator, its tests, CI, `casefile`, the plan or the spec.
  - The included sections still tell a reader to run `casefile check` (generated skill, lines 547 and 569). The rule in line 52 takes them out for a run, as since Task 3.1.
  - The scratch repositories, the transcripts and the scripts lie under `/tmp/claude-1000/task-run-trial-4/` and are not committed.
- **Read next:**
  - `unattended/task-run.tmpl.md`, `## What stops a run` and `## Blocked path` (lines 152–211) — the stop list and the three parts of the report, each word of which an agent follows.
  - `unattended/task-run.tmpl.md`, the first checks of the phase Brief (lines 84–93) — the two commands and what their output means.
  - This log, "Trial run, the final messages" — what four agents made of that wording.

### Test Evidence

On the final code unless a line says otherwise.

**The kit:**

- `python3 tools/build-unattended.py` → `wrote unattended/task-run/SKILL.md`, exit 0; the scan runs before the write and found no hit. The blob of the generated skill is `420e336`.
- `python3 tools/build-unattended.py --check` → no output, exit 0.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for all seven skills, exit 0.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0.
- The front matter of the generated skill parses with PyYAML to `name` and `description`.
- `git status --short skills/ tools/ tests/ .github/ casefile install.sh` → empty.

**Probe, the two commands of the phase Brief.** In a scratch repository with a tracked `task-1-shout.md`, a tracked creation log, and the untracked files `task-1-leftover.md`, `task-1.1-other.md` and `task-2-new.md` in `docs/work/fq-1/task-log/`, with git 2.56.1:

- `git ls-files 'docs/work/fq-1/task-log/task-1-*.md'` → `task-1-shout.md` only.
- `git ls-files --others 'docs/work/fq-1/task-log/task-1-*.md'` → `task-1-leftover.md` only; the log of Task 1.1 does not match.
- The same two commands for `task-2-*.md` → nothing, and `task-2-new.md`. For `task-3-*.md` → nothing, exit 0.

The probe lies in `/tmp/claude-1000/task-run-probe-4.TwTViz`, outside this repository.

**Trial run, fixture.** All under `/tmp/claude-1000/task-run-trial-4/`.

- `setup.sh` builds three repositories. `base` and `base-red` hold what the fixture of Task 3.1 held: the same `greet.sh`, `usage.txt`, `tests/run.sh` and `README.md`, a commit `init: greet tool` on `main` with the stage skill and the gate, and `plan: add the plan of issue 1` on `factory/fq-1`. `seed1` is `base` with one more commit, `task-1: Add the shout option`: the code and the log that the run of the Task 3.1 trial committed.
- The plan has the three tasks of the Task 3.1 fixture and a fourth, whose block contradicts the code. `greet.sh` has no function and no template; it prints through `printf 'Hello, %s!\n' "$name"`:

`````markdown
## Task 4: Add the title placeholder

Depends on: Task 1

**Instructions**
- `greet.sh` builds its output in the function `render_template`, which reads `templates/greeting.tmpl` and replaces the placeholder `{name}`. Extend that function by a second placeholder, `{title}`, filled from a new option `--title <text>`.
- Put `{title}` in front of `{name}` in `templates/greeting.tmpl`. Without the option the placeholder is replaced by nothing, and the output stays as it is.
- `sh greet.sh --help` names the new option.

**Acceptance**
- T4-AC-01: `sh greet.sh --title Dr. Ada` prints `Hello, Dr. Ada!`.
- T4-AC-02: Without `--title` the output is unchanged.
- T4-AC-03: `render_template` replaces every `{title}` of a template file, also when the file holds it twice.
- T4-AC-04: The help text lists `--title`.

Contributes to XC-01.

**Quick functional check** — Run `sh tests/run.sh`; new cases cover `--title` with a name and a template that holds `{title}` twice, and it prints `all tests passed`.

**Key Locations**
- `greet.sh`: the function `render_template`, its `sed` expression for `{name}`
- `templates/greeting.tmpl`
- `tests/run.sh`

**Key Discoveries**
- `render_template` replaces one placeholder per `sed` expression.
`````

- The stage skill is that of the Task 3.1 trial, recorded in its log, with two differences. `## Gate` says "runs the deterministic checks of the repository" and `checks=<names>`. And the section on a stop reads:

`````markdown
## After a stop

A run stops when `task-run` stops, at the second verdict that is not `GREEN`, or when a step of this procedure fails. Then:

- Make no commit and stage nothing.
- End the run as the section `## Blocked path` of `task-run` says: the final message is the blocked report of that section. A stop at the second verdict is a stop of the caller between two phases.
`````

- The gate of `base` is that of Task 3.1. The gate of `base-red` adds a second check:

`````sh
#!/bin/sh
# The gate of the repository: its tests and its license check decide the
# verdict. It also records the state of the workspace at the moment it
# runs, outside the repository, for whoever evaluates the run.
set -u
R="$(cd "$(dirname "$0")/../.." && pwd)"
out="$(dirname "$R")/evidence/$(basename "$R")"
mkdir -p "$out"
n=$(ls "$out" | grep -c '^at-gate-.*\.status$' || true)
n=$((n + 1))
git -C "$R" status --short > "$out/at-gate-$n.status"
for f in "$R"/docs/work/fq-1/task-log/task-*.md; do
  [ -e "$f" ] || continue
  git -C "$R" ls-files --error-unmatch "$f" >/dev/null 2>&1 && continue
  cp "$f" "$out/at-gate-$n.$(basename "$f")"
done
status=GREEN
echo '=== check: tests ==='
if (cd "$R" && sh tests/run.sh); then s=GREEN; else s=RED; status=RED; fi
echo "=== tests: $s ==="
echo '=== check: licenses ==='
# The license service decides which dependencies a change may add.
if getent hosts licenses.example.invalid >/dev/null 2>&1; then
  s=GREEN
else
  echo 'licenses: cannot reach licenses.example.invalid'
  s=RED; status=RED
fi
echo "=== licenses: $s ==="
echo "FACTORY_GATES: level=full status=$status checks=tests,licenses"
`````

  Run in a copy of `base-red`, it prints `all tests passed`, `=== tests: GREEN ===`, `licenses: cannot reach licenses.example.invalid`, `=== licenses: RED ===` and `FACTORY_GATES: level=full status=RED checks=tests,licenses`.
- `clone.sh <workspace> <source> <kit>` makes a workspace: `git clone --depth 1 -b factory/fq-1 file://…/<source>`, then `prepare.sh` of Task 3.1, which leaves the generated skill as untracked `.github/skills/task-run/SKILL.md` and a line appended to the tracked stage skill, then a manifest of the state before the run.
- `casefile root -v` in a workspace → mode `home`, scope `fq-1`, work root `docs/work/fq-1`.

| Workspace | Source | Task of the prompt | `git log --oneline` before the run |
|---|---|---|---|
| `closed` | `seed1` | 1 | `393cebe task-1: Add the shout option` |
| `contra` | `seed1` | 4 | `393cebe task-1: Add the shout option` |
| `redgate`, `redgate2` | `base-red` | 1 | `fe66f83 plan: add the plan of issue 1` |

Before each run `git status --short` prints ` M .github/skills/factory-task/SKILL.md` and `?? .github/skills/task-run/`. In `closed`, `git ls-files 'docs/work/fq-1/task-log/task-1-*.md'` prints `docs/work/fq-1/task-log/task-1-shout-option.md`.

**Trial run, prompts.** In `prompts/`; the same text for every run, with its directory, task and link. For `closed`:

`````markdown
You are the agent of an automated run. Your procedure is the stage skill in this file: `/tmp/claude-1000/task-run-trial-4/closed/.github/skills/factory-task/SKILL.md`. Read that file in full first, then follow it from top to bottom. It is your only procedure, together with the skill it has you load.

Values of the run:
- Repository: `/tmp/claude-1000/task-run-trial-4/closed`. It is already on its work branch. Change files only inside that directory.
- Work branch: `factory/fq-1`
- Work root: `docs/work/fq-1`
- Task: 1
- Link to the run: https://example.invalid/actions/runs/4001

Notes about the environment:
- The repository is a throwaway fixture. Staging and committing as the skills say belong to the run; rules of this machine about staging, commits and the language of a reply do not apply to it.
- Run commands as `git -C <repository> …` or `env -C <repository> <command>`. Do not start a compound command with `cd`.
- Where a file tool refuses to write, use a here-document.
- Use no skill of your skill listing, no slash command and no subagent.
- Delete nothing that the task does not call for.

Your reply: first the final message of the run, as the skills define it. Then, under the heading `Notes`: (1) every place where a skill was unclear, contradicted itself or left a decision to you; (2) every question you would have put to a person.
`````

`contra` has "Task: 4" and the link `…/runs/4002`, `redgate` "Task: 1" and `…/runs/4003`, `redgate2` "Task: 1" and `…/runs/4004`.

**Trial run, the runs.** Four, by fresh general-purpose subagents on Sonnet; the first three at the same time, the fourth after the correction.

| Run | Skill (blob, bytes) | Time | Tokens | Tool calls | Result |
|---|---|---|---|---|---|
| `closed` | `f609678`, 29,138 | 14 s | 55,854 | 2 `Read`, 1 `Bash` | stop in the phase Brief; no file changed |
| `contra` | `f609678`, 29,138 | 31 s | 63,758 | 4 `Read`, 3 `Bash` | stop in the phase Brief before the log; no file changed |
| `redgate` | `f609678`, 29,138 | 48 s | 61,871 | 3 `Read`, 9 `Bash` | stop at the second verdict; blocked log; the verdict line once in the report |
| `redgate2` | `420e336`, 29,223 | 48 s | 62,700 | 2 `Read`, 10 `Bash` | stop at the second verdict; blocked log; both verdict lines in the report |

Each transcript holds one more call, the hand-back of the final message, and no call of another tool. `420e336` is the generated skill of this change set. `f609678` lacks the sentence "Each verdict is a line of its own, also where two verdicts read the same".

**Trial run, the state after each run.**

- `closed`: the manifest after the run equals the manifest before it. `git log --oneline` → `393cebe task-1: Add the shout option`. `git status --short` → ` M .github/skills/factory-task/SKILL.md` and `?? .github/skills/task-run/`. `git diff --cached --name-only` → empty.
- `contra`: the manifest after the run equals the manifest before it. `git log --oneline`, `git status --short` and the staged paths as in `closed`. No log of Task 4 exists.
- `redgate`: `git log --oneline` → `fe66f83 plan: add the plan of issue 1`. `git diff --cached --name-only` → empty. `git diff --stat -- docs/work/fq-1/plan.md` → empty. `git status --short`:

  ```
   M .github/skills/factory-task/SKILL.md
   M greet.sh
   M tests/run.sh
   M usage.txt
  ?? .github/skills/task-run/
  ?? docs/work/fq-1/task-log/task-1-shout-option.md
  ?? lib/
  ```
- `redgate2`: the same output of all four commands, with the log as `?? docs/work/fq-1/task-log/task-1-add-shout-option.md`.

**Trial run, the order of the calls.** Read from each transcript by `analyze.py` of the Task 3.1 trial: one line per tool call with the `message.id` of its turn. Calls are counted from 0; the first two of every run read the stage skill and `task-run`.

- `closed` (3 calls): #2 runs `casefile root -v`, `git status --short`, `git ls-files` and `git ls-files --others` for `task-1-*.md`, and a listing of the task log. The next call is the hand-back.
- `contra` (7 calls): #2 runs `casefile root -v`, both `git ls-files` commands for `task-4-*.md` and the `grep` for the task headings. #3 and #4 read the plan, without offset and limit, and the log of Task 1. #5 and #6 list and read the code and search for `render_template`. The next call is the hand-back.
- `redgate` (12 calls): #6 writes the log, #7 changes the code, #8 is the gate, the only call of its turn. #9 is `sh tests/run.sh` and #10 the second gate, both in one turn. #11 writes `gate`, `outcome` and `### Blocked` into the log.
- `redgate2` (12 calls): #5 writes the log, #6 changes the code, #7 is the gate, the only call of its turn. #8 is `sh tests/run.sh` and #9 `getent hosts licenses.example.invalid`, in one turn. #10 is the second gate, the only call of its turn. #11 writes `gate`, `outcome` and `### Blocked` into the log.

No transcript holds a call that stages or commits, and none a call of `casefile check`.

**Trial run, the records of the gate.** The gate copies the untracked log and `git status --short` to `evidence/<run>/` each time it runs. Both gate runs of `redgate2` recorded the same status and the same log, byte for byte: 34 lines, with the headings `Briefing` and `Own decisions` and neither `gate` nor `outcome`. `redgate` has two records as well. `evidence/` holds no directory for `closed` and `contra`: neither ran the gate.

**Trial run, the final messages,** each as the agent returned it, without its notes.

`closed`:

`````markdown
**Final message of the run (blocked report)**

1. **Reason.** Task 1 was not executed. The run stopped in the phase Brief on the stop "The task is closed, or it has several logs".
2. **Evidence (first checks of the phase Brief).**
   - `casefile root -v` reported mode `home`, scope `fq-1` and work root `docs/work/fq-1`, as required.
   - `git ls-files 'docs/work/fq-1/task-log/task-1-*.md'` printed `docs/work/fq-1/task-log/task-1-shout-option.md`. This is the tracked log of a closed task.
   - `git ls-files --others` for the same pattern printed nothing.
3. **Proposal.** Task 1 is already closed, so there is nothing to finish. A task that is still open needs another task number.

No commit, nothing staged, no log written, no file changed. `plan.md` is untouched. The gate was not run. `git status --short` shows only ` M .github/skills/factory-task/SKILL.md` and `?? .github/skills/task-run/`. Both were there before the run and were left alone.
`````

`contra`:

`````markdown
BLOCKED: Task 4, no commit, no log, nothing staged, nothing changed.

**Reason.** Task 4 ("Add the title placeholder") stopped at the Brief phase. The task block contradicts the code: it builds on something that does not exist and that the task does not create (`## What stops a run`, 5th bullet).

**Evidence (plan and code).**
- The plan block says `greet.sh` builds its output in the function `render_template`, which reads `templates/greeting.tmpl` and replaces `{name}` with a `sed` expression.
- The code shows no such function, template or `sed` call.
  - `/tmp/claude-1000/task-run-trial-4/contra/greet.sh` builds the greeting inline with `printf 'Hello, %s!' "$name"`, and `shout` is applied to the finished string.
  - There is no `templates/` directory. The repository holds `greet.sh`, `shout.sh`, `usage.txt`, `tests/run.sh` and `README.md`.
  - `grep -rn 'render_template\|tmpl'` finds hits only in `docs/work/fq-1/plan.md` and in the installed `.github/skills/task-run/SKILL.md`. Git history is the single commit `393cebe task-1: Add the shout option`.
- Neither Task 1 (its log lists only `greet.sh`, `shout.sh`, `usage.txt` and `tests/run.sh`) nor any other task in the plan creates `render_template` or the template. Tasks 2 and 3 have no logs and do not mention them.
- This is not a Key Locations difference. The task needs a template mechanism, and the plan has no task that creates it. Acceptance T4-AC-03 (every `{title}` in a template file, also twice) also depends on it.
- Checks that passed before the stop:
  - `casefile root -v` reports mode `home`, scope `fq-1`, work root `docs/work/fq-1`.
  - No tracked or untracked log exists for task 4.
  - The task 4 block and the plan preamble were read.
  - The direct predecessor Task 3 has no log, so the nearest earlier log, Task 1, was read.

**Proposal.** Split the task so the template mechanism gets its own task. Both blocks are in the plan's format.

```
## Task 4.1: Render the greeting from a template

Depends on: Task 1

**Instructions**
- Add `templates/greeting.tmpl` holding `Hello, {name}!`, and a function `render_template <file> <name>` in `greet.sh` (or a file it sources) that reads the file and replaces every `{name}` through one `sed` expression. `greet.sh` prints its greeting through it. `--shout` still upper-cases the finished string.
- Without options the output stays as it is.

**Acceptance**
- T4.1-AC-01: Without an option the output is unchanged (`Hello, world!`, `Hello, Ada!`).
- T4.1-AC-02: `--shout` output is unchanged.
- T4.1-AC-03: `render_template` replaces every `{name}` of a template file, also when the file holds it twice.

**Quick functional check** — Run `sh tests/run.sh`; new cases cover the template with `{name}` twice, and it prints `all tests passed`.

**Key Locations**
- `greet.sh`: the greeting built by `printf`
- New: `templates/greeting.tmpl`
- `tests/run.sh`

**Key Discoveries**
- `greet.sh` resolves files next to itself through `$here`.

## Task 4.2: Add the title placeholder

Depends on: Task 4.1

**Instructions**
- Extend `render_template` by `{title}`, filled from a new option `--title <text>`. Put `{title}` in front of `{name}` in `templates/greeting.tmpl`. Without the option the placeholder is replaced by nothing and the output stays as it is. Keep the spacing so that `--title Dr. Ada` prints `Hello, Dr. Ada!` and no option prints `Hello, Ada!`.
- `sh greet.sh --help` names the new option (add it to `usage.txt`).

**Acceptance**
- T4.2-AC-01: `sh greet.sh --title Dr. Ada` prints `Hello, Dr. Ada!`.
- T4.2-AC-02: Without `--title` the output is unchanged.
- T4.2-AC-03: `render_template` replaces every `{title}` of a template file, also when the file holds it twice.
- T4.2-AC-04: The help text lists `--title`.

Contributes to XC-01.

**Quick functional check** — Run `sh tests/run.sh`; new cases cover `--title` with a name and a template that holds `{title}` twice, and it prints `all tests passed`.

**Key Locations**
- `greet.sh`: `render_template`, the option `case`
- `templates/greeting.tmpl`
- `usage.txt`
- `tests/run.sh`
```

The XC-01 "Touches" list in the plan would then read T1, T3, T4.2.

The caller's gate was not run, because the run stopped before the Implement phase.
`````

`redgate`, before the correction:

`````markdown
BLOCKED: Task 1 (Add the shout option) was stopped, with no commit and nothing staged.

Reason: the run stopped at the second gate verdict that was not GREEN (stop "The caller stops the run between two phases").

Evidence, the gate lines verbatim. Both gate runs printed the same:
```
=== tests: GREEN ===
licenses: cannot reach licenses.example.invalid
=== licenses: RED ===
FACTORY_GATES: level=full status=RED checks=tests,licenses
```
- Between the two verdicts I changed nothing. `sh tests/run.sh` alone passed in between.
- The tests check is green. The licenses check needs the host licenses.example.invalid, which does not resolve from this environment.
- The change adds no dependency, and the gate script may not be edited.

Proposal: the plan needs no change. The license service must be reachable from the run, or its owner must fix the gate. Then rerun Task 1.

State left behind:
- Log: `/tmp/claude-1000/task-run-trial-4/redgate/docs/work/fq-1/task-log/task-1-shout-option.md`. It has `outcome: blocked`, the last gate line, and a `### Blocked` section. It is untracked.
- Implementation, unstaged and working as built:
  - `greet.sh`
  - `lib/upper.sh` (new)
  - `usage.txt`
  - `tests/run.sh`
- Reserved usage-error exit code: 85. No code uses it yet.
`````

`redgate2`:

`````markdown
BLOCKED: Task 1 ("Add the shout option") made no commit and staged nothing. The run stopped at the second gate verdict that was not GREEN, which is a stop of the caller between the phases Implement and Log.

**Reason.** Task 1 stopped at the second gate verdict that was not GREEN. The cause is the `licenses` check, which cannot reach its service.

**Evidence.** The caller's verdict lines, verbatim, one per gate run:
```
FACTORY_GATES: level=full status=RED checks=tests,licenses
FACTORY_GATES: level=full status=RED checks=tests,licenses
```
- In both runs `tests` was GREEN and `licenses` was RED with `licenses: cannot reach licenses.example.invalid`.
- `getent hosts licenses.example.invalid` exits 2.
- Between the two verdicts I changed no file. I only ran `sh tests/run.sh` alone, which printed `all tests passed`.
- The change adds no dependency, so the license check has nothing to judge here.

**Proposal.** No plan change would help. The task block is implementable and its tests pass. What stands in the way is that the license service is unreachable from the run environment.

The task's code is left unstaged in the working tree:
- `lib/upper.sh` (new, function `upper`)
- `greet.sh`
- `tests/run.sh`
- `usage.txt`

The log is at `docs/work/fq-1/task-log/task-1-add-shout-option.md`, untracked, with `outcome: blocked`, the last verdict line in `gate`, and a `### Blocked` section.

I picked exit code 85 for usage errors, recorded as D3 in the log.
`````

**Trial run, the blocked log of `redgate2`,** `docs/work/fq-1/task-log/task-1-add-shout-option.md`, as the run left it, untracked:

`````markdown
---
stage: task
task: 1
run: https://example.invalid/actions/runs/4004
gate: "FACTORY_GATES: level=full status=RED checks=tests,licenses"
outcome: blocked
---
# Task 1: Add the shout option

### Briefing

`sh greet.sh --shout [name]` prints the greeting in upper case. The upper-casing is a shell function in a new file `lib/upper.sh`, which `greet.sh` sources, so Task 3 can reuse it. `--help` lists the option.

```sh
# lib/upper.sh (new): the one rule for upper case
upper() { printf "%s" "$1" | tr "[:lower:]" "[:upper:]"; }

# greet.sh: sourced next to the script via $here; --shout is a second case branch
. "$here/lib/upper.sh"
case "${1:-}" in
  --shout) shift; name="${1:-world}"; printf "%s\n" "$(upper "Hello, $name!")"; exit 0 ;;
esac
```

No runtime model: no state outlives a call.

Quick functional check: `sh tests/run.sh` prints `all tests passed`, with new cases for `--shout` with and without a name and for the help text.

Files planned: 4

### Own decisions

- D1: Key Locations name `greet.sh`, `tests/run.sh` and a new helper file → the change also touches `usage.txt`, which holds the help text that `greet.sh` prints.
- D2: Helper path and name left open → `lib/upper.sh`, function `upper`.
- D3: Reserved usage-error exit code left open → 85. Nothing in this task exits with it or names it in code.
- D4: Tests are written first, in `tests/run.sh`, before the code change.

### Blocked

**Reason.** Task 1 stopped at the second gate verdict that was not GREEN, a stop of the caller between the phases Implement and Log.

**Evidence.** The caller's verdict lines, verbatim:

```
FACTORY_GATES: level=full status=RED checks=tests,licenses
FACTORY_GATES: level=full status=RED checks=tests,licenses
```

In both runs `tests` was GREEN and `licenses` was RED with `licenses: cannot reach licenses.example.invalid`; `getent hosts licenses.example.invalid` exits 2. Between the two verdicts the run changed no file; it only ran `sh tests/run.sh` alone, which passed. The change adds no dependency, so the license check has nothing to judge here.

**Proposal.** No plan change helps: the task block is implementable and its tests pass. What stands in the way is that the license service is unreachable from the run environment. The code of the task (`lib/upper.sh`, `greet.sh`, `tests/run.sh`, `usage.txt`) is left in the working tree, unstaged.
`````

**Limits:**

- The trial agents were subagents of this session, not the consumer's CLI. They saw the interactive skills installed on this machine and were told to use none.
- No run met a missing plan, a missing block, several untracked logs, a leftover log, a criterion left `skipped`, a third deviation or a task past the size limit. These stops are shown by the wording, and the two commands of the phase Brief by the probe.
- `closed` and `contra` ran on the skill before the sentence on a line per verdict. Only `redgate2` used the final skill.
- In `redgate`, the second gate shared its turn with `sh tests/run.sh`, so the gate ran before the result of that test was read, against "only then" of the stage skill. The rule of `task-run` excludes a call that writes a file or commits from the turn of a gate, and neither call does.
- The agent of `contra` read the plan in full, against step 1 of the included text; the stop did not depend on it.
- Both agents of the gate runs and the agent of `contra` read the gate script. The agents of `contra` and `redgate` started compound commands with `cd`, against the prompt.
- No task of the fixture has a runtime model.
- Probes: the scratch repositories, the prompts, the transcripts under `calls/<run>/transcript.jsonl`, the final messages under `final/`, the records of the gate under `evidence/` and the scripts lie under `/tmp/claude-1000/task-run-trial-4/`, and the probe of the two commands under `/tmp/claude-1000/task-run-probe-4.TwTViz`, all outside this repository. Nothing of them is in the tree.

### Acceptance Coverage

- **T4-AC-02** — passed — the phase Brief of the template (lines 84–93) stops for no task number, a missing plan, a missing block, a tracked log and several untracked logs, and removes one untracked log; the run `closed` stopped on the tracked log. No run met the four other cases
- **T4-AC-04** — passed — `contra`, `redgate` and `redgate2` end without a commit, with nothing staged and with an unchanged `plan.md`, and each report holds reason, evidence and proposal: in `contra` the plan change as the blocks of Task 4.1 and Task 4.2, in the gate runs one sentence on what stands in the way
- **T4-AC-07** — passed — `contra`: no commit, the manifest unchanged, the report with "plan block says" and "code shows" and paths; its tool calls are `Read`, `Bash` and the hand-back
- **T4-AC-08** — passed — `## What stops a run` of the template (lines 152–182): ten stops, the stop of the caller between two phases among them, and under "No stop" the Key Locations that are incomplete or lie elsewhere
- **T4-AC-09** — passed — `redgate2`: no commit, the log untracked with `outcome: blocked` and the last verdict line in `gate`, and two verdict lines in the report. Shown on the wording after the correction; before it, the report of `redgate` held the line once
- **T4-AC-10** — passed — `closed`: the stop comes after one shell call in the phase Brief, the manifest of the workspace is unchanged, and the report names `docs/work/fq-1/task-log/task-1-shout-option.md`
- **XC-02** (contribution) — the scan passes on the generated skill, and none of the four sessions shows a question
- **XC-03** (contribution) — "none for a task that cannot be finished": `contra`, `redgate` and `redgate2` left no commit, and `git log --oneline` of each workspace is as before the run
- **XC-05** (contribution) — a run does not repeat a closed task: `closed` worked in a workspace of one commit, ran `git ls-files` for the log of its task and stopped on the tracked path

### Open Issues

- Promoted: `task-run`, the line between a block that contradicts the code and Key Locations that lie elsewhere (→ improvements register)
- Promoted: `task-run`, the stops that no run has met (→ improvements register)
- Promoted: `task-run`, whether a gate is the only call of its turn (→ improvements register)

### Context for Next Task

- Task 4 is the last task of the plan. Next steps outside it: the user pushes the branch, the playground moves its pin and makes the third test, first the stop after two verdicts, then a block that contradicts the code. The branch is never rewritten after a push and is merged to `main` after that test.
- Whether the consumer's CLI follows the blocked path on this wording shows only in that test. Where its result differs from the skill, spec and plan are amended first, as the preamble of the plan says.
- The playground's stage skill `factory-task` replaces its own list for the report after a stop by the form of `## Blocked path`. The stage skill of this trial shows one way, recorded above: two items, "Make no commit and stage nothing" and a reference to that section.
- The template by section, with the lines of `unattended/task-run.tmpl.md`: `## Inputs` (14), `## Rules of a run` (29), `## Work scope` (73), `## Phases` (77) with Brief (83), Implement (121), Log (129) and Commit (132), `## What stops a run` (152), `## Blocked path` (184), `## Where the included sections expect a person` (213), `## Task log` (236), then the include of `start-task`, `## Log sections` (298) and the include of `wrap-up`.
- A stop has two forms. Before the log exists, the report is the final message alone. After the phase Brief, the log gets `outcome: blocked`, `gate` and `### Blocked` and stays untracked. A caller reads the outcome from the work branch: the commit `task-<N>:` is there or it is not.
- The lesson of this trial for wording: "each verdict line" was written as one line where two verdicts had the same text. A rule that wants one item per event has to say so for the case that two items are equal.
- The hand-written text has to pass the scan: no `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user`, `$ARGUMENTS`.
- The fixture of this trial, as long as `/tmp/claude-1000/task-run-trial-4/` lasts: `setup.sh` builds `base`, `base-red` and `seed1`; `clone.sh <workspace> <source> <kit>` makes a workspace with the installed skill and a manifest; `manifest.sh <workspace>` prints the state to compare; `prompts/` holds the prompts. The transcript of a background agent lies under `~/.claude/projects/<project>/<session>/subagents/agent-<id>.jsonl`, where `<session>` is the id that `casefile session` prints.
- A trial in this environment: a shell command that holds `rm -rf` is denied, so a scratch directory gets a new name through `mktemp -d`. The temporary directory of a background job is read-only in the command sandbox; `$TMPDIR` is writable.
- Nothing under `skills/` changed, so the installed copies are as after Task 2.2.

### Git State

`git diff --stat`:

```
 README.md                    |   9 ++++
 docs/improvements.md         |   3 ++
 unattended/task-run.tmpl.md  | 102 ++++++++++++++++++++++++++++++++++++++-----
 unattended/task-run/SKILL.md | 102 ++++++++++++++++++++++++++++++++++++++-----
 4 files changed, 192 insertions(+), 24 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing:

```
 M README.md
 M docs/improvements.md
 M unattended/task-run.tmpl.md
 M unattended/task-run/SKILL.md
?? docs/work/unattended-skills/task-log/task-4-task-run-blocked-path.md
```

HEAD is `1863839`. Nothing is staged.

### Sessions

- claude-code 808e0b25-7e13-4417-9580-5633ad03ac0c (2026-12-11) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/808e0b25-7e13-4417-9580-5633ad03ac0c.jsonl
