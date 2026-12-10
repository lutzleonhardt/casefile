# task-2-plan-run-skill

### Task

Added the unattended skill `plan-run`, generated from a hand-written template and the shared format rules of the interactive `plan` skill; during the briefing the user decided that one fixed marker line ends the shared block of every source skill.

### Status

DONE

The template, the generated skill, the rewordings in `skills/plan/SKILL.md` and the README section are written, and the generator, its tests and the canon check pass locally. A trial run by a subagent wrote a plan and a creation log without a question. No independent review has been performed. Nothing is pushed, so CI has not run.

### Runtime model

```mermaid
sequenceDiagram
    participant C as Caller (stage skill)
    participant R as plan-run (agent)
    participant G as Repository
    C->>G: switch to the work branch
    C->>R: prompt with the spec text and its source
    R->>G: casefile root -v
    G-->>R: scope and mode home
    R->>G: read plan.md if present, commit subjects task-N, highest task number
    R->>G: existence check of every Key Location
    R->>G: write plan.md and append to docs-plan-creation.md
    R-->>C: list of files written and a commit subject
    C->>G: commit
    Note over R,G: A stop (no spec, mode not home, CLI error) writes no file and reports why
```

A task is closed when the branch has a commit whose subject starts with `task-<N>:`. An amending run keeps the block of a closed task byte for byte and never reuses its number.

### Files Modified

- `skills/plan/SKILL.md` (modified) — six neutral wordings inside the shared block, the predecessor question moved to workflow step 6, and the marker line `<!-- shared-block-end` before `## Flexibility clause`
- `unattended/plan-run.tmpl.md` (new) — the procedure of a plan run by hand, with two include directives: the work-scope canon and the format rules of `plan`
- `unattended/plan-run/SKILL.md` (new, generated) — the rendered skill, 15.7 KB
- `README.md` (modified) — section "Unattended skills" between "The skills" and "Evidence"
- `docs/specs/unattended-skills.md` (modified) — decision 12 (the marker), pointers in decisions 4 and 11, the marker in "Changes to the interactive skills" and "Done when", one row in the table of wait points, the stop reasons of `plan-run`, the open point about the two parts
- `docs/work/unattended-skills/plan.md` (modified) — Task 2 block: marker line, stop reasons, plan approval, the `until` anchor, README instruction, Key Locations; "and marker lines" in the preamble rule and in XC-01

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — preamble, the Task 2 block, the Cross-Cutting Acceptance section
- `docs/work/unattended-skills/task-log/task-1-unattended-generator.md`, `docs-plan-unattended-skills.md` — predecessor and planning log
- `tools/build-unattended.py`, `tools/work-scope.canon.md`, `tools/check-canon.sh`, `.github/workflows/ci.yml` — used, unchanged
- `casefile` — `derive_scope` and `SKILL_NAMES`, by `grep`
- `docs/specs/unattended-skills.md` — lines 18–185 and 238–348, read for the amendment after the marker was decided
- `skills/wrap-up/SKILL.md` — headings, the fix lane and the sections Files Modified to Test Evidence, for the question whether the creation log follows the rules of `/wrap-up`
- `README.md` — headings, "Install" and "The skills"

### Key Decisions

Decided by the user:

- **One fixed marker ends the shared block** (spec, decision 12). The user's point: with `until "## Flexibility clause"` every source skill would have another heading as the boundary. Now a comment line that starts with `<!-- shared-block-end` ends the block in every source skill and is the `until` anchor of its template. Its text names where the block starts and says that the block stays free of wording that waits for a person. A section added before the next heading can no longer reach a run skill unnoticed. This replaces the "No markers" part of spec decision 4 for one line per skill and settles the open point of Task 1 about where the rule of the two parts stands.
- Alternatives discussed and not taken:
  - A fixed heading: it would stand as an empty section before `## Flexibility clause` and `## After user approval`, or both would have to become `###`.
  - A marker at the start of the block: the `from` line is copied, so it would reach the generated skill, or the generator would have to change.
  - Moving the interactive workflow of `plan` below the shared block, so that the marker means "everything above is shared": not now. In `plan` the marker says where the block ends.
- **A stop of the work-scope section is a stop of the run.** The task block named two reasons, a missing spec and a mode other than home. The included canon text has two more, a CLI error and `casefile` missing on PATH; without the rule it was open whether files may be written there.
- **"Plan approval" in the shared rules reads as "the plan is written".** Lines 133, 192 and 262 of `skills/plan/SKILL.md` (numbers at `bb52e35`) speak of an accepted or approved plan and are not in the table of wordings, so they stay; the template says how a run reads them.
- **The trial run is made by a fresh subagent of the session** in a scratch repository under `$TMPDIR`. Not taken: `claude -p` in the scratch repository, which is closer to a real run and needs the session's sandbox to be left.
- **The creation log stays narrow.** `plan-run` includes no text of `/wrap-up`; its log holds the own decisions, the parts of the spec that were not planned, and for an amendment one line per task. The guard rails of `/wrap-up` reach a run with `task-run`. Whether an own decision gets the form "open in the spec → chosen → why" and a literal `None` is decided at the checkpoint, with the log of the first real run at hand.
- Correction: trial run (subagent) — the phase Draft demanded that every named file exists and that the plan holds only resolved locations, with no rule for a file that a task creates — a strict agent drops such a file or rewrites the task, and nobody corrects that in a run — the template lists it as `New: <path>` and checks that the path is free — no check: a gap in the wording of a skill, which no script can detect.
- Correction: trial run (subagent) — the heading of an entry in the creation log had no fixed form — every plan run of a scope appends to the file, so the form is set with the first real run and a later change leaves mixed entries — `## <YYYY-MM-DD>: created` or `: amended` — no check: a gap in the wording of a skill, which no script can detect.
- Declined finding: trial run — the shared format rules leave open how an AC stays free of file names when the spec demands files by name, how the fields of a task block are marked up, whether AC IDs in code are the choice of the plan or of the task, whether a command that the spec itself gives may stand in the quick functional check, and whether a null result of the shared-knowledge probe is logged — they hold for the interactive `/plan` in the same way, and a change there is outside the wordings this task lists.
- Declined finding: trial run — "the sizing rules of the plan" in the clause of a run points at rules that a plan does not contain, and the skill does not say in which form the clause stands in the preamble — the plan fixes the wording of the clause, the interactive clause has the same gap with "above", and the trial put the clause into the preamble.
- Declined finding: trial run — the skill does not say whether the final message sums up the own decisions — the creation log holds them; the list of files and the subject are enough.

Decided during implementation:

- **Wording of the moved question** in workflow step 6: "If the spec does not say whether an earlier scope is a predecessor, ask here."
- **The marker is a comment of three lines.** Only its first line starts with the prefix, so the anchor matches once.
- **The template defines two terms**: "included sections" (the text under `## Work scope` and the sections from `## Task-sizing rules` to `## Cross-Cutting Acceptance`) and "own decision" (a choice the run made where the spec or the rules left one open). The generated file does not show which parts are copied.
- **"The written plan contains only resolved locations"** is taken over from workflow step 5 of the interactive skill, which is not shared.
- **The next free number** of an amendment is one above the highest number in the plan and the task log. The phase Read collects that number; the task block did not say what it is for.
- **Shape of the creation log**: the title `# docs-plan-creation`, each entry a `##` section. The task block names the content of an entry only.
- **The clause of a run is wrapped** as a block quote like the interactive one; one sentence after it says that it stands in the preamble.
- **The README lists `plan-run` only.** `task-run` does not exist yet. It also names the wait-phrase scan.
- **Not done:** `casefile skills install` and a push; both are the user's steps.

### Review Focus

- **Behavior claims:**
  - From `## Task-sizing rules` to the marker, `skills/plan/SKILL.md` and the generated skill hold the same text.
  - The generated skill passes the wait-phrase scan, and `--check` exits with 0 on the tree.
  - An agent that followed the skill wrote plan and creation log into `docs/work/fq-1/`, committed nothing and ended without a question.
- **Plan deviations:**
  - The task block as approved → amended three times during the briefing: the marker line, the stop reasons, plan approval → the first is the user's decision, the other two close gaps the briefing named. Three amendments are the count at which `/start-task` says to stop and split; the user had seen all three and approved them together.
  - "Exactly these; nothing else in the file changes" → the marker line was added as a seventh change → decision 12.
  - Four files named → six touched → spec and plan were amended for the marker.
  - Template content as listed → more rules by hand: the two definitions, the rule for a new file, the next free number, title and heading of the creation log, the sentence after the clause → gaps that the trial run or the writing showed.
  - "Record the command" of the trial run → the prompt of a subagent is recorded, not a shell command → the agent was a subagent of the session.
  - Expected size about 14 KB → 15.7 KB → the hand-written part has 5.9 KB.
- **Assumptions / choices:**
  - A fresh plan is numbered from 1 also when the task log of the scope already holds logs; the task block says so, and the case is not expected.
  - The entry of a creation log does not name the source of the spec; the `Spec:` line of the plan does.
  - Two runs on one day give two entries with the same heading.
- **Scope notes:**
  - Every interactive `/plan` session now reads the three lines of the marker comment.
  - The line numbers of `skills/plan/SKILL.md` in spec and plan refer to `bb52e35`. In the file the lines after step 6 moved by two, after the old line 161 by three, and after the marker by seven.
  - The scratch repository `/tmp/claude-1000/plan-run-trial` is outside this repository and is not committed.
- **Read next:**
  - `unattended/plan-run.tmpl.md`, "Rules of a run" and "Amending" — the hand-written rules that every later plan run and `task-run` rely on.
  - `skills/plan/SKILL.md`, step 6 and the marker — the only lines of the interactive skill that are not rewordings from the table.
  - `unattended/plan-run/SKILL.md`, lines 68–135 — phases and creation log as an agent reads them.

### Test Evidence

On the final code:

- `python3 tools/build-unattended.py` → `wrote unattended/plan-run/SKILL.md`, exit 0; then `python3 tools/build-unattended.py --check` → no output, exit 0. The scan reported no hit.
- `sh tests/unattended.sh` → `all tests passed`, exit 0.
- `diff` of the lines from `## Task-sizing rules` up to the marker in `skills/plan/SKILL.md` against the lines from `## Task-sizing rules` up to `## Flexibility clause` in the generated skill, blank lines at the end removed → no difference.
- `sh tools/check-canon.sh` → `ok` for all seven skills.
- `casefile check` → `no checks`, exit 0.
- `git diff --stat main -- casefile install.sh tools/check-canon.sh tools/work-scope.canon.md skills/` → only `skills/plan/SKILL.md`, 16 insertions and 9 deletions.
- `grep` in the generated skill: `stays byte for byte` and `never reused` at lines 114–115, `task-<N>: <title>` at line 326, no line with `after showing` or `waiting`.
- `grep` in `README.md`: the section at line 310, the marker at 325, both generator calls at 331–332, "Not installed" at 337, the pinned commit at 340.

Before the last edit of the template (two sentences: a new file as Key Location, the heading of a log entry):

- Two generator runs in a row: the first wrote the file, the second wrote nothing.
- The trial run, see below.

Trial run:

- Scratch repository: `git init -q -b factory/fq-1 "$TMPDIR/plan-run-trial"`, the files `greet.sh` (four lines) and `README.md`, one commit `init: greet tool`. `env -C "$TMPDIR/plan-run-trial" casefile root -v` → mode `home`, scope `fq-1`, work root `docs/work/fq-1`.
- Agent: a fresh general-purpose subagent of this session. Its prompt named the skill file `unattended/plan-run/SKILL.md` to follow from top to bottom, the repository of the run, the source "issue FQ-1" and this spec: "`greet.sh` prints `Hello, <name>!`. Add an option `--shout` that prints the greeting in upper case: `sh greet.sh --shout Ada` prints `HELLO, ADA!`. Without the option the output stays as it is. An unknown option that starts with `--` ends with exit code 2 and a usage line on stderr. The README documents the option. A test script `tests/greet.sh` covers the three cases and exits with 1 on a failure." The prompt added three notes about the environment (run commands with `git -C` or `env -C`, no compound command that starts with `cd`, a here-document where a file tool is refused), told the agent to use no skill of its listing, and requested notes on unclear places of the skill after the end of the run.
- Result: `docs/work/fq-1/plan.md` (5.0 KB: `Spec: issue FQ-1`, the clause of a run, one task with T1-AC-01 to T1-AC-05, `tests/greet.sh` listed as a new file) and `docs/work/fq-1/task-log/docs-plan-creation.md` (2.9 KB: one entry `## 2026-12-10 created` with 13 own decisions, and "Parts of the spec that were not planned: none"). `git log` shows the one initial commit, `git status --short` shows `?? docs/`. The final message listed both files and the subject `plan: Shout option for greet` and held no question.
- The agent's notes named eleven unclear places; Key Decisions holds what became of them.

Limits:

- The trial agent was not Copilot CLI. It saw the interactive skills installed on this machine and was told not to use them.
- Its session was judged by the final message and the files; the transcript was not read.
- No run amended an existing plan.
- A probe for the scope of a branch `factory/fq-1` in a throwaway repository was denied in the session and never ran; `derive_scope` in `casefile` was read instead. No probe is left in the tree.

### Acceptance Coverage

- **T2-AC-01** — passed — the `diff` of the shared range shows no difference
- **T2-AC-02** — passed — the generated skill names the phases Read, Draft and Write (lines 70–94); the scan passes; the trial run wrote both files without presenting a draft and made no commit
- **T2-AC-03** — passed for the rules — `stays byte for byte` and `never reused` in the section "Amending"; no run amended a plan
- **T2-AC-04** — passed — the plan of the trial run carries the clause of a run and has no line with `confirmation`, `/wrap-up N` or `/commit N`; the skill has no line with `after showing` or `waiting`, and the scan would fail on `confirmation`
- **T2-AC-05** — partial — a subagent ended with plan and creation log in `docs/work/fq-1/` and without a question. The gap: it ran before the last two sentences of the template, its transcript was not read, and it was not the consumer's CLI. The playground's first plan run closes it.
- **T2-AC-06** — passed — the README section names what the skills are, that an install does not bring them, both generator calls, and the copy of skill and `casefile` at a pinned commit
- **XC-01** (contribution) — `skills/` differs from `main` only in `plan/SKILL.md`, by the wordings and the marker line of the task block; `casefile`, `install.sh` and the canon files do not differ; the canon check passes
- **XC-02** (contribution) — the scan passes on the generated skill, and the trial run showed no question
- **XC-03** (contribution) — the clause of a run stands in the template; its counterpart in `task-run` does not exist yet (→ Task 4)

### Open Issues

- T1-AC-06 and the POSIX conformance of `tests/unattended.sh` are still not shown by a CI run; the push of this branch for the playground shows both (→ Task 3, at the checkpoint).
- T2-AC-05 with the consumer's CLI: the playground's first plan run (→ Task 3, at the checkpoint).
- The phase Draft allows an existence check only, and the trial agent read `greet.sh` to make its task self-contained. Whether a plan run may read code (→ Task 3, at the checkpoint).
- 13 own decisions for a spec of five sentences: which open edge cases a plan run decides and which it leaves to the task, and whether an own decision gets the form "open → chosen → why" with a literal `None` (→ Task 3, at the checkpoint).
- Where the shared block starts in `start-task` and `wrap-up`, so that one sentence describes it for every skill (→ Task 3, at the checkpoint).

### Context for Next Task

- The include of a source skill: `{{ include skills/<name>/SKILL.md from "<first heading of the block>" until "<!-- shared-block-end" }}`. The marker is a comment whose first line starts with `<!-- shared-block-end`; it names the start of the block and the rule. `start-task` and `wrap-up` get it with their restructuring.
- In `skills/plan/SKILL.md` the block now runs from line 105 to the marker at line 287; `## Flexibility clause` is at 291.
- The contract with `task-run` is the clause in `unattended/plan-run.tmpl.md`: one commit `task-<N>: <title>` with the code and the log `docs/work/<scope>/task-log/task-{N}-{slug}.md`; no commit for a task that cannot be finished; every adjustment is an own decision in the task log.
- A plan run writes `docs/work/<scope>/task-log/docs-plan-creation.md`: the title, then one `##` section per run, `## <YYYY-MM-DD>: created` or `: amended`.
- The hand-written text of a template has to pass the scan; "approval wait", "nobody answers" and "a session with a person" pass.
- A trial run works in this environment with a repository under `$TMPDIR`, `git -C` and `env -C <dir> casefile root -v`. A compound command that starts with `cd` outside the repository was denied.
- The installed copies of `plan` differ from the repository until the user runs `casefile skills install`.
- The open point of Task 1 about where the rule of the two parts stands is decided (spec, decision 12).

### Git State

`git diff --stat`:

```
 README.md                           | 34 ++++++++++++++++++++++++++++++++++
 docs/specs/unattended-skills.md     | 18 +++++++++++-------
 docs/work/unattended-skills/plan.md | 18 ++++++++++--------
 skills/plan/SKILL.md                | 25 ++++++++++++++++---------
 4 files changed, 71 insertions(+), 24 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing:

```
 M README.md
 M docs/specs/unattended-skills.md
 M docs/work/unattended-skills/plan.md
 M skills/plan/SKILL.md
?? docs/work/unattended-skills/task-log/task-2-plan-run-skill.md
?? unattended/
```

### Sessions

- claude-code 30ff3f28-2853-4dc6-a8d1-e52b9ecb74aa (2026-12-10) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/30ff3f28-2853-4dc6-a8d1-e52b9ecb74aa.jsonl
