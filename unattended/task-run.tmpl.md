---
name: task-run
description: Execute one task of a plan in a run without a human in the
  session, from its briefing through implementation and log to its
  commit. Briefing and result are written into the task log.
---
# Execute a Task in a Run

A run has no human in the session. This skill executes one task of the
plan of the current branch scope, from its briefing to its commit.
Nobody reads the terminal of a run, so the briefing and the result
report stand in the task log.

## Inputs

All come from the prompt:

- **The task number.**
- **The link of the run,** optional.
- **The verdict line of the caller's gate,** optional. A caller with a
  gate runs it between the phases Implement and Log, and the line the
  gate prints is this input.

A missing optional input is written as `none`.

The phase Brief starts on the work branch. A caller that loads this
skill earlier switches the branch before that phase.

## Rules of a run

The text under `## Work scope`, the sections `## Prepare the task`,
`## Briefing` and `## Result report`, and the sections under
`## Log sections` are copied from the interactive skills, which a
person drives. They are the included sections. Read them by these
rules:

- **Nobody answers.** A run shows no question and no approval wait.
- **Decide and record.** Where an included section offers a choice,
  gives a recommendation or expects an acceptance, take the option you
  would recommend and record it under `Own decisions`.
- **Inputs come from the prompt.** This skill reads no skill
  arguments.
- **The plan block is the whole task.** The run fetches no issue, no
  comment and no linked page.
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
- **One phase at a time.** A phase is finished, and the results of its
  calls are read, before the first call of the next phase. A step of
  the caller between two phases is such a boundary as well: its result
  is read before the run goes on. No call of a later phase is sent
  together with a call of an earlier one, and no shell command holds
  steps of two phases. A gate runs in a shell command of its own, in a
  turn without a call that writes a file or commits.
- **A stop ends the run.** No commit, nothing staged, and the final
  message says why.

## Work scope

{{ include tools/work-scope.canon.md }}

## Phases

Four phases, in this order. Their names are fixed, so that a caller can
refer to them: a caller may place steps of its own between two phases,
such as its gate between Implement and Log.

1. **Brief.**
   - Resolve the roots. If `mode` is not `home`, stop.
   - Stop when the prompt names no task number, when
     `docs/work/<scope>/plan.md` or the block of the task is missing,
     or when the task is closed. Run
     `git ls-files 'docs/work/<scope>/task-log/task-<N>-*.md'`: a path
     in its output is the tracked log of a closed task. A directory
     listing does not answer that.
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
   - Add or extend a test first where the task changes behavior, then
     make the smallest change that fulfils the task block.
   - Where the caller has a gate, that gate is the verification of the
     run. `Test Evidence` holds its verdict line, a quick functional
     check whose command the gate runs counts as run by the gate, and
     the run reports no command the gate ran as its own.
   - Without a gate, run the task-local verification yourself.
3. **Log.** Append the further own decisions, write `Result` and the
   four sections under `## Log sections`, and complete the front
   matter with `gate` and `outcome`.
4. **Commit.**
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

## Where the included sections expect a person

For the cases that do not stop a run:

- **More relevant logs than the cap.** The cap holds, and the briefing
  names the unread candidates.
- **A task block without a quick functional check.** The run writes
  one into the briefing.
- **A quick functional check that needs a person, a browser or a
  server someone watches.** The briefing names what the run executes
  instead, and `Result` reports the check of the block as not run,
  with the reason.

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
### Files Modified
### Test Evidence
### Acceptance Coverage
### Context for Next Task
```

- **Front matter.** Five flat fields, one line each, valid YAML. The
  phase Brief writes `stage`, `task` and `run`, the phase Log adds
  `gate` and `outcome`. `gate` is written in double quotes, because a
  verdict line contains a colon followed by a space. The comments
  above explain the fields and are not part of a log.
- **Briefing.** Written before the first code change and never
  rewritten afterwards. Its content and reading order are those of
  `## Briefing`, with a few short sentences per part and a runtime
  model as Mermaid. Its last line is `Files planned: <n>`, the files
  the change touches without the log.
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
- **Shared sections.** The four sections under `## Log sections`.
- **Not part of this log:** a status in prose, a separate
  `Runtime model` section, files read, a review focus, open issues
  with a promotion rule, the git state, sessions, session markers,
  merge rules.
- **Size.** Orientation: at most 6 KB.

{{ include skills/start-task/SKILL.md from "## Prepare the task" until "<!-- shared-block-end" }}

## Log sections

The four sections that close a task log, in this order.

{{ include skills/wrap-up/SKILL.md from "### Files Modified" until "<!-- shared-block-end" }}
