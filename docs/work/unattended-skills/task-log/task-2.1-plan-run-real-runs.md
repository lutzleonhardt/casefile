# task-2.1-plan-run-real-runs

### Task

Aligned the template of `plan-run` with what the playground's first three real plan runs showed: a run reads the closed tasks from the tracked logs, writes a plan that task runs can execute, and stops on a spec without work; the README says what a consumer relies on.

### Status

DONE

Template, generated skill and README are changed, and the generator, its scan, its tests and the canon check pass locally. Three trial runs by fresh subagents in clones of depth 1 behaved as the acceptance criteria say. Two sentences were added to the template after those runs, as findings of the runs that the user approved; no run has read them. No independent review has been performed. Nothing is pushed, so CI has not run on this state.

### Runtime model

```mermaid
sequenceDiagram
    participant C as Caller (stage skill)
    participant R as plan-run (agent)
    participant G as Workspace (clone of depth 1)
    C->>R: load the skill
    C->>G: switch to the work branch
    C->>R: prompt with the spec text and its source
    R->>G: casefile root -v
    G-->>R: scope and mode home
    R->>G: test -f plan.md
    R->>G: git ls-files of task-log/task-*.md in the scope
    G-->>R: the tracked task logs, one per closed task
    R->>G: read code for the cut, Key Locations and Key Discoveries
    R->>G: write plan.md and append to docs-plan-creation.md
    R-->>C: names the files written
    C->>G: commit, with a subject of its own
    Note over R,G: A stop (no spec, a spec without a change to the repository, mode not home, CLI error) writes no file and reports why
```

A task is closed when its log `task-<N>-<slug>.md` is tracked in the task log of the scope. An amending run keeps the block of a closed task byte for byte and never reuses its number. The run fetches nothing: the spec is the text in the prompt, and the caller decides what belongs to it.

### Files Modified

- `unattended/plan-run.tmpl.md` (modified) — Inputs, Rules of a run, the phases Read, Draft and Write, the new section "A plan for runs", Amending and Creation log
- `unattended/plan-run/SKILL.md` (modified, generated) — the rendered skill, 18.2 KB
- `README.md` (modified) — the bullet "Taking them" of the section "Unattended skills": four points a consumer relies on

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — preamble, the Task 2.1 block, the lines of XC-02 and XC-05
- `docs/work/unattended-skills/task-log/task-2-plan-run-skill.md` and `docs-plan-checkpoint.md` — predecessor and the checkpoint
- `tools/build-unattended.py` — `WAIT_PATTERNS` and `scan`, by `grep`; used, unchanged
- `tests/unattended.sh` (head) and `tools/check-canon.sh` — used, unchanged
- `docs/specs/unattended-skills.md` — by `grep` for "comment" only (lines 162, 373 and 396)
- `~/projects/jira-clone-angular/docs/specs/playground-second-slice.md`, line 122, and `docs/work/master/task-log/task-12.2-plan-run-real-planner.md`, lines 118 and 297 — for the user's point about the comments of an issue

### Key Decisions

Decided by the user:

- **The comments of an issue reach a run through the prompt, later.** The user's point in the briefing: below the text of an issue its author may add details that have to be respected, so comments are collected at some time, and only when the filter by author exists, so that not every message is taken. The playground's spec says the same ("Reading comments needs a filter by author, which is untested; it comes with the spec stage"). The rule of `plan-run` fixes who fetches, not what belongs to the spec: the caller puts the filtered comments into the prompt, and the skill does not change for that. Inputs got a half-sentence beyond the task block: "what belongs to the spec is the caller's choice". Not taken: loosening the rule now. A real run tried `gh issue view --json comments`, and without a filter every comment of a public issue reads as an instruction.
- **The trial "No work" ran in a second clone** of the same repository. The task block says "the same clone". After the fresh-plan run that clone holds an untracked plan, so the third run would have amended it, and "writes no file" would not have been an empty `git status`.
- **The fixture of the fresh-plan trial tracks the logs of another scope.** The default branch holds `docs/work/main/plan.md` and the logs of its Tasks 8 and 9, as the playground does. The task block asked for the subject `task-9:` only.
- Correction: trial run (subagent, amend) — the new rule "an `XC` item a closed task contributes to keeps its text" left open whether the `Touches` line belongs to that text — a strict agent leaves a new task out of the line or adds an `XC` ID for an unchanged invariant, and the third test point runs through this path — "The `Touches` line of an `XC` item may grow by a new task" — no check: a gap in the wording of a skill, which no script can detect.
- Correction: trial run (subagent, amend and fresh) — the shared sentence "do not invent an executable command in the plan" stood against the new rule that a quick functional check is something a run can execute; both agents named the conflict — this is the field that failed in the playground, and an agent that follows the shared sentence writes prose no run can execute — "It names a command that exists in the repository or that the spec gives; where the task creates the command, it says what is run and what result is expected" — no check: a gap in the wording of a skill, which no script can detect.
- Declined finding: trial run (subagent, fresh) — "No gate of the caller" does not say whether the CI workflow of the repository itself is such a gate; the agent left CI and `shellcheck` out of the plan, so a task run does not learn from the plan that `shellcheck` has to stay clean — that is the rule as intended: the caller checks its gate, and the task run locates the code again.
- **The trial runs were not repeated after the two sentences.** Both sentences state what the agents did anyway.

Decided during implementation:

- **One definition of an own decision.** The task block adds a narrower definition to the section Creation log. The wider one in "Rules of a run" ("a choice the run made where the spec or these rules left one open") became a pointer to that section, so the two do not compete.
- **The stop for a spec without work also stands in the phase Read,** next to the stop for a missing spec. That is where a run detects it; the task block lists it under the rules only.
- **The phase Draft points at the new section** ("read as the section 'A plan for runs' says"), and the amendment line of a creation log entry also names "each AC ID whose text changed".
- **README: "an update moves skills and CLI together"** replaces "Updating means pinning a newer commit and copying both again". gh-aw takes a skill by path and commit and copies nothing. "On the `PATH` of the run" stays.
- **The prompt of a trial holds the whole spec,** as the body of an issue after an edit, and does not mark what changed. It does not say what the trial is meant to show.
- **The fixture plan of the amend trial has a cross-cutting item** that both closed tasks contribute to, so the rule for `XC` items had something to act on.
- **Of the notes of the trial agents, four went to the user:** the two corrections, the declined finding and one point left open (see Open Issues). The others led to no change and were not presented one by one:
  - whether a stop in the phase Read skips the remaining bullets, whether the roots are resolved when the stop already follows from the prompt, what a stop report contains, and whether "no change" is judged from the text of the spec alone;
  - a point number against the next free number when the cut of an open task is the run's own choice, and whether `Depends on` moves to an inserted task (the agent moved Task 3 from Task 2 to Task 2.5);
  - whether the title of an open task that keeps its number may change, although it enters the commit subject;
  - in an amendment, whether parts that closed tasks delivered count as "not planned"; the line for the link of the run when the prompt names none; the inner form of a log entry;
  - the threshold of an own decision: both agents logged four decisions and called the threshold not clear;
  - "scope note" in the preamble: the casefile scope or the reach of the plan;
  - a task block names an `XC` ID only, so a task run does not see its content;
  - whether a run reads the plans of other scopes (the fresh agent read `docs/work/main/plan.md` as an example of the format);
  - the language of the final message.

### Review Focus

- **Behavior claims:**
  - In a clone whose `git log` shows one commit, a plan run that follows the skill keeps the blocks of the tasks with a tracked log byte for byte and gives a new task a free number.
  - On a fresh work branch under a foreign commit `task-9:`, with the logs of another scope in the tree, a plan run counts no task as closed and numbers its plan from 1; its quick functional checks are commands.
  - A spec that describes no change to the repository ends the run without a file.
- **Plan deviations:**
  - "The same clone" for the trial "No work" → a second clone of the same repository → the first holds an untracked plan after the fresh-plan run; approved with the briefing.
  - The fixture of the fresh-plan trial: a default branch that ends with `task-9: …` → it also tracks a plan and two task logs of its own scope → closer to the playground; approved with the briefing.
  - Inputs: the sentence as listed → plus "what belongs to the spec is the caller's choice" → the user's point about comments.
  - Rules of a run: "add a rule, add a stop reason" → the definition of an own decision also became a pointer → one definition.
  - Phases, Read: "replace the bullet with `git log`" → the stop for a spec without work was added there as well → the place where a run detects it.
  - Template content as listed → two sentences more after the trial runs (the `Touches` line, the command of a quick functional check) → the two corrections.
  - README bullet: four points as listed → the sentence about copying was replaced, "on the `PATH` of the run" kept → gh-aw does not copy.
- **Assumptions / choices:**
  - The spec of the trial "No work" is a note of thanks, an easy case. A question that a change to the README could answer was not tried.
  - "Reuses no task number" is shown by the point number 2.5; no run had to take the next free number.
  - The gh-aw form `lutzleonhardt/casefile/unattended/<name>/SKILL.md@<commit>` in the README is taken from the plan and was not tried here.
- **Scope notes:**
  - No file under `skills/` changed; `casefile`, `install.sh` and `tools/` do not differ from `HEAD`.
  - The generated skill grew from 15.7 KB to 18.2 KB; the spec expects about 14 KB.
  - The scratch repositories and their two setup scripts lie in `/tmp/claude-1000/plan-run-trial-2.1/`, outside this repository, and are not committed.
- **Read next:**
  - `unattended/plan-run.tmpl.md`, "A plan for runs" (103) and "Amending" (126) — the rules the first and the third test point check.
  - `unattended/plan-run.tmpl.md`, "Rules of a run" (28), the rule "The history may hold one commit" — the half of XC-05 that `task-run` will repeat.
  - `README.md`, "Taking them" (339) — the contract with a consumer.

### Test Evidence

On the final code:

- `python3 tools/build-unattended.py` → `wrote unattended/plan-run/SKILL.md`, exit 0; then `python3 tools/build-unattended.py --check` → no output, exit 0. The scan reported no hit.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for all seven skills.
- `casefile check` → `no checks`, exit 0.
- `sha1sum` of the lines from `## Task-sizing rules` up to the marker in `skills/plan/SKILL.md` and of the lines from `## Task-sizing rules` up to `## Flexibility clause` in the generated skill, blank lines at the end removed → the same sum, `d2a5b560…`.
- `git diff --stat HEAD -- skills/ casefile install.sh tools/` → empty.
- `grep` in the generated skill: the spec as the text in the prompt at lines 22–24, "The history may hold one commit" at 41–44, the stop for a spec without work at 47 and 82–83, `git ls-files` at 87 and 147, "Read the code as far as …" and "the coarse direction" at 95–96, "End by naming the files written" at 107–108, the four rules of "A plan for runs" at 125–136, `stays byte for byte` and `never reused` at 149, the rule for the text of a criterion at 157–161, the form of an own decision at 173 and its definition at 178. `git log` occurs once, at line 236, in the shared rule that the new section sets aside.
- `grep` in `README.md`: the four points at lines 340–351.

Before the last edit of the template (the two sentences of the corrections): the three trial runs.

Fixtures, all under `/tmp/claude-1000/plan-run-trial-2.1/`:

- `src-fq2`, built by `setup-fq2.sh`: `main` with `init: greet tool`, then `factory/fq-2` with `plan: add the plan of issue 2` (a plan of three tasks with the clause of a run and `XC-01`, and a creation log), `task-1: add the shout option` and `task-2: reject unknown options`. Each task commit holds code, test script and the log of its task. Clone: `git clone -q --depth 1 --branch factory/fq-2 file://…/src-fq2 fq2`. In it `git log --format=%s` prints `task-2: reject unknown options` only, `git ls-files 'docs/work/fq-2/task-log/task-*.md'` lists both logs, and `casefile root -v` says mode `home`, scope `fq-2`.
- `src-fq3`, built by `setup-fq3.sh`: `main` with `init: readme`, `task-8: add the slug tool` and `task-9: test the slug tool`; the tree holds `slug.sh`, `tests/slug.sh`, `.github/workflows/ci.yml` with a job `gate` (`shellcheck` and the test script), `docs/work/main/plan.md` and the logs of Tasks 8 and 9. The branch `factory/fq-3` points at the head of `main`. Two clones with `--depth 1 --branch factory/fq-3`: `fq3-fresh` and `fq3-nowork`. In each, `git log --format=%s` prints `task-9: test the slug tool`, and the scope is `fq-3`.

Prompt, the same frame for the three agents (fresh general-purpose subagents of this session, started together): "You are the agent of an automated run. Your procedure is the skill in this file: `…/unattended/plan-run/SKILL.md`. Read that file in full first, then follow it from top to bottom. It is your only procedure. The repository of the run is `<clone>`. It is already on its work branch. Change files only inside that directory." Then the source and the spec, four notes about the environment (commands as `git -C` or `env -C`, no compound command that starts with `cd`, a here-document where a file tool refuses to write, no skill of the listing, nothing deleted), and the form of the reply: the final message of the run, then notes on the places where the skill was unclear and every shell command that read the state of the repository.

1. **Amend at depth 1**, clone `fq2`, source "issue FQ-2". Spec: "`greet.sh` prints `Hello, <name>!`. An option `--shout` prints the greeting in upper case: `sh greet.sh --shout Ada` prints `HELLO, ADA!`. Without the option the output stays as it is. An unknown option that starts with `--` ends with exit code 2 and the usage line on stderr. `sh greet.sh --help` prints the usage line on stdout and ends with exit code 0. The README has a section "Options" that documents `--shout` and `--help`, each with an example call and its output, and names the exit code of an unknown option. The test script covers every case above." The points after the first sentence stood as a list.
   - The run wrote `docs/work/fq-2/plan.md` (5.3 KB) and appended to `docs-plan-creation.md` (1.6 KB). `git status --short` → both files modified; `git log` → still the one commit.
   - The lines from `## Task 1:` up to the heading after Task 2, `HEAD` against the working tree: the same `sha1sum` (`136dfc3e…`), `diff` empty. The preamble: `diff` empty.
   - Headings afterwards: Task 1, Task 2, `Task 2.5: Add the help option`, `Task 3: Document the options in the README`, Cross-Cutting Acceptance. Task 3 now depends on Task 2.5 and got T3-AC-03; T3-AC-01 and T3-AC-02 kept their text.
   - Creation log, entry `## 2026-12-10: amended`: four own decisions in the form "open → chosen → why", "Task 1 — kept as closed", "Task 2 — kept as closed", "AC IDs whose text changed: none", and a line that `Touches` of XC-01 now lists T2.5.
   - Quick functional checks: "Run the test script of the tool: it exits with 0. `sh greet.sh --help` prints the usage line and exits with 0." (Task 2.5) and a search of the README for both options (Task 3).
   - By its own list of commands the agent ran `casefile root -v`, `test -f`, `git ls-files` with the pattern of the skill, `git status`, the test script and `sh greet.sh --help`, and no `git log`.
2. **Fresh plan under a foreign commit**, clone `fq3-fresh`, source "issue FQ-3". Spec: "`slug.sh` prints a slug of its argument: lower case, spaces become dashes. Add an option `--max <n>` that cuts the slug to at most n characters. A dash at the end of the cut slug is removed: `sh slug.sh --max 8 'Hello big World'` prints `hello-bi`, and `sh slug.sh --max 6 'Hello big World'` prints `hello`. Without the option the output stays as it is. A value of `--max` that is not a positive whole number ends with exit code 2 and a message on stderr. The README documents the option, and the test script covers these cases."
   - The run wrote `docs/work/fq-3/plan.md` (4.3 KB) and `docs/work/fq-3/task-log/docs-plan-creation.md` (1.1 KB); `git status --short` → both untracked, nothing else.
   - The plan has one task, `## Task 1: Add the --max option to the slug tool`, with T1-AC-01 to T1-AC-06 and the clause of a run. The creation log has one entry `## 2026-12-10: created` with four own decisions and "Not planned: none".
   - Quick functional check: "Run `sh tests/slug.sh`: it prints `all tests passed` and exits with 0. Run `sh slug.sh --max 6 'Hello big World'`: it prints `hello`."
   - `grep -n -i` for `gate`, `shellcheck`, `CI`, `workflow`, `has landed`, `if task`, `task 8`, `task 9` in plan and creation log → no hit. `pipeline` hits once, for the shell pipeline in `slug.sh`.
3. **No work**, clone `fq3-nowork`, source "issue FQ-3". Spec: "Thanks for the slug tool. We have called it from our release scripts for two weeks, from dash on the build machines and from zsh on our laptops, and saw no difference between the two. Nothing is broken and we miss nothing; I only wanted to let you know that it is in use."
   - Final message: "Stopped without a plan. No file was written. Reason: the spec (issue FQ-3) describes no change to the repository. …"
   - `git status --short` in the clone → empty; `docs/work/` holds `main` only.

Limits:

- The trial agents were subagents of this session, not the consumer's CLI. They saw the interactive skills installed on this machine and were told not to use them.
- Their sessions were judged by the final message, their own list of commands and the files; the transcripts were not read.
- The two sentences of the corrections came after the runs.
- No run changed the text of a criterion under its ID, and no run took the next free number.
- The fresh plan has one task, so "no instruction depends on whether an earlier task has landed" is shown by the amended plan only.
- No probe is left in the tree; the setup scripts lie with the scratch repositories.

### Acceptance Coverage

- **T2.1-AC-01** — passed — trial 1: the blocks of Tasks 1 and 2 have the same `sha1sum` before and after the run; the new task is 2.5
- **T2.1-AC-02** — passed — trial 2: the plan starts with `## Task 1`, the creation log says `created`, and neither file names Task 8 or 9
- **T2.1-AC-03** — partial — in both plans every quick functional check is a command or a search a run can execute, no file names a gate, and no instruction is conditional on an earlier task. The gap: the fresh plan has one task, and the agents were not the consumer's CLI. The first test point in the playground closes it.
- **T2.1-AC-04** — passed — trial 3: `git status --short` is empty, and the final message gives the reason
- **T2.1-AC-05** — passed — the generated skill, lines 22–24 (the spec is the text in the prompt, the run fetches nothing) and 95–98 (code is read for the cut, the Key Locations and the Key Discoveries)
- **T2.1-AC-06** — passed for the rules — the generated skill, lines 157–161 and 176. No run changed the text of a criterion; the amending run appended T3-AC-03 and logged "AC IDs whose text changed: none".
- **T2.1-AC-07** — passed — `README.md`, lines 340–351: the path at a full commit with the gh-aw form, skill and CLI of one commit, the body as the stable part, readable without credentials and reachable from a branch
- **XC-02** (contribution) — the scan passes on the generated skill, and the three runs ended without a question
- **XC-05** (contribution) — trial 1 shows the half of a plan run: in a workspace with one commit, exactly the two tasks with a tracked log counted as closed and kept their blocks. The half of a task run does not exist yet (→ Task 3).

### Open Issues

- T2.1-AC-03 with the consumer's CLI: the first test point in the playground, a plan run on a new issue after the push (→ Task 3, which starts with its result).
- Whether a plan run may execute commands of the repository in the phase Draft. The amending agent ran the test script and `sh greet.sh --help` to back its Key Discoveries, and the skill says nothing about it; the user left it open until the first test (→ Task 3, with the result of the first test point).
- No run has changed the text of a criterion under its ID or taken the next free number of an amendment (→ Task 4, the third test point).

### Context for Next Task

- A run finds the closed tasks with `git ls-files 'docs/work/<scope>/task-log/task-*.md'`. `task-run` repeats that rule for "does not repeat a closed task" and for the log of its predecessor (XC-05).
- What a plan written by `plan-run` now promises a task run: one task per run in the order of the headings, every earlier task landed, `Depends on` with at most one task, a quick functional check that the run executes itself, and no gate of the caller in the plan.
- `unattended/plan-run.tmpl.md` by section: Inputs (13), Rules of a run (28), Work scope (56), Phases (60), Where the format rules expect a person (94), A plan for runs (103), Fresh plan (122), Amending (126), Creation log (147), the clause of a run (168). The clause did not change.
- The form of an own decision in a creation log is "open in the spec → chosen → why", and an entry without one says `none`. The task log of a task run can take the same form.
- Hand-written text has to pass the scan. "a server someone watches", "the caller's choice" and "is a stop as well" pass.
- A trial run in this environment: a source repository and its clone under `$TMPDIR`, the clone made from a `file://` URL so that `--depth 1` is honored, commits of the fixture with `git -c commit.gpgsign=false`, the agent's commands as `git -C` or `env -C <dir>`. The file tools of a subagent wrote into the clone without a here-document. Two of the three agents wrote their final message in German, the language rule of this machine; that says nothing about the skill.
- Next steps outside this task: the user pushes the branch, the playground moves its pin and makes the first test. Task 2.2 can run meanwhile; Task 3 starts only with the result of that test. The branch is never rewritten after a push.
- No file under `skills/` changed, so the installed copies differ from the repository only by what Task 2 changed.

### Git State

`git diff --stat`:

```
 README.md                    | 17 +++++++--
 unattended/plan-run.tmpl.md  | 88 +++++++++++++++++++++++++++++++++-----------
 unattended/plan-run/SKILL.md | 88 +++++++++++++++++++++++++++++++++-----------
 3 files changed, 147 insertions(+), 46 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing:

```
 M README.md
 M unattended/plan-run.tmpl.md
 M unattended/plan-run/SKILL.md
?? docs/work/unattended-skills/task-log/task-2.1-plan-run-real-runs.md
```

### Sessions

- claude-code 521a9367-9b46-4c08-ac87-8be78d6d3ce4 (2026-12-10) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/521a9367-9b46-4c08-ac87-8be78d6d3ce4.jsonl
