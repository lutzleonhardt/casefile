# docs-plan-stage-3a

### Task

Extended spec and plan by stage 3a, the review of a task inside its run: decisions 23 to 32, a new Task 4.1 from the record of the third test point, Task 5 for the reviewer skill `task-review` and Task 6 for the phase Review in `task-run`.

### Status

DONE

Spec and plan are amended, and two entries are promoted to the improvements register. Nothing is built: the templates, the generated skills, `skills/review/SKILL.md` and the README are unchanged. Until Task 4.1 lands the template still puts a test first, and until Task 5 lands the spec describes two ratings of a hotspot that `/review` does not have. `main` is not fast-forwarded; spec and plan state the fast-forward as the rule. No independent review has been performed. Nothing is committed.

### Root Cause

The plan ended with Task 4, and the spec listed "A review inside a run" under "Not part of this work". Two things had come in since:

- The third test point ran on the pin `bcd71a1`. The preamble of the plan says that spec and plan are amended first where a result differs from a task block; that had not happened.
- The playground planned its third slice. Its Task 18 waits for a kit commit in which `task-run` has a phase Review and the kit has a reviewer skill, and the review per task is shown in the week of 2026-12-14.

### Files Modified

- `docs/specs/unattended-skills.md` (modified) — the status line, the goal and three terms; decisions 23 to 32; `Layout` and one sentence of `Generator`; the changes to `review` under "Changes to the interactive skills"; four rows of the wait-point table; section "`task-run`": the input for the findings file, the phase Review with the table for sorting and the rounds, two stops, the evidence of a review without a findings file, the form of a proposal, the channel of a report, `Review findings` in the log; new section "`task-review`" with the format of the findings file; the inventory of `review`; three items under "What a consumer relies on"; the third test and stage 3 under "Stages and checkpoint"; "Done when" with `bb52e35` as the base; "Not part of this work"; four follow-ups outside the kit; three open points
- `docs/work/unattended-skills/plan.md` (modified) — preamble: stage 3, the test point after Task 6, the fast-forward of `main`, the rule for files under `skills/`; new blocks of Tasks 4.1, 5 and 6; `Touches` of XC-02 and XC-03, XC-04 replaced by XC-06, new XC-07. The blocks of Tasks 1 to 4 are unchanged
- `docs/improvements.md` (modified) — two entries promoted from this log
- `docs/work/unattended-skills/task-log/docs-plan-stage-3a.md` (new) — this log

### Files Read (Context Only)

- `~/projects/software-factory/handoff-kit-stage-3a.md` — the entry point of this session, in full; `handoff-third-slice.md` in this clone, in full
- `docs/specs/unattended-skills.md` and `docs/work/unattended-skills/plan.md` — in full
- `unattended/task-run.tmpl.md`, `skills/review/SKILL.md`, `tools/build-unattended.py`, `tests/unattended.sh`, `.github/workflows/ci.yml` — in full
- `skills/wrap-up/SKILL.md` (240–339 and the shared block), `skills/plan/SKILL.md` (40–110, 284–330), `skills/start-task/SKILL.md` (`## Result report`); `README.md` (296–383); `docs/improvements.md`; the generated skills by `grep` for `review`
- `docs/work/unattended-skills/task-log/docs-plan-second-test-point.md` — in full, the model of an amendment; `task-4-task-run-blocked-path.md` (1–134, 533–591)
- `jira-clone-angular`, working tree at `6a9822c`:
  - `docs/specs/playground-third-slice.md` — in full
  - `docs/work/master/task-log/task-13.2-task-run-blocked-path.md` (270–344) — the record of the third test point
  - `docs/work/master/task-log/task-15-probe-review-and-closing-run.md` (156–245, 290–339) — what a helper can do, and its cost
  - `docs/work/master/plan.md` (1120–1199) — Task 18, the consumer
  - `.github/skills/factory-task/SKILL.md` — in full; `docs/improvements.md` (20–40); the job names of `.github/workflows/factory-implement.lock.yml` and the keys of the front matter of `factory-implement.md`
- `software-factory`: `design/target-design-and-roadmap.md` (130–219) — "One run per task" and "Rule for review findings"
- `/tmp/claude-1000/task-run-trial-4/` — the listing of the fixture and the head of `prompts/contra.md`

### Key Decisions

Decided by the user, on 2026-12-12:

- **The reviewer stays a helper that the agent of the run starts.** The user's concern: in a session he starts the review himself, and in a run the skill only tells the agent to. Weighed against it: a review as a run of its own that the workflow starts. In the playground a workflow has one agent job, so that means two more runs per task, a commit of code no reviewer has read, and a state between implemented and reviewed. The session's estimate for a later rebuild: two to three tasks in each repository, about twice the credits and the time per task, with `task-review` and the findings file unchanged. The user took stage 3a on that basis. Spec decision 25 records it, and a check after the run that a reviewer ran is a follow-up for the playground.
- **The order of test and code does not matter.** The session proposed to drop "a test first", which no real run followed; the user's answer was that a test may as well follow the code (decision 24, Task 4.1).
- **The interactive `/review` rates cost against benefit as well.** The draft derived the benefit in `task-review` from the risk level of a hotspot. The session named the alternative, the two ratings in the shared block of `/review`, and the user chose it as a synergy: he runs the quick mode for nearly every task (decision 32, Task 5).
- **No switch for the review now.** The user raised that models and whether a review runs could become configuration, as a question for a session on the playground. The session recommended to defer the switch; it stands under "Not part of this work" and in the register.
- **How the handover reads to the user:** the reviewer classifies a finding, shows the path and says whether it is theoretical, and rates cost against benefit; only a finding whose balance is right gets fixed, and what is left as it is stands in the task log. The draft matched that. Its one difference was named and met no objection: the reviewer rates, and the table of the run does the weighing, so that a reader can check the sorting in the log.
- **The plan was written on the user's yes** to the question that named the three tasks and the change on the test. One call of the reviewer per run was named in the question before it.
- **Put to the user as "holds unless you object", and not objected to:** the name `task-review`; a finding of high benefit with a large fix is listed as open and not fixed; the remaining points of the third test point. The fast-forward of `main` is the user's own step and is not done.
- **The first report of this session held about twenty decisions in tables.** The user asked for a plain summary and then went through the topic one question at a time. The decisions above were reached that way, and the rest of the design was decided while writing.

Decided while writing the amendment:

- **Three tasks.** Task 4.1 for the third test point, after the model of Tasks 2.1 and 3.1; Task 5 for the reviewer skill, tried by itself; Task 6 for the phase, which depends on Task 5. One test point follows Task 6.
- **Not taken from the third test point,** each with its reason in the block of Task 4.1: the gate in a turn with a call that writes a file, log and commit in one shell command, the reason of a report in three sentences, the evidence without the arrow, and the first checks of the phase Brief made in part. The first two are states a caller checks (decision 22).
- **The fence around the task blocks of a proposal is the kit's rule,** and the report goes to the channel of the caller. The record lists both as lying between the kit and the playground. The fence has a reason inside the kit: the report is appended to the task log, where the heading of a task block would break the headings of the log.
- **The table for sorting is ordered, and its first row is an addition.** The playground's rule fits a reachable finding of high benefit with a large fix twice; the order makes it open. Row 1, a claim that does not hold, is not in the playground's rule: without it a run would have to fix a wrong finding. A value outside its set counts as the cautious one.
- **One call of the reviewer per run** (decision 30). By the table every fixed finding has a small fix, the verification runs after it, and a second call costs about 35 AI credits on `claude-opus-5.5`. A second round only repairs a verification that is not green. Not taken: a call per round.
- **The phase Review has no condition,** and a verification that is not green after the second round is a stop. A file that already lies at the path of the findings file is removed before the reviewer starts, so that a leftover is never read as the result of a review.
- **The log names the change under review** (decision 28): `Files Modified`, brought in line with `git status --short` first, then `git diff HEAD -- <path>` per file and the whole content of a new file. Not taken: `git add -N` and a patch file.
- **The format of the findings file stands in one file,** `unattended/findings-file.md`, which both templates include. Two hand-written copies would drift, and XC-07 states the invariant. The generator needs no change: the file has no suffix `.tmpl.md`. No test was added for that; a changed glob would fail on the missing front matter.
- **`Review findings` stands between `Result` and `Files Modified`,** so the four shared sections stay together. An entry carries the four ratings, so that the sorting can be checked against the table.
- **`task-review` resolves no roots.** The plan is the file `plan.md` next to the directory of the log; the CLI is not needed by a helper.
- **A blind spot is a finding only where it names a place and what is missing there.** The findings file has no place for a list of areas, and nobody reads one in a run.
- **XC-04 is replaced by XC-06,** as XC-01 was replaced by XC-04: closed tasks contribute to it, so its text is not changed. XC-06 names `bb52e35` as the base, which holds before and after a fast-forward of `main`.
- **The trial of Task 6 has a run with prepared findings.** A script of the fixture writes one finding per row of the table on code the fixture holds before the run. The sorting is then tried without depending on what a reviewer finds; a second run uses a real reviewer.
- **The preamble keeps its length.** Stage 3 and its test point are sentences of the two existing paragraphs.
- **The spec was written before the user had seen it, and the plan after his yes.** `/plan` writes a plan only after an approval; the spec is its input.
- **No runtime model in this log.** The phase Review is planned, not built; the briefing of Task 6 draws it.
- **No question about a check script.** This session knows of no correction of the amendment.

### Review Focus

- **Behavior claims:**
  - The plan has the blocks of Tasks 4.1, 5 and 6 after Task 4, each with instructions, acceptance, key locations and discoveries, and the blocks of Tasks 1 to 4 are unchanged.
  - By the spec a task run has a reviewer read its change between the phases Log and Commit, sorts every finding by an ordered table, makes at most two rounds of corrections after one call of the reviewer, and lists every finding in its log as fixed, declined or open.
  - By the spec and the block of Task 5, a hotspot of `/review` states its fix cost as small or large and the benefit of its fix as high or low, and `task-review` includes that definition.
- **Plan deviations:** No plan (fix lane). The change is the amendment that the preamble asks for after a test point, and the third stage that the handoff of the playground asks for.
- **Assumptions / choices:**
  - The fast-forward of `main` is written as the rule in decision 23, in "Stages and checkpoint" and in the preamble. The user has not decided it and has not done it.
  - The name `task-review`, the rule for a finding of high benefit with a large fix, and the points of the third test point other than the test have no explicit yes of the user.
  - What the amendment says about the playground comes from its files at `6a9822c`: one agent job per workflow, the events `subagent.started` and `subagent.completed` in the session log, the cost of a reviewer, the stage skill. None of it was seen in a run by this session.
  - That one call of the reviewer is enough, and that a reviewer handles the uncommitted change of a run, are untested. The spec lists both as open points.
  - The words `small`, `large`, `high` and `low` are defined by one sentence each in the block of Task 5. No reviewer has rated with them.
- **Scope notes:**
  - The spec changes outside the section "`task-run`": decisions, layout, the changes to the interactive skills, the wait-point table, a new section, inventory, consumer, stages, done when, not part, follow-ups, open points.
  - The plan changes a closed cross-cutting item: XC-04 is rewritten as replaced, with its old text kept in the entry.
  - Task 5 changes the output of the interactive `/review`. The rule for files under `skills/` in the preamble names it.
  - Nothing under `unattended/`, `skills/` or `tools/` changed, nor `README.md`.
- **Read next:**
  - `docs/work/unattended-skills/plan.md`, the block of Task 6, "Sorting the findings" and "Rounds" — the rule a run follows word for word.
  - `docs/work/unattended-skills/plan.md`, the block of Task 5, instruction 1 — the exact new lines of `/review`.
  - `docs/specs/unattended-skills.md`, decisions 24, 25 and 30 — what the third test point changes, why the agent starts the reviewer, and why it is called once.

### Test Evidence

On the final text of spec and plan.

- `python3 tools/build-unattended.py --check` → no output, exit 0. No template changed, so the generated skills are those of `bcd71a1`.
- `sh tests/unattended.sh` → `all tests passed`.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0.
- `grep -n '^## Task' docs/work/unattended-skills/plan.md` → the headings of Tasks 1, 2, 2.1, 2.2, 3, 3.1, 4, 4.1, 5 and 6, in this order.
- `git diff -U0 docs/work/unattended-skills/plan.md | grep '^@@'` → six hunks: at the old lines 7, 9 and 13 (preamble), after 614 (the three new blocks) and at 618 and 621 (the cross-cutting items). The blocks of Tasks 1 to 4 span the old lines 32 to 614 and hold no hunk.
- `grep -o` for the new IDs → T4.1-AC-01 to T4.1-AC-05, T5-AC-01 to T5-AC-07 and T6-AC-01 to T6-AC-09 occur once each.
- The preamble has 31 lines before the first task heading, as before.
- The key locations of the three blocks were resolved by `grep -n`: the headings of `unattended/task-run.tmpl.md`, `### Hotspots` (201), `### Blind Spots` (214) and `## Full mode output:` (227) of `skills/review/SKILL.md`, the lines of `README.md` and the entry of `docs/improvements.md`. `sh tools/check-canon.sh` prints `ok` for the skills.
- No probes were used.

Not tested: nothing of Tasks 4.1, 5 and 6 is built, so no trial run was made. No reviewer has written a findings file in the new format, and no run has sorted one.

### Open Issues

- The second round of corrections has no trial: T6-AC-06 is a criterion on what the skill says (→ Task 6)
- How a trial agent starts a real reviewer is open; the block of Task 6 names three ways (→ Task 6, briefing)
- Whether one call of the reviewer is enough, whether a run keeps the phase Review, and what a task run with a review costs show only in real runs (→ test point after Task 6)
- The playground checks its Task 18 against the commit of Task 6, adds a check after the run that a reviewer ran, and closes its register entry on the proposal of a blocked report (→ Task 18 in `jira-clone-angular`; listed in the spec under "Follow-ups outside the kit")
- `main` is not fast-forwarded to `bcd71a1`, though spec and plan state the rule (→ the user)
- Promoted: `task-run`, a switch that turns the review of a task run off (→ improvements register)
- Promoted: `/review` does not read the declined findings of run logs (→ improvements register)

### Context for Next Task

- Order: `/start-task 4.1`, then `/start-task 5`, then `/start-task 6`. After Task 6 the user pushes and names the commit and the skill `task-review` to the playground's session.
- Stage 3b, the quality check, is not planned. `handoff-third-slice.md` in this clone holds its requirements and stays for the session that plans it, after the record of the playground's Task 18 and the log of its Task 21. `~/projects/software-factory/handoff-kit-stage-3a.md` is covered by spec and plan and can be deleted.
- The template is unchanged since `bcd71a1`: `## Inputs` (14), `## Rules of a run` (29), `## Phases` (77) with Brief (83), Implement (121), Log (129) and Commit (132), `## What stops a run` (152), `## Blocked path` (184), `## Where the included sections expect a person` (213), `## Task log` (236), then the include of `start-task`, `## Log sections` (298) and the include of `wrap-up`.
- The spec holds the format of the findings file and the table for sorting once each, in "`task-review`" and "`task-run`". The blocks of Tasks 5 and 6 repeat them, because a task session does not load the spec.
- Task 5 changes `skills/review/SKILL.md`, so the installed copies of `/review` differ from the repository until the user runs `casefile skills install`.
- The fixture of the Task 4 trial existed on 2026-12-12 under `/tmp/claude-1000/task-run-trial-4/`: `setup.sh`, `clone.sh`, `manifest.sh`, `gates.sh`, `factory-task.SKILL.md`, `prompts/`. Its prompts tell the agent to use no subagent; the trial of Task 6 with a real reviewer needs another way.
- The lessons on wording still hold: a rule written as a condition was skipped and held as a step with an output; a rule that wants one item per event says so for the case that two items are equal.
- The scan of the generator fails on `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user` and `$ARGUMENTS`; `task` does not match.

### Git State

`git diff --stat`:

```
 docs/improvements.md                |   2 +
 docs/specs/unattended-skills.md     | 213 ++++++++++++++++++++++---
 docs/work/unattended-skills/plan.md | 303 +++++++++++++++++++++++++++++++++++-
 3 files changed, 488 insertions(+), 30 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing:

```
 M docs/improvements.md
 M docs/specs/unattended-skills.md
 M docs/work/unattended-skills/plan.md
?? docs/work/unattended-skills/task-log/docs-plan-stage-3a.md
```

HEAD is `bcd71a1`, level with `origin/unattended-skills`; `main` is at `bb52e35`. Nothing is staged.

### Sessions

- claude-code 117d882b-9eb7-4dd3-ac52-46961cfb1c36 (2026-12-12) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/117d882b-9eb7-4dd3-ac52-46961cfb1c36.jsonl
