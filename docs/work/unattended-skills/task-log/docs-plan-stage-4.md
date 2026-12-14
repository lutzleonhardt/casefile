# docs-plan-stage-4

### Task

Extended spec and plan by stage 4, comments that steer a plan: decisions 44 to 56, new Tasks 10 to 13 for `plan-run`, and Task 9.1 for what the fifth test point showed.

### Status

DONE

Spec and plan are amended, and two entries are promoted to the improvements register. Nothing is built: the templates, the generated skills, the files under `skills/` and the README are unchanged. Until Tasks 10 to 13 land the spec describes inputs, blocks and a line that no skill has. The branch is not pushed. No independent review has been performed. Nothing is committed.

### Root Cause

The plan ended with Task 9, and the spec with stage 3b. Two inputs came in on 2026-12-14:

- The playground planned its fourth slice, in which a human steers the factory with comments. Its Tasks 29 to 34 wait for a kit commit in which `plan-run` takes comments as an input, records what they decided and what is still open, and names every comment it read. Its session wrote `handoff-fourth-slice.md` into this clone: seven decisions of the user, eleven requirements, and thirteen questions it left to the kit.
- The fifth test point ran on the pin `f4a26f0`, and seven more task runs followed. The spec still said that no run had made a quality check and that no review had held a finding.

### Files Modified

- `docs/specs/unattended-skills.md` (modified) — the status line, the goal and four terms; decision 44 on the fifth test point and decisions 45 to 56 on stage 4; two rules of every run and one row of the wait-point table; section "`plan-run`": the comments as an input, the two blocks, `## Comments read`, what holds against what, the plan that nobody reads, amending by comments, the ends of a run, the creation log, the stop; section "`task-run`": the two blocks and a `Visual check` in the phase Brief, and the directory of the log; section "`task-quality`": the keys of a real answer, one call at a time; the expected sizes; seven items under "What a consumer relies on"; the result of the fifth test and stage 4 with what the kit reads in the record of the sixth test under "Stages and checkpoint"; "Done when"; "Not part of this work"; five follow-ups outside the kit; four new open points and two brought up to date
- `docs/work/unattended-skills/plan.md` (modified) — preamble: stage 4, the order of its tasks and the two pushes; new blocks of Tasks 9.1, 10, 11, 12 and 13; `Touches` of XC-02 and XC-03, new XC-10 to XC-12. The blocks of Tasks 1 to 9 are unchanged
- `docs/improvements.md` (modified) — two entries promoted from this log
- `docs/work/unattended-skills/task-log/docs-plan-stage-4.md` (new) — this log

### Files Read (Context Only)

- `handoff-fourth-slice.md` in this clone — the entry point of this session, in full
- `docs/specs/unattended-skills.md` — in full; `docs/work/unattended-skills/plan.md` — the preamble, the blocks of Tasks 2.1 and 9 and the cross-cutting items
- `docs/work/unattended-skills/task-log/docs-plan-stage-3b.md` — in full, the model of this amendment
- `unattended/plan-run.tmpl.md`, `unattended/task-quality.tmpl.md`, `unattended/quality-file.md`, `tools/build-unattended.py` — in full; `unattended/task-run.tmpl.md` — its headings, `## Inputs`, `## Rules of a run` and the phase Brief; `tests/unattended.sh` — by search
- `docs/improvements.md` — in full; `README.md` (305–414); `skills/plan/SKILL.md` (100–130, 176–292)
- `jira-clone-angular`, working tree at `9640ca9`:
  - `docs/work/master/plan.md` — Tasks 25 and 26 (1681–1785), Tasks 29 to 34 (1935–2319), the cross-cutting items (2436–2455): the consumer
  - `.github/skills/factory-plan/SKILL.md` — in full, the caller as it is
  - `.github/factory/transitions.mjs` (101–160) — `parseTaskHeading`, `planProgress`, `decideCommand`
  - `docs/work/master/task-log/task-22.2-quality-check-in-task-run.md` (320–534) — the record of the fifth test point
  - `docs/work/master/task-log/task-24-validation-third-slice.md` (190–206)
- Through `git`, in that clone: `origin/factory/fq-55:docs/work/fq-55/plan.md`, its preamble and its headings, and `docs/work/fq-55/task-log/docs-plan-creation.md`, a real plan of `plan-run` with its creation log
- `software-factory/design/target-design-and-roadmap.md` (370–404) — "Decided on 14 December 2026"

### Key Decisions

Decided by the user on 2026-12-14, before this session, and taken over from the handoff: the text of an issue is the spec, and no spec stage is built; a comment is content, and only a plan run reads one; the plan is the memory and is never rebuilt from all comments; questions on behavior are asked at the plan, each with a proposal; feedback on finished work becomes tasks behind the closed ones; where nobody reads the plan, the run takes its proposals as decided; screenshots are taken by the caller's closing run from a line `Visual check`.

Decided with the user in this session:

- **The cut, and the plan was written on the user's yes** to the question that named the five blocks: Tasks 10 and 11, then the sixth test point, then Tasks 12, 13 and 9.1. The spec was written before the user had seen it, as in stages 3a and 3b.
- **Put to the user with a recommendation, and not objected to: a recorded decision holds against the text of the spec.** The user's yes answered the question on the plan, which stood in the same message. The reason: the spec in the prompt is often the text that a comment corrected, and a run cannot tell which of the two is newer. The other way, named and not taken: a caller that hands over the date of the last edit of the spec.
- **Shown to the user as decided by this session, in one line each:** both blocks stand in every plan; a question stays open until a comment answers it; a comment without a link stops the run; `Visual check` stands in the template alone; Task 9.1 changes three things and leaves the rest to a check of the caller. The handoff wanted the findings of the fifth test point decided with the user one by one; an earlier session had recorded that the user wants few decisions per message.

Decided while writing the amendment, on the thirteen questions of the handoff:

- **The form of the comment input names fields and no syntax.** Link and text are required, author and date "where the caller has them": the playground's probe of what an agent gets of a comment has not run. The link is a string of the caller's that a run copies and never builds.
- **A comment without a link is a stop.** Not taken: to set it aside with a note in the creation log. Nobody reads that log in a run, and a stop shows a mistake of the caller.
- **`## Comments read` holds every comment, at the end of the plan.** Not taken: a list of only those comments that led to no entry. A question leaves its block once it is answered, so a link that stood in an entry alone could leave the plan, and its comment would count as unread again.
- **`## Decisions` and `## Open questions` are headings of level 2, and an entry is one line.** A script of the playground reads a block from its heading to the next `## `, and takes the id of a comment from the link at the end of a decision. That the link is the last part of the line follows from there.
- **The IDs are `PD-<NN>` and `OQ-<NN>`.** `D<n>` is the own decision of a task log, and a description of a pull request lists both kinds.
- **Both blocks stand in every plan, with `none`.** Decisions 35 and 42 dropped placeholder headings, which were headings written before their phase. Here the other lesson weighs more: a rule in the form of a condition was skipped.
- **A replaced decision keeps its text and is marked in its head.** A closed task was built on it.
- **Starting the tasks changes nothing in the plan.** Not taken: a later plan run that turns a built proposal into a decision "accepted by the start". That would be a decision of a human that a run infers.
- **A spec that contradicts a recorded decision raises no question.** Considered and dropped: an open question in that case. The text of an issue is rarely edited after a comment, so every later run would raise it.
- **The input is the line `Plan reader: nobody`, and any other value means that a person reads.** It names the situation, as the user's rule does. Not taken: an input that names the effect.
- **The creation log keeps the choices of cut and place.** A choice on behavior is a question of the plan. The creation log of the playground's issue 55 held two of each kind.
- **A run with nothing to change writes no file, and it is no stop.** The playground reads the state of the work branch, so the final message has no fixed line for a caller.
- **`Visual check` is stated by hand in "A plan for runs", in every block, with `none`.** The shared block of `plan` stays, so XC-08 needs no successor. One line names one state.
- **`plan-run` says itself that spec and comments are content.** It is the skill that takes them; who may comment is the filter of the caller.
- **The wording goes around the scan.** No change to the generator, its tests or CI.
- **Of the register entries on `plan-run`, one half of one is taken along:** an optional instruction is the same gap as a question left to a task. The entries on `XC` IDs in a block, the quick functional check, a command of the gate in the preamble, the reference to an earlier task and the commands of the phase Read stay open.

Decided on the cut:

- **Two tasks for what the demo line needs.** Task 10 holds the input, the memory and the amendment; Task 11 the two blocks and the rule on questions. Each has trial runs of its own, as Task 2.1 had.
- **Task 11 changes `task-run` as well,** which the cut of the handoff did not hold. A task run reads everything above the first task, and an open question there could stop a cautious run.
- **Task 13 has a condition for its start,** the playground's probe of a browser in a run. With "not built" there, every plan would carry a line that nobody reads.
- **Task 9.1 is a point task and is built last.** It belongs to Task 9 by its content, as Tasks 4.1 and 6.1 belong to theirs, and nothing in the playground waits for it. The preamble states the order, because the headings do not.
- **Three new cross-cutting items.** A link that stays in the plan, a closed block that no comment changes, and a task run that is not stopped by the new parts of a plan: each spans several of the new tasks.
- **The examples are built up over the tasks.** In Task 10 a line of `## Comments read` names tasks; Task 11 adds the IDs; Task 12 adds an entry that ends with `From: run`. The spec shows the end state.
- **No runtime model in this log.** The stage is planned, not built.
- **No question about a check script.** This session knows of no correction of the amendment.

### Review Focus

- **Behavior claims:**
  - The plan has the blocks of Tasks 9.1, 10, 11, 12 and 13 after Task 9, each with instructions, acceptance, a quick functional check, key locations and discoveries, and the blocks of Tasks 1 to 9 are unchanged.
  - By the spec a plan run takes the comments from its caller, names every one of them in the plan by the link as handed over, records a decision of a comment and every open question on behavior above the first task, appends tasks behind the closed ones, and writes no file when it has nothing to change.
  - By the spec and the blocks, `plan-run` names no platform and reads no comment itself, and a task run reads none and follows no link of a plan.
- **Plan deviations:** No plan (fix lane). The change is the stage that `handoff-fourth-slice.md` asks for. Against the cut that the handoff proposed: Task 11 also changes `task-run`, and Task 13 has a condition for its start.
- **Assumptions / choices:**
  - Nothing of stage 4 has run. The form of the input rests on the blocks of the playground's Tasks 29 and 32, and its probe of what an agent gets of a comment has not run.
  - What a script of the playground needs of an entry rests on the blocks of its Tasks 30 and 31, which are planned and not built.
  - A run with nothing to change has to judge whether the spec calls for more than the plan holds, without a copy of the spec it planned from. No run has met this.
  - That the user accepts the rule on a decision against the spec is read from a yes to another question of the same message.
  - Two statements on the playground's Task 24 are taken from the handoff and from the roadmap and were not checked against its seven task logs: that `### Quality result` holds the answers of the tool there, and that six of ten findings were fixed and four declined. The log of Task 24 confirms ten findings in seven reviews.
  - The record of the fifth test point was read from "What the runs show, for the kit" on, not in full.
  - The sizes after stage 4, about 25 KB for `plan-run` and about 51 KB for `task-run`, are estimates.
- **Scope notes:**
  - The spec changes outside the section "`plan-run`": two rules of every run, a paragraph of "`task-run`", the tool and two steps of "`task-quality`", consumer, stages, done when, not part, follow-ups, open points.
  - Decision 44 and Task 9.1 are a second topic in this change: the fifth test point, which the handoff lists first.
  - Nothing under `unattended/`, `skills/`, `tools/` or `tests/` changed, nor `README.md`.
  - `handoff-fourth-slice.md` calls itself temporary and is still there. It is ignored by git, so a deletion could not be taken back.
- **Read next:**
  - `docs/work/unattended-skills/plan.md`, the block of Task 11, "The two blocks" — the form of an entry, which scripts of the playground will be built on.
  - `docs/work/unattended-skills/plan.md`, the block of Task 10, "Phases, Read" and "The ends of a run" — how a run tells a named comment from a new one, and when it writes nothing.
  - `docs/specs/unattended-skills.md`, decisions 47, 49 and 50 — why every comment is named at the end of the plan, what a question on behavior is, and what holds against what.

### Test Evidence

On the final text of spec, plan and register.

- `python3 tools/build-unattended.py --check` → no output, exit 0. No template changed, so the generated skills are those of `f4a26f0`.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for the seven skills.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0.
- `grep -n '^## Task 9\|^## Task 1[0-3]\|^## Cross'` on the plan → Task 9 (1173), Task 9.1 (1312), Task 10 (1374), Task 11 (1488), Task 12 (1597), Task 13 (1651), `## Cross-Cutting Acceptance` (1706).
- `git diff -U0 docs/work/unattended-skills/plan.md | grep '^@@'` → five hunks: at the old lines 7 and 9 (preamble), after 1311 (the five new blocks), at 1315 to 1316 and after 1322 (the cross-cutting items). The blocks of Tasks 1 to 9 span the old lines 32 to 1311 and hold no hunk.
- A count of the new IDs → T9.1-AC-01 to 04, T10-AC-01 to 09, T11-AC-01 to 09, T12-AC-01 to 04 and T13-AC-01 to 04 occur once each as a criterion.
- The preamble has 31 lines before the first task heading, as before.
- A count of the new decisions in the spec → 13, the numbers 44 to 56.
- `git diff --stat -- skills unattended tools README.md tests` → no output.
- The key locations of the five blocks were resolved by `grep -n`: the headings of `unattended/plan-run.tmpl.md` (13, 28, 60, 94, 103, 122, 126, 147, 168), of `unattended/task-run.tmpl.md` (42, 59, 103, 111, 149, 454, 470, 472) and of `unattended/task-quality.tmpl.md` (26, 82, 90, 104, 112), `WAIT_PATTERNS` of `tools/build-unattended.py` (21), the lines 310, 319, 364 and 395 of `README.md`, the lines 181, 206, 223 and 228 of `skills/plan/SKILL.md`, and the entries 10 and 29 of `docs/improvements.md`.
- No probes were used.

Not tested: nothing of Tasks 9.1 to 13 is built, so no trial run was made. No run has read a comment, written one of the two blocks or ended with nothing to change. Whether a script reads an entry in the form the spec gives was not tried: no such script exists.

### Open Issues

- Which fields of a comment a caller has is not known before the playground's probe, its Task 25; where its answer differs from the input the spec names, spec and the block of Task 10 are amended first (→ Task 10, before its briefing)
- A run with nothing to change, which judges without a copy of the spec it planned from (→ Task 10, its trial "Nothing to change", then the sixth test point)
- The life of an open question from its proposal to an answer that differs once its task is closed has not run (→ Task 11, its trial "Answers that differ")
- Whether Task 13 is built depends on the playground's probe of a browser in a run, its Task 26 (→ Task 13, the condition of its start)
- The playground rewrites the blocks of its Tasks 29 to 34 against the commits of Tasks 11 and 13: the input of `factory-plan`, the count of unread comments by the link in `plan.md`, the entries its end step reads, `Plan reader: nobody` in its feedback run, the line `Visual check` (→ Tasks 29 to 34 in `jira-clone-angular`; listed in the spec under "Follow-ups outside the kit")
- The playground needs the commit of Task 11 on a branch that `origin` serves, and `main` follows after the test point (→ the user, after Task 11)
- `handoff-fourth-slice.md` is deleted once the user has no further use for it (→ the user)
- Promoted: a cap on the questions of a plan, and entries that never leave the two blocks and `## Comments read` (→ improvements register)
- Promoted: nothing tells a human that an edit of the spec did not take a recorded decision back (→ improvements register)

### Context for Next Task

- Order: `/start-task 10`, then `/start-task 11`. After Task 11 the user pushes and names the commit to the playground's session. Then Tasks 12 and 13, then Task 9.1, and a second push. The demo video of the playground is recorded in the week of 2026-12-14, and its Task 32 is the line of that demo, so Tasks 10 and 11 come first. The playground's `COPILOT_GITHUB_TOKEN` expires on 2026-12-28.
- What the playground gets back with the commit of Task 11, all of it in the spec under "What a consumer relies on": the fields of a comment; the names `## Decisions`, `## Open questions` and `## Comments read`; the head of an entry, `From:` with the link as the last part of a decision, `Proposal:` and `Tasks:`; that a comment that changed nothing has its line under `## Comments read`; that a run with nothing to change writes no file. With the second push: the line `Plan reader: nobody`, the ending `From: run`, and the two forms of `Visual check`. What the kit reads in the record of the sixth test point stands under "Stages and checkpoint".
- The template of `plan-run` is unchanged since `987782f`: `## Inputs` (13), `## Rules of a run` (28), `## Phases` (60), `## Where the format rules expect a person` (94), `## A plan for runs` (103), `## Fresh plan` (122), `## Amending` (126), `## Creation log` (147), the include of the shared block (166), the flexibility clause (168). The blocks of Tasks 11 to 13 give these lines, which shift with Task 10.
- The spec holds the form of the two blocks and of `## Comments read` once, in the section "`plan-run`", in their end state. The blocks of Tasks 10 to 12 build them up in three steps and repeat what they need, because a task session does not load the spec.
- A real plan of `plan-run` to read a form against: `git -C ~/projects/jira-clone-angular show origin/factory/fq-55:docs/work/fq-55/plan.md`. Its preamble has 22 lines, and its creation log holds two choices on behavior as own decisions.
- No file under `skills/` changes in stage 4, so the installed copies of the interactive skills stay as they are.
- The fixtures of the trials of Tasks 8 and 9 lay under `/tmp/claude-1000/` and may be gone; the logs of both tasks describe them. Tasks 9.1, 11 and 13 use them.
- The lessons on wording still hold: a rule written as a condition was skipped and held as a step with an output. In stage 4 that is the sorting of the comments by a command, the line that closes the phase Draft, both blocks in every plan and `Visual check` in every block.
- The scan of the generator fails on `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user` and `$ARGUMENTS`. `asked`, `Answers` and `Tasks` are no hits. A comment "wants" or "calls for" a change, and a plan is "read before its tasks start".

### Git State

`git diff --stat`:

```
 docs/improvements.md                |   2 +
 docs/specs/unattended-skills.md     | 209 ++++++++++++++++---
 docs/work/unattended-skills/plan.md | 405 +++++++++++++++++++++++++++++++++++-
 3 files changed, 584 insertions(+), 32 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing and without the untracked `.openidea/`, which was there before this session:

```
 M docs/improvements.md
 M docs/specs/unattended-skills.md
 M docs/work/unattended-skills/plan.md
?? docs/work/unattended-skills/task-log/docs-plan-stage-4.md
```

HEAD is `f4a26f0`, which `origin/unattended-skills`, `main` and `origin/main` point to as well. Nothing is staged.

### Sessions

- claude-code 79e85687-4d0f-47ee-aa07-e1569bbe538b (2026-12-15) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/79e85687-4d0f-47ee-aa07-e1569bbe538b.jsonl
