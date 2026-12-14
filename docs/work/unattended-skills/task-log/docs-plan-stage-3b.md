# docs-plan-stage-3b

### Task

Extended spec and plan by stage 3b, the quality check of a task inside its run: decisions 36 to 43, a new Task 8 for the quality skill `task-quality` and Task 9 for the phase Quality in `task-run`.

### Status

DONE

Spec and plan are amended, and three entries are promoted to the improvements register. Nothing is built: the templates, the generated skills, `skills/cs/SKILL.md` and the README are unchanged. Until Task 9 lands the spec describes a phase and a skill that do not exist. The branch is not pushed. No independent review has been performed. Nothing is committed.

### Root Cause

The plan ended with Task 7 and said "The quality check, stage 3b, is not planned yet". The spec planned that stage "after the record of that test and the log of the playground's Task 21". Both exist since 2026-12-13, and a third input came in on 2026-12-14:

- The playground split its Task 22. Task 22.1 built the tool that measures, `code-health` in its workflow `factory-implement`. Task 22.2, the quality check in a task run, waits for a kit commit in which `task-run` has a phase Quality and the kit has an unattended variant of `/cs`.
- Its session wrote `handoff-quality-check.md` into this clone: the contract of the tool as built, and the decisions it left to the kit.

### Files Modified

- `docs/specs/unattended-skills.md` (modified) — the status line, the goal and three terms; decisions 36 to 43; `Layout` and one word of `Generator`; one sentence under "Changes to the interactive skills"; three rows of the wait-point table; section "`task-run`": three optional inputs, the phase Quality with the table of the quality findings, the fixes with the second measurement and the register, three stops, two kinds of evidence, `Quality result` and `Quality findings` in the log; new section "`task-quality`" with the tool and the format of the quality file; the inventory of `cs`; the sizes; three items under "What a consumer relies on"; the row of 3b and what the kit reads in the record of the fifth test point under "Stages and checkpoint"; "Done when"; "Not part of this work"; three follow-ups outside the kit; two open points
- `docs/work/unattended-skills/plan.md` (modified) — preamble: stage 3b and the test point after Task 9; new blocks of Tasks 8 and 9; `Touches` of XC-02 and XC-03, new XC-09. The blocks of Tasks 1 to 7 are unchanged
- `docs/improvements.md` (modified) — three entries promoted from this log
- `docs/work/unattended-skills/task-log/docs-plan-stage-3b.md` (new) — this log

### Files Read (Context Only)

- `handoff-quality-check.md` in this clone — the entry point of this session, in full; `handoff-third-slice.md`, in full
- `docs/specs/unattended-skills.md` — in full; `docs/work/unattended-skills/plan.md` — the preamble, the blocks of Tasks 5 to 7 and the cross-cutting items
- `unattended/task-run.tmpl.md`, `unattended/task-review.tmpl.md`, `unattended/findings-file.md`, `skills/cs/SKILL.md` — in full
- `docs/work/unattended-skills/task-log/docs-plan-stage-3a.md` — in full, the model of this amendment; the logs of Tasks 5, 6 and 7 by search for how their trials ran, and of Task 7 "Context for Next Task"
- `docs/improvements.md`; `README.md` (310–392); `skills/wrap-up/SKILL.md` (395–425); `.github/workflows/ci.yml`; `tools/check-canon.sh`; of `casefile` the list `SKILL_NAMES`; of `tools/build-unattended.py` the function names
- `jira-clone-angular`, working tree at `d6dede7`:
  - `docs/specs/playground-third-slice.md` — in full
  - `docs/work/master/plan.md` (1417–1541) — Tasks 22.1 and 22.2, the consumer
  - `docs/work/master/task-log/task-21-probe-quality-tool-path.md` (145–376) — Test Evidence with "The answers", and "Context for Next Task"
  - `docs/work/master/task-log/task-22.1-quality-tool-in-workflow.md` (1–262) — the tool as built and what has not run
  - `.github/workflows/factory-implement.md` — the key `mcp-scripts`; `.github/skills/factory-task/SKILL.md` — in full
- Through `git`, in this clone: `git ls-files` and `git ls-tree origin/main` for `skills/cs/SKILL.md`, and its history

### Key Decisions

Decided by the user, on 2026-12-14:

- **`task-quality` is published in this repository, under `unattended/`, with a row in the README.** The standing rule was that `/cs` stays private, because CodeScene is proprietary. The session recommended to publish: gh-aw takes a skill from the kit's public repository, and the skill holds no credential. The user said yes, and then asked whether `/cs` lies in the skill kit and not in casefile. It does not: this clone is the casefile repository, and `skills/cs/SKILL.md` is tracked there since `a28dc3d` and lies on `origin/main`. What keeps it out is the installer list `SKILL_NAMES` and a README that does not name it. With that known, the user confirmed the decision. The alternative, the skill in the repository of the playground, was named and not taken.
- **Two tasks, and the plan was written on the user's yes** to the question that named them: Task 8 for the skill and the quality file, Task 9 for the phase.
- **Put to the user as "holds unless you object", and not objected to:** the name `task-quality`; no block shared with `/cs`, which stays as it is; a fix of this phase changes structure and no behavior; the second measurement is a second call of the helper.
- **How the parts read to the user,** from four questions after the plan was written. They are the reusable account of the split:
  - Nobody invokes `task-quality` by a command. The agent of a task run starts a helper in its phase Quality, and the helper reads the skill.
  - The tool is defined by the workflow of the repository, under gh-aw's `mcp-scripts`, and not by the stage skill. The stage skill names the quality skill and says how a helper is started.
  - `task-quality` does not describe the tool. It says what a helper measures with it and what it hands back, and it expects a name, an input and the shape of an answer.
  - Another repository with another tool changes the tool definition and names another quality skill; `task-run` and a stage skill stay. `task-quality` itself is not rewritten for such a tool: a second skill writes the same quality file.

Decided while writing the amendment:

- **The quality skill is an optional input of `task-run`.** A quality tool belongs to a repository, and the one at hand is proprietary. A run whose caller names none writes one line under `Quality result`. Not taken: a stop, which would bind every consumer of `task-run` to a quality tool. The case is a step with an output and not a condition, by the lesson of Task 6.
- **The quality file is the contract with a run, and it names no tool.** Per file the answer of the tool as text, per finding its place, both values and its class. Its last line tells apart a measurement, a tool that could not be called and a helper that did not finish, which the handoff named as an open decision. The review has the same form with its findings file.
- **Two measurements in place of `cs delta`, and the base only for a file with a finding.** A file whose answer holds no finding has nothing to class, so most files of a change cost one call. The line overlap of the interactive skill is not taken over.
- **`worsened` is a class of its own and belongs to the change.** The playground proposed to count it as introduced. A class of its own lets the log show both values and gives the fix an end: the value of the base.
- **A class outside its set counts as `introduced`.** The review counts a value outside its set as the one that leads to less work. Here the other direction is the cautious one: the run has to look at the finding, and the log shows what it did.
- **A fix changes structure and no behavior.** The handoff set the two ends of the playground's rule, fixed or accepted, against the interactive note that takes only small fixes at this stage. The reviewer is called once and before this phase, so nothing but the verification proves such a fix. Where the smallest fix needs more, the finding is accepted and the reason says what the fix would take.
- **An accepted finding stands in the log and not in the register.** The register is for what existed before the change.
- **One round of fixes and at most two measurements.** The second is a second call of the helper: the run names no tool, and the playground's stage skill loads no skill after the switch to the work branch. A finding the second measurement still classes as the change's is accepted with the fix named. Not taken: one measurement, with a log that holds a result the fix has outdated.
- **The register is `improvements.md`,** in its entry format, and not the `tech-debt-backlog.md` of the interactive skill. The playground's spec and plan name it, and `/wrap-up` promotes to it. `/cs` is not changed; the difference is an entry of the register.
- **A failed call is repeated once, and a refused path is corrected.** Each call of the playground's tool fetches a license, and several calls in a row have not run.
- **No change to the generator, its tests or CI.** A fourth template is rendered as the third is, and `quality-file.md` has no suffix `.tmpl.md`.
- **XC-09 for the quality file,** after the model of XC-07. That `task-run` names no tool is a criterion of Task 9 alone.
- **Task 8 has no `Depends on`.** Its helper gets the files from its prompt and reads no log.
- **The tool of both trials is a command of the fixture.** A subagent of a session has no way to get a tool of a harness for one trial. What a trial then cannot show is named in both blocks and in the spec.
- **The spec was written before the user had seen it, and the plan after his yes,** as in stage 3a.
- **No runtime model in this log.** The phase Quality is planned, not built; the briefing of Task 9 draws it.
- **No question about a check script.** This session knows of no correction of the amendment.

### Review Focus

- **Behavior claims:**
  - The plan has the blocks of Tasks 8 and 9 after Task 7, each with instructions, acceptance, key locations and discoveries, and the blocks of Tasks 1 to 7 are unchanged.
  - By the spec a task run has a quality helper measure its change between the phases Review and Commit, fixes or accepts a finding the change made, sends one that existed to the improvements register, measures a second time after a fix, and holds the last result of the tool and every finding in its log.
  - By the spec and the block of Task 9, `task-run` names no quality tool, no vendor and no quality skill; the caller names the skill.
- **Plan deviations:** No plan (fix lane). The change is the stage that the spec planned after the fourth test point, and that the handoff of the playground's Task 22.1 asks for.
- **Assumptions / choices:**
  - Nothing of the tool has run in the form the spec builds on. The playground's Task 22.1 is committed and not pushed, and its live check is to come: a call in `factory-implement` after the switch to the work branch, a file under `/tmp/gh-aw/agent/` as the host sees it, a call that fails as an agent sees it, several calls in a row. The handoff file is rewritten after that check.
  - Two measurements of one file with a real change between them have not run anywhere. The classes rest on the shape of one answer of the playground's probe.
  - That a larger number in `details` is the worse one is taken from the examples "cc = 16" and "Nesting depth = 7 conditionals".
  - The shape of a finding of a whole file was not seen; the format gives it a title without a function.
  - What the amendment says about the playground comes from its files at `d6dede7`. None of it was seen in a run by this session.
  - The size of `task-run` after Task 9, about 46 KB, is an estimate.
- **Scope notes:**
  - The spec changes outside the section "`task-run`": decisions, layout, the wait-point table, a new section, inventory, consumer, stages, done when, not part, follow-ups, open points.
  - `task-run` gets a rule for a file outside the work root: a run writes `<doc-root>/improvements.md`.
  - The phase Log of the spec and of the block of Task 9 names two more headings that it does not write.
  - Nothing under `unattended/`, `skills/` or `tools/` changed, nor `README.md`.
- **Read next:**
  - `docs/work/unattended-skills/plan.md`, the block of Task 9, "The quality findings" and "Fixes and the second measurement" — the rule a run follows word for word.
  - `docs/work/unattended-skills/plan.md`, the block of Task 8, instruction 1 — the format of the quality file, which both skills include.
  - `docs/specs/unattended-skills.md`, decisions 36, 39 and 41 — why the caller names the skill, how a finding gets its class, and why a run measures twice.

### Test Evidence

On the final text of spec, plan and register.

- `python3 tools/build-unattended.py --check` → no output, exit 0. No template changed, so the generated skills are those of `f510ed0`.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for the seven skills.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0.
- `grep -n '^## Task' docs/work/unattended-skills/plan.md` → the headings end with Task 7 (960), Task 8 (1036) and Task 9 (1170), before `## Cross-Cutting Acceptance` (1306).
- `git diff -U0 docs/work/unattended-skills/plan.md | grep '^@@'` → five hunks: at the old lines 7 and 9 (preamble), after 1035 (the two new blocks) and at 1039 to 1040 and after 1045 (the cross-cutting items). The blocks of Tasks 1 to 7 span the old lines 32 to 1035 and hold no hunk.
- A count of the new IDs → T8-AC-01 to T8-AC-09 and T9-AC-01 to T9-AC-10 occur once each as a criterion.
- The preamble has 31 lines before the first task heading, as before.
- The key locations of the two blocks were resolved by `grep -n`: the headings and items of `unattended/task-run.tmpl.md`, `render_all` of `tools/build-unattended.py` (102), the lines of `README.md`, the register format of `skills/wrap-up/SKILL.md` (411–413) and the lines 107, 110, 124 and 136 of `skills/cs/SKILL.md`.
- `git diff --stat bb52e35 -- skills/cs/SKILL.md` → no output: the line numbers of the inventory hold for the base of the spec.
- `git ls-tree -r --name-only origin/main | grep '^skills/cs/'` → `skills/cs/SKILL.md`; `git log -- skills/cs/SKILL.md` → three commits, the oldest `a28dc3d` of 2026-09-14.
- No probes were used.

Not tested: nothing of Tasks 8 and 9 is built, so no trial run was made. No helper has written a quality file, and no run has read one. Whether GitHub serves `skills/cs/SKILL.md` to a reader without credentials was not looked up; the statement rests on the remote-tracking branch.

### Open Issues

- The playground's session rewrites "Not run yet" of `handoff-quality-check.md` after the live check of its Task 22.1; where the tool as it ran differs from the section "`task-quality`" of the spec, spec and the block of Task 8 are amended first (→ Task 8, before its briefing)
- A finding of a whole file and a function the change renamed are read and not seen (→ Task 8, whose trial records what it shows of either)
- How a helper finds a tool of a harness, a real `cs` on a real change, and the cost of a run with a review and a quality check show only in real runs (→ test point after Task 9)
- The playground checks its Task 22.2 against the commit of Task 9: three more inputs of `task-run`, a helper that starts up to twice, and a check outside the agent that a run was measured (→ Task 22.2 in `jira-clone-angular`; listed in the spec under "Follow-ups outside the kit")
- The branch is three commits ahead of `origin`, and four with the commit of this amendment; the playground needs the commit of Task 9 on a branch that `origin` serves (→ the user, after Task 9)
- Promoted: `/cs` and a task run write two different registers for a finding that existed before (→ improvements register)
- Promoted: `skills/cs/SKILL.md` calls itself private and is tracked on `main` (→ improvements register)
- Promoted: a quality skill for a second tool, with SonarQube as the user's example (→ improvements register)

### Context for Next Task

- Order: `/start-task 8`, then `/start-task 9`. After Task 9 the user pushes and names the commit and the skill `task-quality` to the playground's session.
- `handoff-quality-check.md` stays in this clone: the playground's session still writes to it. It can be deleted once Task 8 has read its last form.
- What the playground gets back, all of it in the spec: the skill `task-quality` at `unattended/task-quality/SKILL.md`; the tool `code-health` with the input `path`, as its Task 22.1 built it; the inputs of `task-run` and the two steps of the caller inside the phase Quality; the log sections `### Quality result` and `### Quality findings` with the states `fixed`, `accepted` and `registered`; and under "Stages and checkpoint" what the kit reads in the record of the fifth test point.
- The template is unchanged since `f510ed0`: `## Inputs` (15), `## Rules of a run` (33), `## Phases` (90) with Log (153), Review (158) and Commit (184), `## Sorting the findings` (204), `## What stops a run` (243), `## Blocked path` (281), `## Task log` (350), `## The findings file` (439), then the include of `start-task`, `## Log sections` (445) and the include of `wrap-up`.
- The spec holds the format of the quality file and the table of the quality findings once each, in "`task-quality`" and "`task-run`". The blocks of Tasks 8 and 9 repeat them, because a task session does not load the spec.
- No file under `skills/` changes in stage 3b, so the installed copies of the interactive skills stay as they are.
- The fixtures of the trials of Tasks 6.1 and 7 existed on 2026-12-14 under `/tmp/claude-1000/task-run-trial-6.1.UyUcbV/` and `/tmp/claude-1000/task-run-trial-7.wfAVg1/`.
- The lessons on wording still hold: a rule written as a condition was skipped and held as a step with an output; a section that a later phase writes is named in the earlier phase as a heading the file does not hold.
- The scan of the generator fails on `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user` and `$ARGUMENTS`; `task` does not match.

### Git State

`git diff --stat`:

```
 docs/improvements.md                |   3 +
 docs/specs/unattended-skills.md     | 233 +++++++++++++++++++++++++++---
 docs/work/unattended-skills/plan.md | 279 +++++++++++++++++++++++++++++++++++-
 3 files changed, 489 insertions(+), 26 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing and without the untracked `.openidea/`, which was there before this session:

```
 M docs/improvements.md
 M docs/specs/unattended-skills.md
 M docs/work/unattended-skills/plan.md
?? docs/work/unattended-skills/task-log/docs-plan-stage-3b.md
```

HEAD is `f510ed0`, three commits ahead of `origin/unattended-skills` at `c852292`; `main` is at `c852292`. Nothing is staged.

### Sessions

- claude-code 05e11ef1-57db-4462-8169-1500e94626a3 (2026-12-14) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/05e11ef1-57db-4462-8169-1500e94626a3.jsonl
