# Plan: Unattended variant of the casefile skills

Spec: `docs/specs/unattended-skills.md`

Scope: branch `unattended-skills`, work root `docs/work/unattended-skills/`, home mode.

Two skills for runs without a human in the session, `plan-run` and `task-run`, are generated into `unattended/` from hand-written templates plus ranges of the interactive skills. Stage 1 is Tasks 1 and 2: what the playground factory needs for its Task 12.2. Stage 2 is Tasks 3 and 4: the task procedure.

**Checkpoint after Task 2.** The playground pins a pushed commit of this branch and makes its first real plan run. Task 3 starts only after that run. What it showed is read against Tasks 3 and 4; where it differs, spec and plan are amended first. Decided on 2026-12-10: before Task 3, `start-task` and `wrap-up` are restructured into one shared block followed by the interactive part (spec, decision 11), and Tasks 3 and 4 are re-planned on that. The branch is merged to `main` after the playground's live checks.

Rules for every task:

- Files under `skills/` change only by the wordings and marker lines a task lists. `casefile`, `install.sh`, `tools/check-canon.sh` and `tools/work-scope.canon.md` do not change.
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

## Task 3: Start `task-run` with the task log of a run

**Depends on:** Task 2, and the checkpoint: start only after the playground's first real plan run with `plan-run`. Have the user name where its findings are recorded, and compare them with this block and with Task 4 while preparing. A difference is a plan amendment first.

**Instructions**

Create the unattended skill for a task run with its first part: the rules of a run and the format of the task log. Task 4 adds the phases. After this task the skill says what a run writes, not yet how it proceeds.

1. **Neutral wordings in `skills/start-task/SKILL.md`.** Exactly these two:

   | Line | Now | New |
   |---|---|---|
   | 286–287 | "ASCII here, because the terminal renders no Mermaid." | "ASCII in the terminal, which renders no Mermaid; Mermaid where the briefing is written into a file." |
   | 350–351 | "leave the full file-by-file account to the wrap-up log" | "leave the full file-by-file account to the log's `Files Modified`" |
2. **Template** `unattended/task-run.tmpl.md`, in this order:
   - Front matter: `name: task-run` and a description that says the skill executes one task of a plan in a run without a human: briefing, implementation, log and commit.
   - Inputs from the prompt: the task number; optionally the link of the run and the verdict line of the caller's gate. A missing optional input is written as `none`.
   - **Rules of a run:**
     - Nobody answers. A run shows no question and no approval wait.
     - Decide and record: where an included section offers a choice, gives a recommendation or expects an acceptance, the run takes the option it would recommend and records it under `Own decisions`.
     - Inputs come from the prompt; the skill reads no skill arguments.
     - A mode other than home stops the run. Sentences about casefile mode in included sections do not apply.
     - `/start-task`, `/wrap-up`, `/commit` and `/review` in included sections name the interactive counterparts; a run invokes none of them. What an included section sends to the `Key Decisions` or `Plan deviations` of `/wrap-up` goes under `Own decisions`.
   - Work scope: `{{ include tools/work-scope.canon.md }}`.
   - **Task log.** The file `docs/work/<scope>/task-log/task-{N}-{slug}.md`, with `{slug}` a short kebab-case description, in this order:

     ```
     ---
     stage: task
     task: 3
     run: https://…                 # from the prompt, or none
     gate: "FACTORY_GATES: …"       # the caller's verdict line, verbatim, or none
     outcome: done                  # done | blocked
     summary: "One sentence."       # what the task changed
     own_decisions: 2               # number of entries under Own decisions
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

   - **Front matter.** Flat fields, one line each, valid YAML. `gate` and `summary` are written in double quotes. `summary` is one sentence of plain text, at most 200 characters, without `"` and `\`. `own_decisions` is the number of entries under `Own decisions`, 0 for `none`.
   - **Briefing.** Written before the first code change and never rewritten afterwards. Its reading order is included from `skills/start-task/SKILL.md`: from `   - **What changes and why:**` until `   - **Decisions before starting:**`, then from `   Carry` until `   Keep the prose to a few short sentences`. By hand: a few short sentences per part, and a last line `Files planned: <n>`.
   - **Own decisions.** Numbered entries `D1`, `D2`, …; `none` when there is none. An entry is a choice between valid implementations that the task block left open and that a reviewer could reasonably have made differently, or a deviation from the task block as "plan said → done → why". Naming and formatting do not count. Decisions taken before the first code change come first.
   - **Result.** Included from `skills/start-task/SKILL.md`, from `   Make the report understandable` until `   Then, for DONE and BLOCKED alike`. By hand: the line reads `Files touched: <n>, planned: <m>`, and when the built runtime model differs from the diagram of the briefing, `Result` shows it as built.
   - **Shared sections**, included from `skills/wrap-up/SKILL.md`: from `### Files Modified` until `### Files Read`; from `### Test Evidence` until `### Acceptance Coverage`; from `### Acceptance Coverage` until `### Open Issues`; from `### Context for Next Task` until `### Git State`.
   - **Not part of this log:** a status in prose, a separate `Runtime model` section, files read, a review focus, open issues with a promotion rule, the git state, sessions, session markers, merge rules.
   - **Size.** Orientation: at most 6 KB.
3. **Generate** `unattended/task-run/SKILL.md` with the generator.

**Acceptance**

- **T3-AC-01** — The task log of a run carries stage, task, run, gate, outcome, summary and own_decisions as flat one-line fields, and its front matter stays valid YAML when the verdict line contains a colon followed by a space.
- **T3-AC-02** — The log begins with the briefing, lists the own decisions directly after it and the result after them.
- **T3-AC-03** — The reading order of briefing and result and the sections for modified files, test evidence, acceptance coverage and the context for the next task read word for word the same in `task-run` and in the interactive skills.
- **T3-AC-04** — A job that reads no Markdown can print `summary` and `own_decisions` of a log: the summary is one plain sentence of bounded length, and the count equals the number of entries.

Contributes to XC-01, XC-02.

**Quick functional check**

Run the generator with `--check`: it exits with 0. Open `unattended/task-run/SKILL.md` and paste the front matter example into a YAML parser: it parses, and the section order is briefing, own decisions, result.

**Key Locations**

- `skills/start-task/SKILL.md` — lines 286–287 and 350–351; the ranges 277–305, 313–322 and 336–361 with the anchors named above
- `skills/wrap-up/SKILL.md` — `### Files Modified` (301), `### Test Evidence` (355), `### Acceptance Coverage` (368), `### Context for Next Task` (406), included and unchanged; `### Files Read` (306), `### Open Issues` (385) and `### Git State` (414) as end anchors
- New: `unattended/task-run.tmpl.md`; `unattended/task-run/SKILL.md` (generated)
- `tools/work-scope.canon.md` — included, unchanged

**Key Discoveries**

- Why briefing and result live in the log: in a run nobody reads a terminal. The briefing of the interactive `/start-task` and its result report keep their content and reading order; only the addressing of a person and the wait go. The log is the only place for both.
- Why the own decisions come first: in a run no decision is a person's, so the agent's own decisions are what a reviewer needs before anything else. This section replaces "Decisions before starting" of the interactive briefing, which is why the first included range ends before that bullet.
- The consumer of the front matter: the end job of the playground reads `summary` and `own_decisions` line by line and prints them as bounded literal text in its closing comment. No free text of the agent reaches that comment.
- Why the quotes: a verdict line such as `FACTORY_GATES: level=full status=GREEN …` contains a colon followed by a space, which is not valid in an unquoted YAML value. GitHub renders the front matter of a Markdown file as a table and shows an error box above the file when it does not parse.
- The file name stays `task-{N}-{slug}.md`: `casefile why` resolves a commit `task-<N>:` to the file `task-log/task-<N>-*.md` in its tree, and the next task reads the log of its predecessor by this name.
- The log links the run and lists no session: the transcript of a run stays in the artifacts of the run.
- The interactive logs of the playground have 12 to 48 KB per task.
- The included ranges contain no hit of the generator's scan. Write the hand-written parts without `ask`, `wait for`, `confirm`, `to the user` and `$ARGUMENTS`.
- `skills/wrap-up/SKILL.md` and `skills/commit/SKILL.md` do not change in this plan.

## Task 4: Complete `task-run` with its phases

**Depends on:** Task 3.

**Instructions**

Add the procedure of a task run to `task-run`: four named phases, the stops, the blocked path and the commit.

1. **Neutral wordings in `skills/start-task/SKILL.md`.** Exactly these:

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

   The question of line 99 moves to the intro (line 9), which is not shared: without a task number the skill asks there which task to start.
2. **Template** `unattended/task-run.tmpl.md`: add a section with the phases between the work scope and the task log. The names are fixed, and the text says that a caller may place steps of its own between two phases.
   1. **Brief.**
      - Stop when `plan.md` or the task block is missing, when the prompt names no task number, or when the task is closed (a commit whose subject starts with `task-<N>:`). Several logs for the task stop the run as well.
      - A single log of this task without such a commit is a leftover of an unfinished run: remove it.
      - Load, read and prepare by the included steps: `{{ include skills/start-task/SKILL.md from "1. **Load the plan preamble" until "   - **Casefile mode — notes-driven log retrieval" }}` and `{{ include skills/start-task/SKILL.md from "4. **Prepare the implementation.**" until "5. **Explain the task to the user.**" }}`.
      - Then write the log file with its front matter (`stage`, `task`, `run`), the section `Briefing` and the own decisions taken so far. No code changes before that.
   2. **Implement.** Make the change with its tests. Run the task-local verification and `casefile check`; a failing check is unfinished work.
   3. **Log.** Append further own decisions, write `Result` and the shared sections, complete the front matter (`gate`, `outcome`, `summary`, `own_decisions`).
   4. **Commit.**
      - Compare `git status --short` with `Files Modified`. A changed file that belongs to the task is added to the log. Any other changed file stays unstaged and is not reverted. A listed file without a change is removed from the list.
      - Stage the log and every listed file by explicit path. Never `git add -A`, `git add .` or `git commit -a`.
      - Subject `task-<N>: <title>`, at most 72 characters. A body only when `Acceptance Coverage` holds an entry other than `passed`, as lines `Covers T{N}-AC-01..05`, `Partial T{N}-AC-06: <reason>`, `Defers T{N}-AC-07 -> Task M`.
      - No push and no amend. The final message names the commit and the log.
   - **Where the included steps expect a person:** an acceptance of a larger task → nobody accepts, the run is blocked; more relevant logs than the cap → the cap holds and the unread candidates are named in the briefing; a missing requirement, wrong or incomplete Key Locations, more than about ten files, a third plan amendment or no concrete proof of success → blocked.
   - **Blocked path.** On a stop the run commits nothing, stages nothing and leaves `plan.md` untouched. Its final message is the blocked report: the reason in one sentence, the evidence as "plan block says → code shows" with paths, and the proposed plan change as task blocks in the format of the plan. When the log file already exists, the run sets `outcome: blocked`, appends the report as `### Blocked` and leaves the file uncommitted. A stop of the caller between two phases takes the same path.
3. **Generate** `unattended/task-run/SKILL.md` with the generator.
4. **README.** Name `task-run` and its four phases in the section on the unattended skills.
5. **Trial run.** In a scratch repository outside this one, on a branch such as `factory/fq-1`, with a plan of one small task, let an agent follow the generated skill with the task number in its prompt. Record the command, the resulting commit and the log in the task log; the scratch repository is not committed.

**Acceptance**

- **T4-AC-01** — `task-run` names the phases Brief, Implement, Log and Commit in this order and lets a caller place a step of its own between two of them.
- **T4-AC-02** — The phase Brief stops for a missing plan, a missing task block and a closed task, and replaces a log of the task that has no commit.
- **T4-AC-03** — The briefing stands in the log before the first code change and is not rewritten afterwards.
- **T4-AC-04** — A blocked run commits nothing, stages nothing, leaves the plan untouched and ends with a report that holds the reason, the evidence and the proposed plan change as task blocks.
- **T4-AC-05** — The commit of a task run has a subject that starts with `task-<N>:` and holds the log and exactly the files the log lists; a changed file outside the task stays unstaged.
- **T4-AC-06** — Given a scratch repository with a plan of one small task, an agent that follows `task-run` ends with one such commit and a log with complete front matter, and its session shows no question.

Contributes to XC-01, XC-02, XC-03.

**Quick functional check**

Run the generator with `--check`: it exits with 0. In the scratch repository of the trial run, `git show --stat HEAD` shows one commit `task-1:` with the code and the task log, and the log starts with the front matter and the briefing.

**Key Locations**

- `skills/start-task/SKILL.md` — lines 97–99, 124–125, 183–184, 219–220, 222–223, 236, 241–243, 254; the intro (line 9); the ranges 91–202 and 218–269 with the anchors named above
- `unattended/task-run.tmpl.md`; `unattended/task-run/SKILL.md` (generated)
- `README.md` — the section on the unattended skills
- `skills/commit/SKILL.md` — source of the commit rules, read only

**Key Discoveries**

- The caller in the playground is a stage skill. It switches to the work branch before the phase Brief, runs its gate between Implement and Log, stops after the second verdict that is not green, and hands over after Commit. It delivers the blocked report through the agent's own comment; the kit only returns the report as text.
- The outcome of a task run is read from the work branch: the commit `task-<N>:` is there or it is not. A blocked run must therefore create no commit whose subject starts with `task-`.
- Why staging by explicit path: gh-aw rewrites installed skill files and leaves them modified in the workspace of the agent. A commit of the whole working tree would carry them into the pull request.
- A log exists on the branch only together with its commit, so a run never merges into an older log; the merge rules of the interactive `/wrap-up` have no counterpart.
- The range 203–216 of `skills/start-task/SKILL.md` (casefile mode in step 3) is left out on purpose; the first included range ends before it.
- Before the rewordings, the two included ranges have these hits of the generator's scan: lines 99 (two), 125, 184 and 254. Write the hand-written parts without `ask`, `wait for`, `confirm`, `to the user` and `$ARGUMENTS`.
- `casefile check` runs the scripts under `docs/checks/` and reports when there are none; the log records its result.
- The rules of the interactive `/commit` that carry over: every staged path is explicit and traceable to the log, the subject is `task-N: <title>`, a body only for acceptance coverage other than passed, no push, no amend. Its confirmation, the session archive and casefile mode do not carry over.
- Expected size of the generated skill: about 19 KB; the three interactive skills together have 55 KB.

## Cross-Cutting Acceptance

- **XC-01** — Compared with `main`, the interactive skills differ only by the wordings and marker lines the tasks list, the CLI, the installer and the canon files do not differ, and the canon check passes. **Touches:** T2, T3, T4.
- **XC-02** — No generated skill contains a step that waits or addresses a person for an answer. **Touches:** T1, T2, T3, T4.
- **XC-03** — The flexibility clause of a plan written by `plan-run` matches how `task-run` closes a task: one commit `task-<N>:` with code and log, none for a task that cannot be finished. **Touches:** T2, T4.
