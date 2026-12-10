---
name: plan-run
description: Plan a spec in a run without a human in the session.
  Turns the spec from the prompt into a right-sized, testable task plan
  and writes plan and creation log directly, without presenting a draft.
---
# Plan a Spec in a Run

A run has no human in the session. This skill turns a spec from the
prompt into the task plan of the current branch scope and a creation
log. It presents no draft: it writes both files and ends.

## Inputs

Both come from the prompt:

- **The spec**, as text.
- **A reference to its source** (a path, an issue, a link) for the
  `Spec:` line of the plan.

The caller has switched to the work branch before the run starts.

## Rules of a run

The text under `## Work scope` and the sections from
`## Task-sizing rules` to `## Cross-Cutting Acceptance` are copied from
the interactive skills, which a person drives. They are the included
sections. Read them by these rules:

- **Nobody answers.** A run shows no question and no approval wait.
- **Decide and record.** Where an included section offers a choice,
  gives a recommendation or expects an acceptance, take the option you
  would recommend and record it as an own decision in the creation
  log. An own decision is a choice the run made where the spec or
  these rules left one open.
- **A stop ends the run without a plan.** The run writes no file and
  reports why. Reasons are a missing spec in the prompt, a mode other
  than home, and every stop the Work scope section names.
- **Inputs come from the prompt.** This skill reads no skill
  arguments.
- **Home mode only.** Sentences about casefile mode in included
  sections do not apply.
- **Slash commands name the interactive counterparts.** `/start-task`,
  `/wrap-up`, `/commit` and `/review` in included sections are the
  skills of a session with a person; a run invokes none of them.

## Work scope

{{ include tools/work-scope.canon.md }}

## Phases

1. **Read.**
   - Resolve the roots. If `mode` is not `home`, stop.
   - Read the spec in full; do not plan from a summary. Without a spec
     in the prompt, stop.
   - Check the scope:
     - `test -f docs/work/<scope>/plan.md` — with a plan, this run
       amends it (see Amending); without one, it writes a fresh plan.
     - `git log --format=%s` — each subject that starts with
       `task-<N>:` names a closed task.
     - The highest task number in the plan and in
       `docs/work/<scope>/task-log/`.
2. **Draft.** Cut the spec into tasks by the format rules: the sections
   from `## Task-sizing rules` to `## Cross-Cutting Acceptance` below.
   Resolve every Key Location against the code: each named file exists,
   and each named class, function or symbol is found where claimed. A
   file the task creates is listed as `New: <path>`; check that the
   path is free. This is an existence check; do not read
   implementations. A location that does not resolve is a planning
   bug: find the real one or rewrite the task. A task that fans out
   past about ten files is cut again. The written plan contains only
   resolved locations.
3. **Write.** Write `docs/work/<scope>/plan.md` and the creation log;
   create their directories if they do not exist. End with the list of
   the files written and a subject for the commit,
   `plan: <spec title>`. Do not commit: the caller does.

## Where the format rules expect a person

- **A spec too ambitious for one plan.** Plan the first part that
  stands on its own and name the rest in the creation log.
- **A predecessor scope.** Add a `Predecessor:` line only when the
  spec names the scope.
- **Plan approval.** Where the format rules call a plan approved or
  accepted, a run reads: the plan is written.

## Fresh plan

Without a `plan.md` the run writes a new plan, numbered from 1.

## Amending

With a `plan.md` the run amends it against the spec it was given:

- A task is closed when the branch has a commit whose subject starts
  with `task-<N>:`. The block of a closed task stays byte for byte,
  and its number is never reused.
- An open task may be rewritten, split or removed. A task that keeps
  its goal keeps its number; a removed number leaves a gap.
- A new task takes the next free number, one above the highest number
  in the plan and the task log, or a point number where it has to run
  before an existing open task. Heading order is execution order.
- AC IDs of a kept task and `XC` IDs are append-only.
- The preamble changes only where the changed spec requires it.

## Creation log

One file per scope: `docs/work/<scope>/task-log/docs-plan-creation.md`.
It starts with the title `# docs-plan-creation`. Each plan run appends
one entry, a `##` section with the heading `## <YYYY-MM-DD>: created`
or `## <YYYY-MM-DD>: amended`. The entry holds:

- the link of the run, when the prompt names one;
- the own decisions of this run: what the spec left open and what was
  chosen, and the parts of the spec that were not planned and why;
- for an amendment, one line per task that was kept as closed,
  changed, added or removed.

{{ include skills/plan/SKILL.md from "## Task-sizing rules" until "<!-- shared-block-end" }}

## Flexibility clause (include verbatim in the plan)

> The executing agent may adjust scope and ordering based on more
> up-to-date context discovered during implementation, as long as
> each task still satisfies the sizing rules of the plan. Every
> adjustment is recorded in the task log as an own decision.
>
> A task is closed by one commit with the subject `task-<N>: <title>`.
> It holds the code of the task and its log
> `docs/work/<scope>/task-log/task-{N}-{slug}.md`, where `<scope>` is
> derived from the current git branch. A task that cannot be finished
> gets no commit; its run reports why and proposes a changed plan.

The clause stands in the preamble of the plan. Every task run reads
the preamble, so the clause tells it how a task is closed.
