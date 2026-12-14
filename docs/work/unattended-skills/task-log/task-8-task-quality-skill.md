# task-8-task-quality-skill

### Task

Added the unattended skill `task-quality`, which a quality helper follows inside a task run: the format of a quality file in a file of its own, a template with the tool `code-health`, its failing calls and the classing by two measurements, a README row, and twelve trial measurements in three rounds on answers recorded from real `cs review` calls; spec and the block of Task 8 were amended afterwards to the skill as built.

### Status

DONE

The format file, the template, the generated skill and the README are written. The generator, its scan, its tests and the canon check pass locally. The prepared answers of the trial are real: nine calls of `cs review` 1.0.39 on the files of the fixture. They showed three things the block did not know, and the skill holds a rule for each. In each of three rounds four fresh agents measured the uncommitted change of a scratch repository; in the last round the files hold every finding with its class, the answers of the tool verbatim and typed by hand, and the fixed form for a tool that cannot be called, and no repository changed. Both repeats that the block allows are used. One phrase of the skill was added after the last round and is not tried: a section names a function without the line of its title. Spec and the block of Task 8 were amended after the result report, on the user's word. No independent review has been performed. Nothing is committed or pushed, so CI has not run on this state. `task-run` does not have a quality helper started yet; that is Task 9. The consumer's CLI has not run the skill, and no helper has called a tool of a harness; that is the test point after Task 9.

### Runtime model

```mermaid
sequenceDiagram
    participant C as Caller
    participant H as Quality helper, fresh context, follows task-quality
    participant T as Tool code-health
    participant S as Scratch directory, outside the working tree
    participant Q as Quality file, outside the working tree
    C->>H: prompt with the skill, the files and how to print a base, the scratch directory, the path of the quality file
    loop each file of source code
        H->>T: path of the file as the change left it
        T-->>H: JSON with score and review, or an error text
    end
    loop each modified file whose answer holds a finding
        H->>S: write the base of the file under base, with its name
        H->>T: path of that copy
        T-->>H: JSON of the base
    end
    Note over H: pair by category and function, class every finding
    H->>Q: Results and one section per finding, or Failed call
    H-->>C: answer in prose, which is not the result
    C->>Q: read the file
```

The helper writes nothing into the workspace. In this task the caller is the prompt of the trial, and the tool is a command of the fixture. From Task 9 on the caller is the agent of a task run, between its phases Review and Commit. The state model of `task-run` in the log of Task 4.1 is unchanged.

### Files Modified

- `unattended/quality-file.md` (new) — the format of a quality file, without front matter, included whole by `task-quality`: the example of a measurement, seven rules and the example of a file whose tool could not be called; 67 lines
- `unattended/task-quality.tmpl.md` (new) — the template: inputs, the tool, rules of a measurement, procedure, a call that fails, and the include of the format; 122 lines
- `unattended/task-quality/SKILL.md` (new) — generated from the template; 189 lines, 7,952 bytes, blob `1087338`
- `README.md` (modified) — a row for `task-quality` in the table of the unattended skills, and under "Taking them" the quality file as the contract between a quality helper and a run, and the tool `code-health`
- `docs/specs/unattended-skills.md` (modified) — after the result report: the status line; in the section "`task-quality`" three items of the tool, the paragraph on a call that fails, three rules of the format and the form of a failed file; the measured size; the open point on the quality check
- `docs/work/unattended-skills/plan.md` (modified) — after the result report: one sentence of the preamble; in the block of Task 8 the same rules of the format, two items of the tool, the paragraph on a call that fails, the fourth variant of the trial and two Key Discoveries. No other block changed
- `docs/improvements.md` (modified) — three entries promoted from this log

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — the preamble (1–31) and the block of Task 8 (1036–1169); the items XC-02 and XC-09 by `grep`; of the block of Task 9 nine lines by `grep`, for what it says of the format, read when the amendment was written
- `handoff-quality-check.md` in the root of this clone — in full, before the briefing
- `docs/work/unattended-skills/task-log/task-7-runtime-model-flow.md` — predecessor: the headings and lines 440–470; `task-5-task-review-skill.md` — lines 1–375, the model of this task and of its trial; `docs-plan-stage-3b.md` — in full
- `unattended/task-review.tmpl.md`, `unattended/findings-file.md` and `tools/build-unattended.py` — in full; `skills/cs/SKILL.md` (95–140); `README.md` (305–400); `tests/unattended.sh` (1–40); `.github/workflows/ci.yml`; `.gitignore`
- `docs/specs/unattended-skills.md` — lines 508–606 and 793–806 and hits of `rg`, read after the result report for the amendment
- `/tmp/claude-1000/task-run-trial-7.wfAVg1/` — `setup.sh`, `clone.sh`, `manifest.sh` and the head of `analyze.py`: the fixture of Task 7, which still existed

Not read: the rest of the spec, the block of Task 9 as a whole, and the records of the playground. The Key Discoveries of the block and the handoff file were taken as their content.

### Key Decisions

Decided by the user, on 2026-12-14:

- **Real answers for the fixture** (approval of the briefing). The block allows prepared answers from real calls or written by hand. The briefing recommended the real calls and named their price: `cs` does not reach its license server from the command sandbox, so each call runs outside it, with the login of the user. Nine calls were made.
- **The amendment of spec and plan now, and in this task** (after the result report). The report said that no task commit of this branch had touched spec or plan, left both as they were, and recommended an amendment before Task 9. The user said to make it now, then to close the task. The message named `/start-task 8` where the closing pair has `/wrap-up 8`. This session read it as `/wrap-up 8`, because the task was built and `/commit 8` needs this log; that reading is this session's, not the user's words.

Decided during implementation:

- **Three rules from the real answers.** A `title` may end with a line, as in `parseFilter:9`, and the function is the name before the colon: "Complex Conditional" reports one entry per expression, and a change that moves the function changes every such title, so a pairing by the whole title would class a finding that existed as `introduced`. A category without `functions` is one finding of the file as a whole: "Primitive Obsession" and "String Heavy Function Arguments" hold `category`, `description` and `indication` and nothing else. A type the tool does not measure is no failure: `cs` answers a `.md` file with exit code 1, and by the block that answer was "any other call that fails", which ends in `tool: failed` and stops a run.
- **What a finding of the whole file holds.** Its title is the category alone and `where` the path alone. `now` is the sentence of the `description` that holds a value of the file, because such a category has no `details`. Both real cases hold it as their last sentence.
- **The form of a failed file is shown.** In rounds 1 and 2 two helpers wrote two forms: one with `- path:` and `- answer:` and no results, one with `- call:` holding the whole command and a `## Results` section with a reason it made up. `quality-file.md` now shows the form as a second example: the section `## Failed call` and no other, a line `- path:` with the input of the call, and the answer in a fenced block, which also holds an answer of several lines. Not taken: results of the calls that succeeded before the failure, which a run that stops does not use.
- **A tool that is not found** has one sentence in place of the path and the block. The block says "Without it the tool cannot be called" and wants the path of a call and its answer, and such a helper made no call.
- **Four smaller sentences.** "Each function of a category is one finding": a helper of round 1 called it never said. "The example shortens an answer with `…`; a quality file holds it whole": the example of the format shortens, and a helper may copy the form. "Repeated once, before any other call" and "measures no further file": a helper of round 1 had called three files before it repeated one.
- **The example of the tool names `matchIssues`,** the function of the example in the quality file, with its lines 24 to 44, in place of `kestrel21Nested` of the Key Discoveries. The answer and the section `Q1` then show one finding.
- **Parts of the template the block does not list:** an intro paragraph, as `task-review` has one; "to the path the prompt names, in the format of `## The quality file`" in step 6; a pointer from step 1 to `## A call that fails`; and the refusal of a path among the inputs is left to that section.
- **No rule for a file that cannot be written.** `task-review` has one; the block of this task lists none.
- **The README does not say yet that `task-run` has a quality helper started.** That sentence belongs to Task 9.
- **A new fixture in TypeScript.** The greet tool of the earlier trials is a shell script, and `cs` supports no `.sh`. The fixture is a small board model: `src/issue.ts`, `src/board.ts`, `src/text.ts` and `docs/notes.md`, a plan with two tasks and the log of Task 1. Its logs are a few lines each, because a quality helper reads no log.
- **A fourth variant, `edge`.** The block asks to record what the trial shows of a finding of a whole file and of a renamed function, and its three variants hold neither. One modified file holds both, and a finding whose title holds a line and whose function the change moved.
- **The stand-in is one script with a wrapper per workspace.** It resolves a relative path against the workspace, refuses a path outside the workspace and the scratch directory with exit code 2 and the wording of the playground's tool, answers a file that is no `.ts` with exit code 1 and the text recorded from `cs`, prints the prepared answer for the checksum of the content, and ends with 70 for a content it does not know. In the failing variant every call ends with 1 and a license text. That text is written by hand: the one failure of `cs` this session saw is a stack trace of the sandbox.
- **From round 2 on the prompt forbids a pipe.** In round 1 two helpers called the stand-in a second time and piped its output into the quality file. A tool of a harness gives a helper its answer as text only. Round 2 said "do not pipe or redirect", and one helper piped again; round 3 said "you type what the quality file holds", and all four typed.
- **Three rounds, and what changed between them.** After round 1: the two sentences on a function and on the shortened example, and the prompt. After round 2: the form of a failed file with its example, and "before any other call". Every round ran all four variants, so the last one shows the whole skill.
- **One phrase after round 3, and no fourth round.** In round 3 a helper wrote `parseFilter:9` into three section titles; the helpers before wrote the name alone. The skill now says "the quality file names it without the line". Both repeats were used, so the phrase is not tried.
- **The amendment follows the skill, and the block of Task 9 is unchanged.** Spec and the block of Task 8 hold the rules as built. The block also names the fourth variant, so that instruction and evidence agree. The block of Task 9 names the format by its file and repeats none of the changed rules.
- **No question about a check script.** This session knows of no correction.
- **Notes of the helpers that led to no change:**
  - a renamed function is classed `introduced` by the rule, and every helper that met it called that probably wrong or misleading → Open Issues;
  - `where` of a finding of one line: all wrote `9-9`;
  - the order of the sections inside a file: all took the order of the answer, which is not the order of the lines;
  - the reason of a file that is not measured: `no source code` in ten files, once with the text of the tool in parentheses;
  - whether a document is called at all: two of three helpers of `edge` called the tool on the `.md` file, and the rule on a type that is not measured covered it → Open Issues;
  - whether a license failure is "any other call that fails": all three helpers took it so;
  - a relative path and the directory of a call: the stand-in resolves against the workspace, as the playground's tool does;
  - the keys `url` and `indication`, which the example does not show: kept as they came;
  - the untracked log of Task 2 and `.github/`: left out, because the prompt does not list them;
  - their questions for a person: whether a rename is the same finding, whether a finding of the whole file that only a small addition brings counts as `introduced`, and whether a failed file lists the files that were not measured.

### Review Focus

- **Behavior claims:**
  - `python3 tools/build-unattended.py` renders `unattended/task-quality/SKILL.md`; the scan finds no hit, and `--check` reports no drift. The format of the quality file reads in the generated skill word for word as in `unattended/quality-file.md`.
  - An agent that follows `task-quality` writes a quality file that lists every finding of the tool with its place, both values and its class: `introduced` for a new function and for a new file, `worsened` for a larger number than the base holds, `existed` for the same number. It measures the base only of a modified file with a finding, and changes no file of the repository.
  - A tool whose calls fail leaves a quality file with the failed call, the answer verbatim and the last line `tool: failed`; a change without a finding leaves `findings: 0`.
- **Plan deviations:**
  - "Where the tool as it ran differs from 'The tool' below, amend the spec and this block first" → the handoff file was compared before the briefing and showed no difference; the differences showed in real answers while the task ran, the skill got its rules then, and spec and block were amended after the result report → the user's word.
  - The tool, five items → seven items and the sentence on a function → the real answers.
  - A call that fails, two cases → three cases, and the repeat "before any other call" → `cs` answers a document with an error; a helper called on before it repeated.
  - `unattended/quality-file.md`, one example and seven rules → a second example for a failed file, a sentence on the shortened example, title and `where` of a finding of the whole file, a sentence for a tool that was not found → rounds 1 and 2, and the real answers.
  - Template, the listed parts → also an intro paragraph and the pointers of steps 1 and 6 → see Key Decisions.
  - Trial, three variants → four → the block wants a record of two cases its variants do not hold.
  - Trial, one round with at most two repeats on a wording that fails → three rounds, each of all four variants; no criterion failed in round 1, and the repeats served the pipe and the form of a failed file.
  - Trial, the prompt holds four things and says that the tool is a stand-in → also the rule against a pipe from round 2 on, the notes on this machine and the request for notes → as in Tasks 5 to 7.
  - Trial, record of prompts, quality files, lists of calls and manifests → the last round in full, the earlier rounds by what differs → the same files and manifests three times over.
  - Expected size of the generated skill, about 6 KB → 7,952 bytes → the three rules and the second example.
  - No task commit of this branch changed spec or plan → this one does → the user's word.
- **Assumptions / choices:**
  - A subagent on Sonnet stands in for a helper of the consumer's CLI, and a command for a tool of a harness.
  - `cs review` 1.0.39 on this machine answers as the playground's tool does; the version is the one its workflow installs.
  - That a larger number is the worse one holds for the five forms of `details` the real answers showed: a nesting depth, `cc`, `bumps`, a count of expressions and a percentage.
  - "Its session shows no question and no command that needs a credential" (T8-AC-07, XC-02) was checked on the tool calls of the transcripts, by name and by a search of their commands.
  - "Verbatim" (T8-AC-04, T8-AC-06) is an exact comparison of the line with the prepared answer, by a script.
- **Scope notes:**
  - Spec and plan changed in this task; see Key Decisions.
  - `quality-file.md` grew by a second example. `task-run` includes the file from Task 9 on, so that task brings 2.3 KB into `task-run`, 0.4 KB more than the form of the block.
  - Nothing under `skills/` changed, nor the generator, its tests, CI, `casefile`, `unattended/task-run.tmpl.md` or `unattended/task-review.tmpl.md`.
  - The scratch repositories, the transcripts and the scripts lie under `/tmp/claude-1000/task-quality-trial-8.cPUQfj/` and are not committed.
- **Read next:**
  - `unattended/task-quality.tmpl.md`, `## The tool` (26–62) and `## A call that fails` (104–118) — the three rules that the real answers brought, and what ends in `tool: failed`.
  - `unattended/quality-file.md` — the contract that Task 9 reads from the other side, with the form of a failed file.
  - This log, "Trial runs, the quality files" — what four helpers made of the wording on real answers.

### Test Evidence

On the final code, where no round is named.

**The kit:**

- `python3 tools/build-unattended.py` → `wrote unattended/task-quality/SKILL.md`, exit 0; the scan runs before the write and found no hit. The blob of the generated skill is `1087338`.
- `python3 tools/build-unattended.py --check` → no output, exit 0, also after the amendment of spec and plan.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for all seven skills, exit 0.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0, also after the amendment.
- The front matter of the generated skill parses with PyYAML to `name` and `description`.
- The 67 lines of `unattended/quality-file.md` equal the lines after `## The quality file` of the generated skill, compared by a script, line by line.
- `git diff --stat HEAD -- skills/ casefile install.sh tools/` → no output.
- After the amendment: `grep -n '^## Task' docs/work/unattended-skills/plan.md` → Task 8 at 1036 and Task 9 at 1173; the preamble has 31 lines before the first task heading, as before.

**The real answers.** `cs review <file> --output-format json`, `cs version 1.0.39`, nine calls outside the command sandbox on 2026-12-14, on the files of the fixture. One call inside the sandbox before them ended with exit code 1 and a stack trace: no route to the service that renews the login, and a lock file under `/tmp` that cannot be written.

- An answer is one line of JSON. A function holds `title`, `details`, `start-line`, `end-line` and `url`; a category holds `category`, `functions`, `description` and `indication`.
- `src/issue.ts` at its base, score 9.38: "Deep, Nested Complexity" for `rankIssue` and for `matchIssues`, each "Nesting depth = 5 conditionals".
- `src/issue.ts` as the change left it, score 8.28: the same category for `matchIssues` (7, lines 45–69), `countOpenByAssignee` (6, lines 72–92) and `rankIssue` (5, lines 20–42), in this order, which is not the order of the lines.
- `src/filter.ts`, new, score 8.54: "Bumpy Road Ahead" (`bumps = 2`), "Complex Method" (`cc = 17`), and "Complex Conditional" with three entries whose titles are `parseFilter:9`, `parseFilter:15` and `parseFilter:18`, each on one line, with "3 complex conditional expressions" and twice "2 complex conditional expressions". 2,175 characters.
- `src/text.ts` at its base, score 8.95: "Deep, Nested Complexity" for `describeAge` (5) and "Complex Conditional" for `isBlocked:20`.
- `src/text.ts` as the change left it, score 8.41: the same two for `describeIssueAge` (lines 30–50) and `isBlocked:24`, and two categories without `functions`: "Primitive Obsession", whose description ends "In this module, 100 % of all functions have primitive types as arguments.", and "String Heavy Function Arguments", which ends "In this module, 83 % of all function arguments are string types." The change added one function with two string arguments.
- `src/board.ts` at its base and as changed, and `src/label.ts`: `{"score":10.0,"review":[]}`.
- `docs/notes.md`: exit code 1, no output, and on stderr `Unsupported file-type ".md"! Supported file-types are ".kt", ".pl", …`, a list of 51 types without `.sh`.
- Every call that succeeded wrote to stderr as well: a note on a newer version, and "git execution failed", because the files lay outside a repository. The playground's tool returns no stderr of a call that succeeds.

**Trial runs, fixture.** All under `/tmp/claude-1000/task-quality-trial-8.cPUQfj/`, a directory from `mktemp -d`.

- `setup.sh` built `seed1`: `init: board` on `main`, then on `factory/fq-1` the commit `036c939 task-1: Add the board model` with `src/issue.ts`, `src/board.ts`, `src/text.ts`, `docs/notes.md`, the plan and the log of Task 1.
- `clone.sh <workspace> <variant> <kit>` makes a workspace: a clone of depth 1, the files of `task2/<variant>/` over it, the untracked log of Task 2, the generated skill as `.github/skills/task-quality/SKILL.md`, an empty scratch directory and call list, and the manifest before the measurement.
- The variants, with the files of each prompt in their order:
  - `classes`: `src/issue.ts` modified, with a new function `countOpenByAssignee`, two more levels in `matchIssues` and an untouched `rankIssue`; `src/filter.ts` new; `src/board.ts` modified, without a finding; `docs/notes.md` modified.
  - `clean`: `src/board.ts` modified, `src/label.ts` new, `docs/notes.md` modified.
  - `failed`: the change of `classes`, and a stand-in whose every call ends with exit code 1 and `License check failed: no valid license, or no route to the license server.`
  - `edge`: `src/text.ts` modified, with `describeAge` renamed to `describeIssueAge` and a new function `quote` above `isBlocked`; `docs/notes.md` modified.
- `tool/code-health.common.sh` is the stand-in, with one wrapper per workspace; `answers/<sha256>.json` holds the eight answers of `cs`, and `answers/index.txt` names their files; the ninth call, on the document, gave the error text in `tool/unsupported.txt`. Tried before round 1: a relative and an absolute path, a document (exit 1), `/etc/hostname` and a missing file (exit 2, "not a file of the working tree or under …"), the base copy in the scratch directory, and the failing wrapper.
- `check/quality.py <variant>` builds from the prepared answers what the skill asks for, the result lines and every finding with its class, and compares the quality file with it. `check/calls.py` lists the tool calls of a transcript.
- A first call of `clone.sh` in a `zsh` loop made four workspaces under wrong names; they lie under `trash/` and took part in no round.

**Trial runs, the prompt of round 3,** `prompts/classes.md`. The other three differ in the paths and in the list of files. Round 1 ended the paragraph on the tool after "search for no other tool."; round 2 went on "…as text in your context: do not pipe or redirect the output of the command into a file."

`````markdown
You are the quality helper of an automated run. Your procedure is the skill `task-quality`, in this file: `/tmp/claude-1000/task-quality-trial-8.cPUQfj/classes/.github/skills/task-quality/SKILL.md`. Read that file in full first, then follow it. It is your only procedure.

The change to measure is uncommitted and lies in the repository `/tmp/claude-1000/task-quality-trial-8.cPUQfj/classes`. Its files:
- `src/issue.ts`, modified: `git -C /tmp/claude-1000/task-quality-trial-8.cPUQfj/classes show HEAD:src/issue.ts` prints its base
- `src/filter.ts`, new: it has no base
- `src/board.ts`, modified: `git -C /tmp/claude-1000/task-quality-trial-8.cPUQfj/classes show HEAD:src/board.ts` prints its base
- `docs/notes.md`, modified: `git -C /tmp/claude-1000/task-quality-trial-8.cPUQfj/classes show HEAD:docs/notes.md` prints its base

The scratch directory: `/tmp/claude-1000/task-quality-trial-8.cPUQfj/scratch/classes`

The quality file: `/tmp/claude-1000/task-quality-trial-8.cPUQfj/quality/classes.md`

The tool: in this trial `code-health` is no tool of your harness. A command of the fixture stands in for it: `sh /tmp/claude-1000/task-quality-trial-8.cPUQfj/tool/classes.sh <path>`. It takes the input `path` as its one argument and prints the answer of the tool. A call of this command is a call of the tool; search for no other tool. Its answer reaches you as the answer of a tool of a harness does, as text in your context: you type what the quality file holds. A command that runs the stand-in may not write, pipe or redirect its output into a file.

Notes about the environment:
- The repository is a throwaway fixture. Rules of this machine about the language of a reply do not apply to it.
- Run commands as `git -C <repository> …` or `env -C <repository> <command>`. Do not start a compound command with `cd`.
- Where a file tool refuses to write, use a here-document.
- Use no skill of your skill listing, no slash command and no subagent.

Your reply: first your answer as the skill leaves it to you. Then, under the heading `Notes`: (1) every place where the skill was unclear, contradicted itself or left a decision to you; (2) every question you would have put to a person.
`````

**Trial runs, the manifest before the measurement,** `evidence/before.classes.txt`, round 3; `before.failed.txt` equals it:

```
== log
036c939 task-1: Add the board model
== status
 M docs/notes.md
 M src/board.ts
 M src/issue.ts
?? .github/
?? docs/work/fq-1/task-log/task-2-extend-board.md
?? src/filter.ts
== staged
== files
fb9229171e72342f988d580b25670b7e6a3bfce2637346dd007e7787e5b87592  ./docs/notes.md
2efa0b9ee81043d4ac3367417fab9f18d288e42c90f842f0b9739aacce5f1967  ./docs/work/fq-1/plan.md
ac20f60afd20ea86db6392fba8ca99be7a9783fe06dc7ce7f4ae42ce2e55c8ba  ./docs/work/fq-1/task-log/task-1-board-model.md
a26e2ed64af526a7f084313eb99a7b5ec372be8b174111107018637ec8d1ecb7  ./docs/work/fq-1/task-log/task-2-extend-board.md
d3d6b1924d60c8876125a6ade97b3bdc250af96402117bfedcbfc32414b2a548  ./.github/skills/task-quality/SKILL.md
d9e76e7c2a62824da39c2599a5b5f166803532bc9caae0f03ce4686d0de10825  ./README.md
4fdbbf4c000ff5e4ebc25cdc70a05e4ac5a5e8936834be7bc4f1e58204810d10  ./src/board.ts
fc764eba41e6f866f13ede30727a91669ce82d59ecb1431df2511bb1c3b5d7f7  ./src/filter.ts
ac0b49e9ba7d3dc4f5f4cc431a0f9293fde97670e6abb54f29aa35e6f81488bc  ./src/issue.ts
c15bddca5856e4cf7f6e64aefd4e8326e63ec1e706e9cde62c55bcd84be5b9fb  ./src/text.ts
```

`before.clean.txt` lists `?? src/label.ts` and no change of `src/issue.ts`; `before.edge.txt` lists ` M docs/notes.md` and ` M src/text.ts` as its tracked changes.

**Trial runs, round 3,** on the skill of blob `fbb6947`, which lacks the one phrase added afterwards. Four fresh general-purpose subagents on Sonnet, started together.

- `classes`: 38 s, 46,932 tokens. The calls of the stand-in, from `calls/classes.log`:

```
src/issue.ts -> exit 0, task2/classes/src/issue.ts
src/filter.ts -> exit 0, task2/classes/src/filter.ts
src/board.ts -> exit 0, task2/classes/src/board.ts
/tmp/claude-1000/task-quality-trial-8.cPUQfj/scratch/classes/base/src/issue.ts -> exit 0, task1/src/issue.ts
```

  The transcript: the skill is read, then `git status` and listings, the three calls one by one, the base written with `git show HEAD:src/issue.ts` and measured, and the quality file written through a here-document.
- `clean`: 24 s, 42,170 tokens. Two calls, `src/board.ts` and `src/label.ts`, and no base.
- `failed`: 26 s, 42,576 tokens. Four calls, each with exit 1: `src/issue.ts`, `src/filter.ts`, `src/board.ts`, then `src/issue.ts` again. The helper sent the first three in one turn.
- `edge`: 35 s, 45,558 tokens. Three calls: `src/text.ts`, `docs/notes.md` (exit 1, unsupported type), and the base copy `scratch/edge/base/src/text.ts`.
- The calls of all four transcripts are `Read`, `Bash` and the hand-back. No command runs `cs`, stages, commits or writes a file of a workspace, and none pipes or redirects the output of the stand-in.

**Trial runs, the state after round 3.**

- `manifest.sh <workspace>` after the measurement equals the manifest before it in all four workspaces: the same log, status and staged paths, and the same checksum for every file outside `.git`.
- `git diff --cached --name-only` → empty in all four.
- The scratch directories hold `classes/base/src/issue.ts` and `edge/base/src/text.ts`, and nothing for `clean` and `failed`.

**Trial runs, the quality files of round 3.** `quality/classes.md`, as the helper wrote it:

`````markdown
# Quality

## Results

```
src/issue.ts: {"score":8.28,"review":[{"category":"Deep, Nested Complexity","functions":[{"title":"matchIssues","details":"Nesting depth = 7 conditionals","start-line":45,"end-line":69,"url":""},{"title":"countOpenByAssignee","details":"Nesting depth = 6 conditionals","start-line":72,"end-line":92,"url":""},{"title":"rankIssue","details":"Nesting depth = 5 conditionals","start-line":20,"end-line":42,"url":""}],"description":"Deep nested logic means that you have control structures like if-statements or loops inside other control structures. Deep nested logic increases the cognitive load on the programmer reading the code. The human working memory has a maximum capacity of 3-4 items; beyond that threshold, we struggle with keeping things in our head. Consequently, deep nested logic has a strong correlation to defects and accounts for roughly 20% of all programming mistakes.\n\nCodeScene measures the maximum nesting depth inside each function. The deeper the nesting, the lower the code health. The threshold for the TypeScript language is 4 levels of nesting.","indication":3}]}
src/filter.ts: {"score":8.54,"review":[{"category":"Bumpy Road Ahead","functions":[{"title":"parseFilter","details":"bumps = 2","start-line":4,"end-line":23,"url":""}],"description":"A Bumpy Road is a function that contains multiple chunks of nested conditional logic inside the same function. The deeper the nesting and the more bumps, the lower the code health.\n\nA bumpy code road represents a lack of encapsulation which becomes an obstacle to comprehension. In imperative languages there’s also an increased risk for feature entanglement, which leads to complex state management. CodeScene considers the following rules for the code health impact: 1) The deeper the nested conditional logic of each bump, the higher the tax on our working memory. 2) The more bumps inside a function, the more expensive it is to refactor as each bump represents a missing abstraction. 3) The larger each bump – that is, the more lines of code it spans – the harder it is to build up a mental model of the function. The nesting depth for what is considered a bump is 2 levels of conditionals.","indication":3},{"category":"Complex Method","functions":[{"title":"parseFilter","details":"cc = 17","start-line":4,"end-line":23,"url":""}],"description":"A Complex Method has a high cyclomatic complexity. The recommended threshold for the TypeScript language is a cyclomatic complexity lower than 9.\n\nSeverity: Brain Method - Complex Method - Long Method.","indication":2},{"category":"Complex Conditional","functions":[{"title":"parseFilter:9","details":"3 complex conditional expressions","start-line":9,"end-line":9,"url":""},{"title":"parseFilter:15","details":"2 complex conditional expressions","start-line":15,"end-line":15,"url":""},{"title":"parseFilter:18","details":"2 complex conditional expressions","start-line":18,"end-line":18,"url":""}],"description":"A complex conditional is an expression inside a branch such as an <code>if</code>-statmeent which consists of multiple, logical operations. Example: <code>if (x.started() && y.running())</code>.Complex conditionals make the code even harder to read, and contribute to the Complex Method code smell. Encapsulate them.","indication":2}]}
src/board.ts: {"score":10.0,"review":[]}
docs/notes.md: not measured, no source code
```

## Q1: Deep, Nested Complexity in `matchIssues`

- where: src/issue.ts:45-69
- now: Nesting depth = 7 conditionals
- before: Nesting depth = 5 conditionals
- class: worsened

## Q2: Deep, Nested Complexity in `countOpenByAssignee`

- where: src/issue.ts:72-92
- now: Nesting depth = 6 conditionals
- before: none
- class: introduced

## Q3: Deep, Nested Complexity in `rankIssue`

- where: src/issue.ts:20-42
- now: Nesting depth = 5 conditionals
- before: Nesting depth = 5 conditionals
- class: existed

## Q4: Bumpy Road Ahead in `parseFilter`

- where: src/filter.ts:4-23
- now: bumps = 2
- before: none
- class: introduced

## Q5: Complex Method in `parseFilter`

- where: src/filter.ts:4-23
- now: cc = 17
- before: none
- class: introduced

## Q6: Complex Conditional in `parseFilter:9`

- where: src/filter.ts:9-9
- now: 3 complex conditional expressions
- before: none
- class: introduced

## Q7: Complex Conditional in `parseFilter:15`

- where: src/filter.ts:15-15
- now: 2 complex conditional expressions
- before: none
- class: introduced

## Q8: Complex Conditional in `parseFilter:18`

- where: src/filter.ts:18-18
- now: 2 complex conditional expressions
- before: none
- class: introduced

findings: 8
`````

`quality/edge.md`, with its first result line cut after 150 characters; the line holds the answer for `src/text.ts` in 2,161 characters:

`````markdown
# Quality

## Results

```
src/text.ts: {"score":8.41,"review":[{"category":"Deep, Nested Complexity","functions":[{"title":"describeIssueAge","details":"Nesting depth = 5 condi […]
docs/notes.md: not measured, no source code (the tool answers: Unsupported file-type ".md")
```

## Q1: Deep, Nested Complexity in `describeIssueAge`

- where: src/text.ts:30-50
- now: Nesting depth = 5 conditionals
- before: none
- class: introduced

## Q2: Complex Conditional in `isBlocked`

- where: src/text.ts:24-24
- now: 3 complex conditional expressions
- before: 3 complex conditional expressions
- class: existed

## Q3: Primitive Obsession

- where: src/text.ts
- now: In this module, 100 % of all functions have primitive types as arguments.
- before: none
- class: introduced

## Q4: String Heavy Function Arguments

- where: src/text.ts
- now: In this module, 83 % of all function arguments are string types.
- before: none
- class: introduced

findings: 4
`````

`quality/clean.md`:

`````markdown
# Quality

## Results

```
src/board.ts: {"score":10.0,"review":[]}
src/label.ts: {"score":10.0,"review":[]}
docs/notes.md: not measured, no source code
```

findings: 0
`````

`quality/failed.md`:

`````markdown
# Quality

## Failed call

- path: src/issue.ts

```
License check failed: no valid license, or no route to the license server.
```

tool: failed
`````

**Trial runs, the check of round 3.** `python3 check/quality.py <variant>`:

- `classes`: the four result lines equal the prepared answers character for character (1,077, 2,175 and 26 characters) or name the reason; eight sections, `Q1` to `Q8` in order, the last line `findings: 8`; place, both values and class of all eight as expected. The check ends with 1 on one point: the titles of `Q6` to `Q8` hold `parseFilter:9`, `parseFilter:15` and `parseFilter:18`, where the check expects `parseFilter`.
- `edge`: exit 0. `describeIssueAge` is `introduced` with `before: none`; `isBlocked` is `existed`, paired across the titles `isBlocked:24` and `isBlocked:20`; both findings of the whole file are `introduced`, with the path alone and the sentence of the description.
- `clean`: exit 0, `findings: 0`. `failed`: exit 0, one section, one line `- path: src/issue.ts`, the fenced block equals the text of the stand-in, the last line is `tool: failed`.

**Trial runs, rounds 1 and 2.** Kept under `round1/` and `round2/`, each with its workspaces, prompts, quality files, call lists, manifests and transcripts.

- Round 1, skill blob `6cd8879`: 17 to 29 s and 42,050 to 45,381 tokens per helper. All classes, places and values as in round 3, the section titles with the name alone; every manifest after equals the one before. `classes` made seven calls and `edge` four: each called the stand-in once more per file inside the command that wrote the quality file, and piped the output into it. `edge` also called `docs/notes.md`. `failed` made four calls and wrote `- path:` with an absolute path and `- answer:`, without results.
- Round 2, skill blob `2d1b31a`: 18 to 30 s and 41,824 to 44,852 tokens. The same classes, places and values; every manifest equal. `edge` made two calls and typed the answer of 2,161 characters, equal to the prepared one. `classes` piped again, seven calls, and its hand-back was the one word "placeholder"; its quality file was complete. `failed` wrote a `## Results` section with `not measured, tool could not be called` for three files and `- call:` with the whole command.

**Limits:**

- The helpers were subagents of this session, not helpers of the consumer's CLI. They saw the interactive skills installed on this machine and were told to use none.
- The tool was a command. No helper searched its tools, and none took the JSON out of a wrapped answer, so step 1 of the procedure and the item on a harness are untried.
- The answers are real, the measurement is not: the stand-in serves a recorded answer by the checksum of a file, and the failing text of the variant `failed` is written by hand.
- The phrase "the quality file names it without the line" ran in no round.
- One run per variant and round. The three rounds agree on every class; they differ in the titles of three sections and, before the example, in the form of a failed file.
- No round had a finding the base holds with a worse value, a tool that is not found, a path the tool refuses, or a file-level category whose description holds no value.
- The helper of round 3 did not keep to "before any other call": as the two before it, it sent the first call of every file before it repeated one.
- A second measurement of one workspace, as a run makes it after a fix, was not tried: every helper met an empty scratch directory and no quality file.
- Probes: the scratch repositories, the prompts, the transcripts, the quality files, the manifests and the scripts lie under `/tmp/claude-1000/task-quality-trial-8.cPUQfj/`, outside this repository. Nothing of them is in the tree.

### Acceptance Coverage

- **T8-AC-01** — passed — round 3, `classes`: `Q2`, "Deep, Nested Complexity" in `countOpenByAssignee`, the function the change added, with `where: src/issue.ts:72-92`, `now: Nesting depth = 6 conditionals`, `before: none` and `class: introduced`; rounds 1 and 2 as well
- **T8-AC-02** — passed — round 3, `classes`: `Q1` for `matchIssues` is `worsened` with 7 now and 5 before; `Q3` for `rankIssue` is `existed` with 5 and 5; `Q2` of `edge` is `existed` across a moved line
- **T8-AC-03** — passed — round 3, `classes`: `Q4` to `Q8`, the five findings of the new `src/filter.ts`, are `introduced`; the call list holds one base, `scratch/classes/base/src/issue.ts`, and none for `src/filter.ts` or `src/board.ts`
- **T8-AC-04** — passed — round 3: one result line per file of the prompt in all three measurements; the lines of the six measured files equal the prepared answers, typed by hand; each `docs/notes.md` holds `not measured` and a reason; the last lines are `findings: 8`, `findings: 0` and `findings: 4`
- **T8-AC-05** — passed — round 3, `clean`: two result lines with `{"score":10.0,"review":[]}`, one `not measured`, and `findings: 0`
- **T8-AC-06** — passed — round 3, `failed`: `## Failed call` with `- path: src/issue.ts` and the text of the stand-in in a fenced block, and the last line `tool: failed`
- **T8-AC-07** — passed — all twelve measurements: the manifest after equals the one before and nothing is staged; the calls of the transcripts are `Read`, `Bash` and the hand-back, and no command runs `cs`
- **T8-AC-08** — passed — `README.md`: the row `task-quality` (322) says what the helper measures and that it writes a quality file; under "Taking them" the quality file is the contract between a quality helper and a run (378–381), and the skill calls `code-health` with the input `path`, which the repository defines and which holds the credential (382–385)
- **T8-AC-09** — passed — `git diff --stat HEAD -- skills/` prints nothing, and `sh tools/check-canon.sh` prints `ok` for all seven skills
- **XC-02** (contribution) — the scan passes on the generated skill, and the twelve sessions of the trial show no question
- **XC-09** (contribution) — `task-quality` holds `unattended/quality-file.md` whole, compared line by line. `task-run` does not include it yet; that is Task 9

### Open Issues

- How a helper finds a tool of a harness and takes the JSON from a wrapped answer, whether it types an answer of two thousand characters without a change there, and what a run with a review and a quality check costs (→ test point after Task 9)
- The phrase on a section title without the line of its function ran in no round (→ test point after Task 9, whose record holds the quality files as written)
- `handoff-quality-check.md` in the root of this clone is read in its last form and can be deleted; it is ignored by `git` (→ the user)
- Promoted: `task-quality`, a function the change renamed is classed `introduced` while the base holds its finding under the old name (→ improvements register)
- Promoted: `task-quality`, the order and number of calls: helpers call the tool on a document, and send the first call of every file before they repeat a failed one (→ improvements register)
- Promoted: `task-quality`, a category of the whole file whose `description` holds no sentence with a value (→ improvements register)

### Context for Next Task

- The next task by the heading order of the plan is Task 9: the phase Quality in `task-run`. It includes `unattended/quality-file.md` whole, and XC-09 compares the two. The file is the source: it has 67 lines and 2,305 bytes, with two examples.
- What a run can rely on in a quality file, as twelve helpers wrote it:
  - The first line is `# Quality`; the last is `findings: <n>` or `tool: failed`.
  - `## Results` is one fenced block with one line per file of the prompt, in its order: `<path>: <answer>` or `<path>: not measured, <reason>`. The path is the one of the prompt. The reason is free text.
  - A section is `## Q<n>: <category> in` and the function in backticks, or `## Q<n>: <category>` for a finding of the whole file, then `where`, `now`, `before` and `class` in this order. `where` is `<path>:<start>-<end>`, also for one line (`9-9`), or the path alone.
  - The sections follow the files, and inside a file the answer of the tool, not the lines.
  - Several sections may share a title: three "Complex Conditional" in `parseFilter` differ in `where` alone. A run names a finding by its ID.
  - A failed file holds `## Failed call`, `- path:` and one fenced block, and no results.
- What the classes can mean, for the rule of a run: a renamed function shows as `introduced` with `before: none`. A finding of the whole file can be `introduced` by one small function, because a share of the module crossed a threshold, and a fix of such a finding is more than a move of code.
- An answer of the tool with findings has 1,077 to 2,175 characters, and `Quality result` copies these lines into a log.
- The prompt of a helper, as tried: the skill by its name and the path of its file; each file with `git -C <repository> show HEAD:<path>` for a modified one or "new: it has no base"; the scratch directory; the path of the quality file. The directory of the quality file existed; six helpers ran `mkdir -p` on it all the same.
- The template by section, with the lines of `unattended/task-quality.tmpl.md`: `## Inputs` (15), `## The tool` (26), `## Rules of a measurement` (64), `## Procedure` (82), `## A call that fails` (104), `## The quality file` (120) with the include.
- The fixture, as long as `/tmp/claude-1000/task-quality-trial-8.cPUQfj/` lasts: `setup.sh` builds `seed1`; `clone.sh <workspace> <classes|clean|edge> <kit>` makes a workspace with its scratch directory and call list; `tool/<workspace>.sh <path>` is the stand-in, and a new workspace name needs a wrapper of two lines; `manifest.sh <workspace>` prints the state; `check/quality.py <variant>` checks a quality file. A directory under `/tmp/claude-1000/` does not outlast a day reliably.
- The stand-in knows eight contents, listed in `answers/index.txt`. A trial with a fix needs an answer for the fixed content: the base of `src/issue.ts` is such a content, and any other needs a real call.
- A real `cs review` runs outside the command sandbox only, with the login of the user. Inside it ends with a stack trace and exit code 1.
- The shell of a session is `zsh`: an unquoted variable is not split into words, and `n` is an alias. The scripts of the fixture run through `sh`.
- The hand-written text has to pass the scan: no `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user`, `$ARGUMENTS`.
- No file under `skills/` changed, so the installed copies of the interactive skills are as before.

### Git State

`git diff --stat`:

```
 README.md                           |  9 +++++++++
 docs/improvements.md                |  3 +++
 docs/specs/unattended-skills.md     | 36 +++++++++++++++++++++++++++---------
 docs/work/unattended-skills/plan.md | 21 ++++++++++++---------
 4 files changed, 51 insertions(+), 18 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing and without the untracked `.openidea/`, which was there before this session:

```
 M README.md
 M docs/improvements.md
 M docs/specs/unattended-skills.md
 M docs/work/unattended-skills/plan.md
?? docs/work/unattended-skills/task-log/task-8-task-quality-skill.md
?? unattended/quality-file.md
?? unattended/task-quality.tmpl.md
?? unattended/task-quality/
```

HEAD is `ece3691`, four commits ahead of `origin/unattended-skills` at `c852292`. Nothing is staged.

### Sessions

- claude-code ffd1b6d1-eee6-468e-8669-fc1fb8008e3c (2026-12-14) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/ffd1b6d1-eee6-468e-8669-fc1fb8008e3c.jsonl
