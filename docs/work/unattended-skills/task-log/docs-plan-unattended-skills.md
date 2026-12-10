# docs-plan-unattended-skills

### Task

Wrote the spec and the plan for an unattended variant of the casefile skills: two generated skills, `plan-run` and `task-run`, cut into four tasks in two stages.

### Status

DONE

Spec and plan are written and the user approved the plan. Nothing is built: no generator, no template, no change under `skills/`. No independent review has been performed.

### Root Cause

The playground factory is blocked at its Task 12.2: a run there has no human in the session, and the kit's skills wait for approvals and ask questions. The kit had no variant for such a run, and the interactive skills must keep their behavior for local use.

### Files Modified

- `docs/specs/unattended-skills.md` (new) — decisions, generator, the wordings that change in the interactive skills, `plan-run`, `task-run`, the inventory of the four skills, stages and checkpoint
- `docs/work/unattended-skills/plan.md` (new) — four tasks and three cross-cutting criteria, each task block self-contained against the spec

### Files Read (Context Only)

- `~/projects/software-factory/handoff.md` — starting point: decisions of the earlier session, measurements, requirements; read twice, the second time after the user added to it
- `skills/plan/SKILL.md`, `skills/start-task/SKILL.md`, `skills/wrap-up/SKILL.md`, `skills/commit/SKILL.md` — in full, for the inventory
- `tools/check-canon.sh`, `tools/work-scope.canon.md`, `.github/workflows/ci.yml`, `.gitignore`
- `casefile` — `SKILL_NAMES` and how `why` resolves a commit `task-<N>:` to its log
- `tests/roundtrip.sh` (head), `README.md` (headings and the section "The skills")
- `~/projects/jira-clone-angular/docs/work/master/plan.md`, lines 700–850 — Tasks 12.2 and 13, the consumer
- `~/projects/jira-clone-angular/.github/skills/factory-implement/SKILL.md` — its definition of an own decision
- `~/projects/software-factory/design/target-design-and-roadmap.md`, lines 130–290 — the task run as designed

### Key Decisions

Decided by the user:

- **Two skills by kind of run**, `plan-run` and `task-run`, in `unattended/`. `task-run` holds the run versions of `start-task`, `wrap-up` and `commit` as phases of one file. A run never loads an interactive skill, so the rule that nobody answers stands in the two templates and the interactive skills get no notice about unattended use.
- **Includes address anchor lines**, the beginning of an existing line. Rejected: markers (a second mechanism, and comments the model reads in every interactive session) and new headings in `start-task` (about 290 of 383 lines would move).
- **Spec, plan and logs of this work live in the public kit repository**, in home mode.
- **Blocked report:** it stays text that `task-run` returns; the caller provides the channel. In the playground that is the agent's own comment. The rule that no free text of the agent reaches a comment applies to the comment of the end job only.
- **Front matter of a task log** carries `summary` and `own_decisions` next to stage, task, run, gate and outcome, so that a job can print them without reading Markdown.
- Correction: user — the inventory, as taken over from the handoff, dropped the briefing (step 5) and the result report (step 7) of `start-task` for a run — in a run only the addressing of a person, the wait and the closing pair go; briefing and result keep their content and reading order and move into the task log — no check: a judgment about the content of a spec, which no script can detect.

Decided while writing spec and plan:

- **`commit` and `wrap-up` stay unchanged.** `commit` yields rules and no text worth including; the four log sections taken from `wrap-up` contain no wording that addresses a person. Only `plan` (six wordings) and `start-task` (ten) change. Where a neutral wording would lose a question of the interactive skill, the question moves into a part that is not shared (workflow step 6 of `plan`, the intro of `start-task`).
- **The generator includes `tools/work-scope.canon.md` itself**, not the block inside a skill, so the canon check stays untouched.
- **Wait-phrase scan in the generator.** Not part of the earlier agreement; approved with the plan. The pattern list is narrow on purpose: forbidding "the user" altogether would have needed three more rewordings of sentences that do not wait ("telling the user what to do").
- **`Own decisions` is one numbered list** that replaces "Decisions before starting" of the briefing and `Key Decisions` and `Plan deviations` of the interactive log. The count in the front matter is then checkable against the list.
- **No separate `Runtime model` section in the log of a run.** The diagram stands in the briefing; `Result` shows it again only when the built design differs. A second copy would work against the size target.
- **`gate` and `summary` in double quotes.** A verdict line contains a colon followed by a space; without quotes the front matter is not valid YAML and GitHub shows an error box above the log.
- **`plan-run` does not commit, `task-run` does.** This mirrors the interactive skills: `/plan` recommends its commit, `/commit` is part of the task procedure.
- **A blocked run leaves no commit**, so a log exists on the branch only with its commit. The merge rules of `/wrap-up` therefore have no counterpart in a run; a log without its commit is a leftover and is replaced.
- **Slicing.** Four tasks instead of the five to six the handoff estimated. A rewording goes into the task that needs it, because its test, the generator's scan on the real tree, exists only there. `task-run` is cut by concern: the format of the log first (Task 3), the procedure second (Task 4), so the procedure refers to an existing format.
- **Trial runs as acceptance** (T2-AC-05, T4-AC-06): an agent follows the generated skill on a scratch repository. It is the only check of behavior inside the kit before the playground's live run.
- **Anchors contain no double quote.** The directive encloses an anchor in double quotes and has no escape, so the anchor for the excerpt rule is `   Carry` and not `   Carry "What changes"`.

### Review Focus

- **Behavior claims:**
  - Every anchor that spec and plan name matches exactly one line of its source file at `bb52e35`.
  - The planned include ranges contain a wait phrase only on the lines the rewording tables list.
  - `plan.md` has four task headings that `^## Task [0-9]` finds, and each block states its facts without pointing into the spec.
- **Plan deviations:** No plan (fix lane).
- **Assumptions / choices:**
  - `plan-run` plans the first part that stands on its own when a spec is too large for one plan; a stop was the alternative.
  - 6 KB as the orientation for a task log is an estimate without a measured run.
  - The `task-run` section of the spec was written before the first real plan run and is marked provisional.
  - The interactive flexibility clause stands in this plan's preamble, because this plan is executed with the interactive skills.
- **Scope notes:**
  - The preamble of `plan.md` has 31 lines; the layout rule says at most 30.
  - The follow-ups in the software-factory and playground repositories are listed in the spec and were not carried out.
- **Read next:**
  - `docs/specs/unattended-skills.md`, section "`task-run`" — the log profile and the blocked path are the newest and least tested part.
  - `docs/work/unattended-skills/plan.md`, Task 2 — the amend rule and the flexibility clause of a run are a contract with every later task run.
  - `docs/specs/unattended-skills.md`, section "Changes to the interactive skills" — each wording has to keep the interactive behavior.

### Test Evidence

Nothing was built, so the evidence is about the facts the documents state:

- `git ls-remote origin main` → `bb52e35`: the four commits the handoff listed as unpushed are on the remote.
- `diff` of `skills/{plan,start-task,wrap-up,commit}/SKILL.md` against `~/.claude/skills` and `~/.codex/skills` → identical; no edit of an installed copy waits to be synced back.
- Anchor check, a Python one-liner counting the lines that start with each anchor: all anchors match once — `plan` 103, 284; `start-task` 91, 203, 218, 271, 277, 306, 313, 324, 336, 363; `wrap-up` 301, 306, 355, 368, 385, 406, 414.
- Scan of the planned include ranges with the five patterns of the spec: hits only at `skills/plan/SKILL.md:233` and `skills/start-task/SKILL.md:99` (two), `125`, `184`, `254`; none in the `wrap-up` sections and none in the canon file. All five lines are in the rewording tables.
- `grep` for the phrases to reword: each found at the line the tables name.
- `grep -n '^## ' docs/work/unattended-skills/plan.md` → Task 1 (32), Task 2 (99), Task 3 (187), Task 4 (275), Cross-Cutting Acceptance (350).
- `casefile check` → `no checks`.
- These were one-off commands; no probe is left in the tree.

### Open Issues

- `plan-run` on a spec too large for one plan: plan the first part or stop (→ Task 3, at the checkpoint).
- The size target of 6 KB for a task log is unmeasured (→ Task 4, trial run).

### Context for Next Task

- `/start-task 1` builds the generator. The task blocks carry what they need; the spec is the longer account.
- Line numbers in spec and plan refer to `skills/` at `bb52e35`. If `skills/` changes before a task runs, check lines and anchors again.
- The checkpoint sits between Task 2 and Task 3: the playground pins a pushed commit of this branch for its Task 12.2. Its findings are read against Tasks 3 and 4 before Task 3 starts.
- After Tasks 2 to 4 the installed copies differ from the repository until the user runs `casefile skills install`.
- Outside this repository, three documents still name the four interactive skills and need `plan-run` and `task-run`: `software-factory/design/target-design-and-roadmap.md` (line 283), `jira-clone-angular/docs/work/master/plan.md` (Tasks 12.2 and 13), and `jira-clone-angular/docs/specs/playground-second-slice.md` (table of building blocks, requirement 10).
- `plan-run` names its own log `docs-plan-creation.md`. This log is the interactive one for this scope and has another name.

### Git State

`git diff --stat`: empty; both files are untracked.

`git status --short`, without the dot-files the command sandbox adds to the listing:

```
?? .brokk/
?? docs/specs/
?? docs/work/
```

Branch `unattended-skills`, created from `main` at `bb52e35`.

### Sessions

- claude-code 97eda689-07aa-408d-9561-2671ed2f9b8a (2026-12-10) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/97eda689-07aa-408d-9561-2671ed2f9b8a.jsonl
