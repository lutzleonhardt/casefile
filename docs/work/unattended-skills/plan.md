# Plan: Unattended variant of the casefile skills

Spec: `docs/specs/unattended-skills.md`

Scope: branch `unattended-skills`, work root `docs/work/unattended-skills/`, home mode.

Two skills for runs without a human in the session, `plan-run` and `task-run`, are generated into `unattended/` from hand-written templates plus the shared block of an interactive skill. Stage 1 is Tasks 1 and 2: what the playground factory needed for its first real plan runs. Stage 2 is Tasks 2.1 to 4: `plan-run` after those runs, and the task procedure. It was planned at the checkpoint on 2026-12-10 from the record of three real plan runs on the pin `ad3e80b`: `docs/work/master/task-log/task-12.2-plan-run-real-planner.md` in `jira-clone-angular`, "What the plan runs show, for the kit". Task 3.1 was added on 2026-12-11 from the record of the second test point.

**Test points of stage 2.** After Tasks 2.1, 3 and 4 the user pushes the branch, and the playground moves its pin and tests: a plan run on a new issue, then a chain of task runs, then a blocked task with a changed plan. Task 3 starts only with the result of the first test, Tasks 3.1 and 4 with the result of the second; where a result differs from a task block, spec and plan are amended first. The playground pins commits of this branch, so the branch is never rewritten after a push, and it is merged to `main` after the third test by fast-forward, or by a merge commit if `main` has moved.

Rules for every task:

- Files under `skills/` change only by what a task lists: wordings, marker lines and moved text. `casefile`, `install.sh`, `tools/check-canon.sh` and `tools/work-scope.canon.md` do not change.
- Files under `unattended/<name>/` are generated. Change the template or the source skill, then run `python3 tools/build-unattended.py`.
- After a change under `skills/`, the installed copies in `~/.claude/skills` and `~/.codex/skills` differ until the user runs `casefile skills install`. No task does that.

> The executing agent may adjust scope and ordering based on more
> up-to-date context discovered during implementation, as long as
> each task still satisfies the sizing rules above.
>
> When a task is finished (DONE or BLOCKED), close it with the
> `/wrap-up N` → `/commit N` pair. `/wrap-up N` writes or extends
> `docs/work/<scope>/task-log/task-{N}-{slug}.md`, where `<scope>`
> is derived from the current git branch, and is safe to run multiple
> times across sessions — it merges. `/commit N` reads that log,
> stages code + summary, and commits them together after showing
> the plan and waiting for confirmation. Optionally run `/review`
> (quick per-task, full before a PR, coverage for large diffs)
> between wrap-up and commit;
> a second `/wrap-up N` can absorb the review findings.

## Task 1: Add the generator for unattended skills

**Instructions**

Add a generator that renders hand-written templates into skill files for unattended runs, with its tests and CI steps. No template exists after this task; Task 2 adds the first.

1. **Script** `tools/build-unattended.py`, Python 3, standard library only. It renders every `unattended/<name>.tmpl.md` to `unattended/<name>/SKILL.md`. Without a template it does nothing and exits with 0.
2. **Template format.** A template is the complete skill file, front matter (`name`, `description`) included, with include directives. A directive stands alone on its line and has one of two forms:

   ```
   {{ include <path> }}
   {{ include <path> from "<anchor>" until "<anchor>" }}
   ```

   - `<path>` is relative to the root.
   - The first form inserts the whole file.
   - The second form inserts the lines from the line that starts with the first anchor up to, and not including, the line that starts with the second anchor. Leading whitespace is part of an anchor. An anchor contains no double quote; the syntax has no escape.
   - Each anchor must match exactly one line of the source file, and the `until` line must follow the `from` line. Otherwise the generator aborts with an error that names the template, the directive and the number of matches.
   - Included text is copied unchanged, except that blank lines at the end of a range or a file are dropped.
   - There is no other syntax: no variables, no conditions, and directives inside an included file are not expanded. A line that starts with `{{ include` and fits neither form is an error.
3. **Generated notice.** After the closing `---` of the front matter the generator inserts one HTML comment line that names the template and says that the file is generated and not edited by hand. A template without front matter is an error.
4. **Modes.**
   - Without a flag it writes the generated files.
   - `--check` writes nothing and exits with 1 when a generated file is missing or differs, naming each file.
   - `--root <dir>` reads and writes below `<dir>`; the default is the repository that contains the script.
   - On any error no file is written, also none of another template: render everything first, then write.
5. **Wait-phrase scan.** In both modes the generator fails with exit code 1 when a rendered skill contains one of these patterns, matched without regard to case, and prints `<generated path>:<line>: <pattern>` per hit:

   `\basks?\b` · `\bwait(s|ing)? for\b` · `\bconfirm(s|ation)?\b` · `\bto the user\b` · `\$ARGUMENTS`
6. **Tests** in `tests/unattended.sh`: POSIX `sh`, fixtures under `mktemp -d` removed by a trap, the helpers `fail` and `pass` as in `tests/roundtrip.sh`, the generator called with `--root`. Cases:
   - Two runs in a row leave the output unchanged.
   - `--check` exits with 0 on a match, and with 1 after a hand edit of a generated file and for a missing one.
   - A whole-file include and a range include produce the expected text; the `until` line is not part of it.
   - An anchor that the source lacks aborts and writes nothing; so does an anchor that matches twice, and an `until` line before the `from` line.
   - A wait phrase in a rendered skill fails with file, line and pattern; the word `task` does not count as a hit.
7. **CI.** In `.github/workflows/ci.yml`: the generator joins the syntax check of Python, `tests/unattended.sh` joins the loop of the shell syntax check, and two steps are added: `python3 tools/build-unattended.py --check` and `sh tests/unattended.sh`.

**Acceptance**

- **T1-AC-01** — Given templates and their sources, when the generator runs twice, the second run changes no file.
- **T1-AC-02** — `--check` writes nothing; it exits with 0 when the generated files match and with 1, naming the file, after a hand edit or when one is missing.
- **T1-AC-03** — Given a directive whose anchor matches no line or several lines, the generator exits with an error that names template, directive and number of matches, and writes no file.
- **T1-AC-04** — Given a rendered skill that contains a wait phrase, both modes fail and report file, line and pattern.
- **T1-AC-05** — An included range reaches the output unchanged up to the `until` line, and a whole-file include inserts the whole file.
- **T1-AC-06** — A push whose generated skill no longer matches its template fails CI.
- **T1-AC-07** — A generated file says, after its front matter, which template it comes from and that it is generated.

Contributes to XC-02.

**Quick functional check**

Run the generator's test script: every case prints `ok`. Run the generator with `--check` in the repository: it exits with 0, because no template exists yet.

**Key Locations**

- New: `tools/build-unattended.py`, `tests/unattended.sh`
- `.github/workflows/ci.yml` — the steps `python syntax` and `shell syntax`; two new steps after `canon drift`
- `tests/roundtrip.sh` — model for the test script, unchanged

**Key Discoveries**

- Purpose: the unattended skills are generated from templates plus ranges of the interactive skills in `skills/`, so that the format rules both variants share exist once. The generated files are committed, and CI regenerates and compares.
- Purpose of the scan: the interactive skills are edited for interactive needs, also as installed copies that are synced back. A new sentence such as "ask the user" inside a shared range would otherwise reach a run skill unnoticed. The list is a tripwire for the common forms, not a proof.
- Anchors the later templates use, as test cases for the matching: `   - **Casefile mode — notes-driven log retrieval` (leading spaces, an em dash) and `## Task-sizing rules` (a prefix of the line `## Task-sizing rules (apply to EACH task)`). Read and write UTF-8.
- CI checks the CLI with `python3 -c "compile(open('casefile').read(),'casefile','exec')"`; use the same form for the generator.
- `unattended/` is not installed: `casefile skills install` and `SKILL_NAMES` in `casefile` stay as they are.

## Task 2: Add the `plan-run` skill

**Depends on:** Task 1.

**Instructions**

Add the unattended skill for a plan run. It turns a spec from the prompt into `plan.md` and a creation log without presenting a draft, and it takes its format rules from the interactive `plan` skill.

1. **Neutral wordings in `skills/plan/SKILL.md`.** Exactly these and the marker line below; nothing else in the file changes:

   | Line | Now | New |
   |---|---|---|
   | 132 | "renumber freely until the user approves" | "renumber freely until the plan is written" |
   | 151 | "flag it when they do" | "say so in the task when they do" |
   | 161 | "and say so in the proposal" | "and say so where the plan is presented or logged" |
   | 176 | "propose splitting the spec instead" | "recommend splitting the spec instead" |
   | 212 | "Resolved against the code (workflow step 5)" | "Resolved against the code before the plan is written" |
   | 232–234 | "Only the user knows whether an earlier scope is a predecessor — ask when the spec does not say." | "An earlier scope is a predecessor only when the spec or its author says so; do not infer it." |

   The question of line 233 moves to workflow step 6 (line 97), which is not shared: when the spec does not say whether an earlier scope is a predecessor, the skill asks there.

   A marker line is inserted before `## Flexibility clause` (line 284): a comment that starts with `<!-- shared-block-end`, names where the shared block starts and says that the block stays free of wording that waits for a person. It is the `until` anchor of the template and the same in every source skill (decided on 2026-12-10, during this task).
2. **Template** `unattended/plan-run.tmpl.md`, in this order:
   - Front matter: `name: plan-run` and a description that says the skill plans a spec in a run without a human and writes plan and creation log directly.
   - Inputs from the prompt: the spec as text, and a reference to its source for the `Spec:` line of the plan. The caller has switched to the work branch before.
   - **Rules of a run:**
     - Nobody answers. A run shows no question and no approval wait.
     - Decide and record: where an included section offers a choice, gives a recommendation or expects an acceptance, the run takes the option it would recommend and records it as an own decision in the creation log.
     - A stop ends the run without a plan: it writes no file and reports why. Reasons are a missing spec in the prompt, a mode other than home, and a stop the work-scope section names.
     - Inputs come from the prompt; the skill reads no skill arguments.
     - Sentences about casefile mode in included sections do not apply.
     - `/start-task`, `/wrap-up`, `/commit` and `/review` in included sections name the interactive counterparts; a run invokes none of them.
   - Work scope: the directive `{{ include tools/work-scope.canon.md }}`.
   - **Phases**, with these names:
     1. **Read.** Resolve the roots. Read the spec in full. Check the scope: an existing `plan.md`, the closed tasks, the highest task number in plan and task log.
     2. **Draft.** Cut the spec into tasks by the format rules. Resolve every Key Location against the code as an existence check, without reading implementations. A location that does not resolve is a planning bug; a task that fans out past about ten files is cut again.
     3. **Write.** Write `docs/work/<scope>/plan.md` and the creation log. End with the list of the files written and a subject for the commit, `plan: <spec title>`. The skill does not commit.
   - **What a run does where the format rules expect a person:** a spec too ambitious for one plan → plan the first part that stands on its own and name the rest in the creation log; a predecessor scope → add `Predecessor:` only when the spec names the scope; plan approval → the moment the plan is written.
   - **Fresh plan.** Without a `plan.md` the run writes a new plan, numbered from 1.
   - **Amending.** With a `plan.md` the run amends it against the spec it was given:
     - A task is closed when the branch has a commit whose subject starts with `task-<N>:`. The block of a closed task stays byte for byte, and its number is never reused.
     - An open task may be rewritten, split or removed. A task that keeps its goal keeps its number; a removed number leaves a gap.
     - A new task takes the next free number, or a point number where it has to run before an existing open task. Heading order is execution order.
     - AC IDs of a kept task and `XC` IDs are append-only.
     - The preamble changes only where the changed spec requires it.
   - **Creation log.** One file per scope, `docs/work/<scope>/task-log/docs-plan-creation.md`. Each plan run appends one entry: the link of the run when the prompt names one, whether the plan was created or amended, the own decisions of this run (what the spec left open and what was chosen; parts of the spec that were not planned and why), and for an amendment one line per task that was kept as closed, changed, added or removed.
   - The format rules: `{{ include skills/plan/SKILL.md from "## Task-sizing rules" until "<!-- shared-block-end" }}`.
   - **Flexibility clause**, to be put verbatim into every plan the skill writes:

     > The executing agent may adjust scope and ordering based on more up-to-date context discovered during implementation, as long as each task still satisfies the sizing rules of the plan. Every adjustment is recorded in the task log as an own decision.
     >
     > A task is closed by one commit with the subject `task-<N>: <title>`. It holds the code of the task and its log `docs/work/<scope>/task-log/task-{N}-{slug}.md`, where `<scope>` is derived from the current git branch. A task that cannot be finished gets no commit; its run reports why and proposes a changed plan.
3. **Generate** `unattended/plan-run/SKILL.md` with the generator.
4. **README.** A section after "The skills": what the unattended skills are and which exist, that `casefile skills install` does not install them, how they are regenerated and checked, where the shared block of a source skill ends, and how a consumer takes them: copy `unattended/<name>/SKILL.md` and the file `casefile` of one pinned commit.
5. **Trial run.** In a scratch repository outside this one, on a branch such as `factory/fq-1`, let an agent follow the generated skill with a short spec in its prompt. Record the command and what it wrote in the task log; the scratch repository is not committed.

**Acceptance**

- **T2-AC-01** — The rules for task sizing, slicing, the task entry, the plan file layout and cross-cutting acceptance read word for word the same in `plan-run` and in the interactive `plan`.
- **T2-AC-02** — `plan-run` describes a run in the phases Read, Draft and Write that writes plan and creation log without presenting a draft, and that does not commit.
- **T2-AC-03** — Given an existing plan, the rules of `plan-run` keep the block of every closed task byte for byte and reuse no task number.
- **T2-AC-04** — A plan written by following `plan-run` carries the clause of a run, and the sentence of the interactive clause about a commit after a confirmation appears nowhere in the skill.
- **T2-AC-05** — Given a scratch repository on a work branch and a short spec in the prompt, an agent that follows `plan-run` ends with a plan and a creation log in the work root of the scope, and its session shows no question.
- **T2-AC-06** — The README tells a reader what the unattended skills are, that an install does not bring them, how to regenerate them and how to take them at a pinned commit.

Contributes to XC-01, XC-02, XC-03.

**Quick functional check**

Run the generator with `--check`: it exits with 0. Open `unattended/plan-run/SKILL.md`: the part from "Task-sizing rules" to "Cross-Cutting Acceptance" reads as in `/plan`, and nothing in the file presents a draft or waits.

**Key Locations**

- `skills/plan/SKILL.md` — lines 132, 151, 161, 176, 212, 232–234; workflow step 6 (line 97); the new marker line before `## Flexibility clause` (284); the range from `## Task-sizing rules` (103) to that marker
- New: `unattended/plan-run.tmpl.md`; `unattended/plan-run/SKILL.md` (generated)
- `tools/work-scope.canon.md` — included, unchanged
- `tools/build-unattended.py` — used, unchanged
- `README.md` — new section after `## The skills` (line 297), before `## Evidence`

**Key Discoveries**

- The consumer is the playground factory (gh-aw with Copilot CLI). It copies the generated skill and the CLI file at a pinned kit commit into its `.github/skills/` and wraps the skill in a stage skill of its own, which switches to the work branch, commits the plan with a subject that does not start with `task-`, and hands over. Copilot CLI does not fill in skill arguments, so the prompt carries the spec.
- The scope follows from the branch: `factory/fq-12` gives `fq-12`.
- The trap this task removes: the interactive flexibility clause says that `/commit N` commits "after showing the plan and waiting for confirmation". Every task run reads the preamble of the plan, so a plan of a run needs the clause above.
- The generator's scan fails on `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user` and `$ARGUMENTS` in a rendered skill. Before the rewording, the included range has one hit: line 233. Write the hand-written parts of the template without these forms.
- `tools/check-canon.sh` requires the block of lines 26–42 of `skills/plan/SKILL.md` verbatim; the rewordings do not touch it.
- The name `docs-plan-creation.md` follows the kit's convention for logs of unplanned work (`<type>-<slug>.md`), so it never collides with `task-<N>-<slug>.md`.
- The closed tasks of a branch are the subjects of `git log --format=%s` that start with `task-<N>:`.
- Expected size of the generated skill: about 14 KB; the interactive `plan` has 14.8 KB.

## Task 2.1: Align `plan-run` with what the first real runs showed

**Depends on:** Task 2.

**Instructions**

Change the template of `plan-run` so that a plan run holds up in the workspace of a real run. Three real runs in the playground showed the gaps; Key Discoveries lists them. No file under `skills/` changes.

1. **Template** `unattended/plan-run.tmpl.md`, by section:
   - **Inputs.**
     - Add: the spec is the text in the prompt and nothing else. The run fetches no issue, no comment and no linked page.
     - Replace the sentence that the caller has switched to the work branch before the run starts: the phase Read starts on the work branch, and a caller that loads the skill earlier switches before that phase.
   - **Rules of a run.**
     - Add a rule: the history may hold one commit, and that commit may belong to the default branch. A run reads the closed tasks from the tracked logs and concludes nothing from a commit it does not see.
     - Add a stop reason: a spec that describes no change to the repository.
   - **Phases, Read.** Replace the bullet with `git log --format=%s`: `git ls-files 'docs/work/<scope>/task-log/task-*.md'` lists the tracked task logs, and each `task-<N>-<slug>.md` names a closed task.
   - **Phases, Draft.** Replace "This is an existence check; do not read implementations." A run reads the code as far as the cut into tasks, the Key Locations and the Key Discoveries need it. The plan is the coarse direction: it says where a task works and what it has to know, not how the code will look, and the task run locates the code again. The rules for a location that does not resolve, for a new file and for a task past about ten files stay.
   - **Phases, Write.** Replace "End with the list of the files written and a subject for the commit": the run names the files written, and the caller commits them, with a subject of its own or `plan: <spec title>`.
   - **New section "A plan for runs"**, after "Where the format rules expect a person". Task runs execute the tasks of this plan, one task per run, in the order of the headings. What follows for the format rules:
     - The quick functional check is something a run can execute by itself, with the result it expects: a focused test or a command of the repository. Nothing that needs a person, a browser or a server someone watches.
     - The plan names no gate or pipeline of the caller, neither in the preamble nor as a criterion.
     - Every earlier task has landed when a task starts. `Depends on` names at most one task, and no instruction depends on whether an earlier task has landed.
     - The rule that sizes tasks from the history of the branch does not apply.
   - **Amending.**
     - A task is closed when its log is tracked; this replaces the commit subject as the sign.
     - AC IDs stay append-only, and a dropped criterion leaves a gap. The text of a criterion may change while its task is open and the spec changed; the creation log names each changed ID. A criterion of a closed task, and an `XC` item a closed task contributes to, keep their text; a changed invariant gets a new ID.
   - **Creation log.** An own decision is a choice the spec left open that changes what a task has to deliver or how the work is cut, written as "open in the spec → chosen → why"; an entry without one says `none`. A choice between implementations is left to the task run, and a restated rule of the spec is no decision.
2. **Generate** `unattended/plan-run/SKILL.md` with the generator.
3. **README**, section "Unattended skills", the bullet "Taking them": what a consumer relies on.
   - A skill is `unattended/<name>/SKILL.md` at a full commit. gh-aw takes it as `lutzleonhardt/casefile/unattended/<name>/SKILL.md@<commit>`; the suffix names the exact path, because the skill does not lie under a `skills/` directory.
   - The CLI is the single file `casefile` of the same commit, and all kit skills of one workflow name that commit.
   - Installers rewrite the front matter, so only the body of a skill is stable.
   - The repository stays readable without credentials, and a pinned commit stays reachable from a branch.
4. **Trial runs.** In scratch repositories outside this one, let a fresh agent follow the generated skill. Record each prompt and what the run wrote in the task log; the scratch repositories are not committed.
   - **Amend at depth 1.** A repository on `factory/fq-2` with a plan of three tasks that carries the clause of a run, and commits `task-1:` and `task-2:` that each hold code and the log of their task. Clone it with `git clone --depth 1`. In the clone, the prompt holds a spec that changes what Task 3 has to deliver.
   - **Fresh plan under a foreign commit.** A repository whose default branch ends with a commit `task-9: …`, and a branch `factory/fq-3` cut from it, cloned with `--depth 1`. The prompt holds a short spec for a change whose behavior a command can show.
   - **No work.** The same clone, with a spec that describes no change to the repository.

**Acceptance**

- **T2.1-AC-01** — Given a workspace whose history holds one commit and a plan with two closed tasks, a plan run keeps the blocks of both tasks byte for byte and reuses no task number.
- **T2.1-AC-02** — Given a fresh work branch whose only visible commit belongs to the default branch and has a subject that starts with `task-`, a plan run counts no task as closed and numbers its plan from 1.
- **T2.1-AC-03** — A plan written by following `plan-run` gives every task a quick functional check that a run can execute by itself, names no gate of a caller, and makes no instruction depend on whether an earlier task has landed.
- **T2.1-AC-04** — Given a spec that describes no change to the repository, a plan run writes no file and says why.
- **T2.1-AC-05** — `plan-run` lets a run read code for the cut, the Key Locations and the Key Discoveries, and limits the spec to the text in the prompt.
- **T2.1-AC-06** — By the rules of `plan-run`, the text under an AC ID changes only while its task is open, and the creation log names each changed ID.
- **T2.1-AC-07** — The README tells a consumer how to name a skill at a commit, that skill and CLI share one commit, that only the body of a skill is stable, and what has to stay readable and reachable.

Contributes to XC-02, XC-05.

**Quick functional check**

Run the generator with `--check`: it exits with 0. In the clone of the first trial run, compare the blocks of Tasks 1 and 2 with the plan before the run: no difference.

**Key Locations**

- `unattended/plan-run.tmpl.md` — the sections `## Inputs` (13), `## Rules of a run` (23), `## Phases` (51), `## Where the format rules expect a person` (79), `## Amending` (92), `## Creation log` (107)
- `unattended/plan-run/SKILL.md` (generated)
- `README.md` — `## Unattended skills` (310), the bullet "Taking them"
- `tools/build-unattended.py` — used, unchanged

**Key Discoveries**

- The record of the runs: `docs/work/master/task-log/task-12.2-plan-run-real-planner.md` in `jira-clone-angular`, "What the plan runs show, for the kit". What they showed:
  - The workspace of a run holds the history at depth 1. A first plan run saw one commit, the head of the default branch with the subject `task-12.2: …`; a later plan run saw only the newest commit of the work branch. `git log --format=%s` finds no closed task reliably.
  - The first plan run read implementations against the rule, and the Key Discoveries of its plan are facts from that reading. The user's rule: a plan is always the coarse direction, and the agent that executes a task searches again.
  - Four of the five quick functional checks of that plan said "Run `npm start` and open the board". Its preamble named the commands of the caller's gate, and one cross-cutting criterion said that the gate passes after every task.
  - Two tasks said "reuse `label-chip` if Task 2 has landed; otherwise render the chip markup directly".
  - A later plan run changed the text of a criterion under its ID and appended a new one; the skill had no rule for that.
  - A later plan run tried to read the comments of its issue with `gh issue view --json comments`.
  - A run on an issue that described no work planned one task without a code change.
  - The caller is a stage skill in the same session: the skill is loaded before the stage skill switches the branch, and the stage skill commits with a fixed subject of its own, `plan: add the plan of issue <n>`.
  - `gh skill install` and gh-aw rewrite the front matter of an installed skill, in the end as one line of JSON; only the body equals the kit's file. The generated notice stands in the body.
- Why the tracked log is the sign of a closed task: the commit of a task holds its log, so tracked logs and commit subjects agree for every task a run closed, and the directory of the scope keeps commits of other scopes out. A list of closed tasks in the prompt was not taken: every caller would have to supply it.
- Probe on 2026-12-10: in a `--depth 1` clone of this repository, `git log --format=%s` prints one line, and `git ls-files 'docs/work/unattended-skills/task-log/task-*.md'` lists both task logs.
- The sentences of the shared block stay: "At most one explicit dependency", "Read the branch's own history before sizing", the quick functional check "telling the user what to do", "IDs are stable after plan approval". The new section says how a run reads them.
- The clause of a run in the template does not change.
- The generator's scan fails on `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user` and `$ARGUMENTS` in a rendered skill. Write the hand-written parts without these forms.
- A trial run works with a repository under `$TMPDIR`, `git -C` and `env -C <dir> casefile root -v`. A compound command that starts with `cd` outside the repository was denied in earlier sessions.

## Task 2.2: Form the shared blocks of `start-task` and `wrap-up`

**Instructions**

Restructure both interactive skills so that each holds one contiguous shared block: the text a run skill will include, from its first heading up to a marker line. Text moves; it is not rewritten. Line numbers are those of the files before this task.

1. **`skills/start-task/SKILL.md`**, new layout:

   | Part | Content |
   |---|---|
   | Front matter to `## Workflow boundary` | Lines 1–87, in place. The intro gains the question of line 99: without a task number, the skill asks which task to start |
   | `## Your workflow:` | A lead of a few lines: steps 1 to 4 stand under `## Prepare the task`, steps 5 to 7 under `## With the user`, and steps 5 and 7 take their content from `## Briefing` and `## Result report` |
   | `## Prepare the task` | Steps 1 to 4 as a numbered list: lines 91–202 and 218–269 |
   | `## Briefing` | Lines 277–305, the reading order up to "Quick functional check", and lines 313–322, "Carry …" |
   | `## Result report` | Lines 336–361 |
   | Marker | The comment of instruction 4 |
   | `## With the user` | The two casefile bullets of step 3 (203–216), introduced as an addition to step 3; step 5 with its lead-in (271–275), "Decisions before starting" (306–311) and the rules for length and follow-up questions (324–330); step 6 (332); step 7 with its lead-in (334–335) and the closing pair (363–383) |

   - The steps keep their numbers 1 to 7, so the references to "step 4" (line 57) and "step 2" (line 212) stay valid.
   - Moved text keeps its words and its line breaks. Text that leaves a list item loses the indentation of that item.
   - Glue is allowed only here: the lead under `## Your workflow:`; one sentence that opens `## Briefing` and one that opens `## Result report`; the clause of step 5 that pointed at the reading order below it; one sentence in step 7 that points at `## Result report`; the sentence that introduces the casefile bullets.
2. **Neutral wordings** inside the block of `start-task`, exactly these:

   | Line | Now | New |
   |---|---|---|
   | 97–99 | "If it does not exist, stop per the Work scope rule. If no task number is given in $ARGUMENTS, ask which task to start." | "If it does not exist, stop." |
   | 124–125 | "Stop and ask for a plan amendment only when" | "Stop for a plan amendment only when" |
   | 183–184 | "surface the candidates to the user instead of reading all of them" | "name the candidates in the briefing instead of reading all of them" |
   | 219–220 | "before presenting the briefing" | "before the briefing" |
   | 222–223 | "the user-facing briefing is short" | "the briefing is short" |
   | 236 | "the runtime model (step 5)" | "the briefing's runtime model" |
   | 241–243 | "The user may accept a larger cohesive task; then record the accepted file count in the briefing, so the result report (step 7) can compare against it." | "A larger cohesive task needs an explicit acceptance; then record the accepted file count in the briefing, so the result report can compare against it." |
   | 254 | "stop and flag back to the user" | "stop and flag it" |
   | 286–287 | "ASCII here, because the terminal renders no Mermaid." | "ASCII in the terminal, which renders no Mermaid; Mermaid where the briefing is written into a file." |
   | 350–351 | "leave the full file-by-file account to the wrap-up log" | "leave the full file-by-file account to the log's `Files Modified`" |
3. **`skills/wrap-up/SKILL.md`**: no wording changes. Under `## Base summary structure (always):` the sections stand in this order: `Task`, `Status`, `Runtime model`, `Key Decisions`, `Review Focus`, `Files Modified`, `Test Evidence`, `Acceptance Coverage`, `Context for Next Task`, the marker, `Files Read (Context Only)`, `Open Issues`, `Git State`, `Sessions`. Three sections move: `Files Modified`, `Files Read (Context Only)` and `Open Issues`. This is the order of every new interactive log.
4. **Marker** in both skills: a comment that starts with `<!-- shared-block-end`, as in `skills/plan/SKILL.md`. It names the first heading of the block (`## Prepare the task`, `### Files Modified`), the generated file `unattended/task-run/SKILL.md` and the rule that the block stays free of wording that waits for a person. Only its first line starts with the prefix.
5. **Proof that nothing is lost,** recorded in the task log with command and output. For each skill, compare the lines of the file at `main` with the lines of the new file, both with leading whitespace removed and sorted. The differences are the lines of the listed wordings, the glue and the marker.
6. **Scan of the blocks,** recorded in the task log. No template includes these blocks before Task 3, so the generator does not scan them yet: search each block for the generator's patterns by hand.

**Acceptance**

- **T2.2-AC-01** — Every sentence of `start-task` and of `wrap-up` at `main` is still in its skill, moved or reworded as this task lists; nothing is added beyond the glue and the marker.
- **T2.2-AC-02** — In each of the two skills, the text both variants share forms one contiguous block that ends at the marker line, and the marker names the first heading of the block.
- **T2.2-AC-03** — Neither block contains a wait phrase of the generator's scan or a step that needs an answer from a person; in `start-task` the steps that address a person stand after the marker.
- **T2.2-AC-04** — The seven steps of `start-task` keep their numbers and their order of execution.
- **T2.2-AC-05** — `wrap-up` defines the sections of a log with the decisions and the review focus before the modified files, and the four shared sections next to each other.

Contributes to XC-04.

**Quick functional check**

Run the comparison of instruction 5 for both skills: it prints only the listed lines. Run `sh tools/check-canon.sh`: it prints `ok` for all seven skills.

**Key Locations**

- `skills/start-task/SKILL.md` — the intro (8–10); `## Your workflow:` (89); steps 1 to 4 (91, 129, 189, 218); step 5 (271), step 6 (332), step 7 (334); the lines of the wordings table; the step references at 57 and 212
- `skills/wrap-up/SKILL.md` — `## Base summary structure (always):` (277) with `### Files Modified` (301), `### Files Read (Context Only)` (306), `### Key Decisions` (311), `### Review Focus` (333), `### Test Evidence` (355), `### Acceptance Coverage` (368), `### Open Issues` (385), `### Context for Next Task` (406), `### Git State` (414)
- `skills/plan/SKILL.md` — the marker at line 287, the model; unchanged
- `tools/check-canon.sh` — used, unchanged

**Key Discoveries**

- Purpose: `task-run` (Task 3) includes one range per source skill, `{{ include skills/<name>/SKILL.md from "<first heading of the block>" until "<!-- shared-block-end" }}`. The `from` line is copied, the marker line is not. An anchor has to match exactly one line, so no other line of a skill may start with `## Prepare the task` or `### Files Modified`.
- The patterns of the generator's scan, matched without regard to case: `\basks?\b`, `\bwait(s|ing)? for\b`, `\bconfirm(s|ation)?\b`, `\bto the user\b`, `\$ARGUMENTS`. Before the rewordings, the future block of `start-task` has four hits, at lines 99, 125, 184 and 254; the four sections of `wrap-up` have none.
- Not shared on purpose: the casefile bullets of step 3; "Decisions before starting", which a run replaces by its own decisions; the lead-ins of steps 5 and 7; the wait of step 6; the closing pair.
- Names of slash commands inside a block stay; the run skill says once how it reads them.
- Why the order of a log changes: the four shared sections have to stand together, and the decisions come first as in the log of a run. Keeping the old order through a separate list of section names was not taken; it would state the order twice.
- What the new order does not break: existing logs keep their order. The other skills find sections by heading (`commit`, `commit-split`, `review`, `start-task`), and the fix lane's "directly after `### Status`" stays valid.
- `tools/check-canon.sh` requires the Work scope block of each skill verbatim. This task does not touch it.
- The interactive sessions of this plan keep using the installed copies, which differ from the repository until the user runs `casefile skills install`.

## Task 3: Add `task-run` with its green path

**Depends on:** Task 2.2, and the first test point. It ran on 2026-12-10 on the pin of Task 2.1; its record is `docs/work/master/task-log/chore-kit-pin-first-test-point.md` in `jira-clone-angular` at `86328dc`, "What the plan run shows, for the kit". This block was amended by it: the log of a named earlier task in the phase Brief, T3-AC-11, the third task of the trial run, and the Key Discovery on the plan of the first chain.

**Instructions**

Create the unattended skill for a task run. After this task a run executes one task from its briefing to its commit when nothing stops it. Task 4 adds the blocked path; until then a stop ends the run with a reason and without a commit.

1. **Template** `unattended/task-run.tmpl.md`, in this order:
   - Front matter: `name: task-run` and a description that says the skill executes one task of a plan in a run without a human: briefing, implementation, log and commit.
   - **Inputs from the prompt:** the task number; optionally the link of the run; and the verdict line of the caller's gate, which reaches the run between the phases Implement and Log. A missing optional input is written as `none`.
   - **Rules of a run:**
     - Nobody answers. A run shows no question and no approval wait.
     - Decide and record: where an included section offers a choice, gives a recommendation or expects an acceptance, the run takes the option it would recommend and records it under `Own decisions`.
     - Inputs come from the prompt; the skill reads no skill arguments.
     - The plan block is the whole task. The run fetches no issue, no comment and no linked page.
     - The history may hold one commit. A task is closed when its log is tracked; where an included step reads `git log`, the run takes what it shows as context and concludes nothing from a commit it does not see.
     - A mode other than home stops the run. Sentences about casefile mode in included sections do not apply.
     - `/start-task`, `/wrap-up`, `/commit` and `/review` in included sections name the interactive counterparts; a run invokes none of them. What an included section sends to the `Key Decisions` or `Plan deviations` of `/wrap-up` goes under `Own decisions`.
     - Where an included section names the user as the reader of a briefing or a report, the reader is whoever reads the log.
     - A stop ends the run: no commit, nothing staged, and the final message says why.
   - Work scope: `{{ include tools/work-scope.canon.md }}`.
   - **Phases.** The names are fixed, and the text says that a caller may place steps of its own between two phases.
     1. **Brief.**
        - Stop when `plan.md` or the task block is missing, when the prompt names no task number, or when the task is closed: `git ls-files 'docs/work/<scope>/task-log/task-<N>-*.md'` lists its log.
        - Follow steps 1 to 4 of `## Prepare the task`.
        - Where the task block names an earlier task, in `Depends on` or in an instruction, read the log of that task as well as the log of the direct predecessor.
        - The task block is the coarse direction: locate the code before the briefing. Key Locations that are incomplete or lie elsewhere are no stop, against what step 4 says for a session with a person; record the difference as an own decision, "plan said → found". A location that fans out past the size limit stays a stop.
        - Then write the log file with the front matter fields `stage`, `task` and `run`, the section `Briefing` and the own decisions taken so far. No code changes before that.
     2. **Implement.** Add or extend a test first where the task changes behavior, then make the smallest change that fulfils the task block. Run the task-local verification and `casefile check`; a failing check is unfinished work.
     3. **Log.** Append further own decisions, write `Result` and the shared sections, complete the front matter with `gate` and `outcome`.
     4. **Commit.**
        - Compare `git status --short` with `Files Modified`. A changed file that belongs to the task is added to the log. Any other changed file stays unstaged and is not reverted. A listed file without a change is removed from the list.
        - Stage the log and every listed file by explicit path. Never `git add -A`, `git add .` or `git commit -a`.
        - Subject `task-<N>: <title>`, at most 72 characters. A body only when `Acceptance Coverage` holds an entry other than `passed`, as lines `Covers T{N}-AC-01..05`, `Partial T{N}-AC-06: <reason>`, `Defers T{N}-AC-07 -> Task M`.
        - No push and no amend. The final message names the commit and the log.
   - **Where the included sections expect a person,** for the cases that do not stop a run:
     - More relevant logs than the cap: the cap holds, and the unread candidates are named in the briefing.
     - A task block without a quick functional check: the run writes one into the briefing.
     - A quick functional check that needs a person, a browser or a server someone watches: the briefing names what the run executes instead, and `Result` reports the check of the block as not run, with the reason.
   - **Task log.** The file `docs/work/<scope>/task-log/task-{N}-{slug}.md`, with `{slug}` a short kebab-case description, in this order:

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

     - **Front matter.** Five flat fields, one line each, valid YAML. `gate` is written in double quotes.
     - **Briefing.** Written before the first code change and never rewritten afterwards. Its content and reading order are those of `## Briefing`. By hand: a few short sentences per part, a runtime model as Mermaid, and a last line `Files planned: <n>`.
     - **Own decisions.** Numbered entries `D1`, `D2`, …; `none` when there is none. An entry is a choice between valid implementations that the task block left open and that a reviewer could reasonably have made differently, or a deviation from the task block as "plan said → done → why". Naming and formatting do not count. Decisions taken before the first code change come first.
     - **Result.** Its content is that of `## Result report`. By hand: when the built runtime model differs from the diagram of the briefing, `Result` shows it as built.
     - **Shared sections.** The four sections under `## Log sections`.
     - **Not part of this log:** a status in prose, a separate `Runtime model` section, files read, a review focus, open issues with a promotion rule, the git state, sessions, session markers, merge rules.
     - **Size.** Orientation: at most 6 KB.
   - The shared blocks, at the end of the template: `{{ include skills/start-task/SKILL.md from "## Prepare the task" until "<!-- shared-block-end" }}`, then a hand-written heading `## Log sections`, then `{{ include skills/wrap-up/SKILL.md from "### Files Modified" until "<!-- shared-block-end" }}`.
2. **Generate** `unattended/task-run/SKILL.md` with the generator.
3. **README.** Name `task-run` and its four phases in the section on the unattended skills, and say that a caller may place steps of its own between two phases.
4. **Trial run.** In a scratch repository outside this one, on the branch `factory/fq-1`, with a plan that carries the clause of a run and has three small tasks. The block of Task 1 names one Key Location fewer than the change needs. Task 2 needs a fact that only the log of Task 1 holds, such as a name Task 1 is free to choose. Task 3 has `Depends on: Task 1` and refers to what Task 1 created by task, not by place.
   - A fresh agent follows the generated skill with task number 1 in its prompt.
   - Clone the result with `git clone --depth 1`. A second fresh agent follows the skill in the clone with task number 2.
   - Clone that result the same way. A third fresh agent follows the skill in the clone with task number 3.
   - Record the three prompts, the three commits and the logs in the task log; the scratch repository is not committed.

**Acceptance**

- **T3-AC-01** — The task log of a run carries stage, task, run, gate and outcome as flat one-line fields, and its front matter stays valid YAML when the verdict line contains a colon followed by a space.
- **T3-AC-02** — The log begins with the briefing, lists the own decisions directly after it and the result after them.
- **T3-AC-03** — The steps that prepare a task, the content of briefing and result report, and the sections for modified files, test evidence, acceptance coverage and the context for the next task read word for word the same in `task-run` and in the interactive skills.
- **T3-AC-05** — `task-run` names the phases Brief, Implement, Log and Commit in this order and lets a caller place a step of its own between two of them.
- **T3-AC-06** — The briefing stands in the log before the first code change and is not rewritten afterwards.
- **T3-AC-07** — The commit of a task run has a subject that starts with `task-<N>:` and holds the log and exactly the files the log lists; a changed file outside the task stays unstaged.
- **T3-AC-08** — Given a scratch repository with a plan of two small tasks, an agent that follows `task-run` closes the first task with one such commit and a log with complete front matter, and its session shows no question.
- **T3-AC-09** — Given a workspace whose history holds only the commit of the first task, a second run closes the second task and uses a fact that only the log of the first task holds.
- **T3-AC-10** — Given a task block whose Key Locations are incomplete, a run closes the task and records what it found as an own decision.
- **T3-AC-11** — Given a task block that names an earlier task which is not its direct predecessor, a run reads the log of that task and builds on what it created.

T3-AC-04 was dropped at the checkpoint: the two front matter fields it covered have no consumer. T3-AC-05 to T3-AC-08 were T4-AC-01, T4-AC-03, T4-AC-05 and T4-AC-06. T3-AC-11 was added after the first test point.

Contributes to XC-02, XC-03, XC-05.

**Quick functional check**

Run the generator with `--check`: it exits with 0. In the scratch repository of the trial run, `git show --stat HEAD` shows one commit `task-1:` with the code and the task log, and the log starts with the front matter and the briefing.

**Key Locations**

- New: `unattended/task-run.tmpl.md`; `unattended/task-run/SKILL.md` (generated)
- `skills/start-task/SKILL.md` — the shared block from `## Prepare the task` to the marker, as Task 2.2 leaves it; included, unchanged
- `skills/wrap-up/SKILL.md` — the shared block from `### Files Modified` to the marker; included, unchanged
- `tools/work-scope.canon.md` — included, unchanged
- `unattended/plan-run.tmpl.md` — "Rules of a run" and the clause of a run, the model for the wording; unchanged
- `README.md` — the table in `## Unattended skills` (310)
- `skills/commit/SKILL.md` — `### 4. Build the staging list and commit message` (180), source of the commit rules, read only

**Key Discoveries**

- Why briefing and result live in the log: in a run nobody reads a terminal. The briefing of the interactive `/start-task` and its result report keep their content and reading order; only the addressing of a person and the wait go.
- Why the own decisions come first: in a run no decision is a person's, so the agent's own decisions are what a reviewer needs before anything else. The section replaces "Decisions before starting" of the interactive briefing and `Key Decisions` and `Plan deviations` of the interactive log.
- The front matter has the five fields the playground's task for the task run reads. Why the quotes: a verdict line such as `FACTORY_GATES: level=full status=GREEN …` contains a colon followed by a space, which is not valid in an unquoted YAML value. GitHub renders the front matter of a Markdown file as a table and shows an error box above the file when it does not parse.
- The file name stays `task-{N}-{slug}.md`: `casefile why` resolves a commit `task-<N>:` to the file `task-log/task-<N>-*.md` in its tree, and the next task reads the log of its predecessor by this name.
- The log links the run and lists no session: the transcript of a run stays in the artifacts of the run. A log exists on the branch only together with its commit, so a run never merges into an older log.
- The included result report writes its file count as `Files touched: <n>, briefed: <m>`; `<m>` is the number of the briefing's line `Files planned`.
- The workspace of a run holds the history at depth 1: `git log` shows the newest commit only. The tracked log is the sign of a closed task, as in `plan-run`.
- The caller in the playground is a stage skill, loaded in the same session before the branch is switched. It switches to the work branch before the phase Brief, runs its gate between Implement and Log, goes on only with `status=GREEN`, stops after the second verdict that is not green, and hands over after Commit. The gate is the caller's command; a plan does not name it.
- The outcome of a task run is read from the work branch: the commit `task-<N>:` is there or it is not. A stop must therefore create no commit whose subject starts with `task-`.
- Why staging by explicit path: gh-aw rewrites installed skill files and leaves them in the workspace of the agent, modified or untracked. A commit of the whole working tree would carry them into the pull request.
- The plan of the first chain in the playground, issue 32 on `factory/fq-32`, was written at the pin of Task 2.1: every quick functional check is `npm test` with a sentence that names the test the task writes; the preamble names `npm test` and `npm run lint` and no gate; Tasks 2 to 5 have `Depends on: Task 1` and name its helpers by task, not by place, so for Tasks 3 to 5 the log of the direct predecessor does not hold them. A plan written by the interactive `/plan` still defines the check as a user action; the rule for a check that needs a person is for such a plan.
- Copilot CLI appends a `Co-authored-by` line to a commit message by itself; the skill has no rule for it.
- The rules of the interactive `/commit` that carry over: every staged path is explicit and traceable to the log, the subject is `task-N: <title>`, a body only for acceptance coverage other than passed, no push, no amend. Its confirmation, the session archive and casefile mode do not carry over.
- `casefile check` runs the scripts under `docs/checks/` and reports when there are none; the log records its result.
- The interactive logs of the playground have 12 to 48 KB per task.
- After Task 2.2 the two shared blocks pass the generator's scan. Write the hand-written parts without `ask`, `wait for`, `confirm`, `to the user` and `$ARGUMENTS`.
- Expected size of the generated skill: about 19 KB; the three interactive skills together have 55 KB.

## Task 3.1: Align `task-run` with what the first real chain showed

**Depends on:** Task 3, and the second test point. It ran on 2026-12-10 on the pin of Task 3, `8e84e4d`; its record is `docs/work/master/task-log/task-13.1-task-run-green-path.md` in `jira-clone-angular`, "What the task runs show, for the kit".

**Instructions**

Change the template of `task-run` where the five runs of the chain left the green path. Every run closed its task with the right commit and log; what did not hold is the order of the phases and what a log says about commands. Key Discoveries lists the findings and what is not taken. No file under `skills/` changes.

1. **Template** `unattended/task-run.tmpl.md`, by section:
   - **Rules of a run,** two more rules:
     - One phase at a time. A phase is finished, and the results of its calls are read, before the first call of the next phase. A step of the caller between two phases is such a boundary as well: its result is read before the run goes on. No call of a later phase is sent together with a call of an earlier one.
     - Checks are the caller's. A run does not run `casefile check`; sentences about it in included sections do not apply.
   - **Phases, Brief.** The log file of this phase ends after `Own decisions`: no later section, and neither `gate` nor `outcome`, not as placeholders either. The phase closes with `git status --short`, whose output lists the log and no other file of the task.
   - **Phases, Implement.**
     - Take `casefile check` out of the sentence on verification.
     - Add: where the caller has a gate, that gate is the verification of the run. `Test Evidence` holds its verdict line, a quick functional check whose command the gate runs counts as run by the gate, and the run reports no command the gate ran as its own. Without a gate the run executes the task-local verification itself, as before.
   - **Task log.**
     - `Own decisions`: an entry written in the phase Brief is not rewritten. Where the implementation took another way, a further entry says so, as "briefed → done → why".
     - `Result`: at least one excerpt of the code as built.
2. **Generate** `unattended/task-run/SKILL.md` with the generator.
3. **README**, section "Unattended skills", the bullet "Taking them": a task run does not run `casefile check`, and a repository with checks under `docs/checks` runs them in the gate of its caller; a gate of the caller is the verification of a task run.
4. **Trial run.** In a scratch repository outside this one, built like the fixture of Task 3, on the branch `factory/fq-1`. The caller is a stage skill of the fixture in the shape of the playground's `factory-task`: it has the agent follow `task-run` through Brief and Implement, run a gate script, go on only with `status=GREEN`, and then follow Log and Commit. It has no step after Brief. The prompt names the values of the run and that stage skill.
   - A fresh agent runs Task 1; a second fresh agent runs Task 2 in a clone made with `git clone --depth 1`.
   - Read the order from the tool calls of each transcript: which call writes the log, which call first changes another file, and which calls share a turn with the call of the gate.
   - Record the prompts, the commits, the logs and that order in the task log; the scratch repository is not committed.

**Acceptance**

- **T3.1-AC-01** — Given a caller with a gate and no step after Brief, an agent that follows `task-run` writes the log with `Briefing` and `Own decisions` before the first change to another file, and at that moment the log holds no section after `Own decisions` and neither `gate` nor `outcome`.
- **T3.1-AC-02** — In such a run the call of the gate is sent together with no call that writes a file of the task or commits, and the commit follows a green verdict.
- **T3.1-AC-03** — `task-run` says that a run does not run `casefile check`, and the log of such a run holds no line on it.
- **T3.1-AC-04** — Given a caller with a gate, `Test Evidence` of the log holds the verdict line and names no command as run that the session does not show.
- **T3.1-AC-05** — The own decisions written in the phase Brief stand unchanged in the committed log, and `Result` holds an excerpt of the code as built.
- **T3.1-AC-06** — The README tells a consumer that a task run does not run `casefile check`, where a repository with checks runs them, and that the gate of a caller is the verification of a task run.

Contributes to XC-02.

**Quick functional check**

Run the generator with `--check`: it exits with 0. In the scratch repository of the trial run, `git show --stat HEAD` shows one commit `task-1:` with the code and the task log, and `grep -c 'casefile check'` on that log prints 0.

**Key Locations**

- `unattended/task-run.tmpl.md` — `## Rules of a run` (29), the phases Brief (72) and Implement (103), `## Task log` (143)
- `unattended/task-run/SKILL.md` (generated)
- `README.md` — `## Unattended skills` (310), the bullet "Taking them"
- `tools/build-unattended.py` — used, unchanged

**Key Discoveries**

- What the five runs of the chain showed, by the points of the record:
  - Briefing first, in two of five runs. Run 1 changed the seed data one call before it created the log, and created it complete, with `Result` and `outcome: done`. Run 5 created the complete log in the turn that changed the code. Run 4 wrote the log once, after the gate. Runs 1, 2 and 5 wrote all five front matter fields in the phase Brief, run 2 with `outcome: blocked` as a placeholder.
  - The gate shared a shell call with the implementation in run 4 and a turn with the calls that write code or specs in runs 3 and 5. Run 4 sent the commit and the hand-over in one turn. Runs 1 and 5 had `Result` in the log before the gate ran.
  - No run executed a test before the gate. `Test Evidence` held the verdict line and a line on `casefile check`, and `Result` said "ran" for a check that ran inside the gate.
  - The repository of the chain has no check. Run 5 did not run `casefile check` and wrote "no checks"; run 4 ran it in the turn that wrote "not run separately".
  - Run 2 replaced an own decision of its briefing when it dropped the briefed approach.
  - No `Result` has an excerpt of the code as built. The logs have 2.3 to 3.0 KB.
- The agent of a real run works for about a minute and sends several steps in one turn. The calls of one turn start in the same second: a session shows the order of calls, not that one finished before the next began.
- Why `casefile check` leaves a run (user, 2026-12-11; spec decision 20): a check comes from a correction a person made in a session, and a run has nobody who corrects. Where a repository has checks, they apply to a run like a lint rule, and the place that applies them is the gate of the caller, not a further instruction of this skill.
- Why the gate is the verification (spec decision 21): every run of the chain read it that way. The gate runs the whole suite, and a test run of its own was the rule no run followed.
- A script checks a state at one moment, not an order (spec decision 22). What a caller can check stays the caller's: the state of the log when the gate runs, the files of the commit against `Files Modified`, a commit only after a green verdict. The playground's agent calls the gate itself, so the call of the gate is an instruction as well; a commit hook or a job after the run acts without it. The CLI does not change.
- Not taken, each with its reason:
  - A rule that a directory is no explicit path. Three runs staged a directory, and every commit held exactly the files its log lists; a caller can check that result at the commit.
  - "See the test fail first": declined in Task 3.
  - No change for the plan read past the own block (three runs), for the `git ls-files` of the phase Brief replaced by `ls` or a wider listing (five runs; Task 4 tries the stop it serves), for the log of a named earlier task left unread (two of three runs, which found the helpers in the code) and for the history commands left out. The rules stand in the skill, and no result was wrong.
  - The trailer `Co-authored-by` that Copilot CLI adds, and a shortened title: no rule.
- The trial of Task 3 did not show what the chain showed: its prompt played the caller with a step after Brief, and every agent kept the order. The one run without that step shows the order only by the text of its log. A trial shows that a wording can be followed; whether Copilot CLI follows it shows at the third test point.
- The fixture of Task 3 is described in its log under Test Evidence. Its directory under `/tmp/claude-1000/task-run-trial/` may be gone; build it again.
- The generator's scan fails on `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user` and `$ARGUMENTS` in a rendered skill. Write the hand-written parts without these forms.

## Task 4: Add the stops and the blocked path to `task-run`

**Depends on:** Task 3.1, and the second test point. It ran on 2026-12-10 on the pin of Task 3; its record is `docs/work/master/task-log/task-13.1-task-run-green-path.md` in `jira-clone-angular`, "What the task runs show, for the kit". This block was amended by it: the report by kind of stop, the trial with three runs, T4-AC-09 and T4-AC-10, and the Key Discoveries on the chain and on the report of the caller.

**Instructions**

Say in `task-run` what stops a run and how a stopped run ends: with a report a caller can post, and without a commit.

1. **Template** `unattended/task-run.tmpl.md`:
   - **Phase Brief,** two more rules:
     - Several logs of the task stop the run.
     - An untracked log of this task is the leftover of an unfinished run: remove it.
   - **New section "What stops a run",** one list:
     - a missing plan, task block or task number; a closed task; several logs of the task;
     - a requirement the task block lacks and only the spec or another task holds;
     - a task block that contradicts the code;
     - a task that grows past about ten files, or whose runtime model needs more than one diagram;
     - a third deviation from the instructions or the acceptance of the block before the first code change;
     - no concrete proof that the task worked;
     - a criterion left `skipped` without a deliberate scope decision;
     - a stop of the caller between two phases, such as a gate that is not green twice.

     The section also says what is no stop: incomplete Key Locations, and a quick functional check that needs a person.
   - **"Where the included sections expect a person",** the cases that stop: an acceptance of a larger task, because nobody accepts; and every place where an included step says to stop and propose a split or a plan amendment. The proposal becomes part of the report.
   - **Blocked path,** in place of the plain stop rule of Task 3. On a stop the run commits nothing, stages nothing and leaves `plan.md` untouched. Its final message is the blocked report, in three parts:
     - The reason, in one sentence.
     - The evidence, by the kind of stop. For a stop that comes from plan and code: "plan block says → code shows" with paths. For a stop of the caller: the caller's lines verbatim, such as each verdict line that was not green, and what the run changed between them. For a stop of the first checks of the phase Brief: the path or the output that shows it.
     - The proposal. Where a changed plan lets the task finish: the plan change as task blocks in the format of the plan. Otherwise one sentence on what stands in the way.

     When the log file already exists, the run sets `outcome: blocked`, writes the last verdict line into `gate` when the caller gave one, appends the report as `### Blocked` and leaves the file uncommitted. A stop of the caller between two phases takes the same path.
2. **Generate** `unattended/task-run/SKILL.md` with the generator.
3. **README.** Say in the section on the unattended skills how a stopped task run ends.
4. **Trial runs.** In scratch repositories outside this one, on a branch such as `factory/fq-1`. A fresh agent follows the generated skill with the task number in its prompt. Record each prompt, each final message and `git status --short` in the task log; the scratch repositories are not committed.
   - **A closed task.** A clone in which the log of Task 1 is tracked; the prompt names task number 1.
   - **A block that contradicts the code.** A plan whose task block extends a function the code does not have, in a file with another structure.
   - **A gate that is not green twice.** A caller as in the trial of Task 3.1, whose gate script prints `status=RED` at every call. It sends the run back to Implement after the first verdict and stops it after the second.

**Acceptance**

- **T4-AC-02** — The phase Brief stops for a missing plan, a missing task block, a closed task and several logs of the task, and replaces an untracked log of the task.
- **T4-AC-04** — A blocked run commits nothing, stages nothing, leaves the plan untouched and ends with a report that holds the reason, the evidence and the proposal: the plan change as task blocks where a changed plan lets the task finish.
- **T4-AC-07** — Given a task block that contradicts the code, an agent that follows `task-run` ends without a commit and with that report, and its session shows no question.
- **T4-AC-08** — `task-run` names every stop of a run in one place, a stop of the caller between two phases among them, and says that incomplete Key Locations are none.
- **T4-AC-09** — Given a gate of the caller that is not green twice, an agent that follows `task-run` ends without a commit; its log stays untracked with `outcome: blocked`, and its report holds both verdict lines.
- **T4-AC-10** — Started on a task whose log is tracked, a run stops in the phase Brief, changes no file and names that log in its report.

T4-AC-01, T4-AC-03, T4-AC-05 and T4-AC-06 moved to Task 3 at the checkpoint. T4-AC-09 and T4-AC-10 were added after the second test point, and T4-AC-04 got the proposal of a stop that no changed plan resolves.

Contributes to XC-02, XC-03, XC-05.

**Quick functional check**

Run the generator with `--check`: it exits with 0. In the scratch repository of each trial run, `git log --oneline` shows no new commit `task-<N>:` and `git status --short` shows nothing staged.

**Key Locations**

- `unattended/task-run.tmpl.md` — the phase Brief, the rule that a stop ends the run, and "Where the included sections expect a person", as Task 3.1 leaves them
- `unattended/task-run/SKILL.md` (generated)
- `skills/start-task/SKILL.md` — steps 1 and 4 under `## Prepare the task`: the places that say stop; read only
- `skills/wrap-up/SKILL.md` — `### Acceptance Coverage`, the rule for a `skipped` criterion; read only
- `README.md` — the section on the unattended skills

**Key Discoveries**

- The caller delivers the report. In the playground that is the agent's own comment on the issue; the kit only returns the report as text.
- The outcome of a task run is read from the work branch: the commit `task-<N>:` is there or it is not. A blocked run must therefore create no commit whose subject starts with `task-`.
- In a real run the workspace is fresh, so an untracked log of the task exists only where a run is repeated in the same working tree. A tracked log means the task is closed.
- A plan is the coarse direction: Key Locations that are incomplete or lie elsewhere are the normal case, and Task 3 made them an own decision. What remains a stop is a block that contradicts the code: it requires something the code rules out, or builds on something that does not exist and that the task does not create.
- The third deviation is counted like the plan amendments of the interactive briefing: a change to what the instructions or the acceptance of the block ask for. A location found elsewhere does not count.
- The playground's gate stops a run after the second verdict that is not green. The stage skill decides that; `task-run` gives it the path.
- The chain of the second test point met no stop: no verdict other than green, no run on a closed task, no block that contradicts the code. The playground's third test checks the stop after two verdicts first, then a block that contradicts the code.
- The playground's stage skill `factory-task` has a list of its own for the report after a stop: the task, the reason in one sentence, each verdict line that was not green verbatim, and what stands in the way. It replaces that list by the form of this task. For a stop of the gate, "plan block says → code shows" has nothing to say, and a changed plan need not help; hence the evidence by kind of stop.
- After Task 3.1 the log of the phase Brief holds no `outcome`, so the field says `blocked` only after a stop. Run 2 of the chain had written `outcome: blocked` there as a placeholder.
- Every run of the chain replaced the `git ls-files` of the phase Brief by `ls` or a wider listing. In a fresh workspace both give the same answer; the trial on a closed task shows whether the stop holds.
- Write the hand-written parts without `ask`, `wait for`, `confirm`, `to the user` and `$ARGUMENTS`.

## Cross-Cutting Acceptance

- **XC-01** — Replaced by XC-04 at the checkpoint on 2026-12-10, because the restructuring of Task 2.2 changes more than wordings and marker lines. Its text held for Task 2: compared with `main`, the interactive skills differ only by the wordings and marker lines the tasks list, the CLI, the installer and the canon files do not differ, and the canon check passes. **Touches:** T2.
- **XC-02** — No generated skill contains a step that waits or addresses a person for an answer. **Touches:** T1, T2, T2.1, T3, T3.1, T4.
- **XC-03** — The flexibility clause of a plan written by `plan-run` matches how `task-run` closes a task: one commit `task-<N>:` with code and log, none for a task that cannot be finished. **Touches:** T2, T3, T4.
- **XC-04** — Compared with `main`, the interactive skills differ only by what the tasks list: wordings, marker lines, and in `start-task` and `wrap-up` text moved into the shared block with no sentence lost. The CLI, the installer and the canon files do not differ, and the canon check passes. **Touches:** T2, T2.2.
- **XC-05** — A run whose workspace holds one commit treats exactly the tasks with a tracked log as closed: a plan run keeps their blocks, and a task run does not repeat them and reads the log of its predecessor. **Touches:** T2.1, T3, T4.
