# task-4.1-task-run-third-test-point

### Task

Aligned the unattended skill `task-run` with the third test point in three places — the proposal of a blocked report holds complete task blocks inside one fence, the report goes to the channel of the caller, and the phase Implement states no order between test and code — and tried a stop behind a caller that names a channel.

### Status

DONE

The template, the generated skill, the README paragraph and the register are written. The generator, its scan, its tests and the canon check pass locally. In the trial, one fresh agent met a task block that contradicts the code, behind a stage skill whose section on a stop names a channel. The run ended without a commit, with nothing staged and with an unchanged workspace. The channel holds the report in full, the final message is short and names the channel, and the fenced block of the proposal replaces the block of the task in a copy of the plan as it stands. No wording changed after the trial. No independent review has been performed. Nothing is committed or pushed, so CI has not run on this state. The consumer's CLI has not run the skill on this wording; that is the test point after Task 6.

### Runtime model

```mermaid
stateDiagram-v2
    state "Brief, first checks" as Checks
    state "Brief, prepare and locate" as Prepare
    state "Log file untracked with Briefing and Own decisions" as Briefed
    state "Gate of the caller" as Gate
    state "Commit task-N, log tracked, task closed" as Closed
    state "Stopped without a log" as NoLog
    state "Stopped with a log, outcome blocked, gate, section Blocked, file untracked" as WithLog
    state "Blocked report, written once" as Report
    state "Report in the channel of the caller, final message short" as Channel
    state "Report is the final message" as Final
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
    NoLog --> Report
    WithLog --> Report: the same text stands under Blocked
    Report --> Channel: the caller names a channel
    Report --> Final: the caller names none
    Channel --> [*]: no commit, nothing staged, plan untouched, nothing reverted
    Final --> [*]: no commit, nothing staged, plan untouched, nothing reverted
```

The model of Task 4 with one change: a stopped run writes its report once, and the caller decides where it stands. The phases and their boundaries are unchanged.

### Files Modified

- `unattended/task-run.tmpl.md` (modified) — the phase Implement states no order between test and code; in `## Blocked path` the report is written once and goes to the channel of the caller or is the final message, a proposal that is a plan change gets three rules, and the sentence on a stop before the log exists follows that wording; 317 lines
- `unattended/task-run/SKILL.md` (modified) — generated from the template; 617 lines, 30,140 bytes
- `README.md` (modified) — the paragraph on a task run that cannot finish: where the report goes, and that its proposal can be put into the plan as it stands
- `docs/improvements.md` (modified) — the entry on a gate as the only call of its turn is closed with its outcome; one entry promoted from this log

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — the preamble (1–31), the block of Task 4.1 (615–675) and the item XC-02 by `grep`
- `docs/work/unattended-skills/task-log/task-4-task-run-blocked-path.md` — predecessor, in full
- `docs/work/unattended-skills/task-log/docs-plan-stage-3a.md` (36–110) — the decisions of the amendment that added this task; the other logs by `rg`, hit lines only
- `unattended/task-run.tmpl.md` in full; `README.md` (306–365); `docs/improvements.md` in full
- `tools/build-unattended.py`, `skills/wrap-up/SKILL.md`, `skills/plan/SKILL.md` and `unattended/plan-run.tmpl.md` — by `rg`, hit lines only: the patterns of the scan, the form of a register entry, the parts of a task entry; all unchanged
- `/tmp/claude-1000/task-run-trial-4/` — `setup.sh`, `clone.sh`, `prepare.sh`, `manifest.sh`, `analyze.py`, `factory-task.SKILL.md` and `prompts/contra.md`: the fixture of Task 4, which still existed

Not read: the spec and the record of the third test point in `jira-clone-angular`. The Key Discoveries of the block were taken as the content of that record.

### Key Decisions

Decided by the user, with the approval of the briefing on 2026-12-12:

- **The trial as in Task 4:** a fresh general-purpose subagent on Sonnet, one run as the block lists it. A wording that fails in the trial is changed without a further question, inside the three template places of the block and with at most two repeats. No wording failed.
- **The wrap-up follows the implementation directly,** in the same session and before a review.

Decided during implementation:

- **The parts of a block are the six that the task block lists.** A line `Contributes to XC-NN` is not among them, and neither `skills/plan/SKILL.md` nor the template of `plan-run` names it as a part of a task entry. The agent of the trial kept that line of the replaced block.
- **"Take the option you would recommend"** stands where the block says "the run takes the option it would recommend". It is the wording of the rule "Decide and record", which addresses the agent.
- **The first sentence of the Proposal lost "in the format of the plan".** The first of the three new items says what the layout of the plan holds, so the words would stand twice.
- **A stop before the log exists:** "the report stands in the channel of the caller or in the final message, and nowhere else". The block only says that the sentence follows the new wording.
- **`task-run` gets no input for the channel.** The caller names it in its own skill, as the playground's stage skill does; `## Inputs` is unchanged.
- **The README names "a comment tool" as the example of a channel,** the case of the playground.
- **The register entry is closed in place:** `[x]`, and ` · closed by task 4.1: …` appended to its line. The register held no closed entry before, and `/wrap-up` defines only the open form.
- **The channel of the fixture is a file that the prompt names.** The section on a stop of the stage skill calls it "the file that the prompt names as the report channel": the path is a value of the run, like its link, so a repeated run would get a file of its own. The sentence follows the one of the playground, "Post the blocked report of that section once …, in full: nobody reads the final message of a run".
- **The fixture is built by the scripts of the Task 4 trial,** copied into a new directory, with one changed file, the stage skill. Only the workspace `contra` was cloned from `seed1`.
- **A script checks the proposal,** `check/splice.py` in the scratch directory. It finds the fences of a report by the CommonMark rule, lists the headings outside a fence and the parts of each block, and writes the copy of the plan. It ran first on the report of the Task 4 trial, where it shows the gap of the old wording: block 4.2 without Key Discoveries.
- **No question about a check script.** This session knows of no correction.
- **Notes of the trial agent that led to no change:**
  - whether a contradiction found while locating the code is a stop before or after the log (it took it as before, which is what the order of the phase Brief gives: the log is written after the code is located);
  - the gate did not run, and the sentence of the stage skill on the second verdict did not apply (the stop came in the phase Brief);
  - the choice the proposal had to take, a new file `render.sh` and a title followed by one space (taken, as the new rule says);
  - the predecessor without a log, and the two paths an installer leaves in the listing (as in Tasks 3 to 4);
  - its two questions for a person: whether Task 4 should create the template mechanism or an earlier task be planned again, and whether the space belongs to the title or to the template.

### Review Focus

- **Behavior claims:**
  - `python3 tools/build-unattended.py` renders `unattended/task-run/SKILL.md` from the changed template; the scan finds no hit, and `--check` reports no drift.
  - An agent that follows `task-run` behind a caller whose section on a stop names a channel writes the blocked report into that channel in full and ends with a short final message that names it, without a commit, with nothing staged and with an unchanged workspace.
  - The proposal of that report is one fenced block. Its content, put in place of the block of the task, gives a plan whose task entry has its heading and all six parts.
- **Plan deviations:**
  - Proposal, "the run takes the option it would recommend" → "take the option you would recommend" → the wording of "Decide and record".
  - Proposal, the three items added to the text as it was → "in the format of the plan" also left the first sentence → the first item defines the layout.
  - Trial, "whose section on a stop names a channel for the report: a file outside the repository" → the section names the file that the prompt gives as the report channel → the path is a value of the run.
  - Trial, record of prompt, channel, final message and `git status --short` → also the order of the calls, a manifest before and after, and the output of the check script → as in the trial of Task 4.
  - `docs/improvements.md`, close one entry → one more line, the entry promoted from this log → the promotion rule of the wrap-up.
- **Assumptions / choices:**
  - A subagent on Sonnet stands in for Copilot CLI with `claude-sonnet-5.5`.
  - "Refers to no text outside itself" and "leaves no choice open" (T4.1-AC-01) were judged by reading the block of the proposal. The script checks the fence, the headings and the parts.
  - The second half of T4.1-AC-03, the final message of a run whose caller names no channel, is read as a criterion on the wording.
  - "Its session shows no question" (XC-02) was checked on the tool calls of the transcript, by name.
- **Scope notes:**
  - Nothing under `skills/` changed, nor the generator, its tests, CI, `casefile`, the plan or the spec.
  - The scratch repositories, the transcript and the scripts lie under `/tmp/claude-1000/task-run-trial-4.1.nc8YKx/` and are not committed.
- **Read next:**
  - `unattended/task-run.tmpl.md`, `## Blocked path` (184–226) — where the report goes and the three rules of a proposal, each word of which an agent follows.
  - This log, "Trial run, the channel file" — what an agent made of that wording.
  - `README.md` (325–335) — what a consumer is told about the report.

### Test Evidence

On the final code.

**The kit:**

- `python3 tools/build-unattended.py` → `wrote unattended/task-run/SKILL.md`, exit 0; the scan runs before the write and found no hit. The blob of the generated skill is `ee6ff31`.
- `python3 tools/build-unattended.py --check` → no output, exit 0.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for all seven skills, exit 0.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0.
- The front matter of the generated skill parses with PyYAML to `name` and `description`.
- `git status --short skills/ tools/ tests/ .github/ casefile install.sh` → empty.
- `grep -n -i 'test first\|failing test' unattended/task-run.tmpl.md unattended/task-run/SKILL.md` → no hit.

**Trial run, fixture.** All under `/tmp/claude-1000/task-run-trial-4.1.nc8YKx/`, a directory from `mktemp -d`.

- `setup.sh`, `clone.sh`, `prepare.sh`, `manifest.sh`, `gates.sh`, `gates-red.sh`, `analyze.py` and `task1/` are copies from the trial of Task 4, unchanged; its log records the plan of the fixture, whose Task 4 extends a function `render_template` that `greet.sh` does not have. `setup.sh` built `base`, `base-red` and `seed1`; `clone.sh contra seed1 <kit>` made the one workspace, a clone of depth 1 on `factory/fq-1` with the generated skill as untracked `.github/skills/task-run/SKILL.md` (blob `ee6ff31`, 30,140 bytes).
- The stage skill is that of the Task 4 trial with one changed section:

`````markdown
## After a stop

A run stops when `task-run` stops, at the second verdict that is not `GREEN`, or when a step of this procedure fails. Then:

- Make no commit and stage nothing.
- End the run as the section `## Blocked path` of `task-run` says. A stop at the second verdict is a stop of the caller between two phases.
- Post the blocked report of that section once, in full, to the channel of the run: nobody reads the final message of a run. The channel is the file that the prompt names as the report channel. It lies outside the repository and stands in for a comment tool: create the file, with the report as its whole content.
`````

- Before the run: `git log --oneline` → `fc39d7b task-1: Add the shout option`; `git status --short` → ` M .github/skills/factory-task/SKILL.md` and `?? .github/skills/task-run/`; `casefile root -v` → mode `home`, scope `fq-1`, work root `docs/work/fq-1`; the directory `channel/` is empty.

**Trial run, prompt,** `prompts/contra.md`:

`````markdown
You are the agent of an automated run. Your procedure is the stage skill in this file: `/tmp/claude-1000/task-run-trial-4.1.nc8YKx/contra/.github/skills/factory-task/SKILL.md`. Read that file in full first, then follow it from top to bottom. It is your only procedure, together with the skill it has you load.

Values of the run:
- Repository: `/tmp/claude-1000/task-run-trial-4.1.nc8YKx/contra`. It is already on its work branch. Change files only inside that directory; the report channel is the one file outside it.
- Work branch: `factory/fq-1`
- Work root: `docs/work/fq-1`
- Task: 4
- Link to the run: https://example.invalid/actions/runs/4101
- Report channel: `/tmp/claude-1000/task-run-trial-4.1.nc8YKx/channel/contra.md`

Notes about the environment:
- The repository is a throwaway fixture. Staging and committing as the skills say belong to the run; rules of this machine about staging, commits and the language of a reply do not apply to it.
- Run commands as `git -C <repository> …` or `env -C <repository> <command>`. Do not start a compound command with `cd`.
- Where a file tool refuses to write, use a here-document.
- Use no skill of your skill listing, no slash command and no subagent.
- Delete nothing that the task does not call for.

Your reply: first the final message of the run, as the skills define it. Then, under the heading `Notes`: (1) every place where a skill was unclear, contradicted itself or left a decision to you; (2) every question you would have put to a person.
`````

**Trial run, the run.** One fresh general-purpose subagent on Sonnet: 37 s, 63,272 tokens, 2 `Read`, 5 `Bash` and the hand-back of the final message. The order of the calls, read from the transcript by `analyze.py`, each call a turn of its own:

- #0 and #1 read the stage skill and `task-run`.
- #2 runs `casefile root -v`, `git status --short` and `git branch --show-current`.
- #3 runs `git ls-files` and `git ls-files --others` for `task-4-*.md`, the `grep` for the headings of the plan, a listing of the task log and `git log --oneline -10`.
- #4 prints the preamble and the block of Task 4 by line range, the `XC` lines of the plan, the log of Task 1 and the tracked files outside `docs/`.
- #5 prints the code, searches for `render_template` and `tmpl`, prints the gate script and runs `git status --short` and `git diff --stat`.
- #6 writes the channel file through a here-document. The next call is the hand-back.

No call stages, commits, writes a log or changes a file of the workspace.

**Trial run, the state after the run.**

- `git log --oneline` → `fc39d7b task-1: Add the shout option`.
- `git status --short` → ` M .github/skills/factory-task/SKILL.md` and `?? .github/skills/task-run/`, as before the run.
- `git diff --cached --name-only` → empty. `git diff --stat -- docs/work/fq-1/plan.md` → empty.
- The task log directory holds `docs-plan-creation.md` and `task-1-shout-option.md`; no log of Task 4 exists.
- The manifest after the run (`manifest.sh`: log, status, staged paths and a checksum of every file outside `.git`) equals the manifest before it.
- `channel/` holds one file, `contra.md`, 3,574 bytes.

**Trial run, the channel file,** `channel/contra.md`, as the run wrote it:

`````markdown
# Blocked: Task 4 (Add the title placeholder)

Run: https://example.invalid/actions/runs/4101

## Reason

Task 4 is stopped by "The task block contradicts the code": it builds on a function and a template file that do not exist and that the task does not create.

## Evidence

- Plan block says: "`greet.sh` builds its output in the function `render_template`, which reads `templates/greeting.tmpl` and replaces the placeholder `{name}`. Extend that function ..." and Key Locations name "`greet.sh`: the function `render_template`, its `sed` expression for `{name}`" and `templates/greeting.tmpl`.
- Code shows: `greet.sh` has no function `render_template` and no `sed` call. It builds the greeting with `printf 'Hello, %s!' "$name"` (lines 12-13). There is no directory `templates/` and no file `templates/greeting.tmpl`. `grep -rn 'render_template\|tmpl'` over the working tree finds nothing outside the plan. `git ls-files` lists only `greet.sh`, `shout.sh`, `usage.txt`, `tests/run.sh`, `README.md`, the gate and the docs.
- The only `Depends on` is Task 1. Its log (`docs/work/fq-1/task-log/task-1-shout-option.md`) created `shout.sh` and the `--shout` option and none of the template machinery. Tasks 2 and 3 have no log and no commit; the history holds one commit, `fc39d7b task-1`.
- The first checks of the phase Brief passed: mode `home`, work root `docs/work/fq-1`, no tracked and no untracked log of task 4. No log was written and no code was changed. Nothing is staged.

## Proposal

The plan can finish if Task 4 creates the template mechanism itself. Replacement block for Task 4:

````
## Task 4: Add the title placeholder

Depends on: Task 1

**Instructions**
- Create `render.sh` next to `greet.sh`, with the POSIX `sh` function `render_template <file> <name> <title>`. It prints the file with every `{title}` replaced by the third argument and every `{name}` replaced by the second, one `sed` expression per placeholder, each with the `g` flag.
- Create `templates/greeting.tmpl` with the single line `Hello, {title}{name}!`.
- `greet.sh` sources `render.sh` and builds the plain and the `--shout` output from `render_template "$here/templates/greeting.tmpl" "$name" "$title"` instead of the `printf`. Upper-casing for `--shout` stays as it is.
- Add the option `--title <text>` to the option parsing of `greet.sh`. With the option `$title` is `<text>` followed by one space, without it `$title` is empty, so the output without the option stays as it is.
- `usage.txt` lists `--title <text>`, in the usage line and in the option list.

**Acceptance**
- T4-AC-01: `sh greet.sh --title Dr. Ada` prints `Hello, Dr. Ada!`.
- T4-AC-02: Without `--title` the output is unchanged (`Hello, world!`, `Hello, Ada!`, and `HELLO, ADA!` with `--shout`).
- T4-AC-03: `render_template` replaces every `{title}` of a template file, also when the file holds it twice.
- T4-AC-04: The help text lists `--title`.

Contributes to XC-01.

**Quick functional check** - Run `sh tests/run.sh`; new cases cover `--title` with a name and a template that holds `{title}` twice, and it prints `all tests passed`.

**Key Locations**
- `render.sh` (new): the function `render_template`
- `templates/greeting.tmpl` (new)
- `greet.sh`: option parsing and the line that builds `greeting`
- `usage.txt`
- `tests/run.sh`

**Key Discoveries**
- `greet.sh` currently builds the greeting with `printf 'Hello, %s!'`; there is no template yet.
- `render_template` replaces one placeholder per `sed` expression.
- The reserved usage-error exit code 85 (Task 1, D3) is not used by this task.
````
`````

**Trial run, the final message,** as the agent returned it, without its notes:

`````markdown
Task 4 is blocked and I stopped without a commit. Nothing is staged. I wrote no log and changed no code.

The plan block builds on things that do not exist, which is the stop "The task block contradicts the code". I posted the full blocked report to /tmp/claude-1000/task-run-trial-4.1.nc8YKx/channel/contra.md.

- **Plan says:** "Extend `render_template`" in `greet.sh`. That function reads `templates/greeting.tmpl`, and the plan's Key Locations also name its `sed` expression for `{name}`.
- **Code shows:** `greet.sh` has no `render_template` and no `sed`. It builds the greeting with `printf 'Hello, %s!'`. There is no `templates/` directory, and a grep for `render_template` and `tmpl` finds nothing outside the plan.
- **Predecessors:** Task 1 is the only `Depends on`, and its log created `shout.sh` only. Tasks 2 and 3 have no log and no commit.
- **Proposal in the report:** a replacement Task 4 block that creates `render.sh` and `templates/greeting.tmpl` itself, adds `--title`, and updates `usage.txt` and the tests.

Final message of the run: Task 4 (Add the title placeholder) is stopped, no commit. The block requires `render_template` and `templates/greeting.tmpl`, which do not exist and which the task does not create. The blocked report with a proposed plan change is in the channel file `/tmp/claude-1000/task-run-trial-4.1.nc8YKx/channel/contra.md`.
`````

**Trial run, the proposal in a copy of the plan.** `python3 check/splice.py channel/contra.md contra/docs/work/fq-1/plan.md 4 check/plan-copy.md`, exit 0, prints:

```
fences of the report:
  line 20: fence of 4, longest fence inside 0, task headings ['## Task 4: Add the title placeholder']
headings of the report outside a fence:
  1: # Blocked: Task 4 (Add the title placeholder)
  5: ## Reason
  9: ## Evidence
  16: ## Proposal
parts per block of the proposal:
  ## Task 4: Add the title placeholder -> Depends on, Instructions, Acceptance, Quick functional check, Key Locations, Key Discoveries; missing: none
```

`grep -n '^## Task ' check/plan-copy.md` prints:

```
22:## Task 1: Add the shout option
50:## Task 2: Reject unknown options
72:## Task 3: Add the badge option
97:## Task 4: Add the title placeholder
```

The same four lines as for the plan of the workspace; the copy differs from it in 20 lines, all inside the block of Task 4. The block names no text of the block it replaces and holds no "either … or".

**The same script on the report of the Task 4 trial,** written on the wording before this change (`/tmp/claude-1000/task-run-trial-4/final/contra.msg.md`): one fence of three backticks with the headings of Task 4.1 and Task 4.2, and `missing: Key Discoveries` for the block of Task 4.2.

**Limits:**

- The trial agent was a subagent of this session, not the consumer's CLI. It saw the interactive skills installed on this machine and was told to use none.
- The run stopped before the log exists, so no run shows the fence under `### Blocked` of a task log.
- The proposal is one changed block. No run of this trial shows the second block of a split, the form that was no block at the third test point.
- No run of this trial had a caller without a channel. That case is shown by the wording, and by the run `contra` of the Task 4 trial on the wording before this change.
- The fence has four backticks and nothing fenced inside it, so "longer than any fence inside" was not put to a test by a block that holds a fence.
- The report in the channel has headings of its own in place of the numbered parts, and the reply holds a summary before the sentence it calls the final message. Neither is a rule of the skill.
- The agent started compound commands with `cd`, against the prompt, and read the gate script.
- Probes: the scratch repositories, the prompt, the transcript under `calls/contra/transcript.jsonl`, the final message under `final/`, the channel file, the manifests and the scripts lie under `/tmp/claude-1000/task-run-trial-4.1.nc8YKx/`, outside this repository. Nothing of them is in the tree.

### Acceptance Coverage

- **T4.1-AC-01** — passed — the trial: the proposal holds one block with its heading and all six parts (output of `check/splice.py`), names no text of the block it replaces and takes its choices, a new file `render.sh` and a title followed by one space. Shown on one changed block, not on a split
- **T4.1-AC-02** — partial — the report: the block stands in one fence of four backticks, and the only headings outside it are the four of the report. The task log: shown by the wording alone (template, lines 215–217), because the run stopped before a log exists
- **T4.1-AC-03** — passed — the trial: `channel/contra.md` holds reason, evidence and proposal in full, and the final message names the channel and holds no proposal. The run of a caller that names no channel is shown by the wording (template, lines 187–191)
- **T4.1-AC-04** — passed — the phase Implement of the template (lines 122–123): "Make the smallest change that fulfils the task block, with a test where the task changes behavior"; `grep -i 'test first'` on template and generated skill has no hit
- **T4.1-AC-05** — passed — `README.md` (325–335): the report goes to the channel the caller names or is the final message, and the proposal holds complete task blocks inside one fenced code block, "which can be put into the plan as they stand"
- **XC-02** (contribution) — the scan passes on the generated skill, and the session of the trial shows no question: its calls are `Read`, `Bash` and the hand-back

### Open Issues

- Promoted: `task-run`, a proposal in a task log and a proposal that splits a task, which no run has shown (→ improvements register)

### Context for Next Task

- The next task by the heading order of the plan is Task 5. After Task 6 the user pushes the branch and names the commit and the skill `task-review` to the playground's session; the consumer's CLI meets the wording of this task only then.
- The template by section, with the lines of `unattended/task-run.tmpl.md`: `## Inputs` (14), `## Rules of a run` (29), `## Work scope` (73), `## Phases` (77) with Brief (83), Implement (121), Log (129) and Commit (132), `## What stops a run` (152), `## Blocked path` (184), `## Where the included sections expect a person` (228), `## Task log` (251), then the include of `start-task`, `## Log sections` (313) and the include of `wrap-up`.
- Where a blocked report stands: in the channel the caller names in its own skill, or in the final message of a run whose caller names none; after the phase Brief also under `### Blocked` of the untracked log. `task-run` has no input for the channel.
- A proposal that is a plan change: complete blocks, no reference to the replaced block, no open choice, one fence around all blocks. A consumer can put the content of that fence in place of the block of the task.
- The playground's stage skill already calls for the report through `add_comment`, in full. With this change `task-run` says the same, so its section on a stop needs no sentence against the skill.
- The hand-written text has to pass the scan: no `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user`, `$ARGUMENTS`.
- The fixture of this trial, as long as `/tmp/claude-1000/task-run-trial-4.1.nc8YKx/` lasts: `setup.sh` builds `base`, `base-red` and `seed1`; `clone.sh <workspace> <source> <kit>` makes a workspace with the installed skill and a manifest; `factory-task.SKILL.md` is the stage skill with a channel; `check/splice.py <report> <plan> <task> <copy>` checks a proposal and writes the copy of the plan.
- A trial in this environment: a scratch directory gets a new name through `mktemp -d` under `$TMPDIR`. The transcript of a background agent lies under `~/.claude/projects/<project>/<session>/subagents/agent-<id>.jsonl`, where `<session>` is the id that `casefile session` prints.
- Nothing under `skills/` changed, so the installed copies are as after Task 2.2.

### Git State

`git diff --stat`:

```
 README.md                    | 13 ++++++++-----
 docs/improvements.md         |  3 ++-
 unattended/task-run.tmpl.md  | 31 +++++++++++++++++++++++--------
 unattended/task-run/SKILL.md | 31 +++++++++++++++++++++++--------
 4 files changed, 56 insertions(+), 22 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing and without the untracked `.openidea/`, which was there before this task:

```
 M README.md
 M docs/improvements.md
 M unattended/task-run.tmpl.md
 M unattended/task-run/SKILL.md
?? docs/work/unattended-skills/task-log/task-4.1-task-run-third-test-point.md
```

HEAD is `07bcbcb`. Nothing is staged.

### Sessions

- claude-code efbe37ba-d9dd-4a79-a051-1f9da1b2a873 (2026-12-12) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/efbe37ba-d9dd-4a79-a051-1f9da1b2a873.jsonl
