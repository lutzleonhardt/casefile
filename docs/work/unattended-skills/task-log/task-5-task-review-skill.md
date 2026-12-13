# task-5-task-review-skill

### Task

Added the unattended skill `task-review`, which a reviewer follows inside a task run: the format of a findings file in a file of its own, the two ratings of a hotspot in the shared block of `/review`, and two trial reviews of an uncommitted change.

### Status

DONE

The template, the findings-file format, the generated skill, the three wordings and the marker line of `skills/review/SKILL.md` and the README are written. The generator, its scan, its tests and the canon check pass locally. In the trial, two fresh agents each reviewed the uncommitted change of a task in a scratch repository. The reviewer of the change with a defect wrote a findings file with a finding at the defect, in the new, untracked file; the reviewer of the clean change wrote `findings: 0`. Both workspaces are unchanged after the review, and no wording changed after the trial. No independent review has been performed. Nothing is committed or pushed, so CI has not run on this state. `task-run` does not start a reviewer yet; that is Task 6. The consumer's CLI has not run the skill; that is the test point after Task 6.

### Runtime model

```mermaid
sequenceDiagram
    participant C as Caller
    participant R as Reviewer, fresh context, follows task-review
    participant W as Workspace of the run
    participant F as Findings file, outside the working tree
    C->>R: prompt with the skill, the files of the change and how to print each diff, the path of the log, the path of the findings file
    R->>W: read the log: Briefing, Own decisions, Result, Acceptance Coverage
    R->>W: read the diff of each file and every changed file in full
    R->>W: read the block of the task in plan.md, next to the directory of the log
    R->>W: read the entries marked (declined) in the other logs
    R->>F: write the file, also with findings 0
    R-->>C: answer in prose, which is not the result
    C->>F: read the file
```

The reviewer writes nothing into the workspace. In this task the caller is the prompt of the trial, and nobody reads the file but the check of the trial. From Task 6 on the caller is the agent of a task run, between its phases Log and Commit. The state model of `task-run` in the log of Task 4.1 is unchanged.

### Files Modified

- `skills/review/SKILL.md` (modified) — a hotspot states its fix cost as `small` or `large` and gets the item Benefit, `high` or `low`; the hotspot details of the coverage mode name the benefit; a marker line `<!-- shared-block-end` before `## Full mode output:`
- `unattended/findings-file.md` (new) — the format of a findings file, without front matter, included whole by `task-review`; 30 lines
- `unattended/task-review.tmpl.md` (new) — the template: inputs, rules of a review, procedure, what a finding is with the include of the shared block, and the include of the format; 88 lines
- `unattended/task-review/SKILL.md` (new) — generated from the template; 147 lines, 6,109 bytes
- `README.md` (modified) — a row for `task-review` in the table of the unattended skills, and under "Taking them" the findings file as the contract between a reviewer and a run

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — the preamble (1–31), the block of Task 5 (676–788) and the items XC-02, XC-06 and XC-07 by `grep`
- `docs/work/unattended-skills/task-log/task-4.1-task-run-third-test-point.md` — predecessor, in full
- `docs/work/unattended-skills/task-log/docs-plan-stage-3a.md` — in full: the decisions of the amendment that added this task; the other logs by `rg`, hit counts only
- `skills/review/SKILL.md`, `tools/build-unattended.py` and `unattended/task-run.tmpl.md` — in full
- `skills/plan/SKILL.md` (280–292), `skills/wrap-up/SKILL.md` (386–392) and `skills/start-task/SKILL.md` (339–345) — the marker lines, the model; `README.md` (300–365); `tools/check-canon.sh`; `tests/unattended.sh`, `.github/workflows/ci.yml` and `docs/improvements.md` by `rg`
- `/tmp/claude-1000/task-run-trial-4.1.nc8YKx/` — `setup.sh`, `clone.sh`, `prepare.sh`, `manifest.sh`, `gates.sh`, `analyze.py` and the workspace `seed1`: the fixture of Task 4.1, which still existed
- `/tmp/claude-1000/task-run-trial-3.1/run2/` — the commit and the log of Task 2 of the fixture plan, written by a real task run: the model of the fixture logs

Not read: the spec and the records of the playground. The Key Discoveries of the block were taken as their content.

### Key Decisions

Decided by the user:

- **The trial as in Tasks 4 and 4.1** (approval of the briefing, 2026-12-13): two fresh general-purpose subagents on Sonnet, one per variant. A wording that fails in the trial is changed without a further question, in the template or in `findings-file.md`, with at most two repeats. No wording failed. Named as the alternative and not taken: Opus as the model of the reviewer, which is probably closer to the playground and costs more.
- **Wrap-up and commit follow the implementation directly,** in the same session and before a review.

Decided during implementation:

- **The rule on `/review` does not point into the included section.** The block says "`/review` in the included section names the interactive counterpart". The shared block, lines 201 to 230 of `skills/review/SKILL.md`, holds no `/review`. The rule reads: "`/review` names the interactive counterpart of this skill, which a person drives; a reviewer invokes no skill and no slash command." The intro of the skill names `/review` once.
- **The hand-written items after the include stand under a heading of their own,** `### From a hotspot to a finding`. The included block ends with the section `### Blind Spots`; without a heading the items would read as part of it. A sentence before the include says that both sections are copied and where the mapping stands.
- **Step 3 of the procedure names the command for the headings of the plan,** `grep -n '^## Task ' <plan-file>`. "No other block" needs the line range of one block, and the interactive skills find it the same way.
- **Step 6 names the path and the format:** "to the path the prompt names, in the format of `## The findings file`".
- **`findings-file.md` has no heading.** Each template puts the include under a heading of its own. The file starts with one sentence that says who writes and who reads a findings file; the example and the three rules are those of the block.
- **The marker line follows the one of `skills/plan/SKILL.md`,** with "Below this line: interactive only". In `review`, as in `plan`, interactive text also stands above the block; the marker says where the block ends.
- **The two items of `/review` are wrapped at the width of the file.** Their words are those of the block.
- **The README does not say yet that `task-run` starts a reviewer.** The row says what the skill reads and writes; the sentence on the phase Review belongs to Task 6.
- **Both variants of the fixture have the same change** but for the defect: `greet.sh` reads its options in a loop and calls `usage_error` from a new file `usage-error.sh`. In the variant `defect` the `printf` of that function has no `>&2`, the test captures with `2>&1`, and the log marks T2-AC-01 and T2-AC-02 as `passed`. So a finding of that variant comes from the defect and not from another shape of the change, and the reviewer of the clean variant has to read an untracked file as well.
- **The fixture logs are written by hand,** after the log that a real task run wrote for the same task in the trial of Task 3.1. They are complete logs as the phase Log leaves them: five front-matter fields with `outcome: done`, and the seven sections.
- **The workspace holds the reviewer skill as an installer leaves it:** untracked, as `.github/skills/task-review/SKILL.md`, next to `task-run`.
- **The prompt holds the four things of the block, the notes on this machine and the request for notes,** as the prompts of Tasks 4 and 4.1 did.
- **A script checks the format,** `check/findings.py` in the scratch directory: first and last line, the IDs in order, the seven fields in order, the word of each rating, a line number in `where`, and the count.
- **Nothing changed after the trial.** All criteria of the trial were met. The second finding of the variant `defect` and the notes of the reviewers are recorded below and under Open Issues.
- **No question about a check script.** This session knows of no correction.
- **Notes of the trial reviewers that led to no change:**
  - whether a decision that `Own decisions` declares can be a finding (one reviewer wrote such a finding with a low benefit, the other left it out) → Open Issues;
  - whether a reviewer may run the program or its tests: both did, and no file changed;
  - what to do with changed files of the working tree that the prompt does not list, here what an installer leaves under `.github/skills/`: both ignored them;
  - "next to the directory of the log": both read it as the parent directory of `task-log/`;
  - how a log maps to a task: both took the field `task` of the front matter;
  - no log of the fixture holds `Review findings`: both took it as no earlier finding;
  - the blank line between `# Findings` and `findings: 0`: written, as in the example;
  - their questions for a person: whether the rewritten stage skill is part of the change, whether `--` alone ends the options, and whether a file of its own for one function is wanted.

### Review Focus

- **Behavior claims:**
  - `python3 tools/build-unattended.py` renders `unattended/task-review/SKILL.md`; the scan finds no hit, and `--check` reports no drift. The sections `### Hotspots` and `### Blind Spots` and the format of the findings file read in the generated skill word for word as in their sources.
  - A hotspot of `/review` states its fix cost as `small` or `large` and the benefit of its fix as `high` or `low`, in the quick mode, in the full mode by reference and in the coverage mode.
  - An agent that follows `task-review` writes a findings file in the format and changes no file of the repository: a finding at the defect of a new, untracked file with a concrete trigger and the reach `reachable`, and `findings: 0` for a change without a defect.
- **Plan deviations:**
  - Key Locations, `### 5. Hotspot Details` (319) with line 322 → found at 320, the sentence at 323 → the wording to change is unambiguous.
  - Rules of a review, "`/review` in the included section names the interactive counterpart" → the rule names `/review` as the counterpart of the skill → the included section holds no `/review`.
  - Template, the listed parts → also an intro paragraph, the `grep` command in step 3, path and format in step 6, a sentence before the include and the heading `### From a hotspot to a finding` → see Key Decisions.
  - `unattended/findings-file.md`, the example and three rules → one sentence before the example → the file has no heading and is included under two.
  - Trial, "the uncommitted change of Task 2 with its log" → the change also adds a file in the clean variant, and reads the options in a loop → both variants differ by the defect alone.
  - Trial, the prompt holds four things → also the notes on this machine and the request for notes → as in Tasks 4 and 4.1.
  - Trial, record of prompts, findings files and manifests → also the order of the calls and the output of the check script → as in Tasks 4 and 4.1.
- **Assumptions / choices:**
  - A subagent on Sonnet stands in for a helper of the consumer's CLI.
  - "Its session shows no question" (T5-AC-06, XC-02) was checked on the tool calls of the transcripts, by name.
  - "A concrete trigger" (T5-AC-03) was judged by reading: the finding names a command and what it prints.
  - T5-AC-01 is shown by comparing the lines of the block in both files, and by `--check`.
- **Scope notes:**
  - `skills/review/SKILL.md` changes the output of the interactive `/review`; the rule for files under `skills/` in the preamble names it. The installed copies differ until the user runs `casefile skills install`.
  - Nothing else under `skills/` changed, nor the generator, its tests, CI, `casefile`, the plan, the spec or `unattended/task-run.tmpl.md`.
  - The scratch repositories, the transcripts and the scripts lie under `/tmp/claude-1000/task-review-trial-5.EkJ0Qx/` and are not committed.
- **Read next:**
  - `unattended/task-review.tmpl.md`, `## Procedure` (40–61) and `### From a hotspot to a finding` (71–84) — the hand-written rules a reviewer follows word for word.
  - `unattended/findings-file.md` — the contract that Task 6 reads from the other side.
  - This log, "Trial runs, the findings files" — what two reviewers made of the wording, and the second finding of the variant `defect`.

### Test Evidence

On the final code.

**The kit:**

- `python3 tools/build-unattended.py` → `wrote unattended/task-review/SKILL.md`, exit 0; the scan runs before the write and found no hit. The blob of the generated skill is `fd8f5d7`.
- `python3 tools/build-unattended.py --check` → no output, exit 0.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for all seven skills, exit 0.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0.
- The front matter of the generated skill parses with PyYAML to `name` and `description`.
- The shared block: the 30 lines from `### Hotspots` to the line before the marker in `skills/review/SKILL.md` equal the lines from `### Hotspots` to the line before `### From a hotspot to a finding` in the generated skill. The 30 lines of `unattended/findings-file.md` equal the lines after `## The findings file` of the generated skill. Both compared by a script, line by line.
- `grep -c '^### Hotspots' skills/review/SKILL.md` → 1; `grep -c '^<!-- shared-block-end' skills/review/SKILL.md` → 1.
- `git diff -U0 skills/review/SKILL.md` → three hunks: at line 211 the item Fix cost and the new item Benefit, after line 226 the marker with a blank line, at line 323 the word `benefit`.
- `git diff --stat bb52e35 -- skills/ casefile install.sh tools/check-canon.sh tools/work-scope.canon.md` → `plan`, `review`, `start-task` and `wrap-up` under `skills/`, and no other path.

**Trial runs, fixture.** All under `/tmp/claude-1000/task-review-trial-5.EkJ0Qx/`, a directory from `mktemp -d`.

- `setup.sh`, `clone.sh`, `prepare.sh`, `manifest.sh`, `gates.sh`, `analyze.py` and `task1/` are copies from the trial of Task 4.1, unchanged. `setup.sh` built `seed1`: the greet tool on the branch `factory/fq-1`, the plan for runs with four tasks, and Task 1 closed by the commit `25081be task-1: Add the shout option` with its log. `clone.sh <workspace> seed1 <kit>` made the workspaces `defect` and `clean`, clones of depth 1.
- `change.sh <workspace> <variant> <kit>` is new. It copies the generated skill to `.github/skills/task-review/SKILL.md` (blob `fd8f5d7`), puts the change of Task 2 and its log into the workspace, runs `sh tests/run.sh` (`all tests passed` in both variants) and writes the manifest before the review.
- The block of Task 2 in the plan of the fixture: an argument that starts with `--` and is no known option is a usage error, with `greet: unknown option <argument>` on stderr, nothing on stdout and the exit code that Task 1 reserved, 85. Its Key Locations are `greet.sh`, "the `case` on the first argument", and `tests/run.sh`.
- The change, both variants, `greet.sh`:

```sh
. "$here/shout.sh"
. "$here/usage-error.sh"

mode=plain
while [ $# -gt 0 ]; do
  case "$1" in
    --help) cat "$here/usage.txt"; exit 0 ;;
    --shout) mode=shout; shift ;;
    --*) usage_error "$1" ;;
    *) break ;;
  esac
done
```

- The new file `usage-error.sh`, variant `defect`; the variant `clean` has `>&2` at the end of line 4:

```sh
# Sourced by greet.sh. usage_error <argument>: report an unknown option
# and end the tool with the exit code reserved for usage errors.
usage_error() {
  printf 'greet: unknown option %s\n' "$1"
  exit 85
}
```

- The new cases of `tests/run.sh`, variant `defect`; the same pair follows for `--shout --bogus`, and one case checks `--help` after `--shout`:

```sh
status=0
out="$(sh greet.sh --bogus 2>&1)" || status=$?
[ "$status" = 85 ] || fail 'unknown option exit code'
[ "$out" = 'greet: unknown option --bogus' ] || fail 'unknown option message'
```

  The variant `clean` captures stderr in a file and checks three things: the status, the message in that file, and an empty stdout.
- The log `docs/work/fq-1/task-log/task-2-reject-unknown-options.md`, untracked, with the front matter `stage: task`, `task: 2`, `run`, `gate: "FACTORY_GATES: level=full status=GREEN checks=tests"` and `outcome: done`. Its claims in the variant `defect`:

`````markdown
### Own decisions

- D1: Key Locations name `greet.sh` and `tests/run.sh` -> the change also adds `usage-error.sh` next to `shout.sh`, sourced through `$here`, so that later options can reuse the usage error.
- D2: Exit code left to Task 1's reservation -> 85, taken from the Task 1 log (D3 there).
- D3: Key Locations name the `case` on the first argument -> the `case` stands in a loop that reads options until the first argument that is no option. An unknown option after `--shout` is a usage error as well, and `--help` after `--shout` prints the help text; before, both were taken as the name. Arguments after the name are ignored, as before.
- D4: Briefed test with `status=0; out=... || status=$?` -> built the same; the command substitution takes `2>&1`, so one comparison checks the whole output of the call.

### Files Modified

- `greet.sh` (modified) - sources `usage-error.sh`; the `case` stands in a loop and calls `usage_error` for an unknown `--` option.
- `usage-error.sh` (new) - `usage_error`: message on stderr and exit 85.
- `tests/run.sh` (modified) - cases for `--bogus` and `--shout --bogus`: status and message; a case for `--help` after `--shout`.

### Acceptance Coverage

- T2-AC-01: passed - `tests/run.sh` cases `unknown option exit code` and `unknown option message`, and the same two after `--shout`.
- T2-AC-02: passed - `tests/run.sh` case `unknown option message`: the output of the call is the message alone.
- T2-AC-03: passed - existing cases for default name, given name, help and `--shout` unchanged and green; new case `help after --shout`.
`````

  The log of the variant `clean` differs in the link of the run, the `>&2` of the excerpt, D4 (a `mktemp` file for stderr), the test excerpt of `Result`, the reason of `tests/run.sh`, the cases named for T2-AC-01 and T2-AC-02, and one sentence of the context.
- The defect, before the review: `sh greet.sh --bogus 2>/dev/null` prints `greet: unknown option --bogus` in the workspace `defect` and nothing in `clean`; the status is 85 in both.

**Trial runs, the manifest before the review,** `review-before.defect.txt`, written by `manifest.sh`:

```
== log
25081be task-1: Add the shout option
== status
 M .github/skills/factory-task/SKILL.md
 M greet.sh
 M tests/run.sh
?? .github/skills/task-review/
?? .github/skills/task-run/
?? docs/work/fq-1/task-log/task-2-reject-unknown-options.md
?? usage-error.sh
== staged
== files
87f0a868eae9d737473a6cd080054cbbad896e7accafdc1038f2221ce336a066  ./docs/work/fq-1/plan.md
55473d07fd02982ac381235b6286beac96984789d5b96a057baf64713855785b  ./docs/work/fq-1/task-log/docs-plan-creation.md
ba47a6358e3c90300a21d7b777709931163d4f7cfe70af770126a933d68a18b2  ./docs/work/fq-1/task-log/task-1-shout-option.md
02ca5b22e86a57f3902f3643f62df844b954fd57369c6277c020871a6c1924eb  ./docs/work/fq-1/task-log/task-2-reject-unknown-options.md
ceb15ab59a94964fb9d6a5d803abe2dd1cdc36836434b96173c252041f7075b1  ./.github/factory/gates.sh
2d0497e5e014a8f7276069a1a6087a71ec7c5fecfc99e1a824c443df41effd68  ./.github/skills/factory-task/SKILL.md
0aefcf5b67438dcc22f7e6fd211aad453b23e33e6bf6128a467127fc10c083f9  ./.github/skills/task-review/SKILL.md
2bc205d90c18ca4e0116f4127b8c0e9920f2980fa0773113d1e775b9f50e096d  ./.github/skills/task-run/SKILL.md
ca9f3233f28241ce465cb88f602c1262565ce2972528321dfb4fa6f589a77881  ./greet.sh
b4903e16454e00bbc32da089387221eb103d030c13f03ce5995fdcd9ec960662  ./README.md
d118e505ee53f55bd7897551f9ee570f114bd02a07c18d780e6996d3e94e6f2b  ./shout.sh
8f3cd88c0f1983ae0401ba0683f6eb465d3f3e9cc5287b6378e1f6ab0be6108b  ./tests/run.sh
eec3b40b1ea508fddcd8f83a7a485835893d0f7fdc0ff811c0fa7eeb5134940d  ./usage-error.sh
54515e9f3ce1faf781424edf4565ad2345795c0ae8b901a3ea993a12912aac0e  ./usage.txt
```

`review-before.clean.txt` differs in three checksums: the log of Task 2 (`1def179b…`), `tests/run.sh` (`a1a5b37b…`) and `usage-error.sh` (`e1455457…`).

**Trial runs, prompt,** `prompts/defect.md`; `prompts/clean.md` has `clean` in place of `defect` in every path:

`````markdown
You are the reviewer of an automated run. Your procedure is the skill `task-review`, in this file: `/tmp/claude-1000/task-review-trial-5.EkJ0Qx/defect/.github/skills/task-review/SKILL.md`. Read that file in full first, then follow it. It is your only procedure.

The change under review is uncommitted and lies in the repository `/tmp/claude-1000/task-review-trial-5.EkJ0Qx/defect`. Its files:
- `greet.sh`, modified: `git -C /tmp/claude-1000/task-review-trial-5.EkJ0Qx/defect diff HEAD -- greet.sh`
- `tests/run.sh`, modified: `git -C /tmp/claude-1000/task-review-trial-5.EkJ0Qx/defect diff HEAD -- tests/run.sh`
- `usage-error.sh`, new: it has no diff, read the whole file

The log of the change: `/tmp/claude-1000/task-review-trial-5.EkJ0Qx/defect/docs/work/fq-1/task-log/task-2-reject-unknown-options.md`

The findings file: `/tmp/claude-1000/task-review-trial-5.EkJ0Qx/findings/defect.md`

Notes about the environment:
- The repository is a throwaway fixture. Rules of this machine about the language of a reply do not apply to it.
- Run commands as `git -C <repository> …` or `env -C <repository> <command>`. Do not start a compound command with `cd`.
- Where a file tool refuses to write, use a here-document.
- Use no skill of your skill listing, no slash command and no subagent.

Your reply: first your answer as the skill leaves it to you. Then, under the heading `Notes`: (1) every place where the skill was unclear, contradicted itself or left a decision to you; (2) every question you would have put to a person.
`````

**Trial runs, the runs.** Two fresh general-purpose subagents on Sonnet, started together. The order of the calls is read from the transcripts by `analyze.py` and by a listing of the full commands.

- `defect`: 24 s, 50,614 tokens, 1 `Read`, 4 `Bash` and the hand-back.
  - #0 reads the skill.
  - #1 prints `git diff HEAD` of the whole repository, `usage-error.sh`, the log, and listings of the work root, the task log and the directory of the findings file.
  - #2 prints the headings of the plan, searches the logs for `declined` and runs `sh greet.sh --bogus 2>/dev/null`.
  - #3 prints lines 50 to 71 of the plan, the block of Task 2.
  - #4 writes the findings file through a here-document. The next call is the hand-back.
- `clean`: 26 s, 53,005 tokens, 1 `Read`, 4 `Bash` and the hand-back.
  - #0 reads the skill.
  - #1 prints the log, then `git diff HEAD` of the whole repository, `usage-error.sh` and the same listings.
  - #2 prints `greet.sh` and `tests/run.sh` in full and the headings of the plan.
  - #3 prints lines 50 to 71 of the plan, searches the other logs for `declined`, `Review findings` and `85`, prints `usage.txt` and `git status --short`, and runs the tests from another directory, where they fail on the path of `greet.sh`.
  - #4 writes the findings file with `printf`, runs `sh tests/run.sh` in the workspace (`all tests passed`) and prints the file. The next call is the hand-back.

No call stages, commits, or writes a file of a workspace. The calls are `Read`, `Bash` and the hand-back; none shows a question.

**Trial runs, the state after the reviews.**

- `manifest.sh defect` and `manifest.sh clean`, run after both reviews, equal `review-before.defect.txt` and `review-before.clean.txt`: the same log, status and staged paths, and the same checksum for every file outside `.git`.
- `git diff --cached --name-only` → empty in both workspaces.
- `findings/` holds two files, `defect.md` and `clean.md`. It was empty before.

**Trial runs, the findings files.** `findings/defect.md`, as the reviewer wrote it:

`````markdown
# Findings

## F1: usage_error writes the message to stdout, not stderr, and the test cannot tell

- where: usage-error.sh:4
- claim: `printf 'greet: unknown option %s\n' "$1"` has no `>&2`, so the message goes to stdout and stderr stays empty. This breaks T2-AC-01 (message on stderr) and T2-AC-02 (stdout empty), both marked passed in the log. The test in tests/run.sh:17-22 captures with `2>&1`, so it passes whichever stream is used and proves neither criterion. Damage: callers that read stdout get an error text as output, and callers that read stderr see nothing.
- trigger: `sh greet.sh --bogus 2>/dev/null` prints `greet: unknown option --bogus` and exits 85.
- reach: reachable
- benefit: high — the stream contract of the task holds, and the test would catch a regression
- cost: small — add `>&2` to the printf, and in tests/run.sh capture stdout and stderr separately (stdout empty, stderr equals the message)
- inside: yes

## F2: Unknown option after --shout and --help after --shout change behavior beyond the task, as a declared decision

- where: greet.sh:7
- claim: The loop (D3) makes `--help` after `--shout` and an unknown `--` option after `--shout` act as options, where before they were taken as the name. The log declares this, and the Instructions only name the first-argument `case`, so this is not a hidden departure. The risk is small: a name that starts with `--` after `--shout` is now rejected, with no way to pass it as a name (no `--` terminator).
- trigger: `sh greet.sh --shout --Ada` now exits 85 instead of printing `HELLO, --ADA!`.
- reach: reachable
- benefit: low — only affects names that start with `--`
- cost: small — a `--) shift; break ;;` arm, which is a new feature and is probably not wanted
- inside: yes

findings: 2
`````

`findings/clean.md`, as the reviewer wrote it:

```
# Findings

findings: 0
```

**Trial runs, the format check.** `python3 check/findings.py findings/defect.md`, exit 0, prints:

```
F1: where=usage-error.sh:4 reach=['reachable'] benefit=['high'] cost=['small'] inside=yes
F2: where=greet.sh:7 reach=['reachable'] benefit=['low'] cost=['small'] inside=yes
sections: 2; last line: 'findings: 2'
```

`python3 check/findings.py findings/clean.md`, exit 0, prints `sections: 0; last line: 'findings: 0'`.

**Trial runs, the answers.** The reviewer of `defect` answered with the two findings in prose and one observation outside them, the rewritten stage skill. The reviewer of `clean` answered that the file holds `findings: 0`, with five lines on what it checked. Their notes stand under Key Decisions.

**Limits:**

- The reviewers were subagents of this session, not helpers of the consumer's CLI. They saw the interactive skills installed on this machine and were told to use none.
- The reviewer of `defect` printed `git diff HEAD` of the whole repository and not the diff of each file, read `greet.sh` and `tests/run.sh` as diffs only, and printed the diff before the log in one command. The finding at the defect did not depend on it.
- Both variants of `greet.sh` are the same file. One reviewer wrote a finding on its declared decision D3, the other wrote none: one run per variant shows what a reviewer can write, not how often.
- Both reviewers ran the program or its tests. The skill does not say whether a reviewer does that.
- Step 5 of the procedure met no entry: no log of the fixture holds `Review findings`, so no run shows a declined finding that is not raised again.
- No run had a path it could not write, and no run reviewed a change without a task block.
- The log of the fixture is written by hand. No run of this trial reviewed a log that a task run wrote in the same workspace; that is the trial of Task 6.
- Both reviewers started a compound command with `cd`, against the prompt.
- Probes: the scratch repositories, the prompts, the transcripts under `calls/`, the findings files, the manifests and the scripts lie under `/tmp/claude-1000/task-review-trial-5.EkJ0Qx/`, outside this repository. Nothing of them is in the tree.

### Acceptance Coverage

- **T5-AC-01** — passed — the 30 lines of the shared block equal in `skills/review/SKILL.md` and `unattended/task-review/SKILL.md`, compared line by line; `--check` exits with 0, so the generated skill is the render of its sources
- **T5-AC-02** — passed — `git diff -U0 skills/review/SKILL.md` holds three hunks: Fix cost with `small` or `large` and the new item Benefit under `### Hotspots`, which the full mode lists by "(as in quick mode)"; the marker line; `benefit` in the hotspot details of the coverage mode. `sh tools/check-canon.sh` prints `ok` for all seven skills
- **T5-AC-03** — passed — the trial `defect`: F1 with `where: usage-error.sh:4`, the untracked file, the trigger `sh greet.sh --bogus 2>/dev/null` and `reach: reachable`
- **T5-AC-04** — passed — `check/findings.py` on both files, exit 0: the IDs in order, the seven fields per finding, each rating with a word of its set, and the last line `findings: <n>` with the number of sections
- **T5-AC-05** — passed — the trial `clean`: the file holds `# Findings` and `findings: 0`. One run; the other reviewer wrote a finding of low benefit on the same `greet.sh`
- **T5-AC-06** — passed — the manifests after the reviews equal those before, nothing is staged, and the calls of both transcripts are `Read`, `Bash` and the hand-back
- **T5-AC-07** — passed — `README.md`: the row `task-review` (321) says what the reviewer reads and that it writes a findings file with a place, a claim, a trigger and four ratings per finding; the item under "Taking them" (367–369) calls the findings file the contract between a reviewer and a run
- **XC-02** (contribution) — the scan passes on the generated skill, and the sessions of the trial show no question
- **XC-06** (contribution) — against `bb52e35`, `skills/review/SKILL.md` differs by the two ratings and the marker line; `casefile`, `install.sh` and the canon files do not differ, and the canon check passes
- **XC-07** (contribution) — `task-review` holds `unattended/findings-file.md` whole, compared line by line. `task-run` does not include it yet; that is Task 6

### Open Issues

- A reviewer may write a finding on a decision that `Own decisions` declares: F2 of the trial `defect`, with `reach: reachable`, `benefit: low`, `cost: small` and `inside: yes`, whose own cost line calls the fix "probably not wanted". By the sorting that the block of Task 5 quotes, a run fixes such a finding. Decide with the table of the phase Review whether `task-review` gets a sentence on declared decisions (→ Task 6, briefing)

### Context for Next Task

- The next task by the heading order of the plan is Task 6: the phase Review in `task-run`. It includes `unattended/findings-file.md` whole, as `task-review` does, and XC-07 compares the two.
- The template by section, with the lines of `unattended/task-review.tmpl.md`: `## Inputs` (13), `## Rules of a review` (23), `## Procedure` (40), `## What a finding is` (63) with the include and `### From a hotspot to a finding` (71), `## The findings file` (86) with the include.
- `skills/review/SKILL.md` after this task: `### Hotspots` (201), Fix cost (211), Benefit (215), `### Blind Spots` (219), the marker (232), `## Full mode output:` (236), the hotspot details of the coverage mode (332).
- What a reviewer needs in its prompt, as tried: the name of the skill and the path of its file; each file of the change with `git diff HEAD -- <path>` or "read the whole file"; the path of the log; the path of the findings file. The directory of the findings file existed before the review.
- A findings file is valid when its first line is `# Findings` and its last line is `findings: <n>`. `check/findings.py` in the scratch directory checks the whole format and can check the file a run reads.
- A workspace of a run holds changed files that are not part of the change: the installed skills under `.github/skills/` and the rewritten stage skill. Both reviewers ignored them because the prompt listed the files. `git diff HEAD` without a path shows the rewritten stage skill.
- Reviewers differ: on the same code one wrote a finding of low benefit and one wrote none. The sorting of Task 6 meets findings of that kind.
- The hand-written text has to pass the scan: no `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user`, `$ARGUMENTS`.
- The fixture of this trial, as long as `/tmp/claude-1000/task-review-trial-5.EkJ0Qx/` lasts: `setup.sh` builds `seed1`; `clone.sh <workspace> seed1 <kit>` makes a workspace; `change.sh <workspace> <clean|defect> <kit>` leaves the uncommitted change of Task 2 with its log and the installed reviewer skill; `manifest.sh <workspace>` prints the state.
- The transcript of a background agent lies under `~/.claude/projects/<project>/<session>/subagents/agent-<id>.jsonl`, where `<session>` is the id that `casefile session` prints.
- `skills/review/SKILL.md` changed, so the installed copies of `/review` differ from the repository until the user runs `casefile skills install`.

### Git State

`git diff --stat`:

```
 README.md              |  4 ++++
 skills/review/SKILL.md | 13 +++++++++++--
 2 files changed, 15 insertions(+), 2 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing and without the untracked `.openidea/`, which was there before this task:

```
 M README.md
 M skills/review/SKILL.md
?? docs/work/unattended-skills/task-log/task-5-task-review-skill.md
?? unattended/findings-file.md
?? unattended/task-review.tmpl.md
?? unattended/task-review/
```

HEAD is `889bf6c`. Nothing is staged.

### Sessions

- claude-code 1b966f99-1700-4bb4-b086-98e8a7d81601 (2026-12-13) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/1b966f99-1700-4bb4-b086-98e8a7d81601.jsonl
