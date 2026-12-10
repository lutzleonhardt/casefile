# task-1-unattended-generator

### Task

Added the generator that renders hand-written templates into skill files for unattended runs, with its tests and CI steps; during the briefing the user decided that `start-task` and `wrap-up` get one shared block each before Task 3.

### Status

DONE

The generator, its test script and the CI steps are written and pass locally. No template exists yet, so the generator has nothing to render in the repository. No independent review has been performed. Nothing is pushed, so CI has not run.

### Files Modified

- `tools/build-unattended.py` (new) — renders every `unattended/<name>.tmpl.md` to `unattended/<name>/SKILL.md`: include directives, generated notice, wait-phrase scan, `--check`, `--root`
- `tests/unattended.sh` (new) — 14 cases on fixtures under `mktemp -d`, in the style of `tests/roundtrip.sh`
- `.github/workflows/ci.yml` (modified) — syntax check of the generator, `tests/unattended.sh` in the shell syntax loop, the steps `unattended drift` and `unattended tests` after `canon drift`
- `docs/specs/unattended-skills.md` (modified) — decision 11 (one shared block per skill), a pointer in decision 4, the restructuring in stage 2, one open point
- `docs/work/unattended-skills/plan.md` (modified) — one sentence in the checkpoint paragraph of the preamble: the restructuring comes before Task 3, and Tasks 3 and 4 are re-planned on it

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — preamble, the Task 1 block, the line of XC-02
- `docs/work/unattended-skills/task-log/docs-plan-unattended-skills.md` — decisions of the planning session
- `.github/workflows/ci.yml`, `tests/roundtrip.sh`, `tools/check-canon.sh` — the forms to follow
- `docs/specs/unattended-skills.md` — Decisions, Generator, Inventory, Stages and checkpoint to Open points; read for the design discussion, not for the task start

### Key Decisions

Decided by the user:

- **One shared block per skill** (spec, decision 11). `start-task` and `wrap-up` are restructured so that each holds one contiguous block of the text both variants share, followed by its interactive part. A template then includes one range per source skill. For these two skills this supersedes the decision of the planning session that includes address existing lines and that `start-task` gets no new headings. Reason: with five ranges inside the steps of `start-task`, an agent that edits the skill cannot see which lines a run shares; the user would have to say on every edit that the run variant must stay free of interaction. The restructuring is stage 2 work and is planned at the checkpoint; Tasks 1 and 2 are unaffected, because `plan` has one shared block already (lines 103–283).
- Alternatives discussed and not taken:
  - Shared building-block files from which both variants are generated: the interactive skills would become generated files, an edit of an installed copy could no longer be copied back, and `start-task` would be a skeleton of fragments.
  - A base with sections tagged as interactive, shared or unattended: a tag is visible only near the boundary of a block of up to 181 lines, `task-run` draws from three skills and needs its own template anyway, and the installed skill has to be free of tags.
- **No local check script.** The agent proposed `docs/checks/unattended.sh`, which would run `--check` through `casefile check`. The user declined it: with one block per skill the boundary is structure, and the CI step stays the trigger.
- **The README names the convention of the two parts** (the user's suggestion). The agent's addition, one line at the heading that opens the interactive part, is not decided; both stand in the spec under "Open points".
- Correction: user — the briefing recommended the planned anchor ranges as stable enough, twice — the boundary between shared and interactive text was invisible to an agent that edits a skill, the plan had no trigger before CI, and the skills change often — decision 11 — no check: a design judgment, which no script can detect.

Decided during implementation:

- **Exit code 1 for every failure** the generator reports: template error, scan hit, drift. The plan fixes 1 for scan and drift only; CI needs no distinction. A usage error of `argparse` keeps 2.
- **Only a line that starts with `{{ include` is a directive**, as the plan words it. An indented one stays literal text and would reach the generated file. Trailing whitespace after a directive is accepted.
- **A missing source file of an include is a template error.** The plan does not name the case.
- **Template errors abort at the first one; the scan reports every hit.**
- **Bytes in, bytes out.** Sources are read and files written without newline translation, and `--check` compares bytes, so included text is copied unchanged on any platform.
- **A file is written only when its content differs**, and each write is reported as `wrote <path>`. A second run writes and prints nothing.
- **A blank line is a line of whitespace only** for the rule that drops blank lines at the end of an include.
- **Diagnostics go to stderr**; only `wrote <path>` goes to stdout.
- **Not built:** detecting a generated directory whose template is gone. The plan does not ask for it.

### Review Focus

- **Behavior claims:**
  - On a template error or a scan hit, no file is written, also none of a valid template in the same run.
  - `--check` never writes; it exits with 1 and names each generated file that is missing or differs.
  - A range include copies from the `from` line up to, and not including, the `until` line; each anchor must match exactly one line.
- **Plan deviations:**
  - The task block names three files → five were touched: spec and plan were amended → the user decided the restructuring of `start-task` and `wrap-up` during the briefing.
  - The case list of instruction 6 → five more cases: no template, a directive that fits neither form, a missing source file, a template without front matter, and the generated notice → instructions 1 to 3 state these rules, and T1-AC-07 needs a test.
- **Assumptions / choices:**
  - Exit code 1 for template errors.
  - An indented directive is literal text.
  - The scan covers the whole rendered file, also the hand-written text of the template and the notice.
- **Scope notes:**
  - For `start-task` and `wrap-up`, the inventory, the section "Changes to the interactive skills" and "Done when" of the spec still describe the ranges of the earlier design. Decision 11 says so; they are rewritten at the checkpoint.
  - The briefing named three files; five were touched.
- **Read next:**
  - `tools/build-unattended.py`, `main` — the order render, scan, then check or write is what keeps every output untouched on an error.
  - `tools/build-unattended.py`, `expand` and `anchor_index` — the meaning of an anchor and the three error cases of a range.
  - `tests/unattended.sh`, `expect_error` — it asserts that neither the broken nor the valid template produced a file.

### Test Evidence

All runs are on the final code unless stated.

- `sh tests/unattended.sh` → 14 lines `ok`, then `all tests passed`, exit 0.
- `python3 tools/build-unattended.py --check` in the repository → no output, exit 0 (no template exists).
- `python3 -c "compile(open('tools/build-unattended.py').read(),'tools/build-unattended.py','exec')"` → no error.
- `sh -n tests/unattended.sh` → no error. This ran before the last edit of the script, which changed one fixture string and one message; the full run above came after it.
- `sh tools/check-canon.sh` → `ok` for all seven skills, exit 0.
- `python3 -c "import yaml; ..."` on `.github/workflows/ci.yml` → the steps `python syntax`, `shell syntax`, `canon drift`, `unattended drift`, `unattended tests`, `round-trip tests`, in this order.
- `casefile check` → `no checks`, exit 0.
- Not run: `tests/roundtrip.sh` (the CLI is unchanged) and a CI run (nothing is pushed).
- Limits:
  - `sh` is `bash` on this machine and `dash` is not installed, so the POSIX conformance of the test script is shown only by CI on Ubuntu.
  - The tests were not checked against a deliberately broken generator; the command for it was denied in the session.
- No probe is left in the tree.

### Acceptance Coverage

Test names refer to the `ok` lines of `tests/unattended.sh`.

- **T1-AC-01** — passed — `idempotence: a second run changes nothing`
- **T1-AC-02** — passed — `--check: 0 on a match, 1 with the file name after an edit or a loss, no write`
- **T1-AC-03** — passed — `anchor without a match: names template, directive and 0 matches`, `anchor with two matches: names the number`; both assert that no file was written
- **T1-AC-04** — passed — `scan: a wait phrase in any case fails both modes with file, line and pattern`
- **T1-AC-05** — passed — `render: whole file and range are copied, the until line is left out`, a `diff` against the expected text
- **T1-AC-06** — partial — the step `unattended drift` runs `--check`, which exits with 1 on drift (T1-AC-02), and the workflow file parses. No CI run has shown it, and without a template the step compares nothing yet.
- **T1-AC-07** — passed — the expected text of the render case holds the notice as the line after the front matter
- **XC-02** (contribution) — the wait-phrase scan fails both modes; covered by the test of T1-AC-04

### Open Issues

- T1-AC-06 is not shown by a CI run, and the POSIX conformance of `tests/unattended.sh` is shown only under `bash`; the first push with a template shows both (→ Task 2).
- Restructure `start-task` and `wrap-up` into one shared block and an interactive part, rewrite the inventory and the other spec sections for them, and re-plan Tasks 3 and 4 (→ Task 3, at the checkpoint).
- Where the rule of the two parts stands: the README, and possibly one line at the heading that opens the interactive part (→ Task 3, at the checkpoint).

### Context for Next Task

- Call: `python3 tools/build-unattended.py [--check] [--root <dir>]`. A template is `unattended/<name>.tmpl.md`, its output `unattended/<name>/SKILL.md`.
- Directives: `{{ include <path> }}` and `{{ include <path> from "<anchor>" until "<anchor>" }}`, each at the start of its own line, paths relative to the root.
- The notice is one line after the closing `---`: `<!-- Generated from unattended/<name>.tmpl.md by tools/build-unattended.py. Do not edit by hand. -->`.
- The scan covers the whole rendered file. The hand-written text of a template, its front matter included, must state the rule that nobody answers without `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user` and `$ARGUMENTS`.
- With the first template, the CI step `unattended drift` compares for real, and the generated file has to be committed with its template.
- Task 2 is unaffected by decision 11. Before Task 3, spec and plan are amended for the restructuring of `start-task` and `wrap-up`.
- The spec gained one line in "Decisions"; its line numbers after that list moved by one. The task headings of the plan kept their lines.

### Git State

`git diff --stat`:

```
 .github/workflows/ci.yml            | 10 ++++++++--
 docs/specs/unattended-skills.md     |  6 ++++--
 docs/work/unattended-skills/plan.md |  2 +-
 3 files changed, 13 insertions(+), 5 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing:

```
 M .github/workflows/ci.yml
 M docs/specs/unattended-skills.md
 M docs/work/unattended-skills/plan.md
?? .brokk/
?? docs/work/unattended-skills/task-log/task-1-unattended-generator.md
?? tests/unattended.sh
?? tools/build-unattended.py
```

### Sessions

- claude-code ce8c38ff-5b6b-40a3-8bce-f91acac10c57 (2026-12-10) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/ce8c38ff-5b6b-40a3-8bce-f91acac10c57.jsonl
