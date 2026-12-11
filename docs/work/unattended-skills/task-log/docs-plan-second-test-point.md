# docs-plan-second-test-point

### Task

Amended plan and spec by the result of the second test point, the playground's first chain of task runs: a new Task 3.1, the block of Task 4 with the report by kind of stop and three trial runs, and decisions 20 to 22.

### Status

DONE

Plan and spec are amended. Nothing is built: the template, the generated skill and the README are unchanged, so until Task 3.1 lands they still tell a run to run `casefile check`. The user answered the proposal with "Okay, dann kommt das erstmal raus"; one sentence of the amendment, the gate as the verification of a run, was not in the list that answer refers to (see Key Decisions and Open Issues). No independent review has been performed. Nothing is committed.

### Root Cause

The plan held Task 4 back until the chain of the second test point. Five real runs on the pin `8e84e4d` closed their tasks with the right commit and log, but three of them did not write the briefing before the first code change, runs sent the gate together with later steps, and one log reported a command that had not run. The block of Task 4 had no place for these findings of the green path: taking them in would have been nine changes to a block about stops. Its report form, "plan block says → code shows", also did not fit the stop the playground tests first, a gate that is not green twice.

### Files Modified

- `docs/work/unattended-skills/plan.md` (modified) — preamble: Task 3.1 named, Tasks 3.1 and 4 start with the result of the second test; new block of Task 3.1; block of Task 4: `Depends on`, the blocked report in three parts with the evidence by kind of stop, three trial runs, the text of T4-AC-04, the new T4-AC-09 and T4-AC-10, XC-05 as a contribution, four Key Discoveries; `Touches` of XC-02 and XC-05. The blocks of Tasks 1 to 3 are unchanged
- `docs/specs/unattended-skills.md` (modified) — decisions 20 to 22; section "`task-run`": one phase at a time, the log of the phase Brief, the gate as verification, no `casefile check`, the blocked report, own decisions that are not rewritten, the excerpt in `Result`, the measured log size; "Stages and checkpoint": the third row of the table and a paragraph on the second test; the open point "Log size" removed; one follow-up for the playground's Task 13.2
- `docs/work/unattended-skills/task-log/docs-plan-second-test-point.md` (new) — this log

### Files Read (Context Only)

- `jira-clone-angular`, working tree at `b94fda1`:
  - `docs/work/master/task-log/task-13.1-task-run-green-path.md` — the record of the second test point, in full
  - `.github/skills/factory-task/SKILL.md` — the caller of `task-run`, in full: its gate, its stop and its report after a stop
  - `docs/work/master/plan.md` — the block of Task 13.2 (lines 868–909): what the playground expects of the kit's blocked path
  - `.github/factory/gates.conf` and `gates.sh` — the format of a check and who starts the gate
- `docs/work/unattended-skills/plan.md` — the preamble and the block of Task 4 for the task start; for the amendment the blocks of Tasks 2.1 and 3 as models of the format, and the section `Cross-Cutting Acceptance`
- `docs/work/unattended-skills/task-log/task-3-task-run-green-path.md` — predecessor, in full; older logs by `rg` for the terms of the blocked path, hit lines only
- `unattended/task-run.tmpl.md` in full; `unattended/task-run/SKILL.md` from line 205, the included sections
- `docs/specs/unattended-skills.md` — "Decisions" (19–47), "Rules of every run" to "`task-run`" (154–281), "Inventory" (282–355), "What a consumer relies on" to "Open points" (356–407)
- `tools/build-unattended.py` in full; `casefile`, `cmd_check` (454–482); `README.md` (306–355); `docs/improvements.md`; `tests/unattended.sh` and `.github/workflows/ci.yml` by `grep`
- `docs/work/unattended-skills/task-log/docs-plan-checkpoint.md` — headings and the first sections, as the model of this log

### Key Decisions

Decided by the user:

- **The record of the second test point is `task-13.1-task-run-green-path.md` in `jira-clone-angular`,** named as the input of `/start-task 4`. The session compared its section "What the task runs show, for the kit" with the block of Task 4 and proposed a cut into Tasks 3.1 and 4 instead of an amendment of that block.
- **`casefile check` leaves a run for now.** The user's reasoning: a check exists so that learnings from several sessions become deterministic rules, like linting. That fits a session with a person, whose steering yields the rules; in a run nobody steers. The session had proposed the command as a line of the playground's gate; the user left it out altogether. Kept from the session's answer: deriving a check and applying one are two questions, and where a repository has checks, the gate of its caller runs them (decision 20, instruction 3 of Task 3.1).
- **What a script can check is the caller's.** The user's question was whether some rules can be enforced deterministically. Before it, the draft of Task 3.1 had seven rules, among them a test run of the run's own before the gate, a rule "only what ran" and a rule that an explicit path names a file. After it, the gate is the verification of a run, the rule on paths is not taken, and decision 22 says where a caller can check. The kit stays text, and decision 7 on the CLI stays.
- **The amendment was written on "Okay, dann kommt das erstmal raus".** The question before it listed Task 3.1 with the rule on checks, one phase at a time, the state of the log after Brief, the own decision that is not rewritten and the excerpt in `Result`, and Task 4 with the report form and three trial runs.
- **Named by the user as later functions, and deliberately recorded nowhere in plan, spec or register:** a review of every task by another model, which states likelihood, failure path and cost against benefit of each finding so that the implementer decides; and learnings derived in retrospect over several finished runs. The spec already lists "A review inside a run" under "Not part of this work". Discussed for the first: a review can be started by the caller's gate, but its findings should not decide a verdict.

Decided while writing the amendment:

- **A task of its own in front of Task 4,** by the rule of `/start-task` for a third amendment and after the model of Task 2.1. Both tasks land before the third push, so the playground still tests once.
- **The sentence that a gate of the caller is the verification of a run is part of the amendment** (decision 21, an instruction of Task 3.1, T3.1-AC-04), although the last list put to the user did not name it. It came from the round before, where it replaced two rules of the draft. Without it the plan leaves open how `Test Evidence` reports a test run inside the gate, which the record lists as a gap. The report after the amendment named this; the user went on to the wrap-up.
- **The evidence of a blocked report has three kinds:** plan and code, a stop of the caller, and the first checks of the phase Brief. The playground's stage skill reports a stop of its gate with the verdict lines; "plan block says → code shows" has nothing to say there.
- **Three trial runs for Task 4,** not one: a failure at the third test point costs a push and a move of the pin. The run on a closed task also closes the open issue of Task 3 on the second half of XC-05.
- **The trial of Task 3.1 copies the playground's caller:** a stage skill with a gate and no step after Brief. The trial of Task 3 had a step after Brief, and every agent kept the order that three of five real runs did not keep.
- **T4-AC-04 keeps its ID with a changed text.** Task 4 is open, and the line under the criteria names the change. T4-AC-09 and T4-AC-10 are appended.
- **`Touches` of XC-02 gains T3.1, of XC-05 gains T4.** The texts of both items are unchanged.
- **Decisions 20 to 22 are appended under a heading of their own.** Decision 7 keeps its text; decision 20 says how far it is narrowed.
- **The rule on an own decision that is not rewritten stands in one place,** the profile of the task log, not also in the phase Log.
- **The open point "Log size" is removed** and the measurement, 2.3 to 3.0 KB, stands with the orientation of 6 KB.
- **No runtime model in this log.** The lifecycle of a blocked run is planned, not built; the briefing of Task 4 draws it.
- Declined finding: record, point 7 — three runs read blocks of other tasks — no result was wrong, and the rule stands in the included step 1.
- Declined finding: record, point 6 — two of three runs did not read the log of the earlier task their block names — they found its helpers in the code, and the log of the predecessor passes the names on.
- Declined finding: record, point 8 — the history commands of the included step 3 were left out — a run concludes nothing from a history of one commit.
- Declined finding: record, point 1 — three runs staged a directory, two ran `git status --short` after the staging — every commit held exactly the files its log lists, and a caller can check that result at the commit (decision 22).
- Declined finding: record, points 1 and 12 — the trailer `Co-authored-by` and a shortened title without an entry — the trailer comes from Copilot CLI, and naming is no own decision.
- Declined finding: record, point 9 — no test was seen failing before the change — declined in Task 3 as a new rule of behavior.
- Correction: user, after the amendment — decision 20 and the block of Task 3.1 said that the caller's gate applies checks, "not an instruction to the agent", and the session had told the user that a review started by the gate is called deterministically — in the playground the agent calls the gate itself, inside its session: the verdict is deterministic, the call is an instruction of the stage skill — both places now say "not a further instruction of this skill", and decision 22 says what depends on the agent: the call of the gate does, a commit hook acts when the agent commits, a job after the run acts without it — no check: a statement in a spec and a plan block, which no script can detect.
- **No question about a check script for that correction.** The earlier corrections of the same kind (Tasks 2, 2.1 and 3) say `no check`.

### Review Focus

- **Behavior claims:**
  - The plan has a Task 3.1 between Tasks 3 and 4. Its block says which rules of `task-run` change after the chain and names, under "Not taken", the findings that lead to no change.
  - Plan and spec describe the report of a blocked run in three parts, with the evidence by kind of stop, and Task 4 tries three stops.
  - By the spec a run does not run `casefile check`, the gate of a caller is the verification of a task run, and checks of a state belong to the caller.
- **Plan deviations:** No plan (fix lane). The change is the amendment that the preamble and the block of Task 4 ask for before the task; beyond an amendment of that block it adds a task.
- **Assumptions / choices:**
  - The user's answer is read as the approval of the whole amendment, not only of the rule on `casefile check`.
  - Decision 21 was not put to the user in the last list.
  - What the amendment says about the playground comes from its files at `b94fda1`: the agent starts the gate, the stage skill has its own list for a report after a stop, and Task 13.2 takes the form of the kit.
  - That a wording changes the order in which Copilot CLI works is not shown. The trial agents of Task 3 kept the order on the old wording.
- **Scope notes:**
  - The preamble of the plan changes in two sentences.
  - The spec changes outside the section "`task-run`": decisions, stages, open points, follow-ups outside the kit.
  - The block of Task 3 is closed and still says that a run runs `casefile check`.
  - Nothing under `unattended/`, `skills/` or `tools/` changed, nor `README.md` or `docs/improvements.md`.
- **Read next:**
  - `docs/work/unattended-skills/plan.md`, the block of Task 3.1, instruction 1 and "Not taken" — the rules that change, and the findings that do not lead to one.
  - `docs/work/unattended-skills/plan.md`, the block of Task 4, "Blocked path" and "Trial runs" — the report by kind of stop.
  - `docs/specs/unattended-skills.md`, decisions 20 to 22 — the reasons, and what depends on the agent.

### Test Evidence

On the final text of plan and spec.

- `python3 tools/build-unattended.py --check` → no output, exit 0. No template changed, so the generated skills are those of `8e84e4d`.
- `sh tests/unattended.sh` → `all tests passed`.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0.
- `grep -n '^## Task' docs/work/unattended-skills/plan.md` → the headings of Tasks 1, 2, 2.1, 2.2, 3, 3.1 and 4, in this order.
- `git diff -U0 docs/work/unattended-skills/plan.md | grep '^@@'` → 15 hunks, at the old lines 7 and 9 (preamble), after 468 (the new block) and from 471 on (Task 4 and the cross-cutting items). The blocks of Tasks 1 to 3 span the old lines 32 to 468 and hold no hunk.
- `grep -o` for the new IDs → T3.1-AC-01 to T3.1-AC-06 occur once each as a criterion; T4-AC-09 and T4-AC-10 occur in the `Depends on` line, as criteria and in the note under them.
- `grep -n 'Log size\|second test point of stage 2' docs/specs/unattended-skills.md` → no line.
- No probes were used.

Not tested: nothing of Tasks 3.1 and 4 is built, so no trial run was made. The statements about the playground were read in its files and not seen in a run; its chain met no verdict other than green.

### Open Issues

- The gate as the verification of a run (decision 21) has no explicit yes of the user. The briefing of Task 3.1 puts it up for decision (→ Task 3.1)
- Until Task 3.1 lands, spec and skill disagree: the generated skill and the template tell a run to run `casefile check` (→ Task 3.1)
- Whether Copilot CLI keeps the order of the phases on the new wording shows only in a real run (→ Task 4, third test point)
- The playground takes the form of the blocked report, runs `casefile check` in its gate with its first check, and decides where it checks a state (→ Task 13.2 in `jira-clone-angular`; listed in the spec under "Follow-ups outside the kit")

### Context for Next Task

- Order: `/start-task 3.1`, then `/start-task 4`. The third push follows Task 4, and the playground pins that commit.
- The template is unchanged since `8e84e4d`: `## Rules of a run` (29), `## Phases` (66) with Brief (72), Implement (103), Log (107) and Commit (110), `## Where the included sections expect a person` (130), `## Task log` (143).
- `casefile check` stands in three places of the generated skill. One is hand-written, the phase Implement (template line 105). Two are included and stay: the section `## Result report` ("Run `casefile check` before reporting …") and `### Test Evidence` ("`casefile check` on the final code: its result, or `no checks`"). The new rule has to take both out for a run, as the rule on casefile mode does: "sentences about it in included sections do not apply". T3.1-AC-03 checks the log for it.
- The caller in the playground, `factory-task`: the agent runs `.github/factory/gates.sh` itself, writes the output to a file and reads the last line. After a verdict that is not green it returns to Implement, after the second it stops, reports with `add_comment` and makes no commit. That path has not run in a real run.
- The stops of Task 4 fall into two groups. Before the log exists, the report is the final message only: a missing plan, block or task number, a closed task, several logs, and what the preparation finds. After the phase Brief the log exists and gets `outcome: blocked` and `### Blocked`: a gate that is not green twice, a criterion left `skipped`.
- The lesson of Task 3 still holds: a rule written as a condition was skipped; it held as a step with an output. The rule on the gate as verification is a condition (with a gate, without a gate) and describes what the runs did anyway.
- The fixture of the trial is described in the log of Task 3 under Test Evidence; its directory under `/tmp/claude-1000/task-run-trial/` may be gone.
- The scan of the generator fails on `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user` and `$ARGUMENTS`; `task` does not match.

### Git State

`git diff --stat`:

```
 docs/specs/unattended-skills.md     |  32 ++++++++---
 docs/work/unattended-skills/plan.md | 108 ++++++++++++++++++++++++++++++++----
 2 files changed, 119 insertions(+), 21 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing:

```
 M docs/specs/unattended-skills.md
 M docs/work/unattended-skills/plan.md
?? docs/work/unattended-skills/task-log/docs-plan-second-test-point.md
```

HEAD is `8e84e4d`, level with `origin/unattended-skills`. Nothing is staged.

### Sessions

- claude-code e8f61d80-19ff-4ace-9f7c-b384f3f127de (2026-12-11) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/e8f61d80-19ff-4ace-9f7c-b384f3f127de.jsonl
