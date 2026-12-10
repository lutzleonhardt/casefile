# task-2.2-shared-blocks

### Task

Restructured `start-task` and `wrap-up` so that each holds one contiguous shared block, the text `task-run` will include, from its first heading up to a marker line; text moved, and ten wordings inside the block of `start-task` became neutral.

### Status

DONE

Both skill files are changed. The comparison with `main` shows no lost line, the generator resolves both ranges and its scan finds no hit in them, and the canon check, the generator check and the tests pass locally. No independent review has been performed. Nothing is committed, so CI has not run on this state. The installed copies in `~/.claude/skills` and `~/.codex/skills` keep the old layout until the user runs `casefile skills install`.

### Files Modified

- `skills/start-task/SKILL.md` (modified) — steps 1 to 4 under `## Prepare the task`, the reading order under `## Briefing`, the report under `## Result report`, the marker, then `## With the user` with the casefile bullets of step 3 and steps 5 to 7; ten neutral wordings; 383 → 412 lines
- `skills/wrap-up/SKILL.md` (modified) — `Files Modified`, `Files Read (Context Only)` and `Open Issues` moved inside the base structure, and the marker after `Context for Next Task`; 512 → 516 lines

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — preamble, the Task 2.2 block, the line of XC-04
- `docs/work/unattended-skills/task-log/task-2.1-plan-run-real-runs.md` — predecessor
- `docs/work/unattended-skills/task-log/docs-plan-checkpoint.md` — lines 36–110: the decisions about the section order and the shape of the block
- `skills/plan/SKILL.md` — lines 278–297, the marker as the model; unchanged
- `tools/build-unattended.py` — `WAIT_PATTERNS`, `anchor_index`, `expand` and `scan`; used, unchanged
- `tools/check-canon.sh` and `tests/unattended.sh` — used, unchanged
- `skills/commit/SKILL.md`, `skills/commit-split/SKILL.md`, `README.md` and `docs/specs/unattended-skills.md` — by `grep` for `Files Modified` and for step references only

### Key Decisions

Decided by the user, with the briefing:

- **The lead under `## Your workflow:` names the addition to step 3.** The plan lists three statements for the lead. A fourth says that `## With the user` opens with an addition to step 3 for casefile mode. The two casefile bullets of step 3 now stand after the marker, about 150 lines below the step, and an interactive session in casefile mode would reach step 3 without a pointer to them.
- **The wording of the glue.** The plan names the places, not the sentences. Taken as proposed:
  - lead: "Seven steps. Steps 1 to 4 stand under `## Prepare the task`, steps 5 to 7 under `## With the user`, which opens with an addition to step 3 for casefile mode. Steps 5 and 7 take their content from `## Briefing` and `## Result report`."
  - `## Briefing`: "The briefing explains a task before its implementation starts, in this reading order:"
  - `## Result report`: "The result report explains a finished implementation."
  - the casefile bullets: "Step 3 has two more bullets in casefile mode:"
  - step 5: "Start with `Task N: <title from plan>`, follow the reading order of `## Briefing`, and end with:"
  - step 7: "Write the report as `## Result report` says."
- **No rewording beyond the table.** The block keeps passages that name a person and pass the scan; Context for Next Task lists them. The table says "exactly these", and none of the passages is a step that needs an answer.

Decided during implementation:

- **Both files were rebuilt by a script from the line ranges of the layout table,** not edited by hand. The script asserted the old text of every line it reworded and the three leading spaces of every line that left a list item, so moved text is copied. It ran once from standard input and is not kept.
- **A rewording changes only lines the table names.** Two results: the line with "needs an explicit acceptance; then" has 76 characters, and "A diagram shows time, concurrency and" stands as a short line of its own. Not taken: reflowing the paragraphs, which changes lines whose words stay.
- **The question of line 99 is a line of its own** after the intro, with its words unchanged. Lines 8 to 10 stay as they are, with the trailing space of line 9.
- **The sentence that opens `## Result report` is the first line of the first paragraph,** with no blank line after it.
- **The marker takes the wording of `skills/plan/SKILL.md`,** with the heading of its block and `unattended/task-run/SKILL.md`. Lines two and three of the comment start with five spaces, so only the first line starts with the prefix.
- **The scan ran twice:** by `grep` over the lines from the heading up to the marker, as the task block says, and through `expand` and `scan` of the generator. The second run also shows that each anchor matches exactly one line.
- **`comm` prints the proof,** the two sets of lines without hunk headers. `diff` on the same sorted lines printed the same lines.
- **This log has the section order of before this task.** The session ran the installed copy of `/wrap-up`, as the plan says for every session of this plan.

### Review Focus

- **Behavior claims:**
  - The range `from "## Prepare the task" until "<!-- shared-block-end"` of `skills/start-task/SKILL.md` resolves to 243 lines, the range `from "### Files Modified"` of `skills/wrap-up/SKILL.md` to 42 lines, and the generator's scan finds no hit in either.
  - Every line of both skills at `main` is in the new file, except 16 lines of `start-task`: the 15 lines of the wordings table and the clause of step 5 that pointed at the reading order.
  - A log written by the new `wrap-up` has `Key Decisions` and `Review Focus` before `Files Modified`, and `Files Read (Context Only)` and `Open Issues` after `Context for Next Task`.
- **Plan deviations:**
  - The lead under `## Your workflow:`: three statements → a fourth about the addition to step 3 → the casefile bullets stand far below the step; approved with the briefing.
  - Instruction 5, "the differences are the lines of the listed wordings, the glue and the marker" → the differences also hold the four new headings of the layout table and empty lines, 11 in `start-task` and 1 in `wrap-up` → headings and paragraphs need them.
  - Instruction 6, "search each block by hand" → by `grep` and through the generator's own functions → the anchors are checked with it.
- **Assumptions / choices:**
  - "A step that needs an answer from a person" (T2.2-AC-03) is judged by reading. The passages left in the block are statements and stops; a stop is the business of Task 4.
  - The marker of `wrap-up` stands between the definitions of two log sections. That an agent copies the comment into a log was not seen and not tried.
  - No session has run the restructured `start-task`; the session of this task ran the installed copy.
- **Scope notes:**
  - The new section order is the only change to the behavior of an interactive skill, and it takes effect with `casefile skills install`.
  - No other file changed: `skills/plan/SKILL.md`, the templates, the generated skill, the README, spec and plan are as at `HEAD`.
- **Read next:**
  - `skills/start-task/SKILL.md`, lines 90–97 and 345–390 — the lead and `## With the user`: the only new sentences, and the place where an interactive session has to find steps 3, 5 and 7 again.
  - `skills/start-task/SKILL.md`, lines 264–343 — `## Briefing` and `## Result report` as a run will read them, without the lead-ins of steps 5 and 7.
  - `skills/wrap-up/SKILL.md`, lines 345–392 — the four shared sections and the marker.

### Test Evidence

All on the final code.

**Proof that nothing is lost** (instruction 5). Per skill `s`, with `old` for `git show main:skills/$s/SKILL.md | sed 's/^[[:space:]]*//' | LC_ALL=C sort` and `new` for `sed 's/^[[:space:]]*//' skills/$s/SKILL.md | LC_ALL=C sort`:

`LC_ALL=C comm -23 <(old) <(new)`, the lines at `main` that the new file lacks. For `start-task`, 16 lines:

```
`Task N: <title from plan>` and use this reading order:
ask for a plan amendment only when a concrete requirement or decision
before presenting the briefing. Map each planned test or manual
diagram for a lifecycle. ASCII here, because the terminal
given in $ARGUMENTS, ask which task to start.
information to prepare implementation and verification. Stop and
no clear answer, stop and flag back to the user — the task
not exist, stop per the Work scope rule. If no task number is
predecessor. If more look relevant, surface the candidates
renders no Mermaid. A diagram shows time, concurrency and
report (step 7) can compare against it. An accepted deviation
scope silently. The user may accept a larger cohesive task; then
the total exceeds ~10 files, when the runtime model (step 5) needs
the user-facing briefing is short. Keep the detailed plan in
to the user instead of reading all of them.
to the wrap-up log.
```

These are lines 275, 125, 220, 286, 99, 124, 254, 98, 183, 287, 243, 241, 236, 223, 184 and 351 of the file at `main`: the lines of the wordings table and the clause of step 5. For `wrap-up` the command prints nothing.

`LC_ALL=C comm -13 <(old) <(new) | grep -v '^$'`, the lines of the new file that `main` lacks. For `start-task`, 34 lines:

```
## Briefing
## Prepare the task
## Result report
## With the user
<!-- shared-block-end: the text from "## Prepare the task" up to this
A diagram shows time, concurrency and
If no task number is given in $ARGUMENTS, ask which task to start.
Seven steps. Steps 1 to 4 stand under `## Prepare the task`, steps 5
Step 3 has two more bullets in casefile mode:
The briefing explains a task before its implementation starts, in
The result report explains a finished implementation.
Write the report as `## Result report` says.
`## Briefing`, and end with:
`Task N: <title from plan>`, follow the reading order of
a plan amendment only when a concrete requirement or decision
and `## Result report`.
before the briefing. Map each planned test or manual
diagram for a lifecycle. ASCII in the terminal, which renders
for casefile mode. Steps 5 and 7 take their content from `## Briefing`
in the briefing instead of reading all of them.
information to prepare implementation and verification. Stop for
line is copied into unattended/task-run/SKILL.md. Keep it free of
no Mermaid; Mermaid where the briefing is written into a file.
no clear answer, stop and flag it — the task
not exist, stop.
predecessor. If more look relevant, name the candidates
report can compare against it. An accepted deviation
scope silently. A larger cohesive task needs an explicit acceptance; then
the briefing is short. Keep the detailed plan in
the total exceeds ~10 files, when the briefing's runtime model needs
this reading order:
to 7 under `## With the user`, which opens with an addition to step 3
to the log's `Files Modified`.
wording that waits for a person. Below this line: interactive only. -->
```

By kind: 15 lines of the ten wordings, the question in the intro, 4 headings, 4 lines of the lead, 2 lines that open `## Briefing`, 1 that opens `## Result report`, 1 that introduces the casefile bullets, 2 for the clause of step 5, 1 in step 7, and 3 lines of the marker. For `wrap-up`, 3 lines:

```
<!-- shared-block-end: the text from "### Files Modified" up to this
line is copied into unattended/task-run/SKILL.md. Keep it free of
wording that waits for a person. Below this line: interactive only. -->
```

The same command with `grep -c '^$'` counts the empty lines the new file has more: 11 for `start-task`, 1 for `wrap-up`.

For `wrap-up`, in addition: a Python snippet cut the text between `## Base summary structure (always):` and `## Additional sections for BLOCKED tasks only:` at the `### ` headings, with the marker removed, and compared the `sha1` of each section between `main` and the working tree → 13 sections on both sides, all equal; the text before and after the base structure is equal as well.

**Scan of the blocks** (instruction 6), with `P='\basks?\b|\bwait(s|ing)? for\b|\bconfirm(s|ation)?\b|\bto the user\b|\$ARGUMENTS'`:

- `awk '/^## Prepare the task/{on=1} /^<!-- shared-block-end/{on=0} on' skills/start-task/SKILL.md | grep -n -i -E "$P"` → no output, exit 1.
- `awk '/^### Files Modified/{on=1} /^<!-- shared-block-end/{on=0} on' skills/wrap-up/SKILL.md | grep -n -i -E "$P"` → no output, exit 1.
- Control, the future block at `main`: `git show main:skills/start-task/SKILL.md | sed -n '91,202p;218,269p;277,305p;313,322p;336,361p' | grep -c -i -E "$P"` → `4`, the lines 99, 125, 184 and 254.
- Through the generator, `python3 -B` with `tools/build-unattended.py` loaded as a module: `expand(root, 'by-hand', '{{ include skills/<name>/SKILL.md from "<heading>" until "<!-- shared-block-end" }}')`, then `scan` on the result → `start-task | 243 lines | ## Prepare the task | no hit` and `wrap-up | 42 lines | ### Files Modified | no hit`. `expand` raises unless each anchor matches exactly one line.
- `grep -c '^<!-- shared-block-end'` → `1` in each of `skills/plan/SKILL.md`, `skills/start-task/SKILL.md` and `skills/wrap-up/SKILL.md`.

**Layout:**

- `grep -n '^## \|^[0-9]\. \*\*\|^<!-- shared-block-end' skills/start-task/SKILL.md` → `## Work scope` (13), `## Workflow boundary` (67), `## Your workflow:` (90), `## Prepare the task` (97), steps 1 to 4 (99, 136, 196, 211), `## Briefing` (264), `## Result report` (311), the marker (341), `## With the user` (345), steps 5 to 7 (364, 386, 388).
- `grep -n 'step [0-9]' skills/start-task/SKILL.md` → line 58 ("step 4"), line 93 (the lead, "step 3") and line 358 ("step 2").
- The lines that start with `### ` or with the marker prefix between `## Base summary structure (always):` and `## Additional sections`, in `skills/wrap-up/SKILL.md` → `Task` (279), `Status` (282), `Runtime model` (291), `Key Decisions` (301), `Review Focus` (323), `Files Modified` (345), `Test Evidence` (350), `Acceptance Coverage` (363), `Context for Next Task` (380), the marker (388), `Files Read (Context Only)` (392), `Open Issues` (397), `Git State` (418), `Sessions` (423).

**The rest:**

- `sh tools/check-canon.sh` → `ok` for all seven skills, exit 0.
- `python3 tools/build-unattended.py --check` → no output, exit 0.
- `sh tests/unattended.sh` → `all tests passed`.
- `casefile check` → `no checks`, exit 0.
- `git diff --check` → no output, exit 0.
- `git diff --stat main -- skills/` → `skills/plan/SKILL.md` (Task 2), `skills/start-task/SKILL.md` and `skills/wrap-up/SKILL.md`.
- `git diff --stat main -- casefile install.sh tools/check-canon.sh tools/work-scope.canon.md` → empty. Under `tools/` as a whole, `main` lacks only `tools/build-unattended.py` of Task 1.

Limits:

- No session has followed the restructured `start-task`, and no log has been written with the new `wrap-up`.
- The comparison shows that no line is lost, not where a line stands. The place is shown by the layout commands and by the script that copied the ranges.
- Probe: the first scan through the generator ran without `-B` and left `tools/__pycache__/`, which is not ignored. The directory is removed; the run recorded above used `-B` and left nothing.

### Acceptance Coverage

- **T2.2-AC-01** — passed — the comparison: `wrap-up` loses no line and gains the marker; `start-task` loses the 16 lines of the wordings table and of the clause of step 5, and gains the reworded lines, the four headings of the layout, the glue and the marker
- **T2.2-AC-02** — passed — the generator's `expand` resolves both ranges, each anchor matches one line, and each marker names the first heading of its block
- **T2.2-AC-03** — partial — the scan finds no hit in either block, and steps 5 to 7 stand at lines 364 to 388, after the marker at 341. "No step that needs an answer from a person" is judged by reading. The gap: whether a run takes "propose a split" or "telling the user how to try" as a wait shows in the trial run of Task 3.
- **T2.2-AC-04** — passed — steps 1 to 7 at lines 99, 136, 196, 211, 364, 386 and 388, in this order
- **T2.2-AC-05** — passed — the order of the headings under the base structure: `Key Decisions` (301) and `Review Focus` (323) before `Files Modified` (345), and the four shared sections from 345 to 387 with nothing between them
- **XC-04** (contribution) — compared with `main`, the interactive skills differ by the wordings and the marker of Task 2 in `plan` and by this task in `start-task` and `wrap-up`; CLI, installer and canon files do not differ, and the canon check passes

### Open Issues

- How a run reads the passages of the blocks that name a person: "propose a split or a plan amendment", "needs an explicit acceptance", "propose it in the briefing", "telling the user how to try the task's result" (→ Task 3, "Where the included sections expect a person").

### Context for Next Task

- The includes of `task-run`: `{{ include skills/start-task/SKILL.md from "## Prepare the task" until "<!-- shared-block-end" }}`, 243 lines, and `{{ include skills/wrap-up/SKILL.md from "### Files Modified" until "<!-- shared-block-end" }}`, 42 lines.
- The block of `start-task` brings three headings of level 2: `## Prepare the task`, `## Briefing` and `## Result report`. The block of `wrap-up` brings four headings of level 3 and no heading above them.
- Step 3 ends in the block with the bullet `git show <hash>`. The two casefile bullets are not in it, and a run is in home mode.
- In the block, the briefing ends with "Quick functional check" and the paragraph "Carry …". "Decisions before starting" is not in it; a run puts its own decisions there.
- Passages of the block of `start-task` that name a person, by line of the new file: 169 ("the user's judgment"), 228 ("propose a split or a plan amendment"), 234 ("needs an explicit acceptance"), 240 ("Propose N.1/N.2/N.3"), 252–253 ("a simple user action", "propose it in the briefing"), 295 ("telling the user how to try") and 306 ("approved plan").
- Slash commands in the blocks: `/start-task`, `/wrap-up`, `/plan` and `/finalize-squash` in `start-task`, `/commit N` in `wrap-up`.
- With the two includes in a template, the generator scans both blocks on every build. A wait phrase added to a block of an interactive skill then fails `--check`.
- `skills/start-task/SKILL.md` by section: `## Your workflow:` (90), `## Prepare the task` (97) with steps 1 to 4 (99, 136, 196, 211), `## Briefing` (264), `## Result report` (311), the marker (341), `## With the user` (345) with steps 5 to 7 (364, 386, 388).
- `skills/wrap-up/SKILL.md`, base structure (277): `Key Decisions` (301), `Review Focus` (323), `Files Modified` (345), `Test Evidence` (350), `Acceptance Coverage` (363), `Context for Next Task` (380), the marker (388), `Files Read (Context Only)` (392), `Open Issues` (397), `Git State` (418), `Sessions` (423).
- Loading `tools/build-unattended.py` as a module writes `tools/__pycache__/`; `python3 -B` avoids it. Running the script does not write it.
- The installed copies keep the old layout until the user runs `casefile skills install`. Until then a session writes its log in the old section order, as this log does.
- The branch was level with `origin/unattended-skills` before this task, so Task 2.1 is pushed. The branch is never rewritten after a push.
- Task 3 starts only with the result of the first test in the playground.

### Git State

`git diff --stat`:

```
 skills/start-task/SKILL.md | 217 +++++++++++++++++++++++++--------------------
 skills/wrap-up/SKILL.md    |  40 +++++----
 2 files changed, 145 insertions(+), 112 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing:

```
 M skills/start-task/SKILL.md
 M skills/wrap-up/SKILL.md
?? docs/work/unattended-skills/task-log/task-2.2-shared-blocks.md
```

### Sessions

- claude-code aa185ac3-1245-44ec-ad06-afe2ba0bbb70 (2026-12-10) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/aa185ac3-1245-44ec-ad06-afe2ba0bbb70.jsonl
