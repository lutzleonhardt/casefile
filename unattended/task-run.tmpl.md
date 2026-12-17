---
name: task-run
description: Execute one task of a plan in a run without a human in the
  session, from its briefing through implementation, log, review and
  quality check to its commit. Briefing and result are written into the
  task log.
---
# Execute a Task in a Run

A run has no human in the session. This skill executes one task of the
plan of the current branch scope, from its briefing through
implementation, log, review and quality check to its commit. Nobody
reads the terminal of a run, so the briefing and the result report
stand in the task log.

## Inputs

All come from the prompt:

- **The task number.**
- **The link of the run,** optional.
- **The verdict line of the caller's gate,** optional. A caller with a
  gate runs it between the phases Implement and Log, and the line the
  gate prints is this input.
- **The path of the findings file.** The caller names it, and it lies
  outside the working tree. It is no optional input: the reviewer of
  the phase Review writes that file, and the run reads it.
- **The quality skill of the repository,** by its name and by the path
  of its file. A caller whose repository has a quality tool names it.
- **The path of the quality file.**
- **A scratch directory for the quality helper.**

The last three belong together: a caller names all of them or none.
It names both paths outside the working tree, at a place its quality
tool can read.

A missing optional input is written as `none`.

The phase Brief starts on the work branch. A caller that loads this
skill earlier switches the branch before that phase.

## Rules of a run

The text under `## Work scope`, the sections `## Prepare the task`,
`## Briefing` and `## Result report`, and the sections under
`## Log sections` are copied from the interactive skills, which a
person drives. The text under `## The findings file` is copied from
the file that the skill of the reviewer includes as well, and the text
under `## The quality file` from the file that a skill of a quality
helper includes as well. They are the included sections. Read them by
these rules:

- **Nobody answers.** A run shows no question and no approval wait.
- **Decide and record.** Where an included section offers a choice or
  gives a recommendation, take the option you would recommend and
  record it under `Own decisions`.
- **Inputs come from the prompt.** This skill reads no skill
  arguments.
- **The plan block is the whole task.** The run fetches no issue, no
  comment and no linked page, and it follows no link of the plan.
- **The history may hold one commit.** The workspace of a run can be a
  clone of depth 1. A task is closed when its log is tracked. Where an
  included step reads `git log`, take what it shows as context and
  conclude nothing from a commit you do not see.
- **Home mode only.** A mode other than home stops the run. Sentences
  about casefile mode in included sections do not apply.
- **Checks are the caller's.** A run does not run `casefile check`,
  and its log does not name that command, not as "not run" either.
  Sentences about it in included sections do not apply.
- **Slash commands name the interactive counterparts.** `/start-task`,
  `/wrap-up`, `/commit` and `/review` in included sections are the
  skills of a session with a person; a run invokes none of them. What
  an included section sends to the `Key Decisions` or the
  `Plan deviations` of `/wrap-up` goes under `Own decisions`.
- **The reader is whoever reads the log.** Where an included section
  names the user as the reader of a briefing or a report, write for
  that reader.
- **The log of a run holds its runtime model in the briefing.** It
  has no `Runtime model` section. Where an included section names
  that section of a log, a run reads in the log of a run the diagram
  of `Result` where `Result` holds one, and otherwise the diagram of
  `Briefing`. In the log of a session with a person it reads the
  section `Runtime model`.
- **One phase at a time.** A phase is finished, and the results of its
  calls are read, before the first call of the next phase. A step of
  the caller between two phases is such a boundary as well: its result
  is read before the run goes on. The two steps of the caller inside
  the phase Review are boundaries of the same kind: the start of the
  reviewer and the gate after a round. So are the two steps of the
  caller inside the phase Quality: the start of the quality helper and
  the gate after the fixes. No call of a later phase is sent together
  with a call of an earlier one, and no shell command holds steps of
  two phases. A gate runs in a shell command of its own, in a turn
  without a call that writes a file or commits.
- **A stop ends the run.** `## What stops a run` lists the stops, and
  `## Blocked path` says how a stopped run ends: without a commit and
  with a report.

## Work scope

{{ include tools/work-scope.canon.md }}

## Phases

Six phases, in this order: Brief, Implement, Log, Review, Quality and
Commit. Their names are fixed, so that a caller can refer to them: a
caller may place steps of its own between two phases, such as its gate
between Implement and Log, and two steps inside the phase Review and
two inside the phase Quality are the caller's.

1. **Brief.**
   - Resolve the roots. If `mode` is not `home`, stop.
   - Stop when the prompt names no task number, or when
     `docs/work/<scope>/plan.md` or the block of the task is missing.
   - Run `git ls-files 'docs/work/<scope>/task-log/task-<N>-*.md'`. A
     path in its output is the tracked log of a closed task: stop. A
     directory listing does not answer that.
   - Run
     `git ls-files --others 'docs/work/<scope>/task-log/task-<N>-*.md'`.
     It prints the untracked logs of the task. Several stop the run.
     One is the leftover of an unfinished run: remove that file.
   - Follow steps 1 to 4 of `## Prepare the task`.
   - Where the task block names an earlier task, in `Depends on` or in
     an instruction, read the log of that task as well as the log of
     the direct predecessor.
   - Where the task block names an `XC` ID, read the item of that ID
     in the plan-end `Cross-Cutting Acceptance` section, and nothing
     else of that section: `grep -n 'XC-<NN>' <plan-file>` prints it.
     Step 4 needs its text for the test plan.
   - The task block is the coarse direction: locate the code before
     the briefing. Then list the files the change touches and check
     each one against the Key Locations of the block. A file on the
     list that the block does not name, and a named location that
     lies elsewhere, are no stop, against what step 4 says for a
     session with a person. Each one becomes an own decision of the
     form "plan said → found", such as "Key Locations name
     `card.component.ts` → the change also touches its template
     `card.component.html`". A location that fans out past the size
     limit of step 4 stays a stop.
   - Name the parts the change passes through, and go through the
     three cases of the bullet "Runtime model" of `## Briefing` with
     them. Where the task changes what the diagram of an earlier log
     shows, the case of that diagram holds, in however few parts the
     task changes it: the test is whether a participant, a message or
     a state of that diagram differs after the task. Where a case
     holds, the briefing gets the diagram; where none holds, it gets
     the sentence that `## Task log` gives for a briefing without a
     diagram.
   - Run `mkdir -p docs/work/<scope>/task-log`, in a call of its own.
     It creates the directory of the log where it is missing: a plan
     that reached its branch without a plan run brings none. Read the
     result of the command before the call that writes the log.
   - Then write the log file: the front matter fields `stage`, `task`
     and `run`, the title, the section `Briefing`, and the section
     `Own decisions` with the differences from the Key Locations
     first and the choices taken so far after them. The file of this
     phase ends after `Own decisions`: no later section, and neither
     `gate` nor `outcome`, not as placeholders either. No code changes
     before that.
   - Close the phase with `git status --short`. Its output lists the
     log and no other file of the task.
2. **Implement.**
   - Make the smallest change that fulfils the task block, with a test
     where the task changes behavior.
   - Where the caller has a gate, that gate is the verification of the
     run. `Test Evidence` holds its verdict line, a quick functional
     check whose command the gate runs counts as run by the gate, and
     the run reports no command the gate ran as its own.
   - Without a gate, run the task-local verification yourself.
3. **Log.** Append the further own decisions, write `Result` and the
   four sections under `## Log sections`, and complete the front
   matter with `gate` and `outcome`. The file of this phase holds
   none of the headings `### Review findings`, `### Quality result`
   and `### Quality findings`, not as placeholders either: the phase
   Review writes the first, and the phase Quality the other two.
4. **Review.** Every run reviews: a reviewer, a helper with a fresh
   context that follows the skill `task-review`, reads the change
   once its log is complete and before it is committed. How a helper
   is started is the caller's. The steps, in this order:
   1. Run `git status --short` and bring `Files Modified` in line with
      it, by the rule of the phase Commit. The log then names every
      file of the change.
   2. Remove a file that already lies at the path of the findings
      file.
   3. Have the caller start the reviewer. The prompt to it holds these
      four things, and nothing of what the run thinks of its change:
      - the skill `task-review`, by its name and by the path of its
        file, which the caller knows;
      - the change: the files that `Files Modified` lists. For a file
        marked `modified` or `deleted`, `git diff HEAD -- <path>`
        prints the change. A file marked `new` is untracked, and its
        whole content is the change;
      - the path of the log;
      - the path of the findings file.
   4. Read the findings file. Take no finding from the answer of the
      reviewer. A path without a file, or a file that does not end
      with the line `findings: <n>`, is a review without a findings
      file: stop.
   5. Sort every finding by the table of `## Sorting the findings`.
   6. Make the rounds of corrections, as that section says.
   7. Bring the log in line, as `## Task log` says for this phase.
5. **Quality.** A quality helper, a helper with a fresh context that
   follows the quality skill the caller names, has the quality tool of
   the repository measure the change once the corrections of the
   review have settled and before the commit. How a helper is started
   is the caller's, and the run calls no quality tool itself. The
   steps, in this order:
   1. Where the caller names no quality skill: write the section
      `Quality result` with the one line
      `none: the caller names no quality skill`, and go on with the
      phase Commit.
   2. Remove a file that already lies at the path of the quality file.
   3. Have the caller start the quality helper. The prompt to it holds
      these four things, and nothing of what the run thinks of its
      change:
      - the quality skill, by its name and by the path of its file;
      - the files to measure: the files that `Files Modified` lists as
        `new` or `modified`, without the task log and without the
        improvements register. `git show HEAD:<path>` prints the base
        of a file marked `modified`; a file marked `new` has no base;
      - the scratch directory;
      - the path of the quality file.
   4. Read the quality file. Take nothing from the answer of the
      helper. A file that ends with the line `tool: failed` is a
      quality tool that cannot be called: stop. A path without a file,
      or a file that ends with neither `findings: <n>` nor
      `tool: failed`, is a measurement without a quality file: stop.
   5. Decide every finding by the table of `## The quality findings`.
   6. Make the fixes, the verification and the second measurement, as
      that section says.
   7. Write the entries of the register, as that section says.
   8. Bring the log in line, as `## Task log` says for this phase.
6. **Commit.**
   - Compare `git status --short` with `Files Modified`. A changed
     file that belongs to the task is added to the log. Any other
     changed file stays unstaged and is not reverted. A listed file
     without a change is removed from the list.
   - Stage the log and every listed file by explicit path. Never
     `git add -A`, `git add .` or `git commit -a`.
   - Subject `task-<N>: <title>`, at most 72 characters; shorten the
     title where the subject would be longer. A body only when
     `Acceptance Coverage` holds an entry other than `passed`, as
     lines of this form:

     ```
     Covers T{N}-AC-01..05
     Partial T{N}-AC-06: <reason>
     Defers T{N}-AC-07 -> Task M
     ```
   - No push and no amend. The final message names the commit and the
     log.

## Sorting the findings

The phase Review sorts every finding of the findings file by the first
row of this table that fits:

| Row | Finding | The run |
|---|---|---|
| 1 | Its claim does not hold: the code at the named place does not do what the finding says | declines it, with what the code shows |
| 2 | Its fix would deviate from the plan block, or its `benefit` is `high` and its `cost` is `large` | lists it as open |
| 3 | Its `reach` is `reachable`, and its `benefit` is `high` or it is `inside` with a `cost` of `small` | fixes it |
| 4 | Any other | declines it, with the reason |

- The four values are those of the findings file; the run does not
  rate again.
- A value outside its set counts as the cautious one: a `reach` other
  than `reachable` as `theoretical`, a `benefit` other than `high` as
  `low`, a `cost` other than `small` as `large`, an `inside` other
  than `yes` as `no`.
- Whether a fix would deviate from the plan block is the judgment of
  the run: the fix would go against an instruction or a criterion of
  the block.

**Rounds.** A round is one pass of corrections: the run fixes every
finding of row 3, each by the smallest change that removes it and with
a test where it changes behavior, and then the verification runs: the
caller's gate or, without one, the task-local verification.

- Without a finding to fix there is no round and no further
  verification.
- Where a fix turns out to be large, the run takes it back and sorts
  the finding again with `cost: large`.
- A second round follows only when the verification after the first
  is not green: the run repairs the fix that broke it, or takes that
  fix back, and the verification runs again. A finding that is still
  to fix after the second round is listed as open.
- There is no third round, and the reviewer is called once, before
  the first.
- After the last verification the phase Review changes no file but
  the log.

## The quality findings

The phase Quality decides every finding of the quality file by its
class:

| Class | The run |
|---|---|
| `introduced` or `worsened` | fixes it, or accepts it with a concrete reason |
| `existed` | adds it to the improvements register and leaves its code untouched |

- The classes are those of the quality file; the run does not class
  again, and it does not check a class against its diff. A class
  outside its set counts as `introduced`, so that the run looks at the
  finding.
- A fix is the default, also for a function that the task did not set
  out to change. It changes structure and no behavior: it moves or
  splits code inside the files of the change, the tests stay as they
  are, and no interface that other files use changes.
- A `worsened` finding needs no more than its value at the base.
- The run accepts a finding where the smallest fix would need more
  than a fix may change, or would go against an instruction or a
  criterion of the plan block. The reason says which of the two holds
  and what the fix would take. "Out of scope" alone is no reason, and
  neither is that the change did not touch the code of the finding.

**Fixes and the second measurement.** A run makes one round of fixes
and at most two measurements.

- Without a finding to fix there is no verification and no second
  measurement: the first measurement is the last.
- After the fixes the verification runs: the caller's gate or, without
  one, the task-local verification. Where it is not green, the run
  repairs the fix that broke it or takes that fix back, and the
  verification runs once more. A verification that is still not green
  stops the run.
- Then the run removes the quality file, and the caller starts the
  quality helper again, with the same four things in its prompt. The
  run reads the new file as it read the first.
- A finding that the second measurement still classes as `introduced`
  or `worsened` is accepted, with a reason that names the fix that did
  not remove it. One the run had accepted keeps its reason, and one
  that only the second measurement holds is accepted with a reason
  that names the fix that brought it.
- A `worsened` finding that was fixed stands there as `existed`: its
  entry stays `fixed`, and it gets a line in the register.
- There is no second round of fixes and no third measurement. After
  the last measurement the run changes no file but the log and the
  register.

**The improvements register** is the file `improvements.md` in the doc
root that `casefile root -v` reports.

- An `existed` finding gets one line in the entry format of the
  register, appended to it:

  ```
  - [ ] `<path>`, `<function>`: <category>, <what the tool reported>; measured before the change of the task — from task <N>, scope <scope> · source: <name of the quality skill>
  ```

  A finding of a file as a whole names no function.
- `grep -n '<path>' <register>` prints the entries of a file. A
  finding that the register already holds for the same file, function
  and category adds no line.
- A missing register is created with the heading
  `# Improvements register`.
- With a new line the register is a file of the task:
  `Files Modified` lists it, and the commit holds it.

## What stops a run

Every stop of a run, in this one list:

- The roots do not resolve, or the mode is not `home`.
- The prompt names no task number, or the plan or the block of the
  task is missing.
- The task is closed, or it has several logs.
- The task block lacks a requirement that only the spec or another
  task holds.
- The task block contradicts the code: it requires something the code
  rules out, or it builds on something that does not exist and that
  the task does not create.
- The task grows past about ten files, or its runtime model needs more
  than one diagram.
- A third deviation from what the instructions or the acceptance of
  the block call for, before the first code change. Deviations are
  counted as step 4 counts plan amendments; a location found elsewhere
  does not count.
- No concrete output would prove that the task worked.
- A criterion stays `skipped` without a deliberate scope decision.
- The review leaves no findings file: after the answer of the
  reviewer the path holds no file, or a file that does not end with
  the line `findings: <n>`.
- The verification is not green after the second round of
  corrections.
- The quality tool cannot be called: the quality file ends with the
  line `tool: failed`.
- A measurement leaves no quality file: after the answer of the
  quality helper the path holds no file, or a file that ends with
  neither `findings: <n>` nor `tool: failed`.
- The verification is not green after the repair of a fix of the
  phase Quality.
- The caller stops the run, between two phases or at one of its steps
  inside the phase Review or the phase Quality: such as after a gate
  that is not green twice, or with a reviewer or a quality helper that
  cannot be started.

No stop:

- Key Locations that are incomplete or lie elsewhere. The phase Brief
  records each difference as an own decision.
- A quick functional check that needs a person.
  `## Where the included sections expect a person` says what the run
  does instead.

## Blocked path

A stopped run makes no commit, stages nothing, leaves `plan.md`
untouched and reverts no change it made. It writes the blocked report
once. The report goes in full to the channel the caller names for it,
and it is the final message of a run whose caller names none. A run
that has sent the report to a channel may end with a short final
message that names the channel. The report has three parts:

1. **Reason.** One sentence: the task, and the stop of
   `## What stops a run` that ended the run.
2. **Evidence,** by the kind of stop:
   - *Plan and code:* "plan block says → code shows", with paths.
   - *The caller:* the caller's lines verbatim, such as the verdict
     lines that were not green, and what the run changed between
     them. Each verdict is a line of its own, also where two verdicts
     read the same.
   - *The first checks of the phase Brief:* the path or the output
     that shows the stop, such as the path of the tracked log.
   - *A review without a findings file:* the path of the findings
     file, and the answer of the reviewer verbatim.
   - *A quality tool that cannot be called:* the path of the quality
     file, and its section `## Failed call` verbatim.
   - *A measurement without a quality file:* the path of the quality
     file, and the answer of the quality helper verbatim.
3. **Proposal.** Where a changed plan lets the task finish: the plan
   change as task blocks, either the changed block of the task or the
   blocks `N.1`, `N.2` that split it. Otherwise one sentence on what
   stands in the way. For a plan change:
   - Each block is complete and stands by itself: the heading of the
     task and every part of a task entry in the layout of the plan,
     which are `Depends on` where the task has one, Instructions,
     Acceptance with its IDs, Quick functional check, Key Locations
     and Key Discoveries.
   - No block refers to the text of the block it replaces, such as
     "same as the current Task 2", and no block leaves a choice open:
     take the option you would recommend.
   - The blocks stand inside one fenced code block, with a fence
     longer than any fence inside them. This holds for the report and
     for the section `### Blocked` of the log.

The log file of the task exists from the end of the phase Brief. A
stop after that ends in the log as well: set `outcome: blocked`, write
`gate` with the last verdict line of the caller or `none`, append the
report as `### Blocked` after the last section the file holds, and
leave the file untracked. A stop of the caller takes this path too,
between two phases as inside the phase Review or the phase Quality. A
stop before the log
exists writes no log: the report stands in the channel of the caller
or in the final message, and nowhere else.

## Where the included sections expect a person

The cases that stop a run:

- **A larger task that needs an acceptance.** Nobody accepts, so the
  run stops.
- **A step that says to stop and propose a split or a plan
  amendment.** The run stops, and the proposal is the third part of
  the blocked report. Key Locations that are incomplete or lie
  elsewhere are the exception: the phase Brief says what a run does
  with them.

The cases that do not stop a run:

- **The blocks above the tasks.** The preamble may hold
  `## Decisions` and `## Open questions`. Both are context of the
  plan, and the task block is written on them. An open question is no
  stop and no choice of the run: the block holds its proposal as an
  instruction. What a run builds on a proposal or on a decision of
  the plan gets no entry under `Own decisions`. `## Comments read` at
  the end of a plan is the memory of the plan runs and no part of a
  task block.
- **More relevant logs than the cap.** The cap holds, and the briefing
  names the unread candidates.
- **A task block without a quick functional check.** The run writes
  one into the briefing.
- **A quick functional check that needs a person, a browser or a
  server someone watches.** The briefing names what the run executes
  instead, and `Result` reports the check of the block as not run,
  with the reason.
- **A line `Visual check` in the task block.** It is the caller's.
  Without a step of the caller for it, the run executes none, starts
  no application and no browser for it, and reports none. Where the
  caller places such a step between the phases Implement and Log,
  `Test Evidence` says in one line what that step found.

## Task log

The file `docs/work/<scope>/task-log/task-{N}-{slug}.md`, with `{slug}`
a short kebab-case description, in this order:

```
---
stage: task
task: 3
run: https://…                 # from the prompt, or none
gate: "FACTORY_GATES: …"       # the caller's verdict line, verbatim, or none
outcome: done                  # done | blocked
---
# Task 3: <title from the plan>

### Briefing
### Own decisions
### Result
### Review findings
### Quality result
### Quality findings
### Files Modified
### Test Evidence
### Acceptance Coverage
### Context for Next Task
```

- **Front matter.** Five flat fields, one line each, valid YAML. The
  phase Brief writes `stage`, `task` and `run`, the phase Log adds
  `gate` and `outcome`. `gate` is written in double quotes, because a
  verdict line contains a colon followed by a space. It holds the
  verdict line of the last gate run, also after a round of corrections
  and after the fixes of the phase Quality. The comments above explain
  the fields and are not part of a log.
- **Briefing.** Written before the first code change and never
  rewritten afterwards. Its content and reading order are those of
  `## Briefing`, with a few short sentences per part. The runtime
  model is one Mermaid diagram, before the code excerpts. A briefing
  without a diagram holds one sentence in its place, and one only: it
  names the parts the change passes through and says that none of the
  three cases holds, such as "The change passes through
  `CardComponent` and `formatDate`: none of the three cases holds."
  Its last line is `Files planned: <n>`, the files the change touches
  without the log.
- **Own decisions.** Numbered entries `D1`, `D2`, …; `none` when there
  is none. An entry is a choice between valid implementations that the
  task block left open and that a reviewer could reasonably have made
  differently, or a deviation from the task block, written as "plan
  said → done → why". A difference between the Key Locations of the
  block and the code is an entry as well, written as "plan said →
  found". Naming and formatting do not count. Decisions taken before
  the first code change come first. An entry written in the phase
  Brief is not rewritten: where the implementation took another way, a
  further entry says so, written as "briefed → done → why".
- **Result.** Its content is that of `## Result report`, with at least
  one excerpt of the code as built. In its file
  count, `briefed` is the number of the briefing's line
  `Files planned`, and neither number counts the log. When the built
  runtime model differs from the diagram of the briefing, `Result`
  shows it as built.
- **Review findings.** The phase Review writes this section once the
  findings file is read, between `Result` and `Files Modified`; before
  that the log holds no such heading. One entry per finding of the
  findings file, in its order and with its ID, also where two findings
  name the same place; `none` when the file holds no finding:

  ```
  - **F1** (fixed) — `src/app/issue.ts:24` — the search matches markup inside a description. Rated: reachable, benefit high, cost small, inside. Fix: the markup is stripped before matching; test in `issue.spec.ts`.
  - **F2** (declined) — `src/app/issue.spec.ts:25` — the test of the board filter lives in the spec of the utils. Rated: reachable, benefit low, cost large, outside. Reason: low benefit for a large fix.
  - **F3** (open) — `src/app/board.ts:80` — … Rated: … Reason: the fix is large and of high benefit.
  ```

  The state is one of `fixed`, `declined` and `open`. An entry holds
  the place and the claim of the finding and its four ratings, then
  what the fix changed or the reason. The ratings stand in the order
  `reach`, `benefit`, `cost` and `inside`, the last one as `inside` or
  `outside`.
- **What the phase Review brings in line.** The section
  `Review findings`; `Result`, `Files Modified`, `Test Evidence` and
  `Acceptance Coverage` where a fix changed what they say; `gate` and
  `Test Evidence` with the verdict line of the last gate run.
  `Briefing` is not rewritten, and `Own decisions` gets a further
  entry where a fix took a choice.
- **Quality result.** The phase Quality writes this section, after
  `Review findings`; before that phase the log holds no such heading.
  One fenced block with the lines of the section `## Results` of the
  last quality file, copied as they stand: per file its path and the
  answer of the tool, or `not measured` with the reason. A run without
  a quality skill writes the line
  `none: the caller names no quality skill` in place of the block.
- **Quality findings.** Written with it, after `Quality result`. One
  entry per finding, with its ID; `none` when no measurement held a
  finding:

  ```
  - **Q1** (fixed) — `src/app/issue.ts:24-44` — Deep, Nested Complexity in `matchIssues`: Nesting depth = 5 conditionals, introduced. Fix: the inner loop is the new function `matchesTerm`; the second measurement holds no finding of the file.
  - **Q2** (accepted) — `src/app/board.ts:80-171` — Large Method in `render`: LoC = 92, before LoC = 75, worsened. Reason: the smallest fix splits a function that three other files call, which changes an interface they use.
  - **Q3** (registered) — `src/app/board.ts:12-60` — Complex Method in `resolveIds`: cc = 16, existed. Register: added.
  ```

  The state is one of `fixed`, `accepted` and `registered`. An entry
  holds the place, what the tool reported and the class, then the fix,
  the reason, or what happened in the register: `added` or
  `already there`. The entries are the findings of the first
  measurement, in its order and with its IDs; a finding that only the
  second measurement holds follows them with the next number. A run
  without a quality skill writes no section `Quality findings`.
- **What the phase Quality brings in line.** The sections
  `Quality result` and `Quality findings`; `Result`, `Files Modified`
  and `Test Evidence` where a fix or the register changed what they
  say; `gate` and `Test Evidence` with the verdict line of the last
  gate run. `Briefing` is not rewritten, and `Own decisions` gets a
  further entry where a fix took a choice.
- **Shared sections.** The four sections under `## Log sections`.
- **Blocked.** Only the log of a stopped run holds `outcome: blocked`
  and a section `### Blocked`; `## Blocked path` says how both are
  written.
- **Not part of this log:** a status in prose, a separate
  `Runtime model` section, files read, a review focus, open issues
  with a promotion rule, the git state, sessions, session markers,
  merge rules.
- **Size.** Orientation: at most 6 KB, without the section
  `Quality result`.

## The findings file

{{ include unattended/findings-file.md }}

## The quality file

{{ include unattended/quality-file.md }}

{{ include skills/start-task/SKILL.md from "## Prepare the task" until "<!-- shared-block-end" }}

## Log sections

The four sections that close a task log, in this order.

{{ include skills/wrap-up/SKILL.md from "### Files Modified" until "<!-- shared-block-end" }}
