# docs-plan-task-14-visual-check

### Task

Extended spec and plan by Task 14 from the record of the playground's Task 34: the line `Visual check` names the input its state needs, and a caller may look at the check inside a task run. Decision 58 of the spec carries both.

### Status

DONE

Spec and plan are amended. Nothing is built: the templates, the generated skills, the files under `skills/` and the README are unchanged. Until Task 14 lands, a plan run may write a check whose state no data of the repository holds without a word on how to reach it, and `task-run` tells a run to start no application for the line, whatever its caller places between two phases. The start condition of Task 12.1 is met: the record of the playground's Task 34 is there and changes nothing of its block. No independent review has been performed.

### Root Cause

The plan ended with the open Task 12.1, which waited for the record of the playground's Task 34. That record came on 2026-12-17. It has no part headed for the kit; its two points stand under Open Issues.

- **`plan-run`.** The bullet "Visual check" says where to go and what is to be seen, and nothing on how the application gets into that state. A feedback run on the playground's issue 55 wrote a check on "a card of an issue with a time remaining", and no issue of the mock data has one. The first closing run listed the check as not shown. The second entered the values through a dialog, with ten browser commands, the cap of the playground's closing skill.
- **`task-run`.** The playground's new Task 36 lets a task run look at its check before its commit, so that a missing state shows while the run can still fix it. `task-run` allows a caller to place steps between two phases, but its bullet on the line says that the run "starts no application and no browser for it, and reports none under `Result`". A run reads such a sentence word for word, so the step of a caller and the bullet would contradict each other.

### Files Modified

- `docs/specs/unattended-skills.md` (modified) — the status line; decision 58 and a pointer to it at decision 55; the sentence that the record of Task 34 was still to come; in "`plan-run`" the bullet "Visual check"; in "`task-run`" one sentence of the phase Brief; the item `Visual check` under "What a consumer relies on"; under "Stages and checkpoint" a paragraph on the record of Task 34 and the push after Tasks 12.1 and 14; one item under "Not part of this work"; the follow-up for the playground's Task 35 and a new one for its Task 36; the open point on the line rewritten and one clause added to the one on the size of `plan-run`
- `docs/work/unattended-skills/plan.md` (modified) — preamble: Task 14, its record, and the push after Tasks 12.1 and 14; one clause of the block of Task 12.1, on that push; the new block of Task 14 after Task 13; `Touches` of XC-02; XC-12 replaced by the new XC-13. Every other block is unchanged
- `docs/work/unattended-skills/task-log/docs-plan-task-14-visual-check.md` (new) — this log

### Files Read (Context Only)

- `unattended/plan-run/SKILL.md` (95–353); `unattended/task-run/SKILL.md` (14–43, 118–197, 473–542, 991–1003) and its headings; of both templates the lines on `Visual check` and the headings; `README.md` (412–422)
- `docs/specs/unattended-skills.md` (1–12, 165–190, 364–395, 459–480, 866–871, 905–995) and its headings; the sections on `task-review`, `task-quality` and the inventory were not read
- `docs/work/unattended-skills/plan.md` (1–31), the blocks of Tasks 12.1 and 13 and the cross-cutting section; `docs/improvements.md` in full, each entry by its first 330 characters
- `docs/work/unattended-skills/task-log/docs-plan-stage-4-runs.md` in full, the model of this log; of `task-13-plan-run-visual-check.md` "Context for Next Task" and the lines on its fixtures
- `tools/build-unattended.py`, the function `scan`
- `jira-clone-angular`, working tree at `6963d80`:
  - `docs/work/master/task-log/task-34-screenshots-in-description.md` in full
  - `docs/work/master/task-log/task-33.2-feedback-run-in-implement-workflow.md` (210–224), the part for the kit
  - the Open Issues of the logs of Tasks 27 to 28, 30, 31 and 33.1, by search for the kit; every log by `grep` for "for the kit"
  - `docs/work/master/plan.md`, the block of Task 36, from the diff of `6963d80`
  - `docs/improvements.md`, the entries on a visual check
  - the headings of `docs/work/fq-55/plan.md` on the local `origin/factory/fq-55`, which is stale and ends with its Task 5

### Key Decisions

Decided by the user, on 2026-12-17:

- **Two steps in `plan-run`.** Where the application does not start in the state of a check, the line names the input that brings it; only a state that no input brings is a question on behavior. The user's first view, recorded in the log of the playground's Task 34, was a question for every check the data cannot show. The session proposed the two steps for three reasons: the plan run of issue 55 had the line `Plan reader: nobody`, so a question would have become a decision of the run with nobody to answer; a line with the input holds with a reader and without one; and a question on a state that an input brings is one whose answer is nearly always yes. The user's yes took it.
- **In `task-run` one bullet changes,** with no new phase, no new input and no new section of the log. The same yes.
- **The task is Task 14 and not 13.1.** The session had proposed 13.1, by the habit of this plan to give a task that aligns an earlier one a point number. The user's question was why not 14. `/plan` says the highest number plus one, and half of the task is new and no correction of Task 13. No file held the other number.
- **Wrap-up and commit of the amendment,** with one go.

Decided while writing the amendment:

- **One task for both points.** Both change the bullet on the same line, one in each template, as Task 13 added them.
- **"A question on behavior" is the form of the second step.** The sections "Questions on behavior" and "A plan nobody reads" then say what becomes of it with a reader and without one, and the template needs no further sentence. A first draft said "an entry of `## Open questions`", which a run with the line `Plan reader: nobody` could not follow.
- **"Starts no application and no browser for it" stays, for a run without a step of its caller.** The log of Task 13 says that this sentence is what keeps a task run from looking by itself, since a run of the consumer may have a browser. The bullet grows by about 100 bytes; the session's first figure to the user was 60, for a wording without that clause.
- **The line of the step stands under `Test Evidence`.** That section is written in the phase Log, after the step of the caller, and the shared block lists manual verification there. Not taken: `Result`, where the bullet before said that a run reports none, and a rule for every step of a caller.
- **How a state is reached stays the playground's.** The block of its Task 36 leaves open where the shared rules of a check live, between its two stage skills. The kit names no browser and no tool, and the trial uses a script as a stand-in.
- **XC-12 is replaced by XC-13,** as XC-01, XC-04 and XC-06 were replaced: its text said that no run starts a browser for a check.
- **The block of Task 12.1 changes by one clause:** the push follows after it and Task 14. Its start condition stays as written, and the preamble says that it is met.
- **Task 14 depends on Task 13 and can be built before or after Task 12.1.** Its sentences stand in another section of the template, and its Key Locations give the lines before Task 12.1.
- **Four trial cases, six runs.** The first plan case runs twice, as the number of entries differed between runs in the trial of Task 12. The fourth case repeats the trial of T13-AC-03 on the new wording, because the bullet it showed is the one that changes.
- **Decision 55 keeps its text and gets a pointer to decision 58.** Its item on the playground's probe, which "has not run", is the record of 2026-12-14 and stays.
- **The open point on the line is rewritten** as "`Visual check` after its first real runs", with what the playground's Tasks 33.2 and 34 showed and what no real run has met.
- **No new register entry, and no runtime model in this log.** The change is planned, not built.

No correction is recorded: no review took place, and the user corrected nothing that a file held. The number of the task and the size figure changed between the session's proposal and the written amendment, and both are named above.

### Review Focus

- **Behavior claims:**
  - The plan has the block of Task 14 after Task 13, and every block but the one clause of Task 12.1 is unchanged.
  - By decision 58 and the block, a line `Visual check` names the input its state needs, a state that no input brings is a question on behavior, and a task run takes one line of a step of its caller into `Test Evidence`.
  - Nothing is built: the generator's check passes on the unchanged templates.
- **Plan deviations:** No plan (fix lane). The change is the amendment that the block of Task 12.1 calls for where the record of the playground's Task 34 asks for a change of the kit.
- **Assumptions / choices:**
  - The sentences of instructions 1 and 2 are the session's words. No agent has read them. Both sentences of the new sub-bullet are conditions, and a rule written as a condition was skipped in earlier runs.
  - A plan run can tell whether an input of the application brings a state: it reads the code as far as the cut into tasks needs it. No run has shown that.
  - "An earlier task of that plan had built the dialog" rests on the heading of Task 4 in the stale local copy of the plan of issue 55, "Edit time spent and time remaining in a dialog".
  - The sizes, about 300 and about 100 bytes, are counted from the sentences and not measured on a rendered skill.
  - The playground's stage skill `factory-task` was not read. What its Task 36 needs is taken from the block of that task at `6963d80`.
- **Scope notes:**
  - The block of the open Task 12.1 changed by one clause.
  - The spec gains a follow-up for the playground's Task 36 that no session there has seen.
  - Nothing under `unattended/`, `skills/` or `tools/` changed, nor `README.md` or `docs/improvements.md`.
- **Read next:**
  - `docs/work/unattended-skills/plan.md`, the block of Task 14, instructions 1 and 2 — the sentences a run will read.
  - `docs/specs/unattended-skills.md`, decision 58, the item "Why two steps" — where the amendment leaves the user's first view.
  - `docs/work/unattended-skills/plan.md`, XC-13 — what a task run still must not do without a step of its caller.

### Test Evidence

On the final text of spec and plan, on 2026-12-17.

- `python3 tools/build-unattended.py --check` → no output, exit 0. No template changed, so the generated skills are those of `8d5f4c4`.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for each skill.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0.
- `grep -n '^## Task 1[2-4]\|^## Cross'` on the plan → Task 12 (1599), Task 12.1 (1653), Task 13 (1730), Task 14 (1785), Cross-Cutting Acceptance (1848).
- `git diff -U0 docs/work/unattended-skills/plan.md | grep '^@@'` → six hunks: at the lines 7 and 9 (preamble), at 1725 (the clause of Task 12.1), after 1784 (the new block) and at the old lines 1788 and 1798 (XC-02 and XC-12).
- The preamble has 31 lines before the first task heading, as before.
- `grep -c` for each of T14-AC-01 to T14-AC-06 as an entry → 1 each. `grep -c '^58\. '` on the spec → 1.
- The key locations of the block were resolved by `grep -n` and `sed -n`: in `unattended/plan-run.tmpl.md` `## A plan for runs` (159), the bullet "Visual check" (170) with its sub-bullets (179, 181), `## Questions on behavior` (238), `## A plan nobody reads` (259); in `unattended/task-run.tmpl.md` `## Phases` (103) with the sentence on steps of the caller (107), `## Where the included sections expect a person` (458) and the bullet on the line (488); `### Test Evidence` of the generated `task-run` (991); in `README.md` `## Unattended skills` (310), "Taking them" (364) and the item on the line (415).
- The function `scan` of `tools/build-unattended.py`, called on instructions 1 and 2 of the block with `PYTHONDONTWRITEBYTECODE=1` → no hit, and no `tools/__pycache__/` was left.
- `git diff --cached --quiet` → nothing staged.
- No other probe was used.

Not tested: nothing of Task 14 is built, so no trial run was made.

### Open Issues

- Whether a plan run writes the input into the line, keeps its question to a state that no input brings, and where in the line the input stands (→ Task 14, then the playground's Task 36)
- Whether a task run takes the line of a step of its caller into `Test Evidence`, and still leaves the check alone without such a step (→ Task 14)
- The playground's session has not seen decision 58: the block of its Task 36 names the change of the kit in its own words, and the follow-up of the spec says what it gets (→ the user, with the push after Tasks 12.1 and 14)

### Context for Next Task

- Next: `/start-task 12.1` and `/start-task 14`, in either order. After both the user pushes and names the commit to the playground's session, for its Tasks 35 and 36.
- The block of Task 14 holds the sentences word for word, because a task session does not load the spec.
- A record for the kit need not be a part headed "What the run(s) show, for the kit". The log of the playground's Task 34 holds its points under Open Issues, and the second one shows its need of the kit only in the line `Depends on` of the playground's Task 36.
- What the playground's Task 36 does with the changed bullet: its stage skill `factory-task` places a step after the gate of the phase Implement, for a task whose block names a visual check, and writes one line into the log on whether the state is there. A missing state that the change causes is fixed once, with the gate after it. The run takes no screenshot.
- The templates are unchanged since `e435f6c`. `unattended/plan-run.tmpl.md`: `## A plan for runs` (159) with the bullet "Visual check" (170), `## The two blocks` (197), `## Questions on behavior` (238), `## A plan nobody reads` (259). `unattended/task-run.tmpl.md`: `## Phases` (103), `## Where the included sections expect a person` (458) with the bullet on the line (488), `## Task log` (492).
- Sizes before Tasks 12.1 and 14: `plan-run` 30,170 bytes, `task-run` 50,894 bytes.
- The fixtures of the Task 13 trials lay under `/tmp/claude-1000/s/518933468958/scratchpad/trial-13/` and may be gone; the log of Task 13 says how a fixture comes back from an archived transcript.

### Git State

`git diff --stat`:

```
 docs/specs/unattended-skills.md     | 36 +++++++++++++-----
 docs/work/unattended-skills/plan.md | 74 ++++++++++++++++++++++++++++++++++---
 2 files changed, 95 insertions(+), 15 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing and without the untracked `.openidea/`, which was there before this session:

```
 M docs/specs/unattended-skills.md
 M docs/work/unattended-skills/plan.md
?? docs/work/unattended-skills/task-log/docs-plan-task-14-visual-check.md
```

HEAD is `bb1c51e`, one commit ahead of `origin/unattended-skills` at `8d5f4c4`; `main` is at `f4a26f0`. Nothing is staged.

### Sessions

- claude-code d152a2f1-8dec-4819-818d-4e3ee5bedec8 (2026-12-17) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/d152a2f1-8dec-4819-818d-4e3ee5bedec8.jsonl
