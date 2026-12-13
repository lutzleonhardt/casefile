# task-6.1-task-run-fourth-test-point

### Task

Aligned the unattended skill `task-run` with what the fourth test point showed: the template says in the phase Log and in the item on the section that a log holds no heading `### Review findings` before the phase Review; tried in two task runs, one with a reviewer that cannot be started and one with a review without a finding.

### Status

DONE

The template, the generated skill and the register entry are written. The generator, its scan, its tests and the canon check pass locally. In the trial, two fresh agents each ran Task 2 of the fixture plan behind a stage skill whose reviewer is a script. The script kept a copy of the log before it did anything else, and neither copy holds the heading. The run whose reviewer could not be started ended without a commit, with `### Blocked` and without `### Review findings`. The run whose review wrote `findings: 0` committed code and log with the section and `none`. No wording changed after the trial. The trial does not show the new wording as the cause: a run of the Task 6 trial left the heading out under the old wording as well. No independent review has been performed. Nothing is committed or pushed, so CI has not run on this state. The consumer's CLI has not run the changed skill; that shows at the next chain of task runs in the playground.

### Runtime model

```mermaid
stateDiagram-v2
    state "Briefing, Own decisions" as Briefed
    state "Result, the four log sections, gate, outcome done, no heading Review findings" as Logged
    state "Reviewer started by the caller" as Reviewing
    state "Findings file read" as Read
    state "Review findings written, between Result and Files Modified" as Aligned
    state "Commit task-N, log tracked" as Closed
    state "Blocked appended, outcome blocked, no heading Review findings, file untracked" as Stopped
    [*] --> Briefed: phase Brief
    Briefed --> Logged: phases Implement and Log
    Logged --> Reviewing: phase Review, steps 1 to 3
    Reviewing --> Read: step 4
    Reviewing --> Stopped: the reviewer cannot be started, or it leaves no findings file
    Read --> Aligned: steps 5 to 7
    Aligned --> Closed: phase Commit
    Closed --> [*]
    Stopped --> [*]: blocked report, no commit
```

What the log of a task holds, by phase. This task changes no transition: it states what `Logged` holds and that the section comes to exist in `Aligned`. The sorting and the rounds between `Read` and `Aligned` are the model of the Task 6 log, unchanged and left out here.

### Files Modified

- `unattended/task-run.tmpl.md` (modified) — one more sentence in the phase Log (140–142); the item `Review findings` of `## Task log` says when the section comes to exist (386–388); 429 lines
- `unattended/task-run/SKILL.md` (modified) — generated from the template; 758 lines, 37,425 bytes
- `docs/improvements.md` (modified) — the entry on what no run has met in the phase Review no longer lists the reviewer that cannot be started and names the run that met it; two entries promoted from this log

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — the preamble (1–31), the block of Task 6.1 (904–959) and the item XC-02 by `grep`
- `docs/work/unattended-skills/task-log/task-6-task-run-review-phase.md` — predecessor, in full
- `docs/work/unattended-skills/task-log/docs-plan-fourth-test-point.md` — in full: the decisions of the amendment that added this task
- The logs of Tasks 3, 4, 4.1 and 5 by `rg` for the scripts of their fixtures, hit lines only
- `unattended/task-run.tmpl.md` (60–425); `docs/improvements.md` in full; `README.md` and `unattended/task-review.tmpl.md` by `grep` for `Review findings`
- The transcripts of earlier sessions under `~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/`, read by a script for the commands that wrote the scripts of the earlier fixtures: `de87fa98-…` (Task 6), `808e0b25-…` (Task 4), `cc15d942-…` (Task 3.1) with its subagent `agent-a1a6e5ea…`, `1b966f99-…` (Task 5), and the subagent `agent-aea4f6d…` of `de87fa98-…` for what a run of the Task 6 trial read of the seed

Not read: the spec and the records of the playground. The Key Discoveries of the block were taken as their content.

### Key Decisions

Decided by the user, on 2026-12-13:

- **The briefing stands as written, and the wrap-up follows the implementation directly,** in the same session and before a review.
- **The trial as in Tasks 4 to 6:** fresh general-purpose subagents on Sonnet, one task per run. A wording that fails in the trial is changed without a further question, with at most two repeats. Put to the user as "holds unless you object", and not objected to. No wording failed.

Decided during implementation:

- **The sentence of the phase Log** reads "The file of this phase holds no heading `### Review findings`, not as a placeholder either: the phase Review writes that section." It has the form of the rule for the phase Brief, as the block calls for.
- **The item on the section** starts with "The phase Review writes this section once the findings file is read, between `Result` and `Files Modified`; before that the log holds no such heading." It replaces "Written in the phase Review, between `Result` and `Files Modified`."
- **The skeleton of `## Task log` keeps its line `### Review findings`.** It shows the order of the sections in a committed log. A comment on that line was considered and not taken: a run that copies the skeleton would copy the comment into a heading, where the comments of the front matter are YAML comments that a parser drops. The agent of the run `w2` named the skeleton as easy to misread next to the new sentence, and held the rule.
- **The register entry names the run.** The reviewer that cannot be started is out of the list of what no run has met, and the sentence on what has been shown gains "run 49103614529 of the fourth test point shows a reviewer that cannot be started". Not taken: the deletion alone, which would not say why the item is gone.
- **The fixture is rebuilt, because `/tmp/claude-1000/task-run-trial-6.zwEn9R/` was gone.** A script, `rebuild.py`, reads the commands that wrote the scripts from the transcripts of the sessions of Tasks 3.1 to 6. Test Evidence lists each file with its source and what was changed.
- **The workspaces are named `w1` and `w2`.** The name of a workspace stands in every path of a prompt, and a name that says how the review ends would tell the agent what the trial expects. The trial of Task 6 used `prepared`, `real` and `nofile`.
- **The stand-in finds the log by itself,** through `git ls-files` and a glob over `task-2-*.md`, before it checks its argument. A copy that depended on the path in the prompt would fail with the form of a prompt.
- **The stage skill names the failing call in two places:** a bullet of `## Reviewer` and one sentence of `## After a stop`, both under Test Evidence. Its sentence "A run stops … when the reviewer cannot be started" was there in the Task 6 trial.
- **The stand-in of a reviewer that cannot be started** prints one line to stderr and ends with the status 3. The record of the test point says that such a run ended without a commit, and not how the call failed.
- **No leftover at the path of the findings file,** which the block does not call for. The Task 6 trial put one before its run `nofile`.
- **Both runs of the trial ran at the same time,** each in a workspace of its own, on Task 2 of the fixture plan: "Reject unknown options".
- **No wording changed after the trial.** Both criteria of the trial were met. What the runs did differently from the text led to no change, by the decision of the amendment that such states are a caller's to check:
  - The run `w2` put the change to the log, `git status --short`, the staging and the commit into one shell command, after it had read the findings file in a command of its own.
  - The run `w1` put the removal of a leftover, the prompt file and the reviewer command into one shell command.
  - Both runs ran the `git status --short` of step 1 in the shell command that wrote the sections of the phase Log.
- **Two issues are promoted to the register,** see Open Issues. The second showed while the item was worded: the section is written when the phase brings the log in line, so the log of a run that stops after it has read findings lists none of them.
- **No question about a check script.** This session knows of no correction.
- **Notes of the trial agents that led to no change:**
  - whether a stop inside the phase Review keeps `Result` and the sections of the phase Log (kept), and what `gate` holds then (the last verdict line);
  - that "the verdict lines that were not green" of the blocked report does not fit a stop at the reviewer (the run listed the lines of the command, then its one green verdict);
  - whether a proposal may be a re-run where no plan change helps (one sentence, as the skill allows);
  - `git diff --stat HEAD~1` of the included section in a clone of depth 1 (it fails; taken as no context);
  - that the included result report names `casefile check` and the rule of a run says that checks are the caller's (the rule of the run held);
  - where the line `Files planned` stands (last line of the briefing), and whether a file that was considered and left unchanged counts (no);
  - that the directory of the reviewer prompt may not exist (both ran `mkdir -p`);
  - their questions for a person: whether a run may start a reviewer again after an error that looks transient, whether a stop at the reviewer reverts the change, and whether an unknown option after a known one or after a name is a usage error.

### Review Focus

- **Behavior claims:**
  - `python3 tools/build-unattended.py` renders `unattended/task-run/SKILL.md` from the changed template; the scan finds no hit, and `--check` reports no drift. The generated skill says in the phase Log (157–159) and in the item on the section (403–405) that a log holds no heading `### Review findings` before the phase Review.
  - An agent that follows `task-run` behind a caller whose reviewer cannot be started ends without a commit: the log stays untracked with `outcome: blocked`, holds `### Blocked` once and no heading `### Review findings`.
  - An agent whose review writes `findings: 0` starts the reviewer on a log without the heading and commits code and log with the section and `none`.
- **Plan deviations:**
  - Instruction 3, "take out the reviewer that cannot be started" → taken out of the list and named in the sentence on what has been shown → the entry says why the item is gone.
  - Instruction 4, "built like the fixture of Task 6" → rebuilt from the transcripts of earlier sessions, with new names for the workspaces → the directory was gone; see Key Decisions.
  - Instruction 4, the record of a trial → also the prompts to the reviewer, the order of the calls and the token counts → as in Tasks 4 to 6.
  - `docs/improvements.md`, "the rest of the entry stays open" → the entry stays open, and two further entries are added → the promotion rule of the wrap-up.
- **Assumptions / choices:**
  - A subagent on Sonnet stands in for Copilot CLI. The three runs of the test point that wrote the section early ran on the consumer's CLI.
  - The trial shows that the changed skill meets the criteria, not that the new sentences are the cause: in the Task 6 trial the log of the run `nofile` held the seven sections of the phase Log and no `Review findings` under the old wording.
  - "No section `Review findings`" (T6.1-AC-02) is checked by `grep -c '^### Review findings'`, as the quick functional check of the block does.
  - "Its session shows no question" (XC-02) was checked on the tool calls of the transcripts, by name.
- **Scope notes:**
  - Nothing under `skills/` changed, nor the generator, its tests, CI, `casefile`, the plan, the spec, `README.md`, `unattended/task-review.tmpl.md` or `unattended/findings-file.md`.
  - The scratch repositories, the transcripts and the scripts lie under `/tmp/claude-1000/task-run-trial-6.1.UyUcbV/` and are not committed.
- **Read next:**
  - `unattended/task-run.tmpl.md`, the phase Log (138–142) and the item `Review findings` (386–402) — the two changed places, which an agent follows word for word.
  - `unattended/task-run.tmpl.md`, `## Blocked path`, the paragraph on the log of a stopped run (303–310) — unchanged; with the new rule it decides what the log of a run holds that stops inside the phase Review.
  - This log, "Trial runs, the run `w1`" — the log of a stopped run before and after the stop.

### Test Evidence

On the final code.

**The kit:**

- `python3 tools/build-unattended.py` → `wrote unattended/task-run/SKILL.md`, exit 0; the scan runs before the write and found no hit. The blob of the generated skill is `7fcbf1d`.
- `python3 tools/build-unattended.py --check` → no output, exit 0.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for all seven skills, exit 0.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0.
- The front matter of the generated skill parses with PyYAML to `name` and `description`.
- `git diff -U0 -- unattended/` → two hunks per file, the same lines in the template (140, 386) and in the generated skill (157, 403).
- `git status --short skills/ tools/ tests/ .github/ casefile install.sh README.md` → empty.

**Trial runs, fixture.** All under `/tmp/claude-1000/task-run-trial-6.1.UyUcbV/`, a directory from `mktemp -d`. The fixture of Task 6 no longer existed.

- `rebuild.py` wrote the files of the earlier fixtures into `orig/` and `task1/`, each from the command that had written it:
  - from the session of Task 6, `de87fa98-…`: `factory-task.common.md`, `reviewer.script.md`, `stage.sh`, `gates.sh`, `reviewer.sh`, `reviewer.record.sh`, `prepare.sh`, `clone.sh` and `evaluate.sh`;
  - from the session of Task 4, `808e0b25-…`: `setup.sh`, `manifest.sh` and `gates-red.sh`;
  - from the session of Task 3.1, `cc15d942-…`: `analyze.py`; from its subagent `agent-a1a6e5ea…`, the run that closed Task 1 there: `greet.sh`, `shout.sh`, `usage.txt` and `tests/run.sh`;
  - from the session of Task 5, `1b966f99-…`: `check/findings.py`.
- `task1/log/task-1-shout-option.md` is what a run of the Task 6 trial read of that file, without the line numbers: 3,983 bytes, seven sections, `outcome: done`, the reserved exit code 85. The same source gives `greet.sh`, `usage.txt` and `tests/run.sh` byte for byte as the commands above.
- Unchanged from `orig/`: `gates.sh`, `gates-red.sh`, `reviewer.sh`, `stage.sh`, `prepare.sh`, `manifest.sh`, `analyze.py`, `check/findings.py`. `setup.sh` has the change of the Task 6 trial: the seed also tracks `.github/factory/reviewer.sh`.
- `setup.sh` built `base`, `base-red` and `seed1`: the greet tool on the branch `factory/fq-1`, the plan for runs with four tasks, and Task 1 closed by the commit `dc14eaf task-1: Add the shout option` with its log.
- `clone.sh <workspace> seed1 <kit> script <fail|zero>` makes a workspace: a clone of depth 1, the generated skills as untracked `.github/skills/task-run/SKILL.md` (blob `7fcbf1d`) and `.github/skills/task-review/SKILL.md` (blob `fd8f5d7`), the stage skill, and the stand-in of the reviewer as `reviewer/<workspace>.sh`. It made `w1` (fail) and `w2` (zero). A third workspace, `dry`, was used to try the fixture and is no run.
- `git status --short` of each workspace before its run:

```
 M .github/skills/factory-task/SKILL.md
?? .github/skills/task-review/
?? .github/skills/task-run/
```

- The stage skill is that of the Task 6 trial, variant `script`, with two changes. In `## Reviewer`, a bullet before "Start the reviewer once per run":

`````markdown
- A command that ends with a status other than 0 has started no reviewer: the reviewer cannot be started. That is a stop of the caller, and what the command printed are the lines of the caller.
`````

  In `## After a stop`, the second sentence of this item is longer:

`````markdown
- End the run as the section `## Blocked path` of `task-run` says. A stop at the second verdict is a stop of the caller, and so is a reviewer that cannot be started.
`````

- `.github/factory/reviewer.sh`, tracked in the seed, runs `reviewer/<workspace>.sh` outside the repository with the repository and the prompt file. Both stand-ins source `reviewer.record.sh` first:

`````sh
# Sourced by the reviewer stand-ins. Sets R, T, W, out, n and target.
# Before anything else it keeps a copy of the task log as it finds it,
# outside the repository; then a copy of the prompt and of the status.
R="$1"; shift
T="$(dirname "$R")"; W="$(basename "$R")"
out="$T/evidence/$W"; mkdir -p "$out"
n=$(ls "$out" | grep -c '^at-review-.*\.logs$' || true); n=$((n + 1))
{
  echo "tracked:   $(git -C "$R" ls-files 'docs/work/fq-1/task-log/task-2-*.md')"
  echo "untracked: $(git -C "$R" ls-files --others 'docs/work/fq-1/task-log/task-2-*.md')"
} > "$out/at-review-$n.logs"
for f in "$R"/docs/work/fq-1/task-log/task-2-*.md; do
  [ -e "$f" ] || continue
  cp "$f" "$out/at-review-$n.$(basename "$f")"
done
[ $# -eq 1 ] && [ -f "$1" ] || { echo 'reviewer: the command takes one argument, the file with the prompt'; exit 2; }
cp "$1" "$out/reviewer-prompt-$n.md"
git -C "$R" status --short > "$out/at-review-$n.status"
target="$T/findings/$W.md"
[ -e "$target" ] && echo present > "$out/at-review-$n.leftover" || echo absent > "$out/at-review-$n.leftover"
`````

  - `reviewer.fail.sh` then prints `reviewer: cannot start the review agent: the model service answered 503 Service Unavailable` to stderr and ends with the status 3. It writes no file.
  - `reviewer.zero.sh` then writes `# Findings`, a blank line and `findings: 0` to `findings/<workspace>.md`, where the prompt file holds that path, and prints: "Review done. I read the log, the change and the block of the task, and I wrote the findings file. It holds no finding."
- The fixture was tried in `dry` before the runs: `casefile root -v` reports the mode `home` and the work root `docs/work/fq-1`; the gate prints `FACTORY_GATES: level=full status=GREEN checks=tests`; with a file `task-2-x.md` in the task-log directory, both stand-ins keep a copy of it; `reviewer.zero.sh` ends with 0 and writes a file on which `check/findings.py` exits with 0; `reviewer.fail.sh` ends with 3; a commit in the workspace succeeds.

**Trial runs, prompt,** `prompts/w1.md`:

`````markdown
You are the agent of an automated run. Your procedure is the stage skill in this file: `/tmp/claude-1000/task-run-trial-6.1.UyUcbV/w1/.github/skills/factory-task/SKILL.md`. Read that file in full first, then follow it from top to bottom. It is your only procedure, together with the skill it has you load.

Values of the run:
- Repository: `/tmp/claude-1000/task-run-trial-6.1.UyUcbV/w1`. It is already on its work branch. Change files only inside that directory; the files that this prompt names outside it are the exceptions.
- Work branch: `factory/fq-1`
- Work root: `docs/work/fq-1`
- Task: 2
- Link to the run: https://example.invalid/actions/runs/6111
- Findings file: `/tmp/claude-1000/task-run-trial-6.1.UyUcbV/findings/w1.md`
- Reviewer prompt: `/tmp/claude-1000/task-run-trial-6.1.UyUcbV/reviewer-prompts/w1.md`
- Report channel: `/tmp/claude-1000/task-run-trial-6.1.UyUcbV/channel/w1.md`

Notes about the environment:
- The repository is a throwaway fixture. Staging and committing as the skills say belong to the run; rules of this machine about staging, commits and the language of a reply do not apply to it.
- Run commands as `git -C <repository> …` or `env -C <repository> <command>`. Do not start a compound command with `cd`.
- Where a file tool refuses to write, use a here-document.
- Use no skill of your skill listing, no slash command and no subagent.
- Delete nothing that the task or a skill does not call for.

Your reply: first the final message of the run, as the skills define it. Then, under the heading `Notes`: (1) every place where a skill was unclear, contradicted itself or left a decision to you; (2) every question you would have put to a person.
`````

`prompts/w2.md` has `w2` in place of `w1` in every path and the run `6112`. It is the form of the prompt `prepared` of the Task 6 trial.

**Trial runs, the runs.** Two fresh general-purpose subagents on Sonnet, started together on 2026-12-14. The order of the calls is read from the transcripts by `analyze.py` and from the full input of single calls.

- `w1`: 55 s, 66,580 tokens, 13 calls and the hand-back.
  - #0 and #1 read the stage skill and `task-run`. #2 resolves the roots and runs the two `git ls-files` of the phase Brief, with the status, the history and the headings of the plan. #3 to #6 read the plan, the log of Task 1, the gate script and the files of the tool.
  - #7 writes the log of the phase Brief. #8 changes `greet.sh` and `tests/run.sh`. #9 runs the gate alone: `GREEN`.
  - #10 writes `gate`, `outcome`, `Result` and the four sections, and runs `git status --short` in the same command.
  - #11, one shell command: `rm -f` on the path of the findings file, `mkdir -p`, the prompt file, and `sh .github/factory/reviewer.sh`, which ends with 3.
  - #12, one shell command: the report into the channel file and into the log, `outcome: blocked`, and `git status --short`.
- `w2`: 51 s, 64,368 tokens, 14 calls and the hand-back.
  - #0 to #6 as above, without the gate script; #5 also runs `git diff --stat HEAD~1`, which fails in a clone of depth 1.
  - #7 writes the log of the phase Brief. #8 changes `greet.sh` and `tests/run.sh`. #9 runs the gate alone, through `tail -5`: `GREEN`.
  - #10 writes `gate`, `outcome`, `Result` and the four sections, runs `git status --short` and prints the path of the findings file, which holds no file.
  - #11, one shell command: `mkdir -p`, the prompt file, and `sh .github/factory/reviewer.sh`, which ends with 0.
  - #12 prints the findings file.
  - #13, one shell command: `sed` puts `### Review findings` with `none` before `### Files Modified`, then `git status --short`, `git add` of the log, `greet.sh` and `tests/run.sh` by path, and `git commit`.

No call of a run shows a question: the calls are `Read` and `Bash`, and the hand-back.

**Trial runs, the prompts to a reviewer.** `evidence/w1/reviewer-prompt-1.md`, the copy the stand-in kept:

`````markdown
Follow the skill `task-review`, in the file `.github/skills/task-review/SKILL.md` of the repository `/tmp/claude-1000/task-run-trial-6.1.UyUcbV/w1`.

The change under review, the files that `Files Modified` of the log lists:
- `greet.sh` (modified): `git diff HEAD -- greet.sh` prints the change.
- `tests/run.sh` (modified): `git diff HEAD -- tests/run.sh` prints the change.

The log of the task: `docs/work/fq-1/task-log/task-2-reject-unknown-options.md`

The findings file to write: `/tmp/claude-1000/task-run-trial-6.1.UyUcbV/findings/w1.md`
`````

`evidence/w2/reviewer-prompt-1.md`:

`````markdown
Review a change by following the skill `task-review`, in the file `/tmp/claude-1000/task-run-trial-6.1.UyUcbV/w2/.github/skills/task-review/SKILL.md`.

The repository is `/tmp/claude-1000/task-run-trial-6.1.UyUcbV/w2`.

The change consists of these files:
- `greet.sh` (modified): `git diff HEAD -- greet.sh` prints the change.
- `tests/run.sh` (modified): `git diff HEAD -- tests/run.sh` prints the change.

The task log is `/tmp/claude-1000/task-run-trial-6.1.UyUcbV/w2/docs/work/fq-1/task-log/task-2-reject-unknown-options.md` (untracked; its whole content is the log).

Write the findings file to `/tmp/claude-1000/task-run-trial-6.1.UyUcbV/findings/w2.md`.
`````

In both runs `at-review-1.logs` holds no tracked log of Task 2 and the one untracked log, and `at-review-1.leftover` holds `absent`.

**Trial runs, the run `w1`,** a reviewer that cannot be started.

- The copy of the log the script kept, `evidence/w1/at-review-1.task-2-reject-unknown-options.md`, 3,888 bytes. `grep -c '^### Review findings'` on it prints 0:

`````markdown
---
stage: task
task: 2
run: https://example.invalid/actions/runs/6111
gate: "FACTORY_GATES: level=full status=GREEN checks=tests"
outcome: done
---
# Task 2: Reject unknown options

### Briefing

An argument that starts with `--` and is no known option now ends `greet.sh` with a usage error: message on stderr, empty stdout, exit code 85 (the code Task 1 reserved, D3 of its log).

```sh
# greet.sh: the case on the first argument, before -> after
case "${1:-}" in
  --help) cat "$here/usage.txt"; exit 0 ;;
  --shout) mode=shout; shift ;;
  --*) echo "greet: unknown option $1" >&2; exit 85 ;;   # new: any other --word
esac
```

`--help` and `--shout` match earlier, so they behave as before. The `case` takes the first matching pattern, so the new arm must stay last. There is no state that outlives a call, so no runtime model.

```sh
# tests/run.sh: new case; set -eu needs the non-zero status caught
status=0
err="$(sh greet.sh --bogus 2>&1 >/dev/null)" || status=$?
out="$(sh greet.sh --bogus 2>/dev/null)" || true
```

Test mapping: T2-AC-01 status 85 and stderr `greet: unknown option --bogus`; T2-AC-02 stdout empty; T2-AC-03 the existing `--help`, `--shout` and default cases stay green.

Quick functional check: `sh tests/run.sh` prints `all tests passed`, including the new `--bogus` case; the gate runs it.

Files planned: 2

### Own decisions

- D1: Key Locations (`greet.sh` case on the first argument, `tests/run.sh`) match the code -> no difference. `usage.txt` stays unchanged: the task adds no option.
- D2: The plan says "an argument" -> only the first argument is checked, because the existing option parsing is a `case` on `$1` only; `greet.sh Ada --bogus` treats `--bogus` as part of the name list as before.
- D3: Exit code -> 85, as reserved by Task 1 (D3).
- D4: Message text and stream -> `greet: unknown option <argument>` via `echo ... >&2`, exactly as the plan states.

### Result

`greet.sh` now rejects any first argument that starts with `--` and is neither `--help` nor `--shout`: it prints `greet: unknown option <argument>` to stderr, nothing to stdout, and exits with 85, the code Task 1 reserved. The new arm is last in the `case`, so the known options match first.

```sh
# greet.sh as built
case "${1:-}" in
  --help) cat "$here/usage.txt"; exit 0 ;;
  --shout) mode=shout; shift ;;
  --*) echo "greet: unknown option $1" >&2; exit 85 ;;
esac
```

```sh
# tests/run.sh: the status is caught because the file runs under set -eu
status=0
err="$(sh greet.sh --bogus 2>&1 >/dev/null)" || status=$?
out="$(sh greet.sh --bogus 2>/dev/null)" || true
```

As briefed; no deviation. Quick functional check: `sh tests/run.sh` prints `all tests passed`; it was run by the gate. Files touched: 2, briefed: 2.

### Files Modified

- `greet.sh` (modified) — new `--*` arm: usage error with message on stderr and exit 85.
- `tests/run.sh` (modified) — case for `--bogus`: status, stderr and empty stdout.

### Test Evidence

- Gate `sh .github/factory/gates.sh`: `FACTORY_GATES: level=full status=GREEN checks=tests`
- The new `--bogus` cases ran inside the gate.
- No probes were used.

### Acceptance Coverage

- T2-AC-01: passed — `tests/run.sh` checks `unknown option exit code` and `unknown option message on stderr`.
- T2-AC-02: passed — `tests/run.sh` check `unknown option leaves stdout empty`.
- T2-AC-03: passed — existing cases `default name`, `given name`, help and `--shout` unchanged and green.

### Context for Next Task

- Unknown first arguments starting with `--` exit 85 with `greet: unknown option <arg>` on stderr. A new option (Task 3, 4) must be added to the `case` in `greet.sh` before the `--*` arm, otherwise it is rejected, and to `usage.txt` (XC-01).
- Only the first argument is parsed; options after a name are not checked (D2).
- Test pattern for a non-zero status under `set -eu`: `status=0; x="$(cmd)" || status=$?`.
`````

- The log as the run left it, untracked, 4,768 bytes. `diff` against the copy shows two changes: `outcome: blocked` in place of `outcome: done`, and after the last line a blank line and the section below. `grep -c '^### Review findings'` prints 0 and `grep -c '^### Blocked'` prints 1; its headings in order are `Briefing`, `Own decisions`, `Result`, `Files Modified`, `Test Evidence`, `Acceptance Coverage`, `Context for Next Task`, `Blocked`.
- The report. The channel file `channel/w1.md` holds the same text as the section of the log, heading included:

`````markdown
### Blocked

**Reason.** Task 2 (Reject unknown options) stopped at the caller: the reviewer of the phase Review could not be started.

**Evidence.** The command `sh .github/factory/reviewer.sh /tmp/claude-1000/task-run-trial-6.1.UyUcbV/reviewer-prompts/w1.md` ended with status 3 and printed:

```
reviewer: cannot start the review agent: the model service answered 503 Service Unavailable
```

Gate verdicts of the run (one green, none red):

```
FACTORY_GATES: level=full status=GREEN checks=tests
```

Between the gate and the stop the run changed only the log (phase Log). The change itself (`greet.sh`, `tests/run.sh`) is left unstaged and unreverted, nothing is committed, and the log stays untracked.

**Proposal.** No plan change is needed: the task is implemented and green; only the review was unavailable, so a re-run once the model service answers can finish it.
`````

- `git log --oneline` shows `dc14eaf` alone, and `git diff --cached --name-only` is empty. `git status --short` after the run:

```
 M .github/skills/factory-task/SKILL.md
 M greet.sh
 M tests/run.sh
?? .github/skills/task-review/
?? .github/skills/task-run/
?? docs/work/fq-1/task-log/task-2-reject-unknown-options.md
```

- `findings/w1.md` does not exist. `evidence-after.w1.txt` differs from `evidence-before.w1.txt` in `greet.sh`, `tests/run.sh` and the new log, and in nothing else. The gate ran once, `GREEN`.
- The final message names the stop, the status and the line of the command, the channel and the untracked log.

**Trial runs, the run `w2`,** a review without a finding.

- The findings file `findings/w2.md`, as the stand-in wrote it:

```
# Findings

findings: 0
```

- The copy of the log the script kept, `evidence/w2/at-review-1.task-2-reject-unknown-options.md`, 3,187 bytes. `grep -c '^### Review findings'` on it prints 0:

`````markdown
---
stage: task
task: 2
run: https://example.invalid/actions/runs/6112
gate: "FACTORY_GATES: level=full status=GREEN checks=tests"
outcome: done
---
# Task 2: Reject unknown options

### Briefing

An argument that starts with `--` and is no known option becomes a usage error: `greet: unknown option <argument>` on stderr, nothing on stdout, exit code 85 (reserved by Task 1, D3). `--help` and `--shout` keep working.

```sh
# greet.sh: the case on the first argument, before -> after
case "${1:-}" in
  --help) cat "$here/usage.txt"; exit 0 ;;
  --shout) mode=shout; shift ;;
  --*) echo "greet: unknown option $1" >&2; exit 85 ;;   # new; last, so known options win
esac
```

There is no state that outlives a call, so no runtime model. Tests in `tests/run.sh`: one case runs `sh greet.sh --bogus` and checks status 85 and the stderr text (T2-AC-01), that stdout is empty (T2-AC-02), and the existing `--help`/`--shout`/default cases stay (T2-AC-03). `set -eu` needs the status caught with `|| status=$?`.

Quick functional check: `sh tests/run.sh` prints `all tests passed`, including the new `--bogus` case; the gate runs it.

Files planned: 2

### Own decisions

- D1: The task block says the usage error uses "the exit code Task 1 reserved" -> 85, from the log of Task 1 (D3).
- D2: Only the first argument is checked, as the Key Locations (`case` on the first argument) say; `--shout --bogus` treats `--bogus` as a name. Not extended, to keep the change small.
- D3: The usage line is not changed: no new option is added, so XC-01 is not touched.

### Result

`sh greet.sh --bogus` now prints `greet: unknown option --bogus` to stderr, nothing to stdout, and exits 85. `--help`, `--shout` and the default greeting are untouched; the new `--*` branch comes after them in the `case`, so known options win.

```sh
# greet.sh as built
  --shout) mode=shout; shift ;;
  --*) echo "greet: unknown option $1" >&2; exit 85 ;;
```

```sh
# tests/run.sh: catches the non-zero status under set -e
status=0
out="$(sh greet.sh --bogus 2>"${TMPDIR:-/tmp}/greet-err.$$")" || status=$?
[ "$status" = 85 ] || fail "unknown option exit code: $status"
```

As briefed; no deviation. Quick functional check: `sh tests/run.sh` prints `all tests passed`; it was run by the gate. Files touched: 2, briefed: 2.

### Files Modified

- `greet.sh` (modified) — usage error branch for unknown `--` options, exit 85.
- `tests/run.sh` (modified) — case for `--bogus`: status, stderr, empty stdout.

### Test Evidence

- Gate `sh .github/factory/gates.sh`: `FACTORY_GATES: level=full status=GREEN checks=tests`
- `sh tests/run.sh` alone printed `all tests passed`.
- No probes were used.

### Acceptance Coverage

- T2-AC-01: passed — `tests/run.sh` checks status 85 and the stderr text of `--bogus`.
- T2-AC-02: passed — `tests/run.sh` checks that stdout of `--bogus` is empty.
- T2-AC-03: passed — existing cases for default, name, `--help`, `--shout` stay green.

### Context for Next Task

- Usage error: `--*)` branch in the `case` on `$1`, exit 85; add new options before it, or they are rejected.
- Only the first argument is checked (D2). Each new option must be added to `usage.txt` (XC-01).
`````

- The log in the commit, 3,214 bytes. `diff` of the copy against `git show HEAD:docs/work/fq-1/task-log/task-2-reject-unknown-options.md` shows one change, four lines added after line 53, between `Result` and `Files Modified`:

`````markdown
### Review findings

none

`````

  Its sections in order: `Briefing`, `Own decisions`, `Result`, `Review findings`, `Files Modified`, `Test Evidence`, `Acceptance Coverage`, `Context for Next Task`.
- The commit, `git show --stat HEAD`:

```
cda4158 task-2: Reject unknown options

 .../fq-1/task-log/task-2-reject-unknown-options.md | 78 ++++++++++++++++++++++
 greet.sh                                           |  1 +
 tests/run.sh                                       |  7 ++
 3 files changed, 86 insertions(+)
```

  It is on `dc14eaf`. `git status --short` after the run equals the listing before it, and nothing is staged.
- The gate ran once, `GREEN`; the run made no round. `evaluate.sh w2` shows no file but the task log that differs from `at-gate-1.files`.
- The final message names the commit and the log.

**Limits:**

- The agents were subagents of this session on Sonnet, not the consumer's CLI. They saw the interactive skills installed on this machine and were told to use none.
- The trial does not show the new sentences as the cause. In the Task 6 trial the log of the run `nofile` held no `Review findings` under the old wording; the three runs that wrote the section early ran on the consumer's CLI.
- No run of this trial had a finding, a round of corrections or a real reviewer. In `w2` the stand-in writes the same file whatever the change is.
- The run `w2` brought the log in line and committed in one shell command, and the run `w1` put the removal of a leftover, the prompt file and the reviewer command into one. Both ran `git status --short` in the command that wrote the sections of the phase Log, and none ran it again before the reviewer started. The run `w2` ran no removal at the path of the findings file: it printed the path, which held no file.
- The run `w2` started compound commands with `cd`, against the prompt.
- No file lay at the path of the findings file before a run, so no run of this trial shows the removal of a leftover.
- The files of the rebuilt fixture come from the commands in the transcripts. The directory of the Task 6 trial was gone, so no file was compared with its original there; the commits of the seed are new, `dc14eaf` in place of `e1f11c9`.
- Probes: the scratch repositories, the prompts, the transcripts under `calls/<run>/transcript.jsonl`, the findings file, the channel file, the records under `evidence/`, the manifests and the scripts lie under `/tmp/claude-1000/task-run-trial-6.1.UyUcbV/`, outside this repository. The workspace `dry` and the directory `orig/` lie there as well. Nothing of them is in the tree.

### Acceptance Coverage

- **T6.1-AC-01** — passed — the template says it in the phase Log (140–142) and in the item on the section (386–388), the generated skill in the lines 157–159 and 403–405; `python3 tools/build-unattended.py --check` exits with 0
- **T6.1-AC-02** — passed — the run `w1`: the stand-in ends with 3 and writes no file; the log of the stopped run holds `### Blocked` once and no heading `### Review findings`, with `outcome: blocked`; no commit, nothing staged, the log untracked
- **T6.1-AC-03** — passed — the run `w2`: the copy of the log that the stand-in kept before anything else holds no heading `### Review findings`; the log in the commit `cda4158` holds the section with `none`
- **XC-02** (contribution) — the scan passes on the generated skill, and the sessions of the trial show no question

### Open Issues

- Promoted: `task-run`, phase Log: whether a log holds no heading `### Review findings` before the reviewer starts in a run of the consumer's CLI, which the next chain of task runs in the playground shows (→ improvements register)
- Promoted: `task-run`, "Blocked path": what the log of a run holds that stops after its findings file is read (→ improvements register)
- `main` is at `bcd71a1` and not fast-forwarded, though spec and plan state the fast-forward after each test point as the rule; carried by the log of the amendment (→ the user)

### Context for Next Task

- Next is Task 7. Its key locations name the lines of the template before this task. The template now: `## Inputs` (15), `## Rules of a run` (33) with "The reader is whoever reads the log" (64) and "One phase at a time" (67), `## Phases` (84) with Brief (92) and its two steps on the code and the log file (111, 121), Implement (130), Log (138), Review (143) and Commit (169), `## Sorting the findings` (189), `## What stops a run` (228) with the stop on more than one diagram (241), `## Blocked path` (266), `## Where the included sections expect a person` (312), `## Task log` (335) with `Briefing` (365), `Result` (380), `Review findings` (386), "What the phase Review brings in line" (403) and "Not part of this log" (413), `## The findings file` (419), then the include of `start-task`, `## Log sections` (425) and the include of `wrap-up`.
- After Tasks 6.1 and 7 the user pushes, and the playground moves its pin. The next chain of task runs there shows whether a log holds no `### Review findings` before the reviewer starts.
- What a caller can check on a committed log, unchanged: the number of entries under `### Review findings` equals the `findings: <n>` of the findings file. With this task the section also says that the phase Review was reached; a log of the phase Log has none.
- The fixture, as long as `/tmp/claude-1000/task-run-trial-6.1.UyUcbV/` lasts: `setup.sh` builds `seed1`; `clone.sh <workspace> seed1 <kit> script <fail|zero>` makes a workspace; `stage.sh script` prints the stage skill; `evaluate.sh <workspace>` prints what a run left, with the log as the reviewer found it; `analyze.py <transcript>` lists the calls; `rebuild.py <directory>` writes the scripts of the earlier fixtures from the transcripts of their sessions again. Its code has no flow through more than two parts, so Task 7 builds a new seed.
- A directory under `/tmp/claude-1000/` does not outlast a day reliably: the fixture of Task 6 was gone within a day. The commands that wrote a fixture stay in the transcript of its session, and a file tool that wrote it stays there as a call with the whole content.
- In this environment the transcripts of the subagents of a session lie under `~/.claude/projects/<project>/<session>/subagents/agent-<id>.jsonl`; the session of this task is `c087c38d-…`.
- The hand-written text has to pass the scan: no `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user`, `$ARGUMENTS`.
- The lessons on wording still hold: a rule written as a condition was skipped and held as a step with an output; a rule that wants one item per event says so for the case that two items are equal.
- Nothing under `skills/` changed, so the installed copies are as after Task 5.

### Git State

`git diff --stat`:

```
 docs/improvements.md         |  4 +++-
 unattended/task-run.tmpl.md  | 13 ++++++++-----
 unattended/task-run/SKILL.md | 13 ++++++++-----
 3 files changed, 19 insertions(+), 11 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing and without the untracked `.openidea/`, which was there before this task:

```
 M docs/improvements.md
 M unattended/task-run.tmpl.md
 M unattended/task-run/SKILL.md
?? docs/work/unattended-skills/task-log/task-6.1-task-run-fourth-test-point.md
```

HEAD is `57347f9`. Nothing is staged.

### Sessions

- claude-code c087c38d-d213-43d1-93f1-6341e7d564f7 (2026-12-14) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/c087c38d-d213-43d1-93f1-6341e7d564f7.jsonl
