# docs-plan-checkpoint

### Task

Amended spec and plan at the checkpoint, after the playground's first real plan runs: decisions 13 to 19, the new Tasks 2.1 and 2.2, and Tasks 3 and 4 cut anew.

### Status

DONE

Spec and plan are amended and the user approved the plan. Nothing is built: no template, no change under `skills/`. No independent review has been performed.

### Root Cause

The plan held Tasks 3 and 4 back until the playground's first real plan run. Three runs on the pin `ad3e80b` showed what the spec had not foreseen: the workspace of a run holds the history at depth 1, a plan run wrote quick functional checks for a person and named the caller's gate, and it read code against the rule. The old cut also had its only test in the playground after the last task.

### Files Modified

- `docs/specs/unattended-skills.md` (modified) — decisions 13 to 19; the term "shared block"; the layout of `start-task` and `wrap-up` after their restructuring; two more rules of every run; `plan-run` with the rules of a plan for runs; `task-run` without its provisional mark, with its stops and five front matter fields; the section "What a consumer relies on"; three test points in the stages; open points
- `docs/work/unattended-skills/plan.md` (modified) — preamble; new Tasks 2.1 and 2.2; Tasks 3 and 4 rewritten; XC-01 replaced by XC-04, XC-05 added. The blocks of Tasks 1 and 2 are unchanged

### Files Read (Context Only)

- `~/projects/jira-clone-angular/docs/work/master/task-log/task-12.2-plan-run-real-planner.md`, lines 147–330 — the live checks and "What the plan runs show, for the kit"
- `~/projects/jira-clone-angular/docs/work/master/plan.md`, lines 713–875 — Tasks 12.2, 13 and 14, the consumer
- `~/projects/jira-clone-angular/docs/specs/playground-second-slice.md`, lines 60–145 — "What the casefile skills must do unattended"
- `origin/factory/fq-30:docs/work/fq-30/plan.md` of the playground — the plan a real run wrote: preamble, quick functional checks, dependencies, cross-cutting criteria
- `~/projects/jira-clone-angular/.github/factory/fixture.sh` (head)
- `~/projects/software-factory/handoff.md`, line 48 — where the two dropped front matter fields came from
- `skills/start-task/SKILL.md` and `skills/wrap-up/SKILL.md` in full; `skills/plan/SKILL.md` (workflow, sizing rules, task entry schema, the marker)
- `unattended/plan-run.tmpl.md`; `README.md`, section "Unattended skills"
- `docs/work/unattended-skills/task-log/task-2-plan-run-skill.md` (Key Decisions to Context for Next Task) and `docs-plan-unattended-skills.md`

### Key Decisions

Decided by the user:

- **`task-run` commits; `plan-run` does not** (spec, decision 14). Subject, staging list and "no commit for a task that cannot be finished" are the contract `plan-run` writes into every plan, and the kit's trial run can show it only when the skill makes the commit.
- **A run reads closed tasks from the tracked logs** (decision 13), not from `git log`. Not taken: a list of the closed tasks in the prompt, which the playground's record had suggested; every caller would have to supply it.
- **A plan is always the coarse direction** (decision 15). `plan-run` reads code without a limit; the recommendation had been to limit it to the files a plan names as Key Locations. The agent that executes a task searches again. Read from that, and approved: incomplete Key Locations are no stop of a task run; a block that contradicts the code is.
- **`summary` and `own_decisions` leave the front matter** (decision 16). No job reads them; the playground's task for the task run asks for five fields.
- **Merge by fast-forward, never a squash** (decision 17), so every pinned commit stays reachable.
- **Three test points in the playground** (decision 18). The first proposal of this session had one test after the last task; the user's question where the next test is planned led to the cut by test points.
- **A new section order for interactive logs** (decision 19), approved with the plan: the four shared sections of `wrap-up` stand together, and the decisions come first. Not taken: keeping the old order through a separate list of section names.
- **One task for both restructurings** (Task 2.2), approved with the plan. Alone, the change to `wrap-up` moves three sections of one file, and Task 3 would have depended on two tasks.

Decided while writing spec and plan:

- **Shape of the shared block in `start-task`:** the steps keep their numbers 1 to 7, steps 1 to 4 stand in the block, steps 5 to 7 after the marker under `## With the user`. Not taken: the interactive steps above the block, which would turn the order of execution around; and moving the casefile and boundary sections below the marker so that the block starts right after the work scope.
- **Tasks 3 and 4 are cut by path, not by concern:** the green path with the format of the log first, the stops second. After Task 3 the skill can run in the playground; the old Task 3 left a skill that says what a run writes and not how it proceeds.
- **IDs follow the append-only rule.** T3-AC-04 leaves a gap. T4-AC-01, 03, 05 and 06 moved to Task 3 as T3-AC-05 to 08 and leave gaps in Task 4. XC-01 keeps its text for Task 2 and is replaced by XC-04, because closed tasks contributed to it.
- **Trial runs in `--depth 1` clones** are the kit's own proof of the closed-task rule. In Task 3 the second run needs a fact that only the log of the first holds, so the result shows that the log was read without a transcript.
- **The rule for incomplete Key Locations stands in Task 3 with its trial,** not in Task 4: it belongs to the green path.
- **Task 3 carries a plain stop rule** (no commit, a reason), so that the pin of the second test does no harm before Task 4 adds the blocked path.
- **Added beyond the agreed points,** shown to the user with the plan: "test first, smallest change" in the phase Implement, taken from the playground's task for the task run; the form of an own decision in the creation log, which Task 2 had left to the checkpoint; "name the files written, the caller commits" in place of "end with a subject"; the branch is never rewritten after a push.
- **No rule** for the `Co-authored-by` line Copilot CLI adds, and none for the section order when `/wrap-up` merges into an older log: either order is harmless.
- **The inventory of the spec keeps the line numbers of `bb52e35`.** It classifies the old text; the layout tables say where that text stands afterwards.
- **"Spec too large for one plan" stays an open point of the spec** without a task: no real run has met such a spec.

### Review Focus

- **Behavior claims:**
  - The blocks of Tasks 1 and 2 in `plan.md` are byte for byte those of `HEAD`.
  - Every Key Location of the new task blocks exists at the stated line of the current tree.
  - In a clone with depth 1, `git ls-files` lists the task logs of a scope while `git log` shows one commit.
- **Plan deviations:** No plan (fix lane).
- **Assumptions / choices:**
  - The tracked log as the sign of a closed task assumes that every commit `task-<N>:` holds its log. That is true for a task run and for the interactive `/commit`; a commit made by hand without the log leaves the task open for a run.
  - The second and third test point need the playground to cut its Task 13 into a green path and a blocked path. That is the playground's plan and was not changed.
  - The glue sentences of Task 2.2 are named by place, not by wording.
- **Scope notes:**
  - The new section order of `/wrap-up` is the only planned change to the behavior of an interactive skill.
  - The preamble of `plan.md` has 31 lines; the layout rule says at most 30.
  - The follow-ups outside the kit are listed in the spec and were not carried out.
- **Read next:**
  - `docs/work/unattended-skills/plan.md`, Task 2.2 — the layout table and the list of allowed glue: the only task that moves text of the interactive skills.
  - `docs/specs/unattended-skills.md`, decisions 13 and 15 — the two rules every later run relies on.
  - `docs/work/unattended-skills/plan.md`, Task 3, "Phases" and "Where the included sections expect a person" — where a run departs from the included steps.

### Test Evidence

Nothing was built, so the evidence is about the facts the documents state:

- Probe for decision 13: `git clone -q --depth 1 --branch unattended-skills file://<repository> "$TMPDIR/depth1-probe"`. In the clone, `git log --format=%s` → one line, `fix: make the generator tests pass under dash`; `git ls-files 'docs/work/unattended-skills/task-log/task-*.md'` → `task-1-unattended-generator.md` and `task-2-plan-run-skill.md`. The clone lies in the session's temporary directory, never in the repository; the session's attempt to delete it was declined by the permission check.
- `gh run list --branch unattended-skills` → run 48557658511 on `ad3e80b`: success; run 48554953369 on `4a26f66`: failure, before the fix for dash. This shows T1-AC-06 and the POSIX conformance of `tests/unattended.sh` in CI, which the log of Task 2 had left open.
- `diff` of the lines from `## Task 1:` to the heading after Task 2, `HEAD` against the working tree → identical.
- `grep -n '^## ' docs/work/unattended-skills/plan.md` → Task 1 (32), Task 2 (99), Task 2.1 (189), Task 2.2 (269), Task 3 (341), Task 4 (466), Cross-Cutting Acceptance (528).
- Scan of the future shared blocks with the five patterns of the generator: `skills/start-task/SKILL.md` hits at lines 99, 125, 184 and 254 only, all in the wordings table of Task 2.2; the four sections of `skills/wrap-up/SKILL.md` have none.
- `git diff --stat bb52e35 HEAD -- skills/` → only `skills/plan/SKILL.md`, so the line numbers of `start-task` and `wrap-up` at `bb52e35` still hold.
- `grep -n 'step [0-9]' skills/start-task/SKILL.md` → lines 57, 212, 236 and 243: the four step references Task 2.2 names.
- `grep -n` of headings in `unattended/plan-run.tmpl.md`, `README.md` and `skills/commit/SKILL.md` → the lines the Key Locations state.
- `git show origin/factory/fq-30:docs/work/fq-30/plan.md` in the playground → a line `Gate (all must stay green): …` in the preamble, four quick functional checks that start with "Run `npm start`", "reuse `label-chip` if Task 2 has landed" in Tasks 3 and 5, and XC-03 about the gate.
- `grep -rln 'own_decisions'` over `docs` and `.github` of the playground → no hit; `software-factory/handoff.md:48` calls the two fields "recommended and not decided".
- `grep` in the amended spec for the earlier wording (`own_decisions`, `provisional`, `git log --format`, `existence check`, `has switched to the work branch`) → only decision 16, which names the dropped fields.
- `casefile check` → `no checks`, exit 0.

### Open Issues

- The size target of 6 KB for a task log is unmeasured (→ Task 3, trial run and the second test point).
- No real run has amended a plan with closed tasks (→ Task 4, the third test point; the trial of Task 2.1 covers it inside the kit).

### Context for Next Task

- `/start-task 2.1` changes `unattended/plan-run.tmpl.md` and the README and makes three trial runs. No file under `skills/` changes there.
- The order: Task 2.1, push, first test in the playground. Task 2.2 can run meanwhile. Task 3 starts only with the result of the first test, Task 4 with the result of the second.
- The branch is never rewritten after a push: no amend, no rebase, no fixup that is squashed later.
- Line numbers: `skills/start-task/SKILL.md` and `skills/wrap-up/SKILL.md` as at `bb52e35`, which is their current state; `unattended/plan-run.tmpl.md`, `README.md` and `skills/plan/SKILL.md` as at `ad3e80b`.
- For the playground's session: its Task 13 has to name `task-run`, be cut along the test points and move the pin before each test, and its stage skills have to say that a run reads no comments. The spec lists this under "Follow-ups outside the kit".
- A trial run needs a writable place outside the repository: `$TMPDIR` works in the command sandbox, the temporary directory of a background job does not. `rm -rf` on a path under `$TMPDIR` was declined.
- The interactive skills used in the sessions of this plan are the installed copies; they differ from the repository until the user runs `casefile skills install`.

### Git State

`git diff --stat`:

```
 docs/specs/unattended-skills.md     | 140 +++++++++-----
 docs/work/unattended-skills/plan.md | 358 +++++++++++++++++++++++++++---------
 2 files changed, 365 insertions(+), 133 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing:

```
 M docs/specs/unattended-skills.md
 M docs/work/unattended-skills/plan.md
?? docs/work/unattended-skills/task-log/docs-plan-checkpoint.md
```

Branch `unattended-skills` at `ad3e80b`, equal to `origin/unattended-skills`.

### Sessions

- claude-code c00b677a-583f-4ecb-94e7-d1ef5670918b (2026-12-10) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/c00b677a-583f-4ecb-94e7-d1ef5670918b.jsonl
