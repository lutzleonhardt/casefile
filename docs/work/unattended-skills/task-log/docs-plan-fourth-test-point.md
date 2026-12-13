# docs-plan-fourth-test-point

### Task

Extended spec and plan by two tasks: Task 6.1 from the record of the fourth test point, and Task 7, which gives the briefing a third case of a runtime model and lets a run read the model of an earlier run. Decisions 33 to 35 of the spec carry both.

### Status

DONE

Spec and plan are amended. Nothing is built: the templates, the generated skills, the files under `skills/`, the README and the improvements register are unchanged. Until Task 6.1 lands the template lets a run write `### Review findings` before its review, and until Task 7 lands the spec describes a third case of a runtime model that `start-task` does not have. `main` is at `bcd71a1` and not fast-forwarded to `c852292`. No independent review has been performed. Nothing is committed.

### Root Cause

The plan ended with Task 6. Two things had come in since:

- The user missed the diagrams in the briefing of a run. The rule is there: a run includes the bullet "Runtime model" of `start-task` word for word, and its log profile says "a runtime model as Mermaid". Counted in `jira-clone-angular`, 18 of the 21 interactive task logs hold a Mermaid diagram and none of the eight logs of a run. Each of the eight briefings holds a sentence such as "No runtime state." in its place. The bullet is a condition with an exit, and its two cases, state that outlives a call and a protocol between parties, do not fit a feature that passes through the parts of an application by their words.
- The fourth test point ran on 2026-12-13 on the pin `c852292`. The preamble of the plan says that spec and plan are amended first where a result differs from a task block.

A second gap showed while reading: the shared block reads the `Runtime model` section of a predecessor log, and the log of a run has none by its profile.

### Files Modified

- `docs/specs/unattended-skills.md` (modified) — decisions 33 to 35; under "Changes to the interactive skills" the third exception and the table of the three lines of `start-task`; in "`task-run`" the phase Log, the items `Briefing` and "Not part of this log"; under "Stages and checkpoint" the fourth test and Task 7; "Done when"; one follow-up outside the kit; the open point on the review rewritten
- `docs/work/unattended-skills/plan.md` (modified) — preamble: Tasks 6.1 and 7 and the rule for files under `skills/`; new blocks of Tasks 6.1 and 7; `Touches` of XC-02, XC-06 replaced by the new XC-08. The blocks of Tasks 1 to 6 are unchanged
- `docs/work/unattended-skills/task-log/docs-plan-fourth-test-point.md` (new) — this log

### Files Read (Context Only)

- `skills/start-task/SKILL.md` and `unattended/task-run.tmpl.md` — in full; `skills/wrap-up/SKILL.md` (285–300); `unattended/task-run/SKILL.md` and `unattended/task-review/SKILL.md` by `grep` for the runtime model
- `docs/specs/unattended-skills.md` (44–72, 133–231, 271–366, 523–586) and `docs/work/unattended-skills/plan.md` (1–31, 615–675, 789–912); `docs/improvements.md` — in full
- `docs/work/unattended-skills/task-log/docs-plan-stage-3a.md` — in full, the model of this log; `task-6-task-run-review-phase.md`, its headings and "Context for Next Task"; the other logs by `grep` for the runtime model and for `Correction:`
- `jira-clone-angular`, working tree at `f25372e`:
  - `docs/work/master/task-log/task-18-review-per-task.md` (1–12, 85–145, 176–455) — the record of the fourth test point
  - `docs/work/master/task-log/task-*.md` — counted by `grep` for a Mermaid fence, not read
  - `docs/improvements.md` — the entries that name the kit
- `jira-clone-angular`, the remote-tracking branches as last fetched, read with `git show`:
  - `origin/factory/fq-32` at `6f2ef93` — the section `Briefing` of the five logs under `docs/work/fq-32/task-log/`, and the log of Task 5 to its `Files Modified`
  - `origin/factory/fq-35` at `0d6acbb` — the lines on the runtime model of the three logs under `docs/work/fq-35/task-log/`, and the head of the log of Task 2.2
- A screenshot the user sent: the briefing of the playground's Task 21 in an interactive session, with a sequence across five parties under "Laufzeitmodell"

### Key Decisions

Decided by the user, on 2026-12-13:

- **The briefing of a run is to hold a diagram as an interactive one does.** The user's words: the interactive run gives a runtime model almost always. The example was the briefing of the playground's Task 21.
- **The shared block of `start-task` gets the third case, and the second gap goes into the same task.** The session named two ways, the third case in the shared block or a rule of `task-run` alone, and recommended the first: the text stays one for both variants. The user's yes took it as Task 7 (decision 33).
- **The record of the fourth test point is the log of the playground's Task 18.** The user pointed the session to it; the session read "Task 8" as Task 18. The playground's Task 21 is still in work, so stage 3b stays unplanned.
- **Task 6.1 and decision 35 stand as the session wrote them.** They were written after the user had pointed to the record, without a further yes. The session said that the block is one sentence in substance and can be dropped; the user asked for this wrap-up and the commit.
- Correction: user — the session's first answer said that a run lacks no diagram, because the rule is included and the kit's fixture has no state — it had read the template and the trial logs of the kit and no log of a real run; the count in `jira-clone-angular` followed the user's objection and turned the answer around — no check: a judgment about which sources a diagnosis reads, which no script can detect.

Decided while writing the amendment:

- **Two tasks.** Task 6.1 after the model of Tasks 2.1, 3.1 and 4.1. Task 7 has another source, the logs of the second and third test point, and changes an interactive skill. It is numbered 7 and stands after 6.1 in the order of the headings.
- **"More than two parts" is the threshold of the third case.** Two parts are a caller and its callee, which the code excerpts of a briefing show. The wording follows "a lifecycle with more than two states" of the same bullet. Not taken: a diagram in every briefing.
- **In a run the case is a step with an output** (decision 33). The briefing holds the diagram, or a sentence that names the parts the change passes through. All eight runs wrote a sentence that names no part; this one can be held against `Files Modified`. The lesson comes from Task 6: a rule written as a condition was skipped and held as a step with an output.
- **`Result` first, then `Briefing`** (decision 34). `Briefing` is never rewritten, so where `Result` shows the model as built, `Briefing` is the outdated one.
- **`skills/wrap-up/SKILL.md` and the README stay.** The section `Runtime model` of `/wrap-up` already names "the sequence of a request across parties", and no fixed name of a log changes.
- **Task 6.1 takes one rule from the fourth test point** (decision 35): no heading `### Review findings` before the phase Review. Each of the three runs that reached the phase Log wrote the section before a reviewer had started. The wording has the form of the rule for the phase Brief.
- **Not taken from the fourth test point,** each with its reason in the block of Task 6.1: the findings file read in one command with the change to the log and the commit, the start of the reviewer in a turn with a command that edits the log, the trailer of a commit, the heading of a blocked report in a channel, a remark of a reviewer that is no finding. The first two are orders that did not hold; a caller checks a state (decisions 22 and 24).
- **The state for a caller is new:** the number of entries under `### Review findings` in the committed log equals the `findings: <n>` of the findings file. It stands in the spec as a follow-up outside the kit. Nothing in `jira-clone-angular` was changed.
- **XC-06 is replaced by XC-08,** as XC-04 was replaced by XC-06: closed tasks contribute to it, so its text is kept in the entry.
- **Both trials are built so that a result does not depend on an earlier run.** In Task 7 the successor reads a prepared log with two different diagrams. In Task 6.1 the stand-in for a reviewer keeps a copy of the log as it finds it, which shows the state of the log at the start of the reviewer without a transcript.
- **Task 7 has no test point of its own.** Its trial is in the kit; the next chain of task runs in the playground shows it on real tasks.
- **The open point on the review is rewritten, not extended.** What the fourth test point showed moved out of "untried"; a finding of any kind is still unseen in a real run.
- **No runtime model in this log.** Both changes are planned, not built.
- **No question about a check script.** The corrections of the same kind in earlier logs say `no check`.

### Review Focus

- **Behavior claims:**
  - The plan has the blocks of Tasks 6.1 and 7 after Task 6, each with instructions, acceptance, key locations and discoveries, and the blocks of Tasks 1 to 6 are unchanged.
  - By the spec and the block of Task 7, the briefing of a change that passes through more than two parts holds a diagram in both variants, a briefing of a run without a diagram names the parts of the change, and a run reads the runtime model of a run's log from `Result`, then from `Briefing`.
  - By the spec and the block of Task 6.1, the log of the phase Log holds no heading `### Review findings`.
- **Plan deviations:** No plan (fix lane). The change is the amendment that the preamble calls for after a test point, and a task from the logs of real runs.
- **Assumptions / choices:**
  - The words of the third case, "a value or an event that passes through more than two parts (a component, a service, a store, a query)", are the session's. No agent has read them, and what counts as a part rests on the four examples.
  - That `fq-32` and `fq-35` are the chains of the second and third test point is read from the number of their logs, their dates and the split into Tasks 2.1 and 2.2, not from a record.
  - That the trailer `Co-authored-by: Copilot` comes from the harness is an inference. The record says only that no skill calls for it.
  - That explicit wording keeps the heading out of the phase Log is assumed from the phase Brief, where the same form held in four of four runs.
  - The comparison of 18 of 21 with none of eight is not even: the interactive tasks of the playground build its factory, and the runs build features of an Angular application. Task 5 of `fq-32` is the one case where a run named state that outlives a call and drew nothing.
  - The logs of `fq-41`, the chain of the fourth test point, are not in the local clone of the playground and are not counted.
- **Scope notes:**
  - Task 7 changes the behavior of the interactive `/start-task`: three lines inside its shared block. The rule for files under `skills/` in the preamble names it.
  - The plan changes a closed cross-cutting item: XC-06 is rewritten as replaced, with its old text kept.
  - The spec gains a follow-up for the playground that no session there has seen.
  - Nothing under `unattended/`, `skills/` or `tools/` changed, nor `README.md` and `docs/improvements.md`.
- **Read next:**
  - `docs/work/unattended-skills/plan.md`, the block of Task 7, instructions 1 and 2 — the three new lines of `start-task` and the three places of the template.
  - `docs/work/unattended-skills/plan.md`, the block of Task 6.1, Key Discoveries, "Not taken" — what the fourth test point showed and the kit leaves to a caller.
  - `docs/specs/unattended-skills.md`, decisions 33 to 35.

### Test Evidence

On the final text of spec and plan, on 2026-12-13.

- `python3 tools/build-unattended.py --check` → no output, exit 0. No template changed, so the generated skills are those of `c852292`.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for each skill.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0.
- `grep -n '^## Task' docs/work/unattended-skills/plan.md` → the headings of Tasks 1, 2, 2.1, 2.2, 3, 3.1, 4, 4.1, 5, 6, 6.1 and 7, in this order.
- `git diff -U0 docs/work/unattended-skills/plan.md | grep '^@@'` → six hunks: at the old lines 7 and 13 (preamble), after 903 (the two new blocks) and at 907, 911 and after 912 (the cross-cutting items). The blocks of Tasks 1 to 6 span the old lines 32 to 903 and hold no hunk.
- `grep -o` for the new IDs → T6.1-AC-01 to T6.1-AC-03, T7-AC-01 to T7-AC-06 and XC-08 occur once each as an entry.
- The preamble has 31 lines before the first task heading, as before.
- The key locations of both blocks were resolved by `grep -n`: in `unattended/task-run.tmpl.md` the headings, the phases Brief (92) and Log (138), "The reader is whoever reads the log" (64), the two steps of the phase Brief (111, 121), the stop on more than one diagram (239) and the items `Briefing` (363), `Result` (378), `Review findings` (384) and "Not part of this log" (410); in `skills/start-task/SKILL.md` the lines 152, 154, 229, 264, 272, 275 and 283; `### Runtime model` of `skills/wrap-up/SKILL.md` (291); the entry of `docs/improvements.md` (18).
- The count in `jira-clone-angular`: a loop over `docs/work/master/task-log/task-*.md` with `grep -q` for a Mermaid fence → 18 of 21, without a diagram the logs of Tasks 1, 3 and 16. `git show origin/factory/fq-<n>:<log> | grep -c` for the same fence → 0 for each of the five logs of `fq-32` and the three of `fq-35`.
- No probes were used.

Not tested: nothing of Tasks 6.1 and 7 is built, so no trial run was made. No agent has read the third case, and no run has left the heading out of the phase Log.

### Open Issues

- Whether a run draws a flow by the third case, and whether a task with a lifecycle and a flow then meets the stop on more than one diagram, shows only in runs (→ Task 7, then the next chain of task runs in the playground)
- Whether the wording keeps `### Review findings` out of the phase Log shows only in runs (→ Task 6.1)
- The check that the committed log lists what the findings file holds is the playground's and has no task there. It needs the findings file at a place the end job reads (→ the user, for the playground's session; listed in the spec under "Follow-ups outside the kit")
- `main` is at `bcd71a1` and not fast-forwarded to `c852292`, though spec and plan state the fast-forward after each test point as the rule (→ the user)
- Stage 3b, the quality check, is not planned (→ a planning session after the log of the playground's Task 21)

### Context for Next Task

- Order: `/start-task 6.1`, then `/start-task 7`. The key locations of Task 7 name the lines of the template before Task 6.1, which adds lines to the phase Log (138) and to the item "Review findings" (384). After both the user pushes, and the playground moves its pin.
- The template is unchanged since `c852292`: `## Inputs` (15), `## Rules of a run` (33), `## Phases` (84) with Brief (92), Implement (130), Log (138), Review (141) and Commit (167), `## Sorting the findings` (187), `## What stops a run` (226), `## Blocked path` (264), `## Where the included sections expect a person` (310), `## Task log` (333), `## The findings file` (416), then the include of `start-task`, `## Log sections` (422) and the include of `wrap-up`.
- Task 7 changes `skills/start-task/SKILL.md`, so the installed copies of `/start-task` differ from the repository until the user runs `casefile skills install`. Task 6.1 changes no file under `skills/`.
- The spec holds the three lines of `start-task` under "Changes to the interactive skills"; the block of Task 7 repeats them, because a task session does not load the spec.
- Where the logs of real runs are read: `git show origin/factory/fq-<issue>:docs/work/fq-<issue>/task-log/<log>` in `jira-clone-angular`. The record of a test point is the section "What the runs show, for the kit" of a task log under `docs/work/master/task-log/` there.
- What the fourth test point leaves unseen: a finding of any kind, with it the sorting by the table and a round of corrections. The playground tries its seed issue again in its Task 24.
- The fixture of the Task 6 trial existed on 2026-12-13 under `/tmp/claude-1000/task-run-trial-6.zwEn9R/`: `setup.sh`, `clone.sh`, `stage.sh`, `evaluate.sh`, `check/findings.py`, `analyze.py`. Its code has no flow through more than two parts, so Task 7 builds a new seed.
- The lessons on wording still hold: a rule written as a condition was skipped and held as a step with an output; a rule that wants one item per event says so for the case that two items are equal.
- The scan of the generator fails on `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user` and `$ARGUMENTS`. The three new lines of `start-task` are rendered into `task-run` and have to pass it as well.

### Git State

`git diff --stat`:

```
 docs/specs/unattended-skills.md     |  42 +++++++++--
 docs/work/unattended-skills/plan.md | 141 +++++++++++++++++++++++++++++++++++-
 2 files changed, 172 insertions(+), 11 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing and without the untracked `.openidea/`, which was there before this session:

```
 M docs/specs/unattended-skills.md
 M docs/work/unattended-skills/plan.md
?? docs/work/unattended-skills/task-log/docs-plan-fourth-test-point.md
```

HEAD is `c852292`, level with `origin/unattended-skills`; `main` is at `bcd71a1`. Nothing is staged.

### Sessions

- claude-code 2dc516d7-a58b-405e-a3f1-4b12be1b2b7e (2026-12-13) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/2dc516d7-a58b-405e-a3f1-4b12be1b2b7e.jsonl
