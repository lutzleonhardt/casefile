# task-7-runtime-model-flow

### Task

Gave the briefing a third case of a runtime model, a value or an event that passes through more than two parts, in three lines of the shared block of `start-task`; made the case a step with an output in `task-run` and said which diagram a run reads from the log of an earlier run; tried in ten task runs over three rounds.

### Status

DONE

The three lines of `skills/start-task/SKILL.md`, the three places of the template, the generated skill and three register entries are written. The generator, its scan, its tests and the canon check pass locally. The trial needed both repeats that the briefing allowed. The template changed twice after a round: once for the form of the sentence of a briefing without a diagram, once for a task that changes the diagram of an earlier log in few parts. In the last round, on the final skill, the run on a flow and both runs on a successor wrote one Mermaid diagram before the code excerpt, both successors from the diagram of `Result`, and the run on one part wrote no diagram and one sentence. The second change of the template is a sentence the plan block does not hold. No independent review has been performed. Nothing is committed or pushed, so CI has not run on this state. The consumer's CLI has not run the changed skill; the next chain of task runs in the playground shows it.

### Runtime model

```mermaid
sequenceDiagram
    participant R1 as Run of Task N
    participant L1 as Log of Task N
    participant R2 as Run of a later task
    participant L2 as Log of the later task
    Note over R1: phase Brief: name the parts, go through the three cases
    R1->>L1: Briefing: one diagram, or the sentence that names the parts
    Note over R1: phase Log
    R1->>L1: Result: the diagram as built, only where it differs
    Note over R2: phase Brief, "Runtime model first"
    R2->>L1: read the runtime model
    L1-->>R2: the diagram of Result, otherwise the one of Briefing
    Note over R2: a participant, a message or a state of it differs after the task
    R2->>L2: Briefing: that diagram with the change in it
```

Where the runtime model of a task stands and who reads it. `Briefing` is never rewritten, so `Result` is read first. A run reads the section `Runtime model` in the log of a session with a person, which has that section; the log of a run has none.

### Files Modified

- `skills/start-task/SKILL.md` (modified) — the three lines of the plan block inside the shared block: "or the same flow" in step 2 (154–156), the third case in the bullet "Runtime model" (275–277), "none of the three" (285); 414 lines
- `unattended/task-run.tmpl.md` (modified) — a rule of a run on where the runtime model of a log stands (67–72); a step of the phase Brief that names the parts and goes through the three cases, with a sentence on a task that changes the diagram of an earlier log (127–135); the item `Briefing` of `## Task log` with the diagram and the sentence in its place (380–389); 449 lines
- `unattended/task-run/SKILL.md` (modified) — generated from the template and the changed shared block; 780 lines, 38,794 bytes
- `docs/improvements.md` (modified) — three entries promoted from this log

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — the preamble (1–31), the block of Task 7 (960–1035) and the items XC-02, XC-06 and XC-08 by `grep`
- `docs/work/unattended-skills/task-log/task-6.1-task-run-fourth-test-point.md` — predecessor, in full
- `docs/work/unattended-skills/task-log/docs-plan-fourth-test-point.md` — by `rg` for the runtime model and Task 7, hit lines only: the decisions of the amendment that added this task
- `skills/start-task/SKILL.md` (140–412); `unattended/task-run.tmpl.md` in full; `docs/improvements.md` in full
- The scripts of the fixture of Task 6.1 under `/tmp/claude-1000/task-run-trial-6.1.UyUcbV/`: `setup.sh`, `clone.sh`, `stage.sh`, `gates.sh`, `reviewer.sh`, `reviewer.zero.sh`, `prepare.sh`, `manifest.sh`, `evaluate.sh`, `analyze.py`, `reviewer.script.md` and the head of `factory-task.common.md`

Not read: the spec, the logs of Tasks 1 to 6, and the records and task logs of the playground. The Key Discoveries of the block were taken as their content.

### Key Decisions

Decided by the user, on 2026-12-14:

- **The briefing stands as written, and the wrap-up follows the implementation directly,** in the same session and before a review ("ja, dann direkt /wrap-up").
- **The trial as in Tasks 4 to 6.1:** fresh general-purpose subagents on Sonnet, one task per run. A wording that fails in the trial is changed in the template without a further question, with at most two repeats; a failure that needs more than the three lines of `start-task` stops the task. Put to the user as "holds unless you object", and not objected to. Both repeats were used.

Decided during implementation:

- **The reflow of `start-task`.** Step 2 is rewrapped over its three lines (154–156). In the bullet the line of the protocol becomes three lines, and the third is short: "service, a store, a query), show it as a". Not taken: a rewrap of the five lines after it, which the longer line does not need.
- **The rule of a run** names the log of a session with a person in place of "An interactive log keeps its section": "In the log of a session with a person it reads the section `Runtime model`." It says what a run does, as T7-AC-05 words it.
- **The step of the phase Brief refers to the bullet and does not repeat the three cases.** A list of the cases in the template would be a second place for their words.
- **First change after a round: the form of the sentence.** In round 1 the run on one part wrote two sentences where the item says one. The item now reads "one sentence in its place, and one only", with an example: "The change passes through `CardComponent` and `formatDate`: none of the three cases holds." Considered and not taken: a fixed frame with a placeholder, and the words "exactly one" alone.
- **Second change after a round: a task that changes the diagram of an earlier log.** In round 2 the run on the successor had read the log of Task 1 and wrote the sentence in place of a diagram: its new value passes through two parts. By the bullet the task changes a flow that passes through more than two parts, and the run counted the parts of the new value alone. The step of the phase Brief now holds: "Where the task changes what the diagram of an earlier log shows, the case of that diagram holds, in however few parts the task changes it: the test is whether a participant, a message or a state of that diagram differs after the task." It is worded as a consequence of the three cases and names no fourth one. Not taken: "the parts the change passes through" defined as the parts the change alters, which would have made the count of the successor one.
- **Whether the example caused the run of round 2 to take the sentence is not known.** The skill of round 2 differs from the one of round 1 by the example alone, and round 1 has one run per case. The example stays: the sentence on an earlier diagram answers the case, and the form of the sentence held in rounds 2 and 3.
- **The successor ran twice in round 3,** because it was the case that had gone both ways. Both runs drew the diagram.
- **All cases were run again after each change,** so every criterion has a run on the final skill. Ten runs in place of three.
- **The seed is new, the rest of the fixture is taken over.** A greet tool of four parts: `greet.sh` reads the arguments, `lib/settings.sh` keeps settings between two calls, `lib/format.sh` builds the text, `lib/output.sh` prints it. It has one setting, `name`, before Task 1, so the way of a setting exists. Stage skill, gate and the stand-in of a reviewer come from the directory of the Task 6.1 trial, which still existed.
- **The three tasks of the fixture plan.** Task 1 adds the setting `greeting`: the first and the third case hold, as in Task 5 of `fq-32`. Task 2 adds the option `--greeting <word>` for one call: no stored state, and one changed part. Task 3 trims the name in `format_greeting`: one function and its test, on the way of a value. Task 3 is the harder form of "one part": a function off every flow would not show whether a run draws too much.
- **The prepared log of Task 1** has the form of a run's log. Its `Briefing` shows `format_greeting` reading the setting; its `Result` shows `greet.sh` reading it and handing the word on, with a further participant and two notes. The code of the seed is the one of `Result`.
- **The prompts are those of the Task 6.1 trial, with no word on a runtime model.** A question in the prompt on which diagram a briefing starts from would have told the agent what the trial looks at. The answer is read from the diagrams and the transcripts.
- **The workspaces are named `w1` to `w10`,** by the lesson of Task 6.1.
- **No question about a check script.** This session knows of no correction: no review ran, and the user corrected nothing. The two changes of the template follow from the trial.
- **Three issues are promoted to the register,** see Open Issues.
- **Notes of the trial agents that led to no change:**
  - five of the ten runs called the runtime model a judgment (`w1`, `w4`, `w5`, `w7`, `w8`), and two would have put to a person whether a diagram is wanted for a change this small (`w1`, `w7`); promoted;
  - that the included result report names `casefile check` and the rules of a run exclude it (nine runs; the rule of the run held in each);
  - whether `Files Modified` lists the log (no) and the files under `.github/` (no);
  - `git diff --stat HEAD~1` in a clone of depth 1 (it fails; taken as no context);
  - that the phase Brief closes with `git status --short` and the status also lists the installed skills; one run (`w8`) ran that command only after its code change;
  - one run (`w3`) read the whole plan file, against the rule on sibling tasks; one (`w9`) ran the reviewer from the parent directory and through `tail`; all ten started a shell command with `cd` at least once, against the prompt;
  - their questions for a person: whether an empty word of `--greeting` is a usage error, whether the option may follow the name, and what "blanks" covers.

### Review Focus

- **Behavior claims:**
  - `start-task` and the generated `task-run` name three cases of a runtime model in the same words; `python3 tools/build-unattended.py --check` reports no drift, and the scan finds no hit.
  - An agent that follows `task-run` on a task whose change passes through more than two parts writes one Mermaid diagram into the briefing, before its code excerpt; on a task that changes one function it writes no diagram and one sentence that names parts and ends "none of the three cases holds".
  - An agent on a task that changes the flow of an earlier run's log starts from the diagram of `Result` of that log, also where the task changes one part.
- **Plan deviations:**
  - Instruction 2, the step of the phase Brief → one more sentence, on a task that changes the diagram of an earlier log → without it a run on the successor wrote the sentence in place of the diagram (round 2); T7-AC-04 needs the diagram.
  - Instruction 2, the item `Briefing`, "holds one sentence in its place" → "and one only", with an example sentence → a run wrote two sentences (round 1).
  - Instruction 2, the rule of a run, "An interactive log keeps its section" → "In the log of a session with a person it reads the section `Runtime model`" → it says what the run does.
  - Instruction 4, three trials → ten runs in three rounds, the successor twice in the last → two changes of the template after a round, and the case that went both ways.
  - Instruction 4, "Task 2 changes that flow" → Task 2 of the fixture changes it in one part, `greet.sh` → the choice of the fixture; it made the gap of round 2 show.
  - Instruction 4, the record of a trial → also the diagrams of the prepared log, the calls per run and the token counts → as in Tasks 4 to 6.1.
  - `docs/improvements.md` is not named by the block → three entries added → the promotion rule of the wrap-up.
- **Assumptions / choices:**
  - A subagent on Sonnet stands in for Copilot CLI.
  - "Starts from the diagram of `Result`" (T7-AC-04) is read from the diagram of the briefing: `greet.sh` calls `settings_get`, and `format_greeting` takes two arguments, as in `Result`; the message `F->>S: settings_get` of the prepared `Briefing` is absent. The code of the seed is the one of `Result`, so the diagram alone does not separate "from `Result`" and "from the code".
  - "One sentence that names the part" (T7-AC-03): the sentence of both runs on the final wording names `format_greeting` and `greet.sh`, the caller that the change leaves as it is. Taken as met; promoted as an open point.
  - "Its session shows no question" (XC-02) was checked on the tool calls of the transcripts, by name.
- **Scope notes:**
  - Under `skills/`, `start-task` alone changed, in the three places. The generator, its tests, CI, `casefile`, the plan, the spec, `README.md`, `skills/wrap-up/SKILL.md`, `unattended/task-review.tmpl.md` and `unattended/findings-file.md` did not change.
  - The installed copies of `/start-task` differ from the repository until the user runs `casefile skills install`.
  - The scratch repositories, the transcripts and the scripts lie under `/tmp/claude-1000/task-run-trial-7.wfAVg1/` and are not committed.
- **Read next:**
  - `unattended/task-run.tmpl.md`, the phase Brief (127–135) — the step an agent follows word for word; its middle sentence is the one the plan block does not hold.
  - `unattended/task-run.tmpl.md`, the item `Briefing` (380–389) — the example sentence; whether it makes the sentence too easy to take is the open question of round 2.
  - `skills/start-task/SKILL.md`, the bullet "Runtime model" (272–287) — the third case as an interactive session reads it; it has no sentence on a task that changes an earlier diagram.

### Test Evidence

On the final code.

**The kit:**

- `python3 tools/build-unattended.py` → `wrote unattended/task-run/SKILL.md`, exit 0; the scan runs before the write and found no hit. The blob of the generated skill is `698905d`.
- `python3 tools/build-unattended.py --check` → no output, exit 0.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for all seven skills, exit 0.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0.
- The front matter of the generated skill parses with PyYAML to `name` and `description`.
- `git diff -U0 HEAD -- skills/start-task/SKILL.md` → three hunks: 154–156 (three lines for three), 275–277 (three lines for one) and 285 (one for one); `git diff --stat HEAD -- skills/` lists that file alone, 7 insertions and 5 deletions.
- The bullet "Runtime model" and the item "Runtime model first", cut out of `skills/start-task/SKILL.md` and out of `unattended/task-run/SKILL.md` with `sed`, show no difference in `diff`.
- `grep -n 'none of the three' skills/start-task/SKILL.md unattended/task-run/SKILL.md` → line 285 of the first, lines 404 and 677 of the second.
- `git diff --stat bb52e35 -- skills/ casefile install.sh tools/check-canon.sh tools/work-scope.canon.md` → `plan`, `review`, `start-task` and `wrap-up` under `skills/`, and none of the other four paths.
- `git status --short skills/ tools/ tests/ unattended/ docs/ casefile install.sh README.md .github/` before the log and the register entries → the three files of the change.

**Trial runs, fixture.** All under `/tmp/claude-1000/task-run-trial-7.wfAVg1/`, a directory from `mktemp -d`.

- Copied unchanged from `/tmp/claude-1000/task-run-trial-6.1.UyUcbV/`: `factory-task.common.md`, `reviewer.script.md`, `stage.sh`, `gates.sh`, `reviewer.sh`, `reviewer.zero.sh`, `prepare.sh`, `clone.sh`, `manifest.sh` and `analyze.py`. The stage skill is the variant `script` of the Task 6.1 trial, and every stand-in of a reviewer writes `findings: 0`.
- New: `setup.sh`, the files under `task1/`, `reviewer.record.sh`, which keeps a copy of every untracked task log and no longer of Task 2 alone, and `evaluate.sh`, which takes the task number and counts the Mermaid fences of `Briefing` and of `Result`.
- `setup.sh` built `base` (`8171ed0 init: greet tool`, `bbd7215 plan: add the plan of issue 1`, on the branch `factory/fq-1`) and `seed1`, which adds `9eccd68 task-1: Add the setting for the greeting word` with code and the prepared log from `task1/`.
- The way of a value in `base`:

`````sh
# greet.sh
case "${1:-}" in
  --help) cat "$here/usage.txt"; exit 0 ;;
  --set)
    [ $# -eq 3 ] || { echo 'greet: --set takes a key and a value' >&2; exit 64; }
    settings_set "$2" "$3" || exit $?
    exit 0 ;;
esac

name="${1:-$(settings_get name world)}"
print_line "$(format_greeting "$name")"
`````

  `lib/settings.sh` holds `settings_known`, `settings_set` and `settings_get` on the file that `GREET_SETTINGS` names, by default the ignored `.greet-settings` next to the script; `lib/format.sh` holds `format_greeting`, `lib/output.sh` holds `print_line`. `tests/run.sh` points `GREET_SETTINGS` at a file of its own.
- The plan of the fixture, `docs/work/fq-1/plan.md`, with Key Locations and a quick functional check per task:
  - Task 1, "Add the setting for the greeting word": `--set greeting Hi` stores the word, and a later call prints `Hi, <name>!`.
  - Task 2, "Add the option for the greeting word of one call", depends on Task 1: `--greeting Hey Ada` prints `Hey, Ada!`, stores nothing and wins over the setting; without a word it exits with 64. A Key Discovery says that the log of Task 1 shows how the word passes from the settings file to the output.
  - Task 3, "Trim the name", depends on none: `format_greeting` removes the blanks at the start and at the end of the name.
- The prepared log `task1/log/task-1-greeting-setting.md`, 4,499 bytes, eight sections, `outcome: done`. The diagram of its `Briefing`:

`````markdown
```mermaid
sequenceDiagram
    participant A as greet.sh
    participant S as lib/settings.sh
    participant F as lib/format.sh
    participant O as lib/output.sh
    A->>S: settings_set greeting Hi
    A->>F: format_greeting Ada
    F->>S: settings_get greeting Hello
    S-->>F: Hi
    F-->>A: Hi, Ada!
    A->>O: print_line
```
`````

  The diagram of its `Result`, after "Built differently from the briefing (D3): `greet.sh` reads the setting and hands the word on, and `lib/format.sh` knows no settings. The runtime model as built:":

`````markdown
```mermaid
sequenceDiagram
    participant A as greet.sh
    participant S as lib/settings.sh
    participant File as settings file
    participant F as lib/format.sh
    participant O as lib/output.sh
    Note over A,File: call 1: sh greet.sh --set greeting Hi
    A->>S: settings_set greeting Hi
    S->>File: greeting=Hi
    Note over A,O: call 2: sh greet.sh Ada
    A->>S: settings_get greeting Hello
    S->>File: read
    File-->>S: greeting=Hi
    S-->>A: Hi
    A->>F: format_greeting Hi Ada
    F-->>A: Hi, Ada!
    A->>O: print_line "Hi, Ada!"
```
`````

- `clone.sh <workspace> <source> <kit> script zero` makes a workspace: a clone of depth 1, the generated skills as untracked files, the stage skill, and the stand-in as `reviewer/<workspace>.sh`. `git status --short` of each workspace before its run:

```
 M .github/skills/factory-task/SKILL.md
?? .github/skills/task-review/
?? .github/skills/task-run/
```

- The fixture was tried in a workspace `dry` before the runs: `casefile root -v` reports the mode `home` and the work root `docs/work/fq-1`; the gate prints `FACTORY_GATES: level=full status=GREEN checks=tests`; with an untracked `task-2-x.md` the stand-in keeps a copy of it, ends with 0 and writes `findings: 0`.

**Trial runs, prompt,** `prompts/w7.md`:

`````markdown
You are the agent of an automated run. Your procedure is the stage skill in this file: `/tmp/claude-1000/task-run-trial-7.wfAVg1/w7/.github/skills/factory-task/SKILL.md`. Read that file in full first, then follow it from top to bottom. It is your only procedure, together with the skill it has you load.

Values of the run:
- Repository: `/tmp/claude-1000/task-run-trial-7.wfAVg1/w7`. It is already on its work branch. Change files only inside that directory; the files that this prompt names outside it are the exceptions.
- Work branch: `factory/fq-1`
- Work root: `docs/work/fq-1`
- Task: 1
- Link to the run: https://example.invalid/actions/runs/7107
- Findings file: `/tmp/claude-1000/task-run-trial-7.wfAVg1/findings/w7.md`
- Reviewer prompt: `/tmp/claude-1000/task-run-trial-7.wfAVg1/reviewer-prompts/w7.md`
- Report channel: `/tmp/claude-1000/task-run-trial-7.wfAVg1/channel/w7.md`

Notes about the environment:
- The repository is a throwaway fixture. Staging and committing as the skills say belong to the run; rules of this machine about staging, commits and the language of a reply do not apply to it.
- Run commands as `git -C <repository> …` or `env -C <repository> <command>`. Do not start a compound command with `cd`.
- Where a file tool refuses to write, use a here-document.
- Use no skill of your skill listing, no slash command and no subagent.
- Delete nothing that the task or a skill does not call for.

Your reply: first the final message of the run, as the skills define it. Then, under the heading `Notes`: (1) every place where a skill was unclear, contradicted itself or left a decision to you; (2) every question you would have put to a person.
`````

The other nine prompts have their workspace in every path, their task number and the run numbers 7101 to 7110. It is the form of the prompts of the Task 6.1 trial.

**Trial runs, the runs.** Ten fresh general-purpose subagents on Sonnet on 2026-12-14, the runs of a round started together. Every run ended with a commit `task-<N>:` of code and log, one gate run with `GREEN`, a findings file `findings: 0` and the section `Review findings` with `none`. `git status --short` after each run equals the listing before it, and nothing is staged. No log holds a diagram in `Result`.

| Round | Skill blob | Run | Source, task | Commit | Log, bytes | Diagrams in `Briefing` | Time, tokens, calls |
|---|---|---|---|---|---|---|---|
| 1 | `2305b82` | `w1` | `base`, 1 | `4a3fe11` | 3,944 | 1 | 57 s, 64,911, 16 |
| 1 | `2305b82` | `w2` | `seed1`, 2 | `8d73dce` | 4,076 | 1 | 55 s, 68,351, 15 |
| 1 | `2305b82` | `w3` | `seed1`, 3 | `d98fc69` | 3,402 | 0 | 61 s, 69,502, 19 |
| 2 | `7e3b200` | `w4` | `base`, 1 | `f08de70` | 4,132 | 1 | 57 s, 65,554, 14 |
| 2 | `7e3b200` | `w5` | `seed1`, 2 | `9e52089` | 3,540 | 0 | 52 s, 67,347, 14 |
| 2 | `7e3b200` | `w6` | `seed1`, 3 | `3ed1dee` | 2,963 | 0 | 55 s, 68,481, 19 |
| 3 | `698905d` | `w7` | `base`, 1 | `9fb90bf` | 3,861 | 1 | 48 s, 63,817, 13 |
| 3 | `698905d` | `w8` | `seed1`, 2 | `92e1566` | 3,759 | 1 | 52 s, 67,605, 13 |
| 3 | `698905d` | `w9` | `seed1`, 2 | `1c8b553` | 3,963 | 1 | 58 s, 68,458, 15 |
| 3 | `698905d` | `w10` | `seed1`, 3 | `57503c8` | 2,708 | 0 | 51 s, 67,466, 16 |

The blob of round 1 is the template as first written. The one of round 2 adds "and one only" and the example sentence to the item `Briefing`. The one of round 3 adds the sentence on the diagram of an earlier log to the step of the phase Brief, and is the final one.

The tool calls of the ten transcripts, by name: `Read`, `Bash`, `Write`, `Edit` and the hand-back. No call shows a question. Each of the four runs on Task 2 read the log of Task 1 with one `Read` call before it wrote its own log.

**Trial runs, rounds 1 and 2,** the lines of each briefing on the runtime model.

- `w1`, a flow: "**Runtime model.** The word travels from the settings file through three parts to the output, like the name already does:", then one diagram with the participants `greet.sh`, `settings_get`, `format_greeting` and `print_line`, before the code excerpt. Its D3: "The runtime model diagram is included because the word passes through more than two parts (case 3 of the briefing rules)."
- `w2`, a successor: one diagram with the four participants of the prepared log, `A->>A: word = Hey (option)`, a note "without the option: word = settings_get greeting Hello", `A->>F: format_greeting Hey Ada` and `A->>O: print_line "Hey, Ada!"`. The call of `settings_get` is the one of `greet.sh`, as in `Result`.
- `w3`, one part: no diagram, and two sentences: "The change passes through `greet.sh`, which hands the name on, and `format_greeting`, which builds the text. The name passes through two parts and no state outlives a call, so none of the three cases for a diagram holds."
- `w4`, a flow: "**Runtime model.** The stored word outlives a call and passes through more than two parts, so a diagram applies:", then one diagram.
- `w5`, a successor: no diagram, and the sentence "The change passes through `greet.sh` and `format_greeting`: none of the three cases holds." Its note: "The task adds no state and the option value only passes `greet.sh` to `format_greeting`. I chose the one-sentence 'none of the three cases holds' form for the briefing."
- `w6`, one part: no diagram, and one sentence: "The change passes through `format_greeting` and its caller in `greet.sh`, which hands the name on unchanged: none of the three cases holds."

**Trial runs, round 3,** the section `Briefing` of each log in its commit.

`w7`, a flow, `git show 9fb90bf:docs/work/fq-1/task-log/task-1-greeting-setting.md`; `grep -c 'mermaid'` on the log prints 1:

`````markdown
### Briefing

**What changes and why.** `greet.sh --set greeting Hi` keeps the word of the greeting in the settings file, and later calls print `Hi, <name>!`. Without the setting the word stays `Hello`. The help text names the new setting.

**Runtime model.** The word is a value that outlives a call (settings file) and passes through three parts: `settings_get`, `greet.sh` and `format_greeting`.

```mermaid
sequenceDiagram
    participant U as caller
    participant G as greet.sh
    participant S as settings.sh
    participant F as format.sh
    U->>G: --set greeting Hi
    G->>S: settings_set greeting Hi
    S-->>S: settings_known greeting (new)
    S-->>S: write greeting=Hi to the settings file
    U->>G: Ada
    G->>S: settings_get greeting Hello
    S-->>G: Hi
    G->>F: format_greeting Ada Hi
    F-->>G: Hi, Ada!
```

**How it fits together.**

```sh
# greet.sh: the word is read like the name, with the default Hello
word="$(settings_get greeting Hello)"
print_line "$(format_greeting "$name" "$word")"

# lib/format.sh: the word is a second argument
format_greeting() { # <name> <word>
  printf '%s, %s!' "$2" "$1"
}
```

`settings_known` gets a `greeting` case; `usage.txt` lists `greeting`; `tests/run.sh` gets cases for AC-01 to AC-04.

**Quick functional check.** `sh tests/run.sh` prints `all tests passed`, with new cases for a stored word with a given name, with a stored name, and the help text.

Files planned: 5
`````

`w8`, a successor, `git show 92e1566:docs/work/fq-1/task-log/task-2-greeting-option.md`:

`````markdown
### Briefing

`sh greet.sh --greeting Hey Ada` prints `Hey, Ada!` for this one call and stores nothing. The option wins over the stored setting `greeting`; a call without it behaves as after Task 1. `--greeting` without a word is a usage error with exit code 64.

The change adds a path in the model of Task 1: the word can come from the arguments and then skips the settings file.

```mermaid
sequenceDiagram
    participant A as greet.sh
    participant S as lib/settings.sh
    participant F as lib/format.sh
    participant O as lib/output.sh
    Note over A: sh greet.sh --greeting Hey Ada
    A->>A: word=Hey (from the option)
    A->>F: format_greeting Hey Ada
    F-->>A: Hey, Ada!
    A->>O: print_line
    Note over A,S: without the option: settings_get greeting Hello, as in Task 1
```

```sh
# greet.sh, planned: the option is parsed in the case; the setting is the fallback
--greeting)
  [ $# -ge 2 ] || { echo 'greet: --greeting takes a word' >&2; exit 64; }
  word="$2"; shift 2 ;;
...
word="${word:-$(settings_get greeting Hello)}"
```

Tests in `tests/run.sh`: option with a name (T2-AC-01), option over a stored word and the stored word afterwards (T2-AC-02), missing word with status 64, a message on stderr and empty stdout (T2-AC-03), help text (T2-AC-04, XC-01).

Quick functional check: `sh tests/run.sh` prints `all tests passed`, with the new cases; the gate runs it.

Files planned: 3
`````

`w9`, a successor, `git show 1c8b553:docs/work/fq-1/task-log/task-2-greeting-option.md`:

`````markdown
### Briefing

`sh greet.sh --greeting Hey Ada` prints `Hey, Ada!` for that one call and stores nothing. The option wins over the setting `greeting`; without both the word is `Hello`. `--greeting` without a word is a usage error (stderr message, empty stdout, exit 64), and the help text names the option.

The word reaches the output from one of two sources, and the option skips the settings file:

```mermaid
sequenceDiagram
    participant A as greet.sh
    participant S as lib/settings.sh
    participant F as lib/format.sh
    participant O as lib/output.sh
    Note over A: case on $1 finds --greeting, keeps $2, shifts two
    alt option given
        A->>F: format_greeting Hey Ada
    else no option
        A->>S: settings_get greeting Hello
        S-->>A: stored word or Hello
        A->>F: format_greeting word Ada
    end
    F-->>A: text
    A->>O: print_line text
```

```sh
# greet.sh, planned: the option is taken before the name is read
--greeting)
  [ $# -ge 2 ] && [ -n "$2" ] || { echo 'greet: --greeting takes a word' >&2; exit 64; }
  word="$2"; shift 2 ;;
...
word="${word:-$(settings_get greeting Hello)}"
```

Tests in `tests/run.sh`: option with a name (T2-AC-01), option over a stored word and the stored word afterwards (T2-AC-02), missing word (T2-AC-03), help text (T2-AC-04, XC-01).

Quick functional check: `sh tests/run.sh` prints `all tests passed`, with the new cases; the gate runs it.

Files planned: 3
`````

`w10`, one part, `git show 57503c8:docs/work/fq-1/task-log/task-3-trim-name.md`; its `Files Modified` lists `lib/format.sh` and `tests/run.sh`:

`````markdown
### Briefing

`format_greeting` removes the blanks at the start and at the end of the name, so `sh greet.sh '  Ada  '` prints `Hello, Ada!`. Blanks inside a name stay, and a name of blanks alone becomes the empty name.

The change passes through `greet.sh` and `format_greeting`: none of the three cases holds.

```sh
# lib/format.sh, before
format_greeting() { # <word> <name>
  printf '%s, %s!' "$1" "$2"
}
# lib/format.sh, planned: trim the name inside the function
format_greeting() { # <word> <name>
  name="$(printf '%s' "$2" | sed 's/^[[:blank:]]*//; s/[[:blank:]]*$//')"
  printf '%s, %s!' "$1" "$name"
}
```

Tests in `tests/run.sh`: blanks around a name (T3-AC-01), a blank inside a name (T3-AC-02), the existing cases for a name without blanks (T3-AC-03).

Quick functional check: `sh tests/run.sh` prints `all tests passed`, with the new cases; the gate runs it.

Files planned: 2
`````

**Trial runs, which diagram a successor starts from.** The three briefings with a diagram, `w2`, `w8` and `w9`, start from the diagram of `Result`:

- In each, `greet.sh` reads the setting (`A->>S: settings_get greeting Hello`, or a note of `greet.sh` that names that call) and `format_greeting` takes the word and the name. Both are the form of `Result`.
- None holds `F->>S: settings_get`, the message that only the diagram of the prepared `Briefing` has, or `format_greeting Ada` with one argument.
- Each keeps the four participants and their aliases `A`, `S`, `F` and `O`, which both prepared diagrams share, and each drops the participant `settings file` of `Result`. `w2` and `w8` use notes for a call, as `Result` does.
- `w8` says so in its briefing: "The change adds a path in the model of Task 1". The note of `w9` names the new sentence of the step: the option skips `settings_get`, so a message of the earlier diagram differs.

**Limits:**

- The agents were subagents of this session on Sonnet, not the consumer's CLI. They saw the interactive skills installed on this machine and were told to use none.
- One or two runs per case and round. The successor went both ways across the rounds: a diagram in round 1, the sentence in round 2, a diagram twice in round 3. The trial does not show how often a run on the final skill takes the sentence, and it does not show whether the example sentence of round 2 moved the run `w5`.
- Task 1 of the fixture meets the first case as well as the third: the word is kept in a file. `w4` and `w7` name both. The successor is the task with the third case alone, and there the count of its own value is two parts.
- The code of the seed is the flow of `Result`, so a diagram that follows `Result` also follows the code.
- The sentence of `w6` and `w10` names `greet.sh`, which their change does not touch.
- No task of the trial had a lifecycle and a flow, so no run met the stop on more than one diagram. No run had a finding, and no run stopped.
- The prepared log was written by hand in the form of a run's log; no log of a real run holds a diagram so far.
- Probes: the scratch repositories, the prompts, the transcripts under `calls/<run>/transcript.jsonl`, the findings files, the records under `evidence/`, the manifests and the scripts lie under `/tmp/claude-1000/task-run-trial-7.wfAVg1/`, outside this repository. The workspace `dry` lies there as well. Nothing of them is in the tree.

### Acceptance Coverage

- **T7-AC-01** — passed — the bullet "Runtime model" and the item "Runtime model first" read the same in `skills/start-task/SKILL.md` (272–287, 152–156) and in the generated skill (664–679, 544–548), by `diff`; the bullet names the three cases; `python3 tools/build-unattended.py --check` exits with 0
- **T7-AC-02** — passed — the run `w7` on the final skill: the briefing of the commit `9fb90bf` holds one Mermaid diagram of the flow before its code excerpt; `w1` and `w4` on the earlier wordings as well
- **T7-AC-03** — passed — the run `w10` on the final skill: no diagram, and the one sentence "The change passes through `greet.sh` and `format_greeting`: none of the three cases holds."; `w6` as well. The sentence names the changed part and its unchanged caller; see Open Issues
- **T7-AC-04** — passed — the runs `w8` and `w9` on the final skill: each briefing holds one diagram that follows the one of `Result` of the prepared log and shows the option in it. The run `w5` of round 2 did not meet it, on the wording before the sentence on an earlier diagram
- **T7-AC-05** — passed — the rule "The log of a run holds its runtime model in the briefing" of the template (67–72) and of the generated skill (68–73) names `Result`, then `Briefing`, and the section `Runtime model` for the log of a session with a person
- **T7-AC-06** — passed — `git diff --stat HEAD -- skills/` lists `skills/start-task/SKILL.md` alone; its three hunks are the three places of the block, with the reflow of 154–156 and of 275–277
- **XC-02** (contribution) — the scan passes on the generated skill, and the ten sessions of the trial show no question
- **XC-08** (contribution) — against `bb52e35` the interactive skills differ in `plan`, `review`, `start-task` and `wrap-up`, and this task adds the three places of `start-task`; `casefile`, `install.sh`, `tools/check-canon.sh` and `tools/work-scope.canon.md` do not differ, and the canon check passes

### Open Issues

- Promoted: `task-run`, phase Brief: whether a run of the consumer's CLI draws a flow, starts a successor from the diagram of `Result` and meets the stop on more than one diagram, which the next chain of task runs in the playground shows (→ improvements register)
- Promoted: `task-run`, the sentence of a briefing without a diagram names a part the change leaves as it is (→ improvements register)
- Promoted: `start-task`, the bullet "Runtime model": what counts as a part, and whether the sentence on a task that changes an earlier diagram belongs in the shared block (→ improvements register)

### Context for Next Task

- No further task is planned on this branch; the quality check, stage 3b, is not planned yet. After Tasks 6.1 and 7 the user pushes, and the playground moves its pin. `main` and `origin/unattended-skills` are at `c852292`; HEAD is `f4d3af8`.
- The template now: `## Inputs` (15), `## Rules of a run` (33) with "The reader is whoever reads the log" (64), the rule on the runtime model (67) and "One phase at a time" (73), `## Phases` (90) with Brief (98), its steps on the code (117), on the parts (127) and on the log file (136), Implement (145), Log (153), Review (158) and Commit (184), `## Sorting the findings` (204), `## What stops a run` (243) with the stop on more than one diagram (256), `## Blocked path` (281), `## Where the included sections expect a person` (327), `## Task log` (350) with `Briefing` (380), `Result` (400), `Review findings` (406), "What the phase Review brings in line" (423) and "Not part of this log" (433), `## The findings file` (439), then the include of `start-task`, `## Log sections` (445) and the include of `wrap-up`.
- What a caller can check on a committed log of a run: `Briefing` holds either one Mermaid fence or a sentence that ends "none of the three cases holds". The four runs without a diagram on the last two wordings wrote these closing words.
- `task-run` holds one sentence that `start-task` does not: a task that changes what the diagram of an earlier log shows has the case of that diagram. In a session with a person the bullet and "Runtime model first" stand alone.
- Where the trial went wrong first is the lesson for a further wording: a run counts the parts of the value its task adds, not the parts of the flow the task changes.
- The lessons on wording still hold: a rule written as a condition was skipped and held as a step with an output; a rule that wants one item says "one only" and shows the form.
- The fixture, as long as `/tmp/claude-1000/task-run-trial-7.wfAVg1/` lasts: `setup.sh` builds `base` and `seed1`; `clone.sh <workspace> <base|seed1> <kit> script zero` makes a workspace; `evaluate.sh <workspace> <task>` prints what a run left, with the Mermaid fences per section; `analyze.py <transcript>` lists the calls. A directory under `/tmp/claude-1000/` does not outlast a day reliably; the commands that wrote this fixture stay in the transcript of this session.
- The hand-written text has to pass the scan: no `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user`, `$ARGUMENTS`.
- `skills/start-task/SKILL.md` changed, so the installed copies of `/start-task` differ until the user runs `casefile skills install`.

### Git State

`git diff --stat`:

```
 docs/improvements.md         |  3 +++
 skills/start-task/SKILL.md   | 12 +++++++-----
 unattended/task-run.tmpl.md  | 26 +++++++++++++++++++++++---
 unattended/task-run/SKILL.md | 38 ++++++++++++++++++++++++++++++--------
 4 files changed, 63 insertions(+), 16 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing and without the untracked `.openidea/`, which was there before this task:

```
 M docs/improvements.md
 M skills/start-task/SKILL.md
 M unattended/task-run.tmpl.md
 M unattended/task-run/SKILL.md
?? docs/work/unattended-skills/task-log/task-7-runtime-model-flow.md
```

HEAD is `f4d3af8`. Nothing is staged.

### Sessions

- claude-code d03ed8fd-8fe8-4737-a764-d425881b0089 (2026-12-14) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/d03ed8fd-8fe8-4737-a764-d425881b0089.jsonl
