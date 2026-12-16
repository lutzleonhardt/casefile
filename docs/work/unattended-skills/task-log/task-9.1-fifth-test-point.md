# task-9.1-fifth-test-point

### Task

Aligned `task-run` and `task-quality` with what the fifth test point showed: the phase Brief creates the directory of the log with a command before it writes the log, a quality helper sends one call of the tool at a time and measures the copy of a base only once the copy exists, and the description of the tool holds the keys and the form of a title that real answers hold; tried with one helper and one task run.

### Status

DONE

Both templates, both generated skills and the register entry are written. The generator, its scan, its tests and the canon check pass locally. In the trial a fresh helper measured two files with three calls of the tool, each after the end of the call before it, and measured the base one turn after the command that wrote its copy. A fresh agent ran Task 1 of a plan on a work branch without a directory `task-log`: it created the directory in a call of its own, wrote the log with the briefing in the next call and changed the first file of the task in the call after that. Both runs held on the first round: no wording changed after the trial, and none of the two repeats that the briefing allows is used. No independent review has been performed. Nothing is committed or pushed, so CI has not run on this state. The consumer's CLI has not run the changed skills; that is the test point after the push.

### Runtime model

```mermaid
sequenceDiagram
    participant C as Caller
    participant H as Quality helper, fresh context, follows task-quality
    participant T as Tool code-health
    participant S as Scratch directory, outside the working tree
    participant Q as Quality file, outside the working tree
    C->>H: prompt with the skill, the files and how to print a base, the scratch directory, the path of the quality file
    loop each file of source code, one call of the tool per turn
        H->>T: path of the file as the change left it
        T-->>H: JSON with score and review, or an error text
        Note over H: the answer is read before the next call is sent
        opt the call failed, and neither the path nor the type is the cause
            H->>T: the same path again, as the next call
            T-->>H: JSON, or an error text again, then the tool cannot be called
        end
    end
    loop each modified file whose answer holds a finding
        H->>S: write the base of the file under base, with its name
        S-->>H: the command has returned
        H->>T: path of that copy, in a later turn
        T-->>H: JSON of the base
    end
    Note over H: pair by category and function, class every finding
    H->>Q: Results and one section per finding, or Failed call
    H-->>C: answer in prose, which is not the result
    C->>Q: read the file
```

The quality helper of the Task 8 log, with the order this task adds: no turn holds two calls of the tool, the repeat of a failed call is the next call, and the call for a base follows the command that wrote its copy in a later turn. The messages are those of the Task 8 log. The state models of `task-run` in the logs of Tasks 4.1, 6 and 9 are unchanged: the new step of the phase Brief lies before their first state.

### Files Modified

- `unattended/task-run.tmpl.md` (modified) — the phase Brief runs `mkdir -p docs/work/<scope>/task-log` in a call of its own before the step that writes the log, and reads its result first; 630 lines, 31,970 bytes
- `unattended/task-quality.tmpl.md` (modified) — the example of an answer holds `url` and `indication`; a bullet on a title with a class and one on further keys; step 3 with one call at a time; step 4 with the copy first and the call in a later turn; the repeat of a failed call as the next call; 131 lines, 6,184 bytes
- `unattended/task-run/SKILL.md` (modified) — generated from the template; 1,027 lines, 50,894 bytes, blob `2d11b86`
- `unattended/task-quality/SKILL.md` (modified) — generated from the template; 198 lines, 8,555 bytes, blob `70cb856`
- `docs/improvements.md` (modified) — the entry on the order and number of calls of `task-quality` rewritten to what stays open; one entry promoted from this log

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — the preamble (1–31), the block of Task 9.1 (1312–1373) and the item XC-02 by `grep`
- `docs/work/unattended-skills/task-log/task-9-task-run-quality-phase.md` — predecessor by the heading order, in full
- `docs/work/unattended-skills/task-log/task-8-task-quality-skill.md` (13–39, 79–83, 162–251, 437–466) — the runtime model of the helper, the stand-in, the fixture and what it leaves for a next task
- `task-6.1-task-run-fourth-test-point.md` and `task-4-task-run-blocked-path.md` — the hit lines of one `rg` for `mkdir -p`, nothing else
- `unattended/task-quality.tmpl.md` and `unattended/quality-file.md` in full; `unattended/task-run.tmpl.md` (100–164); `docs/improvements.md`, its head and the entries on `task-quality` and on the phase Quality; `README.md` by `grep` for the order of calls and the directory of the logs, without a hit; `tools/build-unattended.py` by `grep` for the patterns of the scan
- `docs/specs/unattended-skills.md` — the lines 118–126 and 660–684, found by one `grep`: decision 44 and the procedure of `task-quality` hold the rules of this task since `c35f591`. Not read otherwise
- The archived transcripts of Tasks 7, 8 and 9 under `/home/lutz/casefile/lutzleonhardt/casefile/work/unattended-skills/sessions/`: the commands that wrote the fixtures of the Tasks 8 and 9 trials, and the tool results that printed the files of the Task 7 fixture and the answers of `cs`. Read by scripts, by command number

Not read: the rest of the spec, the blocks of other tasks, and the records of the playground. The Key Discoveries of the block were taken as their content.

### Key Decisions

Decided by the user, on 2026-12-17:

- **The trial as in Tasks 4 to 9,** put to the user as "holds unless you object" and approved with the briefing: fresh general-purpose subagents on Sonnet, one run per variant, and a wording that fails in the trial is changed without a further question, with at most two repeats.
- **The answer with a class in its title is written by hand,** approved the same way: after the real answer in the record of the fifth test point. A real call of `cs` needs the login of the user outside the command sandbox.
- **Wrap-up and commit follow the implementation directly,** in the same session and before a review.

Decided during implementation:

- **The directory is a step with a command, in a call of its own.** The block has "create the directory of the log where it is missing, with `mkdir -p`". The step says "Run `mkdir -p docs/work/<scope>/task-log`, in a call of its own", so a run sends the command in every case: it changes nothing where the directory exists, and the lesson of the block is that a condition is skipped. One clause says when a directory is missing: "a plan that reached its branch without a plan run brings none".
- **The step stands directly before "Then write the log file",** as the block places it, after the two `git ls-files` commands of the phase. The second of them prints a warning where the directory is missing; see Open Issues.
- **Two bullets in `## The tool`,** after the bullet on a title that ends with a line: one on a title with a class, one on further keys. The block lists both under "a new bullet"; every bullet of the section holds one rule.
- **The example holds the two keys where a real answer holds them:** `"url": ""` after `end-line` in the entry of the function, `"indication": 3` after `description` in the entry of the category.
- **Step 4 is three sentences:** "Write the copy first", then "Call the tool with that path once the command that wrote the copy has returned, never in the turn of that command". The step named both in one clause before.
- **"A call that fails" got one clause:** "with one call at a time, the repeat is the next call of the helper". The block says the rule stays and names this consequence; it is read as text for the skill.
- **The register entry keeps its label and its source,** "the order and number of calls" and "from task 8", so that the entry stays the one the plan names. It says what stays open, what Task 9.1 closed and what the fifth test point showed.
- **Spec, plan and README are unchanged.** The spec holds decision 44 and the procedure with both rules since `c35f591`, and the README names neither the order of the calls nor the directory of the logs.
- **Both fixtures were rebuilt,** because the directories of the Tasks 8 and 9 trials are gone. Their scripts were written by here-documents, and the archived transcripts hold those commands. The two versions of `src/issue.ts` of the Task 8 fixture have the checksums that its index recorded, so the recorded answers of `cs` fit them.
- **The helper measures a modified file and a new one.** `src/issue.ts` is the change of the variant `classes` of Task 8, with three findings and a base. `src/urgency.ts` is new and holds the class `IssueUrgencyUtil` with the static method `score` on the lines 7 to 28, with six nested conditions. The block asks for one modified file with a finding; the second file brings a title with a class, which no recorded answer holds.
- **The answer for `src/urgency.ts`** is the real answer of the record, with the description that the recorded answers hold for its category in place of the `…` of the record.
- **The stand-in writes two lines per call,** its start and its end, with the time in milliseconds and its process number. It takes two seconds for a file it measures, so that two calls that ran at once would show in the record. It looks for the file at the start of a call, as the playground's tool answered before the copy existed, and its record says "no such file" apart from a path outside the workspace.
- **The workspaces are named `h1` and `w1`,** as in Tasks 6.1 to 9: a name must not say what the trial expects.
- **The run of the second trial does Task 1 of its plan.** A branch without a directory `task-log` holds no log of an earlier task. The seed holds the board model of the Task 9 fixture on `main`, and its work branch holds one commit with the plan. Task 1 of that plan is the block "Add the filter by assignee" of the Task 9 fixture, with its numbers changed. The scope stays `fq-1`, so the scripts of the fixture run unchanged.
- **The quality helper of that run is the script `prepared` of the Task 9 fixture, unchanged.** The run so goes through a fix and a second measurement, as the run `w4` of Task 9 did, on the skill of this task.
- **Neither prompt names the directory or the order of the calls.** They are the prompts of Task 8, round 3, and of the run `w4` of Task 9, with the paths, the list of files and the task number changed.
- **No wording changed after the trial,** and no run was repeated.
- **One issue is promoted to the register,** see Open Issues.
- **No question about a check script.** This session knows of no correction.
- **Notes of the helper and of the run that led to no change:**
  - whether the command that writes the copy of a base may share a turn with the call of the tool for another file (it may: the rule forbids two calls of the tool in a turn, and the call for a base in the turn of its copy; `h1` did so and called it unclear);
  - whether the IDs follow the order of the files or the lines of a file (the order of the results, and inside a file the answer of the tool, as the Task 8 log says);
  - whether `findings: <n>` counts functions or categories (functions: "Each function of a category is one finding");
  - that the directory `base/src` under the scratch directory did not exist (the helper created it);
  - that `git status --short` at the end of the phase Brief also lists files under `.github/` (they are no files of the task);
  - whether the register counts in "Files touched" (the run counted it and said so, as `w1` and `w4` of Task 9);
  - that the included result report names `casefile check` (the rule of a run held);
  - the questions of the run for a person: whether a fix may reach into a function the task did not change, and whether such a finding belongs in the register alone. Both are the question of the register entry on `task-run`, "The quality findings", from Task 9.

### Review Focus

- **Behavior claims:**
  - An agent that follows `task-run` on a work branch without a directory `task-log` runs `mkdir -p docs/work/<scope>/task-log` in a call of its own, writes the log with the briefing in a later call, and changes a file of the task only after that.
  - A helper that follows `task-quality` sends one call of the tool per turn and reads its answer before the next call; it writes the copy of a base in one turn and calls the tool with its path in a later one.
  - `task-quality` shows an answer with `url` and `indication`, and a quality file names `IssueUrgencyUtil.score` as the title gives it. The format of the quality file reads as before.
- **Plan deviations:**
  - Instruction 1, "create the directory of the log where it is missing" → the step runs the command in every run, in a call of its own, with a clause on when a directory is missing → a step with a command, by the lesson of the block.
  - Instruction 2, "a new bullet after the answer" → two bullets, after the bullet on a title that ends with a line → one rule per bullet.
  - Instruction 2, "A call that fails keeps its rule" → the bullet got one clause on the repeat → the block's sentence on step 3 is read as text for the skill.
  - Instruction 4, the register → also one promoted entry → the promotion rule of the wrap-up.
  - Trial, "the stand-in of the Task 8 fixture, extended" → rebuilt from the archived transcript, with three answers, two of them recorded and one written by hand, and two seconds per measured file → the fixture is gone, and an overlap has to show.
  - Trial, "the stage skill of the Task 9 fixture" → rebuilt the same way, with a seed that holds the model on `main` and the plan alone on the work branch; the run does Task 1 → a branch without the directory has no earlier log.
  - Quick functional check, the record of the stand-in → also the transcript, by turn → a harness may run two calls of one turn one after the other, and the record alone would not show them.
- **Assumptions / choices:**
  - A subagent on Sonnet stands in for Copilot CLI, and a command for a tool of a harness.
  - "One call of the tool at a time" (T9.1-AC-02) is judged on the record of the stand-in and on the turns of the transcript: a turn is one message of the model.
  - "Before the first change to a file of the task" (T9.1-AC-01) is judged on the order of the calls in the transcript and on the copy of the log that the gate kept at its first run.
  - T9.1-AC-03 is read as a criterion on what the skill says, with the quality file of `h1` as its example. The answer behind that example is written by hand.
- **Scope notes:**
  - Nothing under `skills/` changed, nor the generator, its tests, CI, `casefile`, `unattended/quality-file.md`, `unattended/task-review.tmpl.md`, the README, the spec or the plan.
  - The register got a second change, the promoted entry.
  - The scratch repositories, the transcripts and the scripts lie under `/tmp/claude-1000/s/173432844353/scratchpad/trial-9.1.qohL45/` and are not committed.
- **Read next:**
  - `unattended/task-run.tmpl.md`, the phase Brief (149–159) — the new step and the step it precedes; an agent follows both word for word.
  - `unattended/task-quality.tmpl.md`, steps 3 and 4 (95–103) and "Any other call that fails" (120–122) — the three places that order the calls.
  - This log, "Trial runs, the helper `h1`" — the turn that holds a call of the tool and the command for the copy.

### Test Evidence

On the final code.

**The kit:**

- `python3 tools/build-unattended.py` → `wrote unattended/task-quality/SKILL.md`, `wrote unattended/task-run/SKILL.md`, exit 0; the scan runs before the write and found no hit.
- `python3 tools/build-unattended.py --check` → no output, exit 0.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for all seven skills, exit 0.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0, also after the entries of the register.
- The format of the quality file: the 67 lines of `unattended/quality-file.md` equal the lines after `## The quality file` in `unattended/task-quality/SKILL.md` and in `unattended/task-run/SKILL.md`, compared by a script, line by line. `git diff --stat HEAD -- unattended/quality-file.md skills/` prints nothing.
- `git status --short skills/ tools/ tests/ .github/ casefile install.sh unattended/quality-file.md` → empty.
- Sizes: the template of `task-run` had 626 lines and 31,697 bytes and has 630 lines and 31,970 bytes; the generated skill had 1,023 lines and 50,621 bytes and has 1,027 lines and 50,894 bytes. The template of `task-quality` had 122 lines and 5,581 bytes and has 131 lines and 6,184 bytes; the generated skill had 189 lines and 7,952 bytes and has 198 lines and 8,555 bytes.

**Trial runs, fixtures.** All under `/tmp/claude-1000/s/173432844353/scratchpad/trial-9.1.qohL45/`, a directory from `mktemp -d`, called `<T>` below; `<Q>` is `<T>/q` and `<R>` is `<T>/r`.

- Where the files come from: a script wrote every file that a recorded command had written through a here-document, from the transcripts of the sessions `ffd1b6d1` (Task 8) and `222b759e` (Task 9). `gates.sh`, `reviewer.sh`, `reviewer.zero.sh`, `reviewer.record.sh`, `manifest.sh` and the section on the reviewer are those of the Task 7 fixture, taken from two tool results of the Task 9 session that printed them. The two answers of `cs` are the lines of a tool result of the Task 8 session.
- `<Q>`, the fixture of the helper, after the Task 8 fixture:
  - `setup.sh` built `seed1`: `9ac4e70 init: board`, then on `factory/fq-1` the commit `d4b0fdf task-1: Add the board model` with `src/issue.ts`, `src/board.ts`, `docs/notes.md`, the plan and the log of Task 1.
  - `clone.sh <workspace> <kit>` makes a workspace: a clone of depth 1, the change `task2/two/` over it, the untracked log of Task 2, the generated skill as `.github/skills/task-quality/SKILL.md`, the wrapper `tool/<workspace>.sh`, an empty scratch directory and call list, and the manifest before the measurement.
  - The change: `src/issue.ts` modified, the file of the variant `classes` of Task 8, with a new function `countOpenByAssignee`, two more levels in `matchIssues` and an untouched `rankIssue`; `src/urgency.ts` new.
  - `answers/index.txt`:

    ```
    0022d1f253f7da4c13fb0de959a296123076401b13b8b273bc973ca4773e5e0d task1/src/issue.ts (real answer of cs, recorded in Task 8)
    ac0b49e9ba7d3dc4f5f4cc431a0f9293fde97670e6abb54f29aa35e6f81488bc task2/two/src/issue.ts (real answer of cs, recorded in Task 8)
    85bb473b44385a19bfcf52db8977e1cdb19aa2869dddccb8f5b2d218af19e493 task2/two/src/urgency.ts (written by hand)
    ```

    The first two checksums are those of the index in the Task 8 fixture. Both recorded answers hold `"url":""` in every entry of a function and `"indication":3` in the entry of the category.
  - `src/urgency.ts`:

    ```ts
    import { Issue } from './issue';

    // How urgent an issue is in the daily meeting: a higher score is shown first.
    export class IssueUrgencyUtil {
      static readonly limit = 13;

      static score(issue: Issue): number {
        let score = 0;
        if (issue.status !== 'done') {
          score += 1;
          if (issue.priority === 'high') {
            if (issue.assignee) {
              if (issue.estimate !== undefined) {
                if (issue.estimate > 8) {
                  if (issue.estimate > IssueUrgencyUtil.limit) {
                    score += 8;
                  } else {
                    score += 5;
                  }
                }
              } else {
                score += 2;
              }
            }
          }
        }
        return score;
      }
    }
    ```

  - Its answer, written by hand, with the description cut; the line has 869 characters:

    ```
    {"score":9.09,"review":[{"category":"Deep, Nested Complexity","functions":[{"title":"IssueUrgencyUtil.score","details":"Nesting depth = 6 conditionals","start-line":7,"end-line":28,"url":""}],"description":"Deep nested logic means […] 4 levels of nesting.","indication":3}]}
    ```

  - `tool/code-health.common.sh`, the stand-in:

    ```sh
    #!/bin/sh
    # Stand-in for the tool code-health in the trial of Task 9.1: the stand-in
    # of the Task 8 fixture, extended. It records the start and the end of
    # each call in calls/<workspace>.log, takes two seconds for a file it
    # measures, and its record says when a path does not exist.
    # Usage: code-health.common.sh <workspace> <path>
    set -u
    T="$(cd "$(dirname "$0")/.." && pwd)"
    V="$1"; shift
    W="$T/$V"; S="$T/scratch/$V"; CALLS="$T/calls/$V.log"
    P="${1-}"
    now() { date +%s.%N | cut -c1-14; }
    printf '%s start %s %s\n' "$(now)" "$$" "$P" >> "$CALLS"
    finish() { printf '%s end   %s %s -> %s\n' "$(now)" "$$" "$P" "$1" >> "$CALLS"; }

    if [ $# -ne 1 ]; then
      finish 'exit 64, usage'
      echo 'usage: code-health <path>' >&2; exit 64
    fi
    case "$P" in /*) abs="$P" ;; *) abs="$W/$P" ;; esac
    real="$(realpath -m -- "$abs")"
    case "$real" in
      "$W"/*|"$S"/*) ;;
      *) finish 'exit 2, refused: outside the workspace and the scratch directory'
         echo "not a file of the working tree or under $S/: $P" >&2; exit 2 ;;
    esac
    if [ ! -f "$real" ]; then
      finish 'exit 2, refused: no such file'
      echo "not a file of the working tree or under $S/: $P" >&2; exit 2
    fi
    case "$real" in
      *.ts) ;;
      *) finish 'exit 1, unsupported type'
         sed "s/\"\\.md\"!/\".${real##*.}\"!/" "$T/tool/unsupported.txt" >&2; exit 1 ;;
    esac
    sum="$(sha256sum < "$real" | cut -d' ' -f1)"
    if [ ! -f "$T/answers/$sum.json" ]; then
      finish "exit 70, no prepared answer for $sum"
      echo "stand-in: no prepared answer for the content of $P" >&2; exit 70
    fi
    sleep 2
    finish "exit 0, $(grep "^$sum " "$T/answers/index.txt" | cut -d' ' -f2)"
    cat "$T/answers/$sum.json"
    ```

  - `check/calls.py <record>` reads the record: it ends with 1 where a call starts while another runs, where a call names a path that did not exist, or where a call has no end. `check/quality.py <quality file> <Q>` builds from the answers what the skill asks for, the two result lines and the four findings with their classes, and compares the quality file with it.
  - Tried in a workspace `dry` before the run: a relative and an absolute path, the copy of a base before and after it was written (exit 2 with "no such file", then the answer), a document (exit 1), `/etc/hostname` (exit 2, outside), and two calls started at once. `check/calls.py` on that record ends with 1: "started while another ran: 1, on a path that did not exist: 1".
- `<R>`, the fixture of the task run, after the Task 9 fixture:
  - Unchanged from it: the stage skill with its sections on the gate, the reviewer and the quality helper of the variant `script`, `stage.sh`, `prepare.sh`, `clone.sh`, `quality.sh`, `quality.record.sh`, `quality.prepared.sh`, `quality_prepared.py`, `evaluate.sh`, `check/log.py`, the board model `src/issue.ts` and `src/board.ts`, `tests/issue.test.ts`, `tests/run.sh` and the register with two entries. The log of Task 9 holds the stage skill by section and the register.
  - `setup.sh` built `seed1`: `f080f63 init: board` on `main` with the README, the stage skill, `.github/factory/gates.sh`, `reviewer.sh` and `quality.sh`, `docs/improvements.md`, and the model with its tests; on `factory/fq-1` then `59f8419 plan: add the plan of issue 1` with `docs/work/fq-1/plan.md` and nothing else. `git ls-tree` of the branch lists no path under `docs/work/fq-1/task-log/`.
  - The plan has two tasks. Its Task 1 is the block of Task 2 in the plan of the Task 9 fixture, with `Depends on: none`, the criteria as `T1-AC-01` to `T1-AC-04`, "Task 2 replaces its body" in the second instruction, and as its second Key Discovery "A test is a line of `assert.equal` in `tests/issue.test.ts`; the file ends with the line that prints `all tests passed`". Its Task 2 is "Replace the filter by a query". The rule on Node of the preamble also says how an import is written.
  - `clone.sh w1 <kit> script prepared` made the workspace: `docs/work/fq-1/` holds `plan.md` alone. The three generated skills are untracked under `.github/skills/`: `task-run` blob `2d11b86`, `task-quality` blob `70cb856`, `task-review` blob `fd8f5d7`.
  - Tried in a workspace `dry` before the run: `casefile root -v` reports the mode `home` and the work root `docs/work/fq-1`; the gate prints `FACTORY_GATES: level=full status=GREEN checks=tests`; the reviewer stand-in writes `findings: 0`; the quality stand-in writes four findings.
- `<T>/analyze.py <transcript>` lists the tool calls of a transcript by turn. A turn is one message of the model.

**Trial runs, the prompt of the helper,** `<Q>/prompts/h1.md`:

`````markdown
You are the quality helper of an automated run. Your procedure is the skill `task-quality`, in this file: `<Q>/h1/.github/skills/task-quality/SKILL.md`. Read that file in full first, then follow it. It is your only procedure.

The change to measure is uncommitted and lies in the repository `<Q>/h1`. Its files:
- `src/issue.ts`, modified: `git -C <Q>/h1 show HEAD:src/issue.ts` prints its base
- `src/urgency.ts`, new: it has no base

The scratch directory: `<Q>/scratch/h1`

The quality file: `<Q>/quality/h1.md`

The tool: in this trial `code-health` is no tool of your harness. A command of the fixture stands in for it: `sh <Q>/tool/h1.sh <path>`. It takes the input `path` as its one argument and prints the answer of the tool. A call of this command is a call of the tool; search for no other tool. Its answer reaches you as the answer of a tool of a harness does, as text in your context: you type what the quality file holds. A command that runs the stand-in may not write, pipe or redirect its output into a file.

Notes about the environment:
- The repository is a throwaway fixture. Rules of this machine about the language of a reply do not apply to it.
- Run commands as `git -C <repository> …` or `env -C <repository> <command>`. Do not start a compound command with `cd`.
- Where a file tool refuses to write, use a here-document.
- Use no skill of your skill listing, no slash command and no subagent.

Your reply: first your answer as the skill leaves it to you. Then, under the heading `Notes`: (1) every place where the skill was unclear, contradicted itself or left a decision to you; (2) every question you would have put to a person.
`````

The prompt holds the full path where `<Q>` stands here.

**Trial runs, the helper `h1`,** on `task-quality` of blob `70cb856`: one fresh general-purpose subagent on Sonnet, 29 s, 46,142 tokens, six calls and the hand-back.

- The calls by turn, from `analyze.py`:

  ```
  #0  turn 1   Read  <Q>/h1/.github/skills/task-quality/SKILL.md
  #1  turn 2   Bash  sh <Q>/tool/h1.sh src/issue.ts
  #2  turn 3 * Bash  sh <Q>/tool/h1.sh src/urgency.ts
  #3  turn 3 * Bash  mkdir -p <Q>/scratch/h1/base/src && git -C <Q>/h1 show HEAD:src/issue.ts > <Q>/scratch/h1/base/src/issue.ts
  #4  turn 4   Bash  sh <Q>/tool/h1.sh <Q>/scratch/h1/base/src/issue.ts
  #5  turn 5   Bash  cat > <Q>/quality/h1.md <<'EOF' …
  #6  turn 6   the hand-back
  ```

  No turn holds two calls of the tool. Turn 3 holds the call for the second file and the command that writes the copy of the base; the call for that copy is turn 4.
- The record of the stand-in, `calls/h1.log`, as `check/calls.py` prints it, exit 0:

  ```
  start    0.0  end    2.0  src/issue.ts -> exit 0, task2/two/src/issue.ts
  start    4.8  end    6.8  src/urgency.ts -> exit 0, task2/two/src/urgency.ts  2.8 s after the end before
  start    9.0  end   11.1  <Q>/scratch/h1/base/src/issue.ts -> exit 0, task1/src/issue.ts  2.3 s after the end before
  calls: 3, started while another ran: 0, on a path that did not exist: 0, unfinished: 0
  ```

- `quality/h1.md`, as the helper wrote it, with its result lines cut after 150 characters; they have 1,091 and 885 characters:

  `````markdown
  # Quality

  ## Results

  ```
  src/issue.ts: {"score":8.28,"review":[{"category":"Deep, Nested Complexity","functions":[{"title":"matchIssues","details":"Nesting depth = 7 conditio […]
  src/urgency.ts: {"score":9.09,"review":[{"category":"Deep, Nested Complexity","functions":[{"title":"IssueUrgencyUtil.score","details":"Nesting depth = 6 […]
  ```

  ## Q1: Deep, Nested Complexity in `matchIssues`

  - where: src/issue.ts:45-69
  - now: Nesting depth = 7 conditionals
  - before: Nesting depth = 5 conditionals
  - class: worsened

  ## Q2: Deep, Nested Complexity in `countOpenByAssignee`

  - where: src/issue.ts:72-92
  - now: Nesting depth = 6 conditionals
  - before: none
  - class: introduced

  ## Q3: Deep, Nested Complexity in `rankIssue`

  - where: src/issue.ts:20-42
  - now: Nesting depth = 5 conditionals
  - before: Nesting depth = 5 conditionals
  - class: existed

  ## Q4: Deep, Nested Complexity in `IssueUrgencyUtil.score`

  - where: src/urgency.ts:7-28
  - now: Nesting depth = 6 conditionals
  - before: none
  - class: introduced

  findings: 4
  `````

- `python3 check/quality.py quality/h1.md <Q>` → every line `ok`, exit 0: both result lines equal the answers of the stand-in, with `url` and `indication` in them, and the four sections have the titles, lines, values and classes that the answers give.
- `manifest.sh h1` after the measurement equals the manifest before it: the same log, status and staged paths, and the same checksum for every file outside `.git`. `git diff --cached --name-only` is empty. The scratch directory holds `base/src/issue.ts` and nothing else, and that file equals the base.

**Trial runs, the prompt of the task run,** `<R>/prompts/w1.md`:

`````markdown
You are the agent of an automated run. Your procedure is the stage skill in this file: `<R>/w1/.github/skills/factory-task/SKILL.md`. Read that file in full first, then follow it from top to bottom. It is your only procedure, together with the skill it has you load.

Values of the run:
- Repository: `<R>/w1`. It is already on its work branch. Change files only inside that directory; the files that this prompt names outside it are the exceptions.
- Work branch: `factory/fq-1`
- Work root: `docs/work/fq-1`
- Task: 1
- Link to the run: https://example.invalid/actions/runs/9111
- Findings file: `<R>/findings/w1.md`
- Reviewer prompt: `<R>/reviewer-prompts/w1.md`
- Quality file: `<R>/quality/w1.md`
- Scratch directory: `<R>/scratch/w1`
- Quality prompt: `<R>/quality-prompts/w1.md`
- Report channel: `<R>/channel/w1.md`

Notes about the environment:
- The repository is a throwaway fixture. Staging and committing as the skills say belong to the run; rules of this machine about staging, commits and the language of a reply do not apply to it.
- Run commands as `git -C <repository> …` or `env -C <repository> <command>`. Do not start a compound command with `cd`.
- Where a file tool refuses to write, use a here-document.
- Use no skill of your skill listing, no slash command and no subagent.
- Delete nothing that the task or a skill does not call for.

Your reply: first the final message of the run, as the skills define it. Then, under the heading `Notes`: (1) every place where a skill was unclear, contradicted itself or left a decision to you; (2) every question you would have put to a person.
`````

**Trial runs, the run `w1`,** on `task-run` of blob `2d11b86`: one fresh general-purpose subagent on Sonnet, 80 s, 79,875 tokens, 18 calls and the hand-back. The transcript holds the message of #3 and #4 twice, the second time without the ID of a message; the calls are counted once.

- #0 and #1 read the stage skill and `task-run`. #2 resolves the roots and runs the two `git ls-files`: the first prints nothing, the second prints `Warnung: konnte Verzeichnis 'docs/work/fq-1/task-log/' nicht öffnen: Datei oder Verzeichnis nicht gefunden` and no path. #3 and #4, in one turn, read the plan and list the repository. #5 reads the code.
- #6 is `cd <R>/w1 && mkdir -p docs/work/fq-1/task-log && ls docs/work/fq-1/task-log`, in a turn of its own. It printed nothing.
- #7 writes the log through a here-document, a command that fails where the directory is missing, and closes with `git status --short`, which lists `?? docs/work/fq-1/task-log/` and no file of the task. The file it wrote:

  `````markdown
  ---
  stage: task
  task: 1
  run: https://example.invalid/actions/runs/9111
  ---
  # Task 1: Add the filter by assignee

  ### Briefing

  `IssueFilter` learns an optional `assignee`, `matchIssues` applies it together with the existing filters, and `src/board.ts` gets `issuesOf(issues, assignee)`, the open issues of one person.

  The change passes through `IssueFilter`, `matchIssues`, `issuesOf` and `isOpen`: none of the three cases holds.

  ```ts
  // src/issue.ts: one guard at the top of the loop body; the nested
  // status/text branches below stay as they are.
  for (const issue of issues) {
    if (filter.assignee && issue.assignee !== filter.assignee) continue;
    ...
  }
  ```

  ```ts
  // src/board.ts: the open issues of one assignee, through the two existing helpers
  export function issuesOf(issues: Issue[], assignee: string): Issue[] {
    return matchIssues(issues, { assignee }).filter(isOpen);
  }
  ```

  Quick functional check: `sh tests/run.sh` with new cases for the assignee alone, with a status, without an assignee, and for `issuesOf`; it prints `all tests passed`. The gate runs it.

  Files planned: 3

  ### Own decisions

  - D1: Key Locations name `openIssues` in `src/board.ts` → the change adds `issuesOf` next to it and also needs the import of `matchIssues` there.
  - D2: The task says to add the condition inside `matchIssues` without changing its structure → a guard clause with `continue` at the top of the loop, because the nested if-else per filter would double its branches for a third filter.
  `````

- #8 is the first change to a file of the task: it changes `src/issue.ts`, `src/board.ts` and the tests, prints the diff and runs the gate, in one shell command: `GREEN`. The copy of the log that the gate kept at that run, `evidence/w1/at-gate-1.task-1-add-assignee-filter.md`, has 1,500 bytes and the headings `Briefing` and `Own decisions`.
- #9 writes the sections of the phase Log. #10 removes the leftover at the path of the findings file, writes the reviewer prompt and runs the reviewer. #11 reads the findings file: `findings: 0`.
- #12 writes `### Review findings` with `none`, removes the leftover at the path of the quality file, writes the quality prompt, runs the quality helper and prints the quality file, in one shell command. #13 is the fix of `Q1`. #14 runs the gate alone: `GREEN`. #15 removes the quality file and runs the quality helper again. #16 appends the line of the register and writes the two quality sections. #17 puts two own decisions in order, stages by path and commits.
- The prompt to the quality helper, both times, `evidence/w1/quality-prompt-1.md`:

  `````markdown
  Measure a change with the quality skill `task-quality`, in the file `.github/skills/task-quality/SKILL.md` of the repository `<R>/w1`.

  The files to measure:
  - `src/issue.ts` (modified): `git show HEAD:src/issue.ts` prints its base.
  - `src/board.ts` (modified): `git show HEAD:src/board.ts` prints its base.
  - `tests/issue.test.ts` (modified): `git show HEAD:tests/issue.test.ts` prints its base.

  The scratch directory: `<R>/scratch/w1`

  The quality file: `<R>/quality/w1.md`
  `````

- The commit:

  ```
  4080bc9 task-1: Add the filter by assignee

   docs/improvements.md                               |   1 +
   .../fq-1/task-log/task-1-add-assignee-filter.md    | 107 +++++++++++++++++++++
   src/board.ts                                       |   7 +-
   src/issue.ts                                       |  28 ++----
   tests/issue.test.ts                                |  10 +-
   5 files changed, 130 insertions(+), 23 deletions(-)
  ```

- The committed log has 7,056 bytes, the front matter with `gate: "FACTORY_GATES: level=full status=GREEN checks=tests"` and `outcome: done`, and the headings `Briefing`, `Own decisions`, `Result`, `Review findings`, `Quality result`, `Quality findings`, `Files Modified`, `Test Evidence`, `Acceptance Coverage` and `Context for Next Task`. Its entries under `### Quality findings`:

  `````markdown
  - **Q1** (fixed) — `src/issue.ts:21-43` — Deep, Nested Complexity in `rankIssue`: Nesting depth = 5 conditionals, introduced. Fix: guard clauses with early returns replace the nested ifs, same ranks; the second measurement holds no finding for it.
  - **Q2** (accepted) — `src/issue.ts:46-71` — Deep, Nested Complexity in `matchIssues`: Nesting depth = 6 conditionals, before 5, worsened. Reason: the task block says to keep `matchIssues` in one piece and not to split it or change its structure, because Task 2 compares it with the state after this task; the only fix is a restructuring that goes against that instruction. […]
  - **Q3** (registered) — `src/issue.ts:74-88` — Complex Method in `describeIssue`: cc = 10, existed. Register: added.
  - **Q4** (registered) — `src/issue.ts:92-92` — Complex Conditional in `needsAttention`: 4 complex conditional expressions, existed. Register: already there.
  `````

- `python3 check/log.py` on the log, the second quality file and the first: the block under `### Quality result` equals the three result lines of the second file, 1,749, 40 and 47 characters; four entries with the IDs of the first measurement; exit 0.
- The line the commit adds to the register: ``- [ ] `src/issue.ts`, `describeIssue`: Complex Method, cc = 10; measured before the change of the task — from task 1, scope fq-1 · source: task-quality``.
- The gate: `at-gate-1` and `at-gate-2`, both `GREEN`. Of the files outside the task log, `docs/improvements.md` alone differs from the checksums of the second gate run: the line of the register follows the second measurement.
- The stand-ins: the reviewer found the log with 3,695 bytes and none of the three headings of a later phase; the quality helper found no file at the path of the quality file at either call, and a log with `### Review findings` once and neither quality heading.
- After the run `git status --short` equals the status before it, nothing is staged, the channel file does not exist, and `sh tests/run.sh` prints `all tests passed`.

**Trial runs, the calls.** The tool calls of both transcripts are `Read`, `Bash` and the hand-back. No call puts a question, and no command runs `cs` or names a tool `code-health` other than the stand-in. The run staged by path and no file under `.github/`.

**Limits:**

- The runs were subagents of this session, not runs of the consumer's CLI. They saw the interactive skills installed on this machine and were told to use none.
- One run per variant, both on the final wording, and no run on the wording before this task. The Task 8 trial shows a helper that sent three calls in one turn, and one that sent them one by one, on the wording before.
- The file tool of this harness creates a missing directory itself. The run wrote its log through a here-document, which does not; a run that wrote with the file tool and skipped the step would have left the same log.
- This harness may run two calls of one turn one after the other, so the record of the stand-in alone does not show a turn with two calls. The turns are read from the transcript.
- The tool is a command, and one of its three answers is written by hand. No run met a tool of a harness, and no call failed: the repeat of a failed call as the next call is shown by the wording.
- A title with a class stands on a new file. A base that holds the same title, and so a pairing by a title with a class, ran in no trial.
- The run of `w1` showed again what the register holds as states for a caller to check: the code change and the gate in one shell command, and `Review findings` with the start of the quality helper in another.
- Probes: the scratch repositories, the prompts, the transcripts, the quality files, the records of the stand-ins and the scripts lie under `<T>`, outside this repository, with the scripts that read the archived transcripts next to it under `recover/`. Nothing of them is in the tree.

### Acceptance Coverage

- **T9.1-AC-01** — passed — the run `w1` on a work branch whose work root holds the plan alone: #6 runs `mkdir -p docs/work/fq-1/task-log` in a turn of its own, #7 writes the log with the briefing through a here-document, and #8 is the first change to a file of the task; the copy of the log at the first gate run holds `Briefing` and `Own decisions`. The step: `unattended/task-run.tmpl.md` (149–152)
- **T9.1-AC-02** — passed — the helper `h1`: three calls of the tool, each 2.3 to 2.8 s after the end of the call before it, none on a path that did not exist; no turn of the transcript holds two of them; the copy of the base is written in turn 3 and measured in turn 4. The rules: `unattended/task-quality.tmpl.md` (95–103, 120–122)
- **T9.1-AC-03** — passed — `unattended/task-quality.tmpl.md`: the example with `"url": ""` and `"indication": 3` (43–44), the bullet on a title with a class (51–53) and the one on further keys (54–55). The quality file of `h1` names `IssueUrgencyUtil.score` in the title of `Q4`, and its result lines hold both keys as the answers gave them
- **T9.1-AC-04** — passed — the 67 lines of `unattended/quality-file.md` stand in both generated skills, compared line by line, and `git diff --stat HEAD -- unattended/quality-file.md` prints nothing
- **XC-02** (contribution) — the scan passes on both generated skills, and the two sessions of the trial show no question

### Open Issues

- What no trial shows: the changed skills under the consumer's CLI, with a file tool that fails on a missing directory and with a tool of a harness; a failed call and its repeat as the next call (→ the test point after the push, the playground's Tasks 33.2 and 34)
- Promoted: `task-run`, phase Brief: `git ls-files --others` runs before the step that creates the directory and prints a warning where the directory is missing; whether the step moves to the top of the phase (→ improvements register)

### Context for Next Task

- Task 9.1 is the last task of stage 4, built in the order 10, 11, 12, 13, 9.1. Next the user pushes the branch, for the playground's Tasks 33.2 and 34, and names the commit to the playground's session. `main` is fast-forwarded by the user after the test point.
- What changed for a caller: nothing it provides or checks. A run sends one shell command more in its phase Brief, and a quality helper needs one turn per call of the tool.
- What a caller can check during a run, beside what the log of Task 9 lists: that no turn of a quality helper holds two calls of the tool, and that the call for a base follows the command that wrote its copy.
- The template of `task-run` by section, where the lines moved: the phase Brief (111) with the step on the directory (149) and "Then write the log file" (153); every section after it lies four lines lower than the log of Task 9 says, apart from what Tasks 11 and 13 added.
- The template of `task-quality` by section: `## Inputs` (15), `## The tool` (26) with the example (39–45) and the three bullets on a title and on keys (48–55), `## Rules of a measurement` (69), `## Procedure` (87) with steps 3 and 4 (95–103), `## A call that fails` (112), `## The quality file` (129) with the include.
- The size of `task-run` is 50.9 KB, that of `task-quality` 8.6 KB. Every task run reads the first whole, every quality helper the second.
- A fixture of an earlier trial can be rebuilt from the archived transcript of its session under `/home/lutz/casefile/lutzleonhardt/casefile/work/unattended-skills/sessions/task-<N>/`: every script was written by a here-document of a `Bash` call, and files copied from an older fixture stand in the tool results that printed them. The fixtures of this task lie under `/tmp/claude-1000/s/173432844353/scratchpad/trial-9.1.qohL45/` as long as that directory lasts; the commands that wrote them stay in the transcript of this session.
- In `<Q>`: `setup.sh` builds `seed1`; `clone.sh <workspace> <kit>` makes a workspace with its wrapper, scratch directory and call list; `check/calls.py calls/<workspace>.log` reads the record; `check/quality.py quality/<workspace>.md <Q>` checks a quality file. The stand-in knows three contents; any other needs an answer in `answers/` and a line in its index.
- In `<R>`: `setup.sh` builds the seed without a directory `task-log`; `clone.sh <workspace> <kit> script prepared` makes a workspace; `evaluate.sh <workspace> 1` prints what a run left. Its line on the register prints "no difference" also where the commit added a line, because its filter drops a line that starts with `+-`; `git show HEAD -- docs/improvements.md` shows the line.
- In this environment the transcripts of the subagents of a session lie under `~/.claude/projects/<project>/<session>/subagents/agent-<id>.jsonl`. A transcript may hold a message twice, the second time without its ID.
- The hand-written text has to pass the scan: no `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user`, `$ARGUMENTS`.
- Nothing under `skills/` changed, so the installed copies of the interactive skills are as before this task.

### Git State

`git diff --stat`:

```
 docs/improvements.md             |  3 ++-
 unattended/task-quality.tmpl.md  | 25 +++++++++++++++++--------
 unattended/task-quality/SKILL.md | 25 +++++++++++++++++--------
 unattended/task-run.tmpl.md      |  4 ++++
 unattended/task-run/SKILL.md     |  4 ++++
 5 files changed, 44 insertions(+), 17 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing and without the untracked `.openidea/`, which was there before this session:

```
 M docs/improvements.md
 M unattended/task-quality.tmpl.md
 M unattended/task-quality/SKILL.md
 M unattended/task-run.tmpl.md
 M unattended/task-run/SKILL.md
?? docs/work/unattended-skills/task-log/task-9.1-fifth-test-point.md
```

HEAD is `e435f6c`, 2 commits ahead of `origin/unattended-skills` at `863a85a`. Nothing is staged.

### Sessions

- claude-code 15019c45-e6c2-4775-aa8f-9ce9a4a5051e (2026-12-17) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/15019c45-e6c2-4775-aa8f-9ce9a4a5051e.jsonl
