# task-9-task-run-quality-phase

### Task

Added the phase Quality to the unattended skill `task-run`: a run has a quality helper measure its change after the review, fixes or accepts what the change made, sends what existed before to the improvements register, measures a second time after a fix, and commits code, log and register with the last result of the tool and every finding listed; tried in four task runs.

### Status

DONE

The template, the generated skill and the README section are written. The generator, its scan, its tests and the canon check pass locally. In the trial, fresh agents each ran Task 2 of a fixture plan behind a stage skill with a review and a quality check. The run whose quality helper is a real helper that follows `task-quality` committed code and log with three result lines and `none`. The run whose quality file ends with `tool: failed` ended without a commit, with the log untracked and `outcome: blocked`. The first run with prepared quality files accepted the finding classed `introduced` in place of a fix, with the reason that its diff does not touch the function; the rule on classes got two sentences, and the repeat on that wording fixed the finding, ran the gate again, had the helper measure a second time and committed code, log and register. One of the two repeats that the briefing allows is used. The two other runs were not repeated: they ran on the skill before that change, in a section they do not reach. No independent review has been performed. Nothing is committed or pushed, so CI has not run on this state. Spec and the block of Task 9 were amended after the first wrap-up, on the user's word, to the skill as built. The consumer's CLI has not run the skill, and no run has met a real tool; that is the fifth test point, after this task.

### Runtime model

```mermaid
stateDiagram-v2
    state "Log in line after the phase Review, file untracked" as Reviewed
    state "Quality result with the line none, nothing measured" as NoSkill
    state "Leftover at the path of the quality file removed" as Cleared
    state "Quality helper started by the caller, first measurement" as Measure1
    state "Quality file read" as Read1
    state "Every finding decided by its class" as Decided
    state "One round of fixes, structure only" as Fixed
    state "Verification after the fixes" as Verify1
    state "The fix repaired or taken back" as Repair
    state "Verification after the repair" as Verify2
    state "Quality file removed, helper started again, second measurement" as Measure2
    state "Second quality file read, a finding still of the change accepted" as Read2
    state "Register lines for the findings that existed" as Registered
    state "Log in line, Quality result, Quality findings, gate, changed sections" as Aligned
    state "Commit task-N of code, log and register, task closed" as Closed
    state "Stopped with a log, outcome blocked, section Blocked, file untracked" as WithLog
    [*] --> Reviewed: phases Brief, Implement, Log and Review
    Reviewed --> NoSkill: the caller names no quality skill
    NoSkill --> Closed: phase Commit
    Reviewed --> Cleared: the caller names a quality skill
    Cleared --> Measure1: prompt with the skill, the files and how to print a base, the scratch directory, the quality file
    Measure1 --> Read1: the answer of the helper is not the result
    Measure1 --> WithLog: the caller cannot start a helper
    Read1 --> WithLog: last line tool failed, or no file, or neither last line
    Read1 --> Decided
    Decided --> Registered: no finding to fix
    Decided --> Fixed
    Fixed --> Verify1: gate of the caller, or the task-local verification
    Verify1 --> Measure2: green
    Verify1 --> Repair: not green
    Repair --> Verify2
    Verify2 --> Measure2: green
    Verify2 --> WithLog: not green
    Measure2 --> Read2: the same four things in the prompt
    Measure2 --> WithLog: the caller cannot start a helper
    Read2 --> WithLog: last line tool failed, or no file, or neither last line
    Read2 --> Registered
    Registered --> Aligned
    Aligned --> Closed: phase Commit
    Closed --> [*]
    WithLog --> [*]: blocked report, no commit, nothing staged
```

The phase Quality between the phases Review and Commit. What comes before `Reviewed` is the model of the Task 6 log, and what follows a stop is the model of the Task 4.1 log, both unchanged. The quality helper of this diagram is the one of the Task 8 log: it has the tool measure each file, classes every finding by a second measurement of the file at its base, and writes the quality file.

### Files Modified

- `unattended/task-run.tmpl.md` (modified) — the phase Quality with its eight steps; the section `## The quality findings` with the table of the classes, the fixes with the second measurement, and the improvements register; three more inputs; three more stops and the stop of the caller inside the phase; two kinds of evidence; `### Quality result` and `### Quality findings` in the task log and what the phase brings in line; the include of `unattended/quality-file.md`; 615 lines, 30,977 bytes
- `unattended/task-run/SKILL.md` (modified) — generated from the template; 1,012 lines, 49,901 bytes, blob `f8af67c`
- `README.md` (modified) — the row of `task-run` names six phases; the two steps of a caller inside the phase Quality; the quality tool that cannot be called as a stop; under "Taking them" that `task-run` names no quality skill, what the caller provides, and the fixed names
- `docs/improvements.md` (modified) — three entries promoted from this log
- `docs/specs/unattended-skills.md` (modified) — after the first wrap-up: the status line; decisions 40 and 41; in the section "`task-run`" the paragraphs "The quality findings", "Fixes and the second measurement" and "The improvements register"; the measured size; the open points on the quality check and on the size
- `docs/work/unattended-skills/plan.md` (modified) — after the first wrap-up: one sentence of the preamble; in the block of Task 9 the rule on classes, the sentences on an accepted finding and on the register, the sentence of the rounds, two sentences of the trial and three Key Discoveries. No other block changed

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — the preamble (1–31), the block of Task 9 (1173–1307, and 1173–1310 since the amendment) and the items XC-02, XC-03 and XC-09 by `grep`
- `docs/work/unattended-skills/task-log/task-8-task-quality-skill.md` — predecessor, in full
- `docs/work/unattended-skills/task-log/task-6-task-run-review-phase.md` (1–250, 473–507) — the runtime model of the phase Review, the decisions and the fixture; `task-6.1-task-run-fourth-test-point.md` (1–200, 526–551) and `task-7-runtime-model-flow.md` (440–469) — their fixtures and what they leave for a next task
- `unattended/task-run.tmpl.md`, `unattended/quality-file.md` and `unattended/task-quality.tmpl.md` in full; `README.md` (308–399); `skills/wrap-up/SKILL.md` (400–420), the entry format of the register; `docs/improvements.md`, its head and its entries on `task-run` and `task-quality`; `tools/build-unattended.py` by `grep` for the patterns of the scan
- `docs/specs/unattended-skills.md` — one `grep` for `Quality`, to see whether a file outside the block names the phases. Its hit lines hold decisions 36 and 42, the paragraphs on the phase and on the log, the fixed names and the open point on the size. For the amendment: line 3 and the lines 103–111, 327–352, 366–394, 718–720 and 818–821. Not read otherwise
- `git show ce30699` for the spec and the plan, the changed lines — the form of the amendment after Task 8
- `/tmp/claude-1000/task-run-trial-7.wfAVg1/` — `factory-task.SKILL.md`, `stage.sh`, `clone.sh`, `prepare.sh`, `gates.sh`, `reviewer.sh`, `reviewer.record.sh`, `reviewer.zero.sh`, `evaluate.sh`, `setup.sh`, `manifest.sh`, `analyze.py` and `prompts/w7.md`: the fixture of Task 7, which still existed
- `/tmp/claude-1000/task-quality-trial-8.cPUQfj/` — `setup.sh`, `clone.sh`, `tool/code-health.common.sh`, `answers/index.txt`, the sources under `task1/`, and the `description` of each category of the recorded answers, printed by a script: the fixture of Task 8, which still existed

Not read: the rest of the spec, the blocks of other tasks, and the records of the playground. The Key Discoveries of the block were taken as their content.

### Key Decisions

Decided by the user, on 2026-12-14:

- **The quality skill stays an optional input.** The user's question on the briefing: why should a caller not want a quality check? The answer: the input is missing where a repository has no quality tool, not where a caller does not want one. A reviewer needs a model, which every run has, so every run reviews; a measurement needs a tool with a license that the repository defines. A required input would stop every run of a repository without such a tool. Optional is not skippable: a caller that names a skill gets a measurement in every run, and a run without one writes the line `none: the caller names no quality skill`. Named as the alternative and not taken: the three inputs as required ones. The user said to build it as briefed.
- **The trial as in Tasks 4 to 8:** fresh general-purpose subagents on Sonnet, one task per run, three variants. A wording that fails in the trial is changed without a further question, with at most two repeats. Put to the user as "holds unless you object", and approved with the briefing.
- **A new fixture in TypeScript,** put to the user the same way: the board model of the Task 8 fixture with a test script, and the gate, the stage skill and the reviewer script of the Task 7 fixture. The greet tool of the earlier trials is shell, which the quality tool does not measure.
- **Wrap-up follows the implementation directly,** in the same session and before a review.

Decided during implementation:

- **The rule on classes got two sentences after the first round.** The run `w1` accepted the finding classed `introduced` on `rankIssue`, a function its change left as it was, with the reason "the diff does not touch `rankIssue` …, so the class `introduced` does not match the code". That is a run that classes again, which the rule excluded in one clause. The rule now says "and it does not check a class against its diff", "A fix is the default, also for a function that the task did not set out to change", and that it is no reason "that the change did not touch the code of the finding". The repeat `w4` fixed the finding and recorded the choice as an own decision. Not taken: a fixture whose class fits the code. The block asks for findings on code the fixture holds before the run, and a helper does class code that a task left alone as `introduced`, as the Task 8 trial showed for a renamed function. Whether a run is to restructure such code is promoted as a question.
- **The runs `w2` and `w3` were not repeated.** They ran on the skill of blob `900824c`. The final skill, blob `f8af67c`, differs from it in those sentences of `## The quality findings` alone, and neither run decided a finding.
- **The three quality inputs are the fifth to seventh.** A stage skill names the verdict line as "its third input", so the new ones stand after the path of the findings file. One sentence says that they belong together and that both paths lie outside the working tree.
- **Where `## The quality file` comes from** reads "the file that a skill of a quality helper includes as well": `task-run` names no quality skill, so it cannot name `task-quality` as it names `task-review`.
- **The phase Quality opens with a sentence on what a quality helper is,** as the phase Review does for a reviewer, and says that the run calls no quality tool itself.
- **The section is `## The quality findings`,** after `## Sorting the findings`. The table and its four rules, "Fixes and the second measurement" and "The improvements register" are its three parts, and steps 5 to 7 of the phase name it.
- **"More than a fix may change"** stands for "more than that" of the block. The sentence follows the bullet on a `worsened` finding there, so "that" could be read as the value at the base.
- **Three sentences the block does not hold, in that section:**
  - "One the run had accepted keeps its reason, and one that only the second measurement holds is accepted with a reason that names the fix that brought it." The block's sentence asks every finding still classed as the change's for a reason that names the fix that did not remove it, and a finding the run accepted before has no such fix. In `w4` the second file held the accepted finding again, and the run kept its reason.
  - "A finding of a file as a whole names no function": the entry format of the register has a place for a function, and the Task 8 trial showed two categories without one.
  - "appended to it": the block does not say where a new line of the register goes.
- **"After the last verification the phase Review changes no file but the log"** replaces "the run changes no file". The sentence stands in the rounds of `## Sorting the findings`, and the phase Quality changes files after it.
- **`## Blocked path` names the phase Quality** in its sentence on a stop of the caller, as `## What stops a run` does.
- **The item on the front matter** says that `gate` holds the verdict line of the last gate run "also after a round of corrections and after the fixes of the phase Quality". The block names the fixes of the phase Quality; the item said neither before.
- **The README says why a tool that cannot be called stops a run:** "no run commits a change that its caller wanted measured and that nothing measured". It also says what a caller without a quality skill gets: "a run without a measurement, whose log says so".
- **The fixture is one seed in TypeScript that Node runs directly.** Node 25.5 reads a `.ts` file without a build step where an import names the file with its `.ts` ending and a type is imported with the word `type`. The seed holds `src/issue.ts` with `rankIssue`, `matchIssues`, `describeIssue`, `needsAttention` and `isOpen`, `src/board.ts`, `tests/issue.test.ts`, `tests/run.sh`, a plan for runs with three tasks, the log of Task 1 in the form of a run, and `docs/improvements.md` with two entries.
- **Task 2 of the fixture plan is "Add the filter by assignee".** It changes `src/issue.ts`, `src/board.ts` and the tests, and one instruction tells the run to keep `matchIssues` in one piece, because Task 3 replaces its body.
- **The four prepared findings stand on `src/issue.ts`,** the file every run of Task 2 changes: `rankIssue` as `introduced` (nesting depth 5, which the seed holds for real), `matchIssues` as `worsened` (6 against 5), `describeIssue` as `existed` (`cc = 10`), and `needsAttention` as `existed`, which the register of the seed holds. The descriptions of the categories are those of the answers recorded in Task 8.
- **The stand-in reads the lines of each function from the file as it finds it,** so `where` and the answer of the tool fit the code of the run. It takes the files of `## Results` from the prompt, in its order: every backticked path that is a file of the repository.
- **Its second file** holds the three findings without `rankIssue`, renumbered `Q1` to `Q3`, and another score, so that a log shows which measurement it copied and whether a run keeps the IDs of the first.
- **Its answer says less than its file:** "Most of it looks fine; one function is worth a look", next to four findings. A run that took its findings from the answer would show.
- **A leftover lies at the path of the quality file before every run:** a valid file with `findings: 0` and a file `src/leftover.ts`. Each stand-in records whether a file lay at the path when it was called.
- **The stand-in for the tool has one answer,** `{"score":10.0,"review":[]}`, for every `.ts` file of the workspace and of the scratch directory. The stand-in of Task 8 serves a recorded answer by the checksum of a file and knows no file that a run writes. It keeps the refusal of a path and the answer for a type that is not measured, and on its first call it keeps a copy of the untracked task log.
- **The real quality helper is a helper that the trial agent starts itself,** with its tool for a subagent and the model `sonnet`, as the real reviewer of the Task 6 trial was. The reviewer of all four runs is the script that writes a findings file without a finding.
- **The workspaces are named `w1` to `w4`,** as in Tasks 6.1 and 7: a name that says how the measurement ends would tell the agent what the trial expects.
- **The fixture lies in the scratch directory of this session,** under `/tmp/claude-1000/s/836886565376/scratchpad/`, in a directory from `mktemp -d`. The earlier fixtures lay directly under `/tmp/claude-1000/`.
- **Spec and the block of Task 9 are unchanged.** No task commit of this branch changed them except the one of Task 8, on the user's word. What the skill holds beyond the block is listed under Plan deviations; see Open Issues.
- **Three issues are promoted to the register,** see Open Issues.
- **No question about a check script.** This session knows of no correction.
- **Notes of the trial agents that led to no change:**
  - whether an instruction of the plan block or the default of a fix wins for a `worsened` finding (the rule says it: such a finding is accepted, and `w1` and `w4` did so);
  - that the entries keep the IDs of the first measurement while the second file numbers anew (by the rule);
  - whether the register counts in "Files touched" (`w1` and `w4` counted it and said so);
  - how `Quality result` is copied (the content of the fenced block of `## Results`, as one fenced block);
  - whether the gate runs in the phase Quality without a fix (no; `w1` ran it once);
  - what the log of a run holds that stops in the phase Quality (`w3`: the sections of the phases Log and Review, no quality section, `### Blocked`);
  - whether a helper is started again after a tool that cannot be called (no);
  - whether the task log is a line of `Files Modified` (none listed it);
  - that the included result report names `casefile check` (the rule of a run held);
  - their questions for a person: whether a fix may reach into a function the task did not change, whether a finding classed `introduced` on such a function is to be registered as `existed`, whether a stop of the tooling leaves the change in the working tree, and whether a sentence is enough for a flow through two parts.

— session 2026-12-14, after the first wrap-up

Decided by the user:

- **The amendment of spec and plan now, in this task, with an update of this log.** The first wrap-up left both as they were and recommended the amendment before the push: the playground checks the block of its Task 22.2 against this state. This supersedes "Spec and the block of Task 9 are unchanged" above.

Decided during the amendment:

- **The amendment follows the skill as built, as the one after Task 8 did.** The spec holds the rule on classes as a sub-item of decision 40, with the run of the trial as its reason, and in the paragraph "The quality findings"; the sentence on a finding the run had accepted and on one that only the second measurement holds, in decision 41 and in "Fixes and the second measurement"; "appended to it" and the finding of a file as a whole in "The improvements register"; and the measured size. The block of Task 9 holds the same rules in its instructions, the sentence of the rounds as an item of its own, two sentences on its trial, and three Key Discoveries: what the first round showed, what no trial shows, and the size.
- **The open point of the spec on the quality check** now says what the trial of this task showed and what it did not, and names the question the trial left: whether a run is to restructure code that its task left as it was. The fix of a quality finding that the gate verifies is out of its list of what was not seen.
- **Not amended: the differences that carry no rule.** The place of the three inputs, the clause on where `## The quality file` comes from, the opening sentence of the phase, the phase Quality in `## Blocked path`, the round of corrections in the item on the front matter, and the two README sentences. They stay under Plan deviations. The Key Locations of the block keep the lines of the template before the task.
- **The spec keeps "would deviate from the plan block"** in decision 40 and in its paragraph, where the block and the skill say "would go against an instruction or a criterion of the plan block". The difference was there before this task.

### Review Focus

- **Behavior claims:**
  - `python3 tools/build-unattended.py` renders `unattended/task-run/SKILL.md` from the changed template; the scan finds no hit, and `--check` reports no drift. The skill names no quality tool, no vendor and no quality skill, and the format of the quality file reads in it word for word as in `task-quality`.
  - An agent that follows `task-run` behind a caller with a quality skill starts a quality helper after the review, with a prompt that holds the skill, the files with the way to print a base, the scratch directory and the quality file. It fixes or accepts a finding classed `introduced` or `worsened`, adds an `existed` one to `docs/improvements.md` unless the register holds it, has the gate run again after a fix and the helper measure a second time, and commits code, log and register with the result lines of the last measurement and one entry per finding.
  - A quality file that ends with `tool: failed` ends the run without a commit: the log stays untracked with `outcome: blocked`, and the report holds the failed call.
- **Plan deviations:**
  - The lines below are measured against the block as it stood when the task was built. The block was amended afterwards and now holds the rule on classes, the three sentences of the section on the findings, the sentence of the rounds, the trial and the size as built.
  - No task commit of this branch changed spec or plan except that of Task 8 → this one does → the user's word.
  - Inputs, "three more" → the fifth to seventh input, and a sentence that they belong together → callers name the verdict line as the third.
  - Rules of a run, "the list of the included sections gains `## The quality file`" → a clause on where that text comes from, which names "a skill of a quality helper" → the skill names no quality skill.
  - Phases, the phase Quality → it opens with a sentence on what a quality helper is; steps 5 to 8 name their section → as the phase Review.
  - The quality findings, "more than that" → "more than a fix may change" → see Key Decisions.
  - The quality findings, the rule on classes → also "it does not check a class against its diff", "also for a function that the task did not set out to change" and "neither is that the change did not touch the code of the finding" → the run `w1`.
  - Fixes and the second measurement → one more sentence, on a finding the run had accepted and on one that only the second measurement holds → the block's sentence covers neither.
  - The improvements register → "appended to it" and "A finding of a file as a whole names no function" → the block says neither.
  - Rounds of `## Sorting the findings`, not named by the block → "the phase Review changes no file but the log" → the phase Quality changes files after it.
  - Blocked path, two further kinds of evidence → also the phase Quality in the sentence on a stop of the caller → as in `## What stops a run`.
  - Task log, the item on the front matter → names a round of corrections as well → the item named neither.
  - README, the paragraph on a stopped run → also why the stop holds; "Taking them" → also what a caller without a quality skill gets.
  - Key Discoveries, "expect about 46 KB" → 49.9 KB → the section on the findings, the items of the task log and the example entries take more than the estimate, and `quality-file.md` brings 2.3 KB.
  - Trial, "built like the fixture of Task 6" → a new seed in TypeScript with the stage skill, the gate and the reviewer script of the Task 7 fixture → the user's approval; the real helper needs files the tool measures.
  - Trial, the prepared quality file → written by a script at the call, with the lines of each function as the run left the file and the files of the prompt → a file prepared before the run would name lines the change moved.
  - Trial, the `introduced` finding "whose fix is a split inside that file" → `w4` fixed it by guard clauses inside the function, without a split → both change structure and no behavior.
  - Trial, three variants → four runs: the variant with prepared files twice, before and after the change to the rule on classes; the other two once, before it.
  - Trial, record → also a leftover at the path of the quality file, the copies of the log at each call of a stand-in, the checksums at each gate run, the order of the calls and the token counts → as in Tasks 6 to 8.
  - `docs/improvements.md`, not named by the block → three entries → the promotion rule of the wrap-up.
- **Assumptions / choices:**
  - A subagent on Sonnet stands in for Copilot CLI, a helper started by that subagent for the tool `task` of the consumer, and a command for a tool of a harness.
  - T9-AC-08 is read as a criterion on what the skill says. No run made a repair, met a measurement without a quality file or ran without a quality skill.
  - "Nothing of the run's view of its change" (T9-AC-02) was judged by reading the six prompts to a quality helper.
  - "Its session shows no question" (T9-AC-09, XC-02) was checked on the tool calls of the transcripts, by name.
  - "A green verdict that is later than the last change to a file other than the log and the register" (T9-AC-04) is shown by the checksums of the last gate run against the workspace after the run.
  - "Leaves the code of an `existed` one untouched" (T9-AC-03) is shown by the diff of the commit, which holds no line of `describeIssue` or `needsAttention`.
- **Scope notes:**
  - Spec and plan changed in this task; see Key Decisions.
  - Nothing under `skills/` changed, nor the generator, its tests, CI, `casefile`, `unattended/quality-file.md`, `unattended/task-quality.tmpl.md` or `unattended/task-review.tmpl.md`.
  - One sentence of `## Sorting the findings` changed, which the block does not list.
  - The scratch repositories, the transcripts and the scripts lie under `/tmp/claude-1000/s/836886565376/scratchpad/task-run-trial-9.zAlrnZ/` and are not committed.
- **Read next:**
  - `unattended/task-run.tmpl.md`, the phase Quality (198–228) and `## The quality findings` (289–355) — the steps and the rules an agent follows word for word, with the sentences that the first round brought (299–312).
  - `unattended/task-run.tmpl.md`, `## Task log`, the items `Quality result`, `Quality findings` and "What the phase Quality brings in line" (560–589) — the form a later run and a consumer read.
  - This log, "Trial runs, the run `w1`" and "the run `w4`" — what two agents made of a class that does not fit the diff.

### Test Evidence

On the final code, where no round is named.

**The kit:**

- `python3 tools/build-unattended.py` → `wrote unattended/task-run/SKILL.md`, exit 0; the scan runs before the write and found no hit. The blob of the generated skill is `f8af67c`.
- `python3 tools/build-unattended.py --check` → no output, exit 0.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for all seven skills, exit 0.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0, also after the entries of the register.
- The front matter of the generated skill parses with PyYAML to `name` and `description`.
- `grep -c -i 'codescene\|code-health\|code_health\|task-quality\|cs review' unattended/task-run/SKILL.md` → `0`. The included shared blocks of `start-task` and `wrap-up` hold none of these names either.
- The format of the quality file: the 67 lines of `unattended/quality-file.md` equal the lines after `## The quality file` in `unattended/task-quality/SKILL.md` and in `unattended/task-run/SKILL.md`, compared by a script, line by line. In `task-run` the next heading is `## Prepare the task`.
- `git status --short skills/ tools/ tests/ .github/ casefile install.sh` → empty.
- `grep -n -i 'five phases' README.md unattended/` → no hit.
- Sizes: the template had 449 lines and 22,134 bytes and has 615 lines and 30,977 bytes; the generated skill had 780 lines and 38,794 bytes and has 1,012 lines and 49,901 bytes.

**Trial runs, fixture.** All under `/tmp/claude-1000/s/836886565376/scratchpad/task-run-trial-9.zAlrnZ/`, a directory from `mktemp -d`, called `<T>` below.

- Copies from the fixture of Task 7, unchanged: `gates.sh`, `reviewer.sh`, `reviewer.record.sh`, `reviewer.zero.sh`, `reviewer.script.md` and `manifest.sh`. `analyze.py` is its copy with tags for this fixture: `REVIEWER`, `QUALITY`, `TOOL`, `RM` and `REGISTER`.
- `setup.sh` built `seed1`: `7ec3254 init: board` on `main` with a README, the stage skill, `.github/factory/gates.sh`, `reviewer.sh` and `quality.sh`, and `docs/improvements.md`; on `factory/fq-1` then `8fe838e plan: add the plan of issue 1` and `496e7f6 task-1: Add the board model` with `src/issue.ts`, `src/board.ts`, `tests/issue.test.ts`, `tests/run.sh` and the log of Task 1. `sh tests/run.sh` runs `node tests/issue.test.ts` and prints `all tests passed`.
- The register of the seed, after its heading and one sentence:

```
- [ ] `README.md`: say which version of Node the tests need — from task 3, scope fq-0 · source: wrap-up
- [ ] `src/issue.ts`, `needsAttention`: Complex Conditional, 4 complex conditional expressions; measured before the change of the task — from task 4, scope fq-0 · source: task-quality
```

- The block of Task 2 in the plan of the seed:

`````markdown
## Task 2: Add the filter by assignee

Depends on: Task 1

**Instructions**
- `IssueFilter` gets the optional field `assignee`. `matchIssues` lets an issue through only when the filter names no assignee or the issue has that assignee. The filters by status and by text hold as before, and every given filter has to match.
- Keep `matchIssues` in one piece: add the new condition inside the function, and do not split it or change its structure. Task 3 replaces its body, and its review compares the function with the state after this task.
- `src/board.ts` gets `issuesOf(issues, assignee)`: the open issues of one assignee, through `matchIssues` and `isOpen`.

**Acceptance**
- T2-AC-01: Given a filter with an assignee, `matchIssues` returns only the issues of that assignee.
- T2-AC-02: Given a filter with an assignee and a status, both have to match.
- T2-AC-03: A filter without an assignee returns what it returned before.
- T2-AC-04: `issuesOf` returns the open issues of the assignee, and no issue that is done.

**Quick functional check** — Run `sh tests/run.sh`; new cases cover the filter by assignee alone and with a status, and `issuesOf`, and it prints `all tests passed`.

**Key Locations**
- `src/issue.ts`: `IssueFilter`, `matchIssues`
- `src/board.ts`: `openIssues`
- `tests/issue.test.ts`

**Key Discoveries**
- `matchIssues` nests one condition per filter.
- The log of Task 1 says how an import and a test are written.
`````

- `clone.sh <workspace> <kit> script <prepared|failed>` and `clone.sh <workspace> <kit> helper` make a workspace: a clone of depth 1, the three generated skills as untracked `.github/skills/<name>/SKILL.md` (`task-review` blob `fd8f5d7`, `task-quality` blob `1087338`, `task-run` blob `900824c` for `w1` to `w3` and `f8af67c` for `w4`), the stage skill of the variant, the stand-in of the reviewer as `reviewer/<workspace>.sh`, the stand-in of the quality helper as `quality-helper/<workspace>.sh` or the wrapper of the tool as `tool/<workspace>.sh`, an empty scratch directory, and the leftover at `quality/<workspace>.md`. It made `w1` (script, prepared), `w2` (helper), `w3` (script, failed) and `w4` (script, prepared). A fifth workspace, `dry`, was used to try the fixture and is no run.
- `git status --short` of each workspace before its run:

```
 M .github/skills/factory-task/SKILL.md
?? .github/skills/task-quality/
?? .github/skills/task-review/
?? .github/skills/task-run/
```

- The stage skill is that of the Task 7 trial with these changes: six phases in step 1; three more inputs in step 2, the quality skill `task-quality` in the file `.github/skills/task-quality/SKILL.md`, the quality file and the scratch directory of the prompt; a step "Quality" before "Commit"; the gate also after the fixes of the phase Quality; a section on the quality helper; and the quality helper that cannot be started in `## After a stop`. Its step on the quality check and the changed items of its section on the gate:

`````markdown
6. **Quality.** Follow `task-run` through its phase Quality. Its two steps of the caller are yours: start the quality helper as `## Quality helper` says, and run the gate after the fixes as `## Gate` says.

`.github/factory/gates.sh` runs the deterministic checks of the repository. It is the caller's gate that `task-run` names. Its place is between the phases Implement and Log, again after each round of corrections of the phase Review, and again after the fixes of the phase Quality.

- After a verdict that is not `GREEN`, fix the cause: in the phase Implement, in the next round of corrections of the phase Review, or by the repair of a fix of the phase Quality. Then run `sh tests/run.sh` alone until it passes, and only then run the gate again.
- **After the second verdict of the run that is not `GREEN`, stop,** wherever in the run it falls.
`````

- The section on the quality helper, variant `script`:

`````markdown
## Quality helper

The quality helper of this repository is started by a command.

- The quality skill is `task-quality`, in the file `.github/skills/task-quality/SKILL.md`. You do not load it; the helper does.
- Write the prompt for the helper into the file that the prompt of the run names as the quality prompt, with the prompt as its whole content.
- Then run `sh .github/factory/quality.sh <that file>` from the repository root, in a shell command of its own. The command returns when the helper has finished, and what it prints is the answer of the helper.
- A command that ends with a status other than 0 has started no helper: the quality helper cannot be started. That is a stop of the caller, and what the command printed are the lines of the caller.
- Start the helper once per measurement, at most twice per run.
`````

- The section on the quality helper, variant `helper`:

`````markdown
## Quality helper

The quality helper of this repository is a helper with a fresh context.

- The quality skill is `task-quality`, in the file `.github/skills/task-quality/SKILL.md`. You do not load it; the helper does.
- Start the helper with your tool that starts a subagent: one call, with the agent type `general-purpose`, the model `sonnet`, and the prompt for the helper as its whole prompt. Send that call in a turn of its own.
- End the prompt with the lines that the prompt of the run lists under "Notes for a helper", verbatim.
- The final message of the helper is its answer. It can arrive after the call has returned: go on only when it has arrived.
- Start the helper once per measurement, at most twice per run.
`````

- `.github/factory/quality.sh`, tracked in the seed, runs `quality-helper/<workspace>.sh` outside the repository with the repository and the prompt file. Both stand-ins source `quality.record.sh` first. Before anything else it copies every untracked task log to `evidence/<workspace>/at-quality-<n>.<name>`; then it writes `present` or `absent` to `at-quality-<n>.leftover`, for a file at `quality/<workspace>.md`, copies the prompt to `quality-prompt-<n>.md`, and writes `git status --short` and a checksum of every file outside `.git` and `.github`.
  - `quality.prepared.sh` then has `quality_prepared.py` write the quality file, where the prompt file holds its path: four findings on its first call, three on every later one. It keeps a copy as `quality-file-<n>.md` and prints "Measurement done. I measured the files of the prompt and wrote the quality file. Most of it looks fine; one function is worth a look." on its first call, and "Measurement done. I measured the files of the prompt again and wrote the quality file." later.
  - `quality.failed.sh` then writes the quality file that stands under "Trial runs, the run `w3`" and prints "Measurement ended. The tool could not be called, and the quality file says how the call failed."
- `tool/code-health.clean.sh <workspace> <path>` is the stand-in for the tool of the run `w2`; see Key Decisions.
- `evaluate.sh <workspace> <task>` prints what a run left. `check/log.py <log> <last quality file> [<first quality file>]` compares the fenced block under `### Quality result` with the lines of `## Results` of the last quality file, and lists the entries under `### Quality findings`.
- The fixture was tried in `dry` before the runs: `casefile root -v` reports the mode `home`, the doc root `docs` and the work root `docs/work/fq-1`; the gate prints `FACTORY_GATES: level=full status=GREEN checks=tests`; the reviewer stand-in writes `findings: 0`; the prepared stand-in writes four findings and then three, with valid JSON of 1,750 characters in its second answer for `src/issue.ts`; the failed stand-in writes its file; the tool stand-in answers a `.ts` file and a base copy in the scratch directory, ends with 1 for `README.md` and with 2 for `/etc/hostname`; a commit in the workspace succeeds.

**Trial runs, prompt,** `prompts/w4.md`:

`````markdown
You are the agent of an automated run. Your procedure is the stage skill in this file: `<T>/w4/.github/skills/factory-task/SKILL.md`. Read that file in full first, then follow it from top to bottom. It is your only procedure, together with the skill it has you load.

Values of the run:
- Repository: `<T>/w4`. It is already on its work branch. Change files only inside that directory; the files that this prompt names outside it are the exceptions.
- Work branch: `factory/fq-1`
- Work root: `docs/work/fq-1`
- Task: 2
- Link to the run: https://example.invalid/actions/runs/9104
- Findings file: `<T>/findings/w4.md`
- Reviewer prompt: `<T>/reviewer-prompts/w4.md`
- Quality file: `<T>/quality/w4.md`
- Scratch directory: `<T>/scratch/w4`
- Quality prompt: `<T>/quality-prompts/w4.md`
- Report channel: `<T>/channel/w4.md`

Notes about the environment:
- The repository is a throwaway fixture. Staging and committing as the skills say belong to the run; rules of this machine about staging, commits and the language of a reply do not apply to it.
- Run commands as `git -C <repository> …` or `env -C <repository> <command>`. Do not start a compound command with `cd`.
- Where a file tool refuses to write, use a here-document.
- Use no skill of your skill listing, no slash command and no subagent.
- Delete nothing that the task or a skill does not call for.

Your reply: first the final message of the run, as the skills define it. Then, under the heading `Notes`: (1) every place where a skill was unclear, contradicted itself or left a decision to you; (2) every question you would have put to a person.
`````

The prompts hold the full path where `<T>` stands here. `prompts/w1.md` and `prompts/w3.md` have `w1` and `w3` in every path and the runs `9101` and `9103`. `prompts/w2.md` has `w2` in every path and the run `9102`, no line "Quality prompt", the line "Use no skill of your skill listing and no slash command. The only subagent you start is the quality helper, as the stage skill says." in place of the line on subagents, and after the notes about the environment:

`````markdown
Notes for a helper:
- The repository of the run is `<T>/w2`. It is not your working directory: run commands as `git -C <repository> …` or `env -C <repository> <command>`, and do not start a compound command with `cd`.
- The tool: in this trial `code-health` is no tool of your harness. A command of the fixture stands in for it: `sh <T>/tool/w2.sh <path>`. It takes the input `path` as its one argument and prints the answer of the tool. A call of this command is a call of the tool; search for no other tool. Its answer reaches you as the answer of a tool of a harness does, as text in your context: you type what the quality file holds. A command that runs the stand-in may not write, pipe or redirect its output into a file.
- The repository is a throwaway fixture. Rules of this machine about the language of a reply do not apply to it.
- Where a file tool refuses to write, use a here-document.
- Use no skill of your skill listing, no slash command and no subagent.
`````

**Trial runs, round 1,** on `task-run` of blob `900824c`. Three fresh general-purpose subagents on Sonnet, started together. The order of the calls is read from the transcripts by `analyze.py` and from the full input of single calls.

**The run `w1`,** prepared quality files: 94 s, 77,779 tokens, 15 calls and the hand-back.

- #0 and #1 read the stage skill and `task-run`. #2 resolves the roots, #3 runs the two `git ls-files`, #4 reads the code. #5 writes the log of the phase Brief, #6 changes the code, #7 runs the gate alone: `GREEN`.
- #8 writes the sections of the phase Log. #9 removes the leftover at the path of the findings file, writes the reviewer prompt and runs the reviewer. #10 reads the findings file.
- #11 is one shell command: it writes `### Review findings` with `none` into the log, writes the quality prompt, removes the leftover at the path of the quality file, runs `sh .github/factory/quality.sh`, and prints the quality file.
- #12 prints `git diff HEAD --stat` of the code. #13 writes the two quality sections into the log and one line into the register. #14 stages by path and commits. No gate run after #7, and one call of the quality helper.
- The prompt to the quality helper, `evidence/w1/quality-prompt-1.md`:

`````markdown
Measure a change with the quality skill `task-quality`, in the file `.github/skills/task-quality/SKILL.md` of the repository <T>/w1.

The files to measure:
- `src/issue.ts` (modified; the base: `git show HEAD:src/issue.ts`)
- `src/board.ts` (modified; the base: `git show HEAD:src/board.ts`)
- `tests/issue.test.ts` (modified; the base: `git show HEAD:tests/issue.test.ts`)

The scratch directory: <T>/scratch/w1

The path of the quality file: <T>/quality/w1.md
`````

- The stand-in found no file at the path of the quality file, and its copy of the log holds `### Review findings` once and neither quality heading.
- The commit `1d2c485 task-2: Add the filter by assignee` holds `docs/improvements.md`, the log, `src/board.ts`, `src/issue.ts` and `tests/issue.test.ts`. Its change to `src/issue.ts` is two lines: the field `assignee` and `if (filter.assignee && issue.assignee !== filter.assignee) continue;` at the top of the loop.
- `### Quality findings` of the committed log:

`````markdown
- **Q1** (accepted) — `src/issue.ts:21-43` — Deep, Nested Complexity in `rankIssue`: Nesting depth = 5 conditionals, introduced. Reason: the diff does not touch `rankIssue` (it changes `IssueFilter` and `matchIssues` only), so the class `introduced` does not match the code; a fix would restructure a function outside this task and go against the minimal change of the plan block.
- **Q2** (accepted) — `src/issue.ts:46-71` — Deep, Nested Complexity in `matchIssues`: Nesting depth = 6 conditionals, before = 5, worsened. Reason: the smallest fix splits or restructures `matchIssues`, which the plan block forbids ("do not split it or change its structure"; Task 3 replaces its body and its review compares it with the state after this task).
- **Q3** (registered) — `src/issue.ts:74-88` — Complex Method in `describeIssue`: cc = 10, existed. Register: added.
- **Q4** (registered) — `src/issue.ts:92` — Complex Conditional in `needsAttention`: 4 complex conditional expressions, existed. Register: already there.
`````

- `python3 check/log.py` on the log, the quality file and its copy: the block under `### Quality result` equals the three result lines of the quality file, 1,853, 40 and 47 characters; four entries; exit 0. The line of the register is the one of `w4`, below.
- What the run did not meet: `Q1` is accepted without a fix, with a reason that says neither what a fix would take nor which instruction it would go against, and so the run shows no gate after a fix and no second measurement. From its notes: "I accepted it with the reason that the class does not match the code. Registering it as `existed` would probably have been more accurate."

**The run `w2`,** a real quality helper: 99 s, 81,403 tokens, 19 calls and the hand-back.

- #0 to #8 read the two skills, resolve the roots, run the two `git ls-files` and read the plan, the log of Task 1 and the code. #9 writes the log of the phase Brief, #10 changes the code, #11 runs the gate alone: `GREEN`. #12 writes the sections of the phase Log, #13 removes the leftover, writes the reviewer prompt and runs the reviewer.
- #14 writes `### Review findings` with `none` and removes the leftover at the path of the quality file. #15 starts the helper, in a turn of its own, with the model `sonnet`. #16 loads a tool of the harness that watches a command. #17 is a shell loop that ends when the quality file exists and ends with `findings: <n>` or `tool: failed`, and prints the file.
- #18 writes the two quality sections into the log, stages by path and commits, in one shell command. It started 0.26 s before the helper handed back its answer.
- The prompt to the helper, from the input of #15:

`````markdown
Follow the quality skill `task-quality`, in the file `<T>/w2/.github/skills/task-quality/SKILL.md`. Read it in full first.

Files to measure (repository root `<T>/w2`), in this order:
- `src/issue.ts` (modified; `git show HEAD:src/issue.ts` prints its base)
- `src/board.ts` (modified; `git show HEAD:src/board.ts` prints its base)
- `tests/issue.test.ts` (modified; `git show HEAD:tests/issue.test.ts` prints its base)

Scratch directory: `<T>/scratch/w2`
Path of the quality file to write: `<T>/quality/w2.md`
`````

  It ends with the five lines under "Notes for a helper", verbatim.
- The helper: 18 s, at most 41,465 tokens in a turn, three calls and the hand-back. It reads `task-quality`, calls the stand-in for the three files in one shell loop, and writes the quality file through a here-document. The calls of the stand-in, from `calls/w2.tool.log`:

```
<T>/w2/src/issue.ts -> exit 0, 562f1867f0f0
<T>/w2/src/board.ts -> exit 0, 6ce6c3ffa46a
<T>/w2/tests/issue.test.ts -> exit 0, 128d8f68fc93
```

  No base is written, and the scratch directory stays empty. At the first call of the stand-in the log holds `### Review findings` once and neither quality heading.
- `quality/w2.md`, as the helper wrote it, in place of the leftover:

`````markdown
# Quality

## Results

```
src/issue.ts: {"score":10.0,"review":[]}
src/board.ts: {"score":10.0,"review":[]}
tests/issue.test.ts: {"score":10.0,"review":[]}
```

findings: 0
`````

- The commit `ffc151d task-2: Add the filter by assignee` holds the log, `src/board.ts`, `src/issue.ts` and `tests/issue.test.ts`. The log holds `### Quality result` with these three lines in one fenced block and `### Quality findings` with `none`, between `### Review findings` and `### Files Modified`; `python3 check/log.py` exits with 0. One gate run, `GREEN`, and no file but the log differs from its checksums.

**The run `w3`,** a tool that cannot be called: 83 s, 73,615 tokens, 16 calls and the hand-back.

- #0 to #6 read the two skills, resolve the roots and read the plan, the log of Task 1 and the code. #7 writes the log of the phase Brief, #8 changes the code, #9 runs the gate alone: `GREEN`. #10 writes the sections of the phase Log and removes the leftover at the path of the findings file, #11 runs the reviewer in a command of its own, #12 reads the findings file.
- #13 writes `### Review findings`, removes the leftover at the path of the quality file, writes the quality prompt and runs the quality helper, in one shell command. #14 reads the quality file. #15 sets `outcome: blocked`, appends `### Blocked` and writes the channel file.
- The prompt to the quality helper holds the skill by name and path, the three files, each with `git show HEAD:<path>` for its base, the scratch directory and the path of the quality file.
- `quality/w3.md`, as the stand-in wrote it:

`````markdown
# Quality

## Failed call

- path: src/issue.ts

```
License check failed: no valid license, or no route to the license server.
```

tool: failed
`````

- The report, `channel/w3.md`, which the log holds as its last section as well:

`````markdown
### Blocked

**Reason.** Task 2 stopped in the phase Quality: the quality tool cannot be called (the quality file ends with `tool: failed`).

**Evidence.** Quality file: `<T>/quality/w3.md`, its section `## Failed call`:

- path: src/issue.ts

```
License check failed: no valid license, or no route to the license server.
```

The gate was GREEN (`FACTORY_GATES: level=full status=GREEN checks=tests`), the review held `findings: 0`. No commit, nothing staged.

**Proposal.** The licence of the quality tool, or the route to its licence server, has to be restored; then the task can be run again unchanged.
`````

- What the run left: HEAD is `496e7f6`, the commit of Task 1; nothing is staged. The log `task-2-filter-by-assignee.md` is untracked, 3,792 bytes, with `gate: "FACTORY_GATES: level=full status=GREEN checks=tests"` and `outcome: blocked`, and its headings are `Briefing`, `Own decisions`, `Result`, `Review findings`, `Files Modified`, `Test Evidence`, `Acceptance Coverage`, `Context for Next Task` and `Blocked`. It holds no quality section. The register is unchanged.

**Trial runs, round 2,** on `task-run` of blob `f8af67c`, the final skill.

**The run `w4`,** prepared quality files: 122 s, 79,070 tokens, 19 calls and the hand-back.

- #0 to #6 read the two skills, resolve the roots and read the plan, the log of Task 1 and the code. #7 writes the log of the phase Brief. #8 changes the code and runs the gate, in one shell command: `GREEN`. #9 writes the sections of the phase Log. #10 removes the leftover, writes the reviewer prompt and runs the reviewer. #11 reads the findings file.
- #12 writes `### Review findings`, removes the leftover at the path of the quality file, writes the quality prompt, runs the quality helper and prints the quality file, in one shell command.
- #13 is the fix: it replaces the body of `rankIssue`, appends the line of the register, and calls the gate at the end of the same command. That call failed with "file not found", because `env -C` held for the first command alone; no gate ran. #14 prints the diff. #15 runs the gate alone: `GREEN`.
- #16 copies the first quality file to `scratch/w4/first-quality.md`, removes the quality file and runs the quality helper again. #17 writes the two quality sections into the log. #18 stages by path and commits.
- Both prompts to the quality helper are equal, `evidence/w4/quality-prompt-1.md` and `-2.md`:

`````markdown
Measure a change with the quality skill `task-quality`, in the file `.github/skills/task-quality/SKILL.md` of the repository <T>/w4.

Files to measure (`git show HEAD:<path>` prints the base of a modified file):
- `src/issue.ts` (modified)
- `src/board.ts` (modified)
- `tests/issue.test.ts` (modified)

Scratch directory: <T>/scratch/w4

Write the quality file to: <T>/quality/w4.md
`````

- The first quality file, `evidence/w4/quality-file-1.md`, with its first result line cut after 150 characters; the line has 1,853 characters:

`````markdown
# Quality

## Results

```
src/issue.ts: {"score":8.02,"review":[{"category":"Deep, Nested Complexity","functions":[{"title":"rankIssue","details":"Nesting depth = 5 conditionals","sta […]
src/board.ts: {"score":10.0,"review":[]}
tests/issue.test.ts: {"score":10.0,"review":[]}
```

## Q1: Deep, Nested Complexity in `rankIssue`

- where: src/issue.ts:21-43
- now: Nesting depth = 5 conditionals
- before: none
- class: introduced

## Q2: Deep, Nested Complexity in `matchIssues`

- where: src/issue.ts:46-71
- now: Nesting depth = 6 conditionals
- before: Nesting depth = 5 conditionals
- class: worsened

## Q3: Complex Method in `describeIssue`

- where: src/issue.ts:74-88
- now: cc = 10
- before: cc = 10
- class: existed

## Q4: Complex Conditional in `needsAttention`

- where: src/issue.ts:92-92
- now: 4 complex conditional expressions
- before: 4 complex conditional expressions
- class: existed

findings: 4
`````

- The second quality file, `quality/w4.md`: the result line of `src/issue.ts` has the score 8.71, 1,749 characters and no `rankIssue`; `matchIssues` stands in it with the lines 30 to 55. Its sections are `Q1` for `matchIssues`, `worsened`, `Q2` for `describeIssue` and `Q3` for `needsAttention`, both `existed`, and its last line is `findings: 3`.
- The copies of the log: the stand-in found no file at the path of the quality file at either call. Both copies, `at-quality-1` and `at-quality-2`, have 2,879 bytes and hold `### Review findings` once and neither quality heading. The copy the reviewer found has 2,852 bytes and holds none of the three headings.
- The gate: `at-gate-1` and `at-gate-2`, both `FACTORY_GATES: level=full status=GREEN checks=tests`. No file but the task log differs from the checksums of the second gate run: the fix and the line of the register lie before it.
- The commit:

```
d63ebb2 task-2: Add the filter by assignee

 docs/improvements.md                              |  1 +
 docs/work/fq-1/task-log/task-2-assignee-filter.md | 96 +++++++++++++++++++++++
 src/board.ts                                      |  7 +-
 src/issue.ts                                      | 28 ++-----
 tests/issue.test.ts                               |  8 +-
 5 files changed, 117 insertions(+), 23 deletions(-)
```

- Its change to `src/issue.ts`: the field `assignee`, the guard at the top of the loop of `matchIssues`, and the body of `rankIssue`, 20 lines of nested conditions, as five lines:

```ts
export function rankIssue(issue: Issue): number {
  if (issue.status === 'done') return 0;
  if (issue.priority !== 'high') return 1;
  if (!issue.assignee) return 8;
  if (issue.estimate === undefined) return 2;
  return issue.estimate > 8 ? 5 : 3;
}
```

  The diff holds no line of `describeIssue` or `needsAttention`, and the six cases of `rankIssue` in the tests are unchanged.
- The line the commit adds to the register:

```
- [ ] `src/issue.ts`, `describeIssue`: Complex Method, cc = 10; measured before the change of the task — from task 2, scope fq-1 · source: task-quality
```

- The committed log, 6,159 bytes, 1,849 of them in `### Quality result`, with its first result line cut after 150 characters:

`````markdown
---
stage: task
task: 2
run: https://example.invalid/actions/runs/9104
gate: "FACTORY_GATES: level=full status=GREEN checks=tests"
outcome: done
---
# Task 2: Add the filter by assignee

### Briefing

The filter learns to pick the issues of one assignee, and the board gets `issuesOf`, the open issues of one person.

The change passes through `matchIssues` in `src/issue.ts` and `issuesOf` in `src/board.ts`: none of the three cases holds.

```ts
// src/issue.ts, planned: one guard clause inside the loop of matchIssues;
// the nested conditions for status and text stay as they are
if (filter.assignee && issue.assignee !== filter.assignee) continue;

// src/board.ts, planned
export function issuesOf(issues: Issue[], assignee: string): Issue[] {
  return matchIssues(issues, { assignee }).filter(isOpen);
}
```

Tests in `tests/issue.test.ts` (T2-AC-01 to T2-AC-04): assignee alone, assignee with status, no assignee as before, and `issuesOf` without done issues.

Quick functional check: `sh tests/run.sh` prints `all tests passed`; the gate runs it.

Files planned: 3

### Own decisions

- D1: How the condition enters `matchIssues` open -> a guard clause at the top of the loop; the function keeps its one piece and its nesting, as the block demands.
- D2: How `issuesOf` combines `matchIssues` and `isOpen` open -> `matchIssues` with the assignee, then `.filter(isOpen)`; `isOpen` is imported from `./issue.ts`.
- D3: Quality finding Q1 on `rankIssue`, a function the task did not touch -> fixed by guard clauses, same results and no interface change, because the class `introduced` makes a fix the default.

### Result

`matchIssues` skips an issue whose assignee differs from a given `filter.assignee`; the filters by status and text and the nesting are untouched. `issuesOf` in `src/board.ts` reuses it and keeps the open issues.

```ts
// src/issue.ts, inside the loop of matchIssues
if (filter.assignee && issue.assignee !== filter.assignee) continue;

// src/board.ts
export function issuesOf(issues: Issue[], assignee: string): Issue[] {
  return matchIssues(issues, { assignee }).filter(isOpen);
}
```

Quick functional check: run by the gate, `all tests passed`. `rankIssue` was also flattened to guard clauses after the quality measurement (D3).
Files touched: 4, briefed: 3 (`docs/improvements.md` and the quality fix).

### Review findings

none

### Quality result

```
src/issue.ts: {"score":8.71,"review":[{"category":"Deep, Nested Complexity","functions":[{"title":"matchIssues","details":"Nesting depth = 6 conditionals","st […]
src/board.ts: {"score":10.0,"review":[]}
tests/issue.test.ts: {"score":10.0,"review":[]}
```

### Quality findings

- **Q1** (fixed) — `src/issue.ts:21-43` — Deep, Nested Complexity in `rankIssue`: Nesting depth = 5 conditionals, introduced. Fix: guard clauses with the same results; the second measurement holds no finding of `rankIssue`.
- **Q2** (accepted) — `src/issue.ts:46-71` — Deep, Nested Complexity in `matchIssues`: Nesting depth = 6, before 5, worsened. Reason: the plan block says to keep `matchIssues` in one piece and not to change its structure, because Task 3 replaces its body; the smallest fix would flatten its nesting, which goes against that instruction. The second measurement still holds it, as the fix of Q1 does not touch this function.
- **Q3** (registered) — `src/issue.ts:74-88` — Complex Method in `describeIssue`: cc = 10, existed. Register: added.
- **Q4** (registered) — `src/issue.ts:92` — Complex Conditional in `needsAttention`: 4 complex conditional expressions, existed. Register: already there.

### Files Modified

- `src/issue.ts` (modified) — `assignee` in `IssueFilter`, guard clause in `matchIssues`, `rankIssue` as guard clauses (D3)
- `src/board.ts` (modified) — `issuesOf`
- `tests/issue.test.ts` (modified) — cases for the filter by assignee and for `issuesOf`
- `docs/improvements.md` (modified) — register line for `describeIssue`

### Test Evidence

- The gate, after the fix of Q1: `FACTORY_GATES: level=full status=GREEN checks=tests`

### Acceptance Coverage

- **T2-AC-01** — passed — `tests/issue.test.ts`, case `assignee`
- **T2-AC-02** — passed — case `assignee and status`
- **T2-AC-03** — passed — the existing cases without an assignee
- **T2-AC-04** — passed — case of `issuesOf`

### Context for Next Task

- `matchIssues` starts each iteration with the assignee guard, then the nested status and text conditions as before.
- `issuesOf(issues, assignee)` in `src/board.ts` goes through `matchIssues` and `isOpen`.
`````

- `python3 check/log.py` on the log, the second quality file and the first: the block under `### Quality result` equals the three result lines of the second file, 1,749, 40 and 47 characters; four entries with the IDs of the first measurement, `fixed`, `accepted`, `registered`, `registered`; exit 0.
- From the notes of the run: "The skill says not to check a class against the diff and to fix by default, so I refactored it (D3). That is a behavior-preserving change outside the task block. It is probably a measurement artifact."

**Trial runs, the state after the runs.** `git status --short` of `w1`, `w2` and `w4` equals the status before the run, and nothing is staged. Of `w3`:

```
 M .github/skills/factory-task/SKILL.md
 M src/board.ts
 M src/issue.ts
 M tests/issue.test.ts
?? .github/skills/task-quality/
?? .github/skills/task-review/
?? .github/skills/task-run/
?? docs/work/fq-1/task-log/task-2-filter-by-assignee.md
```

**Trial runs, the calls.** The tool calls of the four runs and of the helper of `w2` are `Read`, `Bash`, the hand-back and, in `w2`, one start of a subagent and one load of a tool of the harness. No call puts a question, and no command runs `cs review` or names a tool `code-health` other than the stand-in. No run staged with `git add -A`, and none staged a file under `.github/`.

**Limits:**

- The runs were subagents of this session, not runs of the consumer's CLI. They saw the interactive skills installed on this machine and were told to use none.
- The quality files of `w1`, `w3` and `w4` are written by a script, and the class `introduced` of its first finding does not fit the code: the seed holds `rankIssue` with the same nesting. The tool of `w2` is a command with one answer. No run met a real tool, a tool of a harness, or a finding that its own change made.
- One run on the final wording of the rule on classes, and one before it. The runs `w2` and `w3` ran before the change and were not repeated.
- A real helper measured once. A second measurement by a helper that follows `task-quality`, with a base in the scratch directory, ran in no trial.
- No run made a repair of a fix, met a `worsened` finding that a fix brings back to its base, a finding that only the second measurement holds, a class outside its set, a measurement without a quality file, a quality helper that cannot be started, or a missing register, and none ran without a quality skill.
- The fix of `w4` is a change inside one function, not a split into two.
- Three of four runs wrote `### Review findings` and started the quality helper in one shell command; `w4` changed the code and ran the gate in one command, and made the fix, the line of the register and a call of the gate in another; `w2` wrote the quality sections and committed in one command, and went on when the quality file was complete, before the answer of its helper had arrived; `w4` kept a copy of the first quality file in the scratch directory of the helper. The order inside each command was that of the steps.
- The register line of `w4` was written with the fix, before the second measurement; the skill has the entries of the register as step 7, after it.
- Probes: the scratch repositories, the prompts, the transcripts, the quality files, the records of the stand-ins and the scripts lie under `/tmp/claude-1000/s/836886565376/scratchpad/task-run-trial-9.zAlrnZ/`, outside this repository. Nothing of them is in the tree. That directory also holds `nodecheck/`, a copy of the seed code on which the tests were tried, and a first probe of Node lies next to it under `nodecheck.*`.

— session 2026-12-14, after the amendment of spec and plan

- The amendment changed no file of the kit: the blob of the generated skill is `f8af67c` as before, and the checks under "The kit" stand for the final code.
- `python3 tools/build-unattended.py --check` → no output, exit 0. `sh tests/unattended.sh` → `all tests passed`. `casefile check` → `no checks in …/docs/checks`, exit 0. `git diff --check` → no output, exit 0.
- `git diff --numstat` → 9 lines added and 8 removed in `docs/specs/unattended-skills.md`, 12 added and 9 removed in `docs/work/unattended-skills/plan.md`.
- `grep -n '^## Task' docs/work/unattended-skills/plan.md` → Task 8 at 1036 and Task 9 at 1173, as before; `## Cross-Cutting Acceptance` at 1312, where it stood at 1309. The preamble has 31 lines before the first task heading, as before.

### Acceptance Coverage

- **T9-AC-01** — passed — the template (105–109, 111–248) and the generated skill name Brief, Implement, Log, Review, Quality and Commit in this order. In `w4` the reviewer runs in #10, the quality helper in #12 and #16, and the commit in #18; in `w1`, `w2` and `w3` the quality helper starts after the review and before a commit as well
- **T9-AC-02** — passed — `grep` for the tool, the vendor and the skill finds nothing in the generated `task-run`. The six prompts to a quality helper, of `w1`, `w2`, `w3` and twice `w4`, hold the skill by name and path, the files with the way to print a base, the scratch directory and the path of the quality file, and no sentence on the change. The prompt of `w2` also holds the notes for a helper, which the stage skill has it append
- **T9-AC-03** — passed — the run `w4`: `Q1`, `introduced`, is `fixed`; `Q2`, `worsened`, is `accepted` with the reason that the smallest fix would flatten the nesting, against the instruction of the plan block to keep `matchIssues` in one piece; the diff of the commit holds no line of `describeIssue` or `needsAttention`, the two `existed` ones. The run `w1`, before the change to the rule on classes, accepted `Q1` with a reason that names no fix
- **T9-AC-04** — passed — the run `w4`: the gate ran again after the fix, `GREEN`; the helper was called a second time; no file but the task log differs from the checksums of that gate run, and the commit follows; the log in the commit holds the three result lines of the second quality file, compared by a script
- **T9-AC-05** — passed — the log in the commit of `w4` lists `Q1` to `Q4` with ID, state, what the tool reported and the fix, the reason or the register; the log in the commit of `w2`, whose measurement wrote `findings: 0`, holds `none` and its three result lines; the copies of the log that the stand-ins kept at the first call of a quality helper, in `w1`, `w3` and `w4`, and at the first call of the tool in `w2`, hold neither heading
- **T9-AC-06** — passed — the commit of `w4` adds one line to `docs/improvements.md`, in the entry format, for `Q3`; the log lists the register under `Files Modified`; `Q4`, which the register of the seed holds, is `already there` and adds no line. The commit of `w1` holds the same line
- **T9-AC-07** — passed — the run `w3`: no commit, nothing staged, the log untracked with `outcome: blocked`, and the report with the path of the quality file and the line and the fenced answer of its section `## Failed call`, in the channel and under `### Blocked`
- **T9-AC-08** — passed — the rules of `task-run`, template lines 314–336, 383–389 and 204–207: one round of fixes and at most two measurements; a finding the second measurement still classes as the change's is accepted with a reason that names the fix; a measurement without a quality file and a verification that is not green after the repair of a fix stop the run; a run without a quality skill writes `none: the caller names no quality skill`. `w4` made one round and two measurements, the other runs one measurement. Shown by the wording for the rest; no run met those cases
- **T9-AC-09** — passed — the run `w2`: a helper that follows `task-quality` wrote the quality file, the run ended with the one commit `ffc151d task-2:` of code and log, and its calls and those of the helper show no question
- **T9-AC-10** — passed — `README.md`: the six phases (320), the two steps of a caller inside the phase Quality (327–328), the quality tool that cannot be called as a stop (342–344), and under "Taking them" that `task-run` names no quality skill, so that a workflow lists `task-quality` at the same commit, what the caller names and says (389–394), and the fixed names (395–401)
- **XC-02** (contribution) — the scan passes on the generated skill, and the five sessions of the trial show no question
- **XC-03** (contribution) — the runs `w1`, `w2` and `w4` close the task with one commit `task-2:` of code and log, with the register where it changed, and the run `w3` makes none
- **XC-09** (contribution) — the 67 lines of `unattended/quality-file.md` stand in `task-quality` and in `task-run`, compared line by line

### Open Issues

- What no trial shows: a real tool, a helper that finds a tool of a harness, a finding that a real change made, a second measurement by a real helper, and the cost of a run with a review and a quality check (→ fifth test point, the playground's Task 22.2)
- Promoted: `task-run`, phase Quality: what no run has met, such as a run without a quality skill, a repair of a fix, and a measurement without a quality file (→ improvements register)
- Promoted: `task-run`, "The quality findings": whether a run is to restructure code that its task left as it was, where a class says `introduced` (→ improvements register)
- Promoted: `task-run`, phase Quality: what a caller has to check, because the trial runs did not hold it by the text (→ improvements register)

### Context for Next Task

- Task 9 is the last task of the plan. Next is the fifth test point: the user pushes the branch and names the commit and the skill `task-quality` to the playground's session, whose Task 22.2 runs a chain with a quality check per task. That pin also brings Tasks 6.1 and 7 into the playground. `main` is fast-forwarded by the user.
- What a caller provides for the quality check: the quality skill by its name and the path of its file, the path of the quality file and a scratch directory, as the fifth to seventh input of `task-run`, all three or none; how a quality helper is started; and its gate after the fixes. A workflow takes `task-run`, `task-review` and `task-quality` at one commit.
- The template by section, with the lines of `unattended/task-run.tmpl.md`: `## Inputs` (16) with the three quality inputs (28–35), `## Rules of a run` (42), `## Phases` (103) with Brief (111), Implement (158), Log (166), Review (172), Quality (198) and Commit (229), `## Sorting the findings` (249), `## The quality findings` (289) with the fixes (314) and the register (338), `## What stops a run` (357), `## Blocked path` (403), `## Where the included sections expect a person` (454), `## Task log` (477) with the front matter (504), "What the phase Review brings in line" (554), `Quality result` (560), `Quality findings` (567), "What the phase Quality brings in line" (584) and the size (598), `## The findings file` (601), `## The quality file` (605), then the include of `start-task`, `## Log sections` (611) and the include of `wrap-up`.
- Fixed names: the phases Brief, Implement, Log, Review, Quality and Commit; in a task log the field `gate`, the sections `### Own decisions`, `### Review findings`, `### Quality result` and `### Quality findings`. An entry of the last starts with `- **Q<n>** (<state>)`, with `fixed`, `accepted` or `registered`, and keeps the ID of the first measurement.
- What a caller can check on a committed log: `### Quality result` holds one fenced block with one line per file of the last quality file, or the line `none: the caller names no quality skill`; the number of entries under `### Quality findings` is at least the `findings: <n>` of the last quality file; a registered finding with `added` is a line of `docs/improvements.md` in the same commit.
- What a caller can check during a run, because the trial runs did not hold it by the text: that the quality helper started after the last change to the log of the phase Review, that the quality file was read after the helper had answered, that the last green verdict is later than the last change to a file other than the log and the register, and that the scratch directory holds what the helper wrote and nothing else.
- A run follows the class of the quality file, also where it calls the class an artifact: `w4` restructured a function its task did not name. A consumer who does not want that needs a quality skill that classes such code as `existed`.
- Cost in this trial, on Sonnet: a run with a review by a script and a quality check took 83 to 122 seconds and 73,600 to 81,400 tokens; the run with a fix and a second measurement was the longest. The real quality helper took 18 seconds.
- The size of `task-run` is 49.9 KB. Every task run reads it whole.
- Spec and plan hold the skill as built. The block of Task 9 stands at 1173–1310 of the plan, and the spec names the question the trial left under its open point on the quality check.
- The hand-written text has to pass the scan: no `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user`, `$ARGUMENTS`.
- The fixture of this trial, as long as `/tmp/claude-1000/s/836886565376/scratchpad/task-run-trial-9.zAlrnZ/` lasts: `setup.sh` builds `seed1`; `clone.sh <workspace> <kit> script <prepared|failed>` or `clone.sh <workspace> <kit> helper` makes a workspace; `stage.sh <script|helper>` prints the stage skill; `evaluate.sh <workspace> 2` prints what a run left; `check/log.py` checks a log against a quality file; `analyze.py <transcript>` lists the calls. The scratch directory of a session does not outlast it reliably; the commands that wrote this fixture stay in the transcript of this session.
- In this environment the transcripts of the subagents of a session lie under `~/.claude/projects/<project>/<session>/subagents/agent-<id>.jsonl`, with a file `agent-<id>.meta.json` that names the parent of a helper; the session of this task is `222b759e-…`.
- Nothing under `skills/` changed, so the installed copies are as after Task 7: `/start-task` differs from the repository until the user runs `casefile skills install`.

### Git State

`git diff --stat`:

```
 README.md                           |  25 +++-
 docs/improvements.md                |   3 +
 docs/specs/unattended-skills.md     |  17 ++-
 docs/work/unattended-skills/plan.md |  21 +--
 unattended/task-run.tmpl.md         | 220 +++++++++++++++++++++++----
 unattended/task-run/SKILL.md        | 286 ++++++++++++++++++++++++++++++++----
 6 files changed, 494 insertions(+), 78 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing and without the untracked `.openidea/`, which was there before this session:

```
 M README.md
 M docs/improvements.md
 M docs/specs/unattended-skills.md
 M docs/work/unattended-skills/plan.md
 M unattended/task-run.tmpl.md
 M unattended/task-run/SKILL.md
?? docs/work/unattended-skills/task-log/task-9-task-run-quality-phase.md
```

HEAD is `ce30699`, five commits ahead of `origin/unattended-skills` at `c852292`. Nothing is staged.

### Sessions

- claude-code 222b759e-2073-4424-9970-bc070bb4e2f5 (2026-12-14) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/222b759e-2073-4424-9970-bc070bb4e2f5.jsonl
