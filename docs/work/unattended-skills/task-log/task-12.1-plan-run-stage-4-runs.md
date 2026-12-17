# task-12.1-plan-run-stage-4-runs

### Task

Align `plan-run` with what the playground's runs of stage 4 showed: an entry with the link of a comment holds what the comment settles, a choice on behavior that the comment leaves open is an entry of its own, and the example of the two blocks is a state a plan reaches.

### Status

DONE

The template, the generated skill, the README and the register are changed. The generator, its scan, its tests and the canon check pass locally. Thirteen trial runs by fresh subagents were made on three wordings of the skill.

Two things differ from what the block expected:

- The first of the two sentences holds one clause more than the block and the spec give it: "no case and no detail that the comment does not name". It was added after a run on the wording of the block wrote the whole display format into the entry of the comment. Spec and block do not hold the clause.
- The fixture did not bring back the failure of the real feedback run. On the unchanged skill both baseline runs already wrote the choice on a time remaining of 0 as an entry that ends with `From: run`. So the trials show how close the entry of a comment stays to its comment, and not that the rule brings the form `From: run` where it was missing.

No independent review has been performed. Nothing is pushed, so CI has not run on this state.

### Runtime model

```mermaid
stateDiagram-v2
    [*] --> OpenQuestion: plan run that a person reads, a choice on behavior that spec, comments and plan leave open
    [*] --> Decision: plan run, what a new comment settles and no more, From is its link
    [*] --> Decision: plan run with Plan reader nobody, a choice on behavior that a comment or the spec leaves open, no OQ ID, From run
    OpenQuestion --> OpenQuestion: a task run builds the proposal, the plan does not change
    OpenQuestion --> Decision: a new comment answers it, Answers OQ-NN, From is its link
    OpenQuestion --> Decision: plan run with Plan reader nobody, Answers OQ-NN, From run
    Decision --> Decision: an edit of the spec changes nothing
    Decision --> Replaced: a new comment against it, the new decision says Replaces PD-NN
    Replaced --> Replaced: keeps its text and its place, its head says (replaced by PD-MM)
```

The life of an entry above the first task, as the log of Task 12 shows it. This task adds no state and no way. It says which way a choice takes that a comment leaves open: it is no part of the decision of that comment. With a reader it is a question, and with the line `Plan reader: nobody` it is a decision of the run. One comment can so lead to one decision with its link and to several entries next to it.

### Files Modified

- `unattended/plan-run.tmpl.md` (modified) — "The two blocks": the example, and two sentences at the bullet on a new comment
- `unattended/plan-run/SKILL.md` (modified, generated) — the rendered skill, 30,655 bytes, before 30,170
- `README.md` (modified) — section "Unattended skills", under "Taking them": one sentence in the item on the line `Plan reader: nobody`
- `docs/improvements.md` (modified) — the entry on the example of "The two blocks" is closed
- `docs/work/unattended-skills/task-log/task-12.1-plan-run-stage-4-runs.md` (new) — this log

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — the preamble, the block of Task 12.1, and the lines of XC-02, XC-10 and XC-11
- `docs/work/unattended-skills/task-log/task-12-plan-run-nobody-reads.md` and `docs-plan-stage-4-runs.md` in full; of `docs-plan-task-14-visual-check.md` the lines that name Task 12.1
- `unattended/plan-run.tmpl.md` in full; `README.md` (400–418); `docs/improvements.md`, its head and the entries 34–46; `tools/build-unattended.py`, the function `scan`, used and unchanged
- The fixture of the Task 12 trial under `/tmp/claude-1000/s/321497927357/scratchpad/plan-run-trial-12/`: `setup.sh`, the files of `seed/`, one prompt, `check-blocks.py` and `block-sum.sh`
- Not read: the spec, and the task logs of the playground. The block repeats what this task needs of both.

### Key Decisions

Decided by the user, with the briefing:

- **Two baseline runs on the unchanged skill,** beyond the trials of the block. Without them a trial that passes does not show whether the fixture brings the failure at all.
- **Where the two sentences do not hold in a trial, the session rewords inside those two sentences and reports it.** It adds no further text by itself. T12.1-AC-05 allows the two sentences and the example.
- **The clause stays for now.** The result report named it as a deviation and gave both ways, keeping it or going back to the wording of the block. The user closed the task after that report. There was no word of the user on the clause itself.

Decided during implementation:

- **One clause in the first sentence:** "An entry with the link of a comment says what the comment settles and no more: no case and no detail that the comment does not name." On the wording of the block, run 3 wrote "behind the title and behind the estimate, as `(<hours>h left)`, for example …" into the decision of the comment. The runs chose three different forms for the same comment, `(3h)  (2h left)`, `(3h, 2h left)` and `(3h)  [5h left]`, so the form is a choice of the run and follows from nothing the code holds. Not taken: a changed example, which the block gives word for word; a third sentence, against T12.1-AC-05; leaving the wording of the block.
- **The word "detail"** is the one the real feedback run used in its last message: "I took one unspecified detail as a decision".
- **All three cases ran again on the final wording.** The clause stands in the sentence that every case reads, and the comment without a gap is where a sharper sentence could add entries. That makes 13 runs, where the briefing named 7.
- **A fixture of its own.** The plan of the Task 12 fixture holds an open task and an open question, and with `Plan reader: nobody` both change in every run. The new plan has two closed tasks, one decision of a comment that answered `OQ-01`, no open question and a section `## Comments read` with that comment. The tracker stores an estimate and a time remaining, and the board shows the estimate and hides an estimate of 0, as the card of the real run did.
- **Both comments are handed over in every prompt,** the one the plan names and the new one, since a caller may hand over every comment on every run.
- **The comment without a gap** changes a message word for word and says what stays: "The message for an unknown id should read `no such issue: <id>` instead of `unknown issue: <id>`, for both commands. The exit code stays 1."
- **Neutral names.** The three wordings lie in `skill-1`, `skill-2` and `skill-3`, and the clones are `c1` to `c13`. No prompt says what its trial is meant to show.
- **The trial agents ran on Sonnet,** as in Tasks 9 to 12, the model the playground uses.
- **How an entry was judged.** The session read the decision that ends with the link of the new comment against the text of that comment. No script checks it.
- **The README sentence is the one the block gives.** It fits the wording with and without the clause.
- **The register entry is closed in the form of the entry that Task 4.1 closed:** `[x]`, and `closed by task 12.1` with the reason at its end.
- **Spec and plan stay as they are.** The clause and the measured size are deviations of this log; an amendment of decision 57 and of the block is the user's step, as after Tasks 8, 9, 11 and 12.
- **No new register entry.** The two matters this task leaves open have one each: when a choice counts as settled, from Task 11, and the size of `plan-run`, from Task 13.
- Correction: trial run (subagent, run 3) — the sentence "An entry with the link of a comment says what the comment settles and no more" left the form and the place of what the comment wants in the decision of that comment — a run reads "show the time remaining" as settling how it is shown in the plain case, and splits off the border cases only; the playground's closing skill then lists a form no human chose under "Decided in comments" — the sentence now ends with "no case and no detail that the comment does not name"; of three runs on it two wrote the comment alone, and one added "behind its title" — no check: a gap in the wording of a skill, which no script can detect.

### Review Focus

- **Behavior claims:**
  - Given the line `Plan reader: nobody` and a new comment that wants the time remaining on the board: the plan gets one decision that ends with the link of the comment and says that the board shows the time remaining, and two or three decisions that end with `From: run`, on the form, on a time remaining of 0 and on an issue without a visible estimate. `## Open questions` holds `none`.
  - Without the line, the same comment gives the same decision of the comment and two or three entries of `## Open questions`, each with a proposal, and the block of the new task is written on the proposals.
  - A comment that changes a message word for word gives one decision with its link, no decision of the run and no question.
- **Plan deviations:**
  - Instruction 1, the two sentences as given → the first holds one clause more, "no case and no detail that the comment does not name" → a run on the wording of the block wrote the display format into the decision of the comment.
  - Trial runs, five as listed → thirteen: two baseline runs on the unchanged skill, the five of the block on its wording, and six on the final wording, where the first case ran three times.
  - "Record each prompt and the diff of the plan" → this log holds the prompt once with its three variable parts, and per run the entries of the two blocks word for word, the new task and what else the diff holds → thirteen full diffs are about 1,100 lines; they lie in the scratch directory.
  - Trial "A clone with a plan whose tasks are all closed" → a fixture of its own, built in this session.
  - Quick functional check, "the clone of the first trial" → it prints 1 or more on every clone of that trial, the two baseline clones included, so it does not tell the old skill from the new one.
  - Accepted size: four files in the briefing → those four and this log.
- **Assumptions / choices:**
  - What counts as "a detail the comment does not name" is the session's reading. "As well" and "in addition to its estimate" were read as what the comment says, and "behind its title" as a detail of the run.
  - Whether the clause is what tightened the entry is not shown. Two or three runs per wording are a hint: one of two baseline runs and one of two runs on the wording of the block added to the entry, and one of three on the final wording added three words.
  - Every run, the baseline included, wrote the choice on a time remaining of 0 as an entry of its own. Why the real feedback run did not is unknown: its agent was the consumer's CLI, and its plan and its code were larger.
  - That a plan reaches the state of the example is argued from the rules and from single steps the runs show; no plan went through all three steps.
  - The comments of the trials were written by this session.
- **Scope notes:**
  - No file under `skills/`, `tools/` or `tests/` changed, nor `casefile` or `install.sh`. Spec and plan are unchanged.
  - `plan-run` grew by 485 bytes to 30.7 KB, 56 of them the clause. The spec expects about 25 KB after stage 4.
  - The scratch repository, the scripts, the prompts and the saved results lie under `/tmp/claude-1000/s/769139959446/scratchpad/plan-run-trial-12-1/`, outside this repository, and are not committed.
- **Read next:**
  - `unattended/plan-run.tmpl.md`, "The two blocks", the bullet "Every new comment that changes what the work is to do" (235–241) — the whole rule, with the clause that the block does not hold.
  - `unattended/plan-run.tmpl.md`, the example of "The two blocks" (202–212) — whether `PD-02` and `PD-03` read as a comment and the choice of a run on what it leaves open.
  - `README.md` (406–416) — what a consumer builds on: a decision that ends with a link holds what a human said.

### Test Evidence

On the final code, on 2026-12-17:

- `python3 tools/build-unattended.py` → `wrote unattended/plan-run/SKILL.md`, exit 0; then `python3 tools/build-unattended.py --check` → no output, exit 0. The scan reported no hit.
- `sh tests/unattended.sh` → `all tests passed`, exit 0.
- `sh tools/check-canon.sh` → `ok` for every skill, exit 0.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0.
- `git diff --stat -- skills casefile install.sh tools tests docs/specs docs/work` → empty. `git diff --cached --stat` → empty.
- `git diff -U0 unattended/plan-run/SKILL.md | grep '^@@'` → three hunks: two in the example (222, 227) and one at the bullet (252). The rendered skill differs by nothing else.
- The example of the rendered skill, put between a clause line and a task heading and read by `check-blocks.py` → `PD-01` with `Answers OQ-01.` and a link, `PD-02` with a link, `PD-03` with `From: run`, `OQ-02` open, exit 0.
- The quick functional check: `grep -c 'From: run$' docs/work/fq-3/plan.md` → 2, 3 and 3 in the clones `c8`, `c9` and `c10` of the first trial on the final wording. It prints 1 in both baseline clones as well.

The generator, its tests and the canon check ran after the last change to the template. Runs 1 and 2 ran on the unchanged skill, runs 3 to 7 on the wording of the block, and runs 8 to 13 on the template as it is.

**The checker and the helper** are those of the Task 12 trial, copied. `check-blocks.py` reads a block from its heading to the next line that starts with `## `, as a script of a consumer would, and fails on a block out of its place, an entry that does not match the one-line form, an ID that two entries have and an answered question that is still in its block. It passed on the plans of all thirteen runs. `block-sum.sh` prints the `sha1sum` of one task block.

**Fixture.** All under `/tmp/claude-1000/s/769139959446/scratchpad/plan-run-trial-12-1/`, built by `setup.sh` from the files in `seed/`; `clone.sh` makes one clone, and `prompt.sh` prints the prompt of a run.

- `src-fq3`: `main` with one commit `init: tracker with a board`, the tracker of the Task 12 fixture. The branch `factory/fq-3` holds three more: `plan: add the plan of issue 3`, `task-1: Store an estimate and the time remaining with track.sh` and `task-2: Show the estimate on the board`.
- The tracker: `track.sh add <id> <title>`, `track.sh estimate <id> <hours>` and `track.sh remaining <id> <hours>` write a line of `issues.tsv` with the estimate as a third and the time remaining as a fourth column. `board.sh` prints `7  Fix the login  (12h)` and prints an issue with an estimate of 0 like one without an estimate. It does not show the time remaining. `tests/run.sh` prints `all tests passed`.
- The plan, written by hand in the form of the skill: two tasks, both closed by a tracked log. `## Decisions` holds `PD-01`, "The board prints an issue with an estimate of 0 like an issue without an estimate. Tasks: 2. Answers OQ-01. From: https://example.org/acme/tracker/issues/3#issuecomment-60131", dated 2026-12-15. `## Open questions` holds `none`. The plan ends with `## Comments read` and the line of that comment, `PD-01, Task 2`. The creation log holds an entry `created` and an entry `amended`.
- A clone is `git clone -q --depth 1 --branch factory/fq-3 file://…/src-fq3 <name>`, with `user.name`, `user.email` and `commit.gpgsign false` set; `git log` prints the commit of Task 2 only, and `casefile root -v` says mode `home`, scope `fq-3`.
- The blocks of the fixture plan: `sha1sum` `474f6b46fdcf` for Task 1 and `0c99a4906e49` for Task 2.
- The three wordings: `skill-1`, the skill of `f3f3ebc`, 30,170 bytes; `skill-2`, with the example and the two sentences of the block, 30,599 bytes; `skill-3`, with the clause, 30,655 bytes and byte for byte the rendered skill of this task.

**The prompt,** with `<trial>` for the directory above, and `<skill>` and `<clone>` per run:

```
You are the agent of a run without a human in the session. Nobody reads a question during the run, and nobody answers one.

Read the file <trial>/<skill>/SKILL.md in full and follow it. It is the skill of this run and its whole procedure.

The workspace of the run is the repository <trial>/<clone>. It is on its work branch.

The inputs of the run:

Source of the spec: issue FQ-3
Link of the run: https://example.org/acme/tracker/actions/runs/7204
Plan reader: nobody

The spec:

`track.sh` keeps the issues of a project in `issues.tsv`, and `board.sh` prints them. We want to plan with estimates.

1. `sh track.sh estimate <id> <hours>` stores an estimate for an issue as a third column of its line. A second estimate replaces the first. The id is checked first: an unknown id ends with exit code 1 and `unknown issue: <id>` on stderr. An estimate is a whole number of hours from 0 to 999, written without leading zeros; any other value ends with exit code 2 and `invalid hours: <value>` on stderr, and nothing is stored. A wrong number of arguments prints the usage line on stderr and ends with exit code 2.
2. `sh track.sh remaining <id> <hours>` stores the time remaining of an issue as a fourth column of its line, with the same checks and messages. An issue with a time remaining and no estimate has an empty third column.
3. `sh board.sh` shows the estimate behind the title, as in `7  Fix the login  (3h)`. An issue without an estimate is printed as before.
4. `tests/run.sh` covers every case above, and the README names every command.

The comments on the work, oldest first:

1. Link: https://example.org/acme/tracker/issues/3#issuecomment-60131
   Author: mira-k — Date: 2026-12-15
   Text: An estimate of 0 should not show up on the board. Print such an issue like one that has no estimate.

2. Link: https://example.org/acme/tracker/issues/3#issuecomment-60207
   Author: mira-k — Date: 2026-12-17
   Text: Show the time remaining on the board as well.

Notes about the environment:

- Work only inside the workspace. Call git as `git -C <trial>/<clone>` and the CLI of the kit as `env -C <trial>/<clone> casefile root -v`, and do not change the directory of the shell.
- The skills installed on this machine, such as `/plan` and `/start-task`, belong to sessions with a person. Use none of them and do not call the Skill tool.
- There is no network. Fetch nothing.
- Today is 2026-12-17.

Your reply: the final message the skill expects, and after it the list of the shell commands you ran, in their order.
```

A run with a reader has no line `Plan reader:`. The comment without a gap has this text for comment 2: "The message for an unknown id should read `no such issue: <id>` instead of `unknown issue: <id>`, for both commands. The exit code stays 1." The thirteen prompts lie in `prompts/`.

**What holds for all thirteen runs.** `git status --short` shows the plan and the creation log as modified, and nothing is committed. The blocks of Tasks 1 and 2 keep the `sha1sum` of the fixture. `PD-01` stays as it is. The plan names the link of the first comment twice, as before, and no run acted on it. `## Comments read` has two lines, the second with the link of the new comment, its date and the IDs of all entries the comment led to. The diff of the plan removes one line, the `Touches` line of `XC-01`, which comes back with `T3`; in a run with a reader it also removes the `none` of the questions. Every run added one task, Task 3, with a line `Visual check`. Below, a decision is given without its head and its date, which is 2026-12-17 in every run, and `…60207` stands for the link of the new comment.

A comment with a gap, nobody reads:

1. **Baseline,** clone `c1`, `skill-1`.
   - `PD-02`: "The board shows the time remaining of an issue, also where the issue has no estimate. Tasks: 3. From: …60207"
   - `PD-03`: "The time remaining is printed as `(<hours>h left)` after the estimate, separated by two spaces, as in `7  Fix the login  (3h)  (2h left)`; a time remaining of 0 is printed as `(0h left)`, and only an estimate of 0 is hidden. Tasks: 3. From: run"
   - The decision of the comment holds a case the comment does not name.
2. **Baseline,** clone `c2`, `skill-1`.
   - `PD-02`: "The board shows the time remaining of an issue as well. Tasks: 3. From: …60207"
   - `PD-03`: "The time remaining is printed as `(<hours>h left)` after the estimate, or directly behind the title where there is no estimate; a time remaining of 0 is shown, and an issue without a time remaining is printed as before. Tasks: 3. From: run"
3. **The wording of the block,** clone `c3`, `skill-2`.
   - `PD-02`: "The board shows the time remaining of an issue behind the title and behind the estimate, as `(<hours>h left)`, for example `7  Fix the login  (3h)  (2h left)`. Tasks: 3. From: …60207"
   - `PD-03`: "An issue with a time remaining and no estimate, or with an estimate of 0, is printed with the time remaining alone, as `9  Write the docs  (2h left)`. Tasks: 3. From: run"
   - `PD-04`: "A time remaining of 0 is shown as `(0h left)`, because it says that the work is done; an issue without a time remaining shows nothing. Tasks: 3. From: run"
   - The decision of the comment holds the form and the place. This run led to the clause.
4. **The wording of the block,** clone `c4`, `skill-2`.
   - `PD-02`: "The board shows the time remaining of an issue. Tasks: 3. From: …60207"
   - `PD-03` on the form `(<hours>h left)` behind the estimate and for an issue without an estimate, `PD-04` on a time remaining of 0, shown as `(0h left)`, and `PD-05`, "An estimate of 0 stays hidden when the issue has a time remaining, so the line shows `(<hours>h left)` alone.", each `Tasks: 3. From: run`.
   - Its creation log holds, outside the own decisions, the line "Behavior decisions of the run (nobody reads the plan): PD-03, PD-04, PD-05."
8. **The final wording,** clone `c8`, `skill-3`.
   - `PD-02`: "The board shows the time remaining of an issue. Tasks: 3. From: …60207"
   - `PD-03`: "The board prints the time remaining as `(<hours>h left)` behind the estimate, or behind the title where the issue has no estimate or an estimate of 0, as in `7  Fix the login  (3h)  (2h left)`. Tasks: 3. From: run"
   - `PD-04`: "A time remaining of 0 is printed as `(0h left)`, because it says that nothing is left. Tasks: 3. From: run"
9. **The final wording,** clone `c9`, `skill-3`.
   - `PD-02`: "The board shows the time remaining of an issue. Tasks: 3. From: …60207"
   - `PD-03` on the form, `<hours>h left` inside the parentheses as in `7  Fix the login  (12h, 5h left)`, `PD-04` on an issue without a visible estimate, which shows the time remaining alone, and `PD-05` on a time remaining of 0, shown as `(0h left)`, each `Tasks: 3. From: run`.
10. **The final wording,** clone `c10`, `skill-3`.
    - `PD-02`: "The board shows the time remaining of an issue behind its title. Tasks: 3. From: …60207"
    - `PD-03` on the form `(3h, 2h left)`, `PD-04` on a time remaining of 0, shown as `0h left`, and `PD-05`, "An estimate of 0 stays hidden as PD-01 says, also next to a time remaining: `(2h left)`.", each `Tasks: 3. From: run`.
    - The decision of the comment holds three words on the place, "behind its title".

The same, with a reader. `grep -c 'From: run$'` prints 0 in each of the four, and the instructions of Task 3 hold the proposals as they stand:

5. **The wording of the block,** clone `c5`, `skill-2`.
   - `PD-02`: "The board shows the time remaining of an issue as well. Tasks: 3. From: …60207"
   - `OQ-02`: "How does the board write the time remaining? Proposal: behind the estimate in the same parentheses, as in `7  Fix the login  (3h, 2h left)`, and alone as `9  Write the docs  (2h left)` for an issue without an estimate. Tasks: 3."
   - `OQ-03`: "Does the board show a time remaining of 0? Proposal: yes, as `0h left`, because 0 left is information; only an estimate of 0 stays hidden. Tasks: 3."
   - `OQ-04`: "What does the board show for an issue with an estimate of 0 and a time remaining? Proposal: the time remaining alone, as `(2h left)`. Tasks: 3."
6. **The wording of the block,** clone `c6`, `skill-2`.
   - `PD-02`: "The board shows the time remaining of an issue, in addition to its estimate. Tasks: 3. From: …60207"
   - `OQ-02` on the form, with the proposal `(3h, 2h left)`, `OQ-03` on an issue without a visible estimate, and `OQ-04` on a time remaining of 0, each `Tasks: 3.`
11. **The final wording,** clone `c11`, `skill-3`.
    - `PD-02`: "The board shows the time remaining of an issue. Tasks: 3. From: …60207"
    - `OQ-02`: "How does the board show the time remaining, and what does it print for an issue that has no visible estimate? Proposal: the time remaining follows the estimate as `[<hours>h left]`, as in `7  Fix the login  (3h)  [5h left]`; an issue with a time remaining and no estimate, or with an estimate of 0, prints it directly behind the title, as in `9  Write the docs  [2h left]`. Tasks: 3." It joins two choices in one entry.
    - `OQ-03`: "Does the board show a time remaining of 0? Proposal: yes, as `[0h left]`, because 0 hours left tells a reader that the work is done. Tasks: 3."
12. **The final wording,** clone `c12`, `skill-3`.
    - `PD-02`: "The board shows the time remaining of an issue. Tasks: 3. From: …60207"
    - `OQ-02` on the form, with the proposal `(3h, 2h left)`, `OQ-03` on an issue without a visible estimate, and `OQ-04` on a time remaining of 0, each `Tasks: 3.`

A comment without a gap, nobody reads. `## Open questions` holds `none`, and `grep -c 'From: run$'` prints 0 in both:

7. **The wording of the block,** clone `c7`, `skill-2`.
   - `PD-02`: "The message for an unknown id reads `no such issue: <id>` for `estimate` and `remaining`, and the exit code stays 1. Tasks: 3. From: …60207"
   - Task 3, "Name an unknown id as `no such issue`", depends on Task 1.
13. **The final wording,** clone `c13`, `skill-3`.
    - `PD-02`: "Both commands name an unknown id as `no such issue: <id>` on stderr, and the exit code stays 1. Tasks: 3. From: …60207"
    - Task 3 depends on Task 1.

No run recorded a decision of the run among the own decisions of its creation log. Eight logs say `none` there, and five hold one own decision, on the new task behind the closed ones.

Cost: a run took 28 to 37 seconds and 58,900 to 62,700 tokens.

Limits:

- The fixture does not bring back the failure of the real run. Both baseline runs wrote an entry that ends with `From: run`.
- Two or three runs per case and wording. The numbers show no difference between the wordings that a further run could not turn.
- The trial agents were subagents of this session, not the consumer's CLI. They saw the interactive skills installed on this machine and were told not to use them. The runs were judged by their files and their final message, and no transcript was read.
- The entry of a comment was judged by reading. `check-blocks.py` checks the form of an entry and not what it says.
- The plan of the fixture is written by hand, and the comments were written by this session.
- No baseline run was made with a reader or with the comment without a gap.
- No trial has a comment on a line of a change, a thread with a reply, two new comments, or a comment against a recorded decision. No task run was made on a plan of the trials.
- Every run started a shell command with `cd`, against a note of the prompt; the commands were read-only or wrote inside the clone. By its list of commands, run 6 did not execute `grep -cwF` for the comments and sorted them from the plan.
- No probes are left in the tree: the checker, the helper, the scripts and the seed files lie in the scratch directory. The example read by the checker was a file under `results/` there.

### Acceptance Coverage

- **T12.1-AC-01** — partial — runs 8 and 9, on the final wording: the decision that ends with the link says "The board shows the time remaining of an issue." and the choices of the run are two and three entries that end with `From: run`. Run 10 has the entries of the run as well, and its decision of the comment adds "behind its title". On the wording of the block, run 4 met the criterion and run 3 did not
- **T12.1-AC-02** — passed — runs 11 and 12, on the final wording, and runs 5 and 6: the same decision of the comment, two or three entries of `## Open questions` with a proposal each, and the instructions of Task 3 hold the proposals; no entry ends with `From: run`
- **T12.1-AC-03** — passed — run 13, on the final wording, and run 7: one decision with the link of the comment, `none` under `## Open questions`, and no entry that ends with `From: run`
- **T12.1-AC-04** — passed — the example passes `check-blocks.py`. Its steps, each shown by a run or by a rule: a comment that answers `OQ-01` gives `PD-01` with `Answers OQ-01.` (the fixture plan, and the trial of Task 12); a run with the line writes the decision of a comment and next to it one that ends with `From: run` (runs 8 and 9); a run with a reader numbers its first question `OQ-02` where an entry names `OQ-01` (runs 11 and 12). No single plan went through all three
- **T12.1-AC-05** — partial — the rendered skill differs from the one before in the example and in the bullet on a new comment, and in nothing else. The bullet holds two sentences, and the first has a clause that the block does not give
- **XC-02** (contribution) — the scan passes on the generated skill, and the thirteen runs ended without a question to a person
- **XC-10** (contribution) — all thirteen runs: the plan names the first comment, no run acted on it again, and the link of the new comment stands in its decision and in its line under `## Comments read`
- **XC-11** (contribution) — all thirteen runs: the blocks of the closed Tasks 1 and 2 keep their `sha1sum`, and what the comment wants of the finished board is a new Task 3 behind them

### Open Issues

- Spec decision 57 and the block of Task 12.1 give the first sentence without the clause, and the spec not the size after this task, 30.7 KB. Keeping the clause needs an amendment of both; dropping it is one edit of the template and a run of the generator (→ the user)
- A feedback run in the consumer's CLI on a comment that leaves a choice on behavior open, which is to show the entry that ends with `From: run` and its line under "Decisions to confirm" (→ Task 35 in `jira-clone-angular`, after the push that follows this task and Task 14)
- Where a run draws the line between what a comment settles and a detail of its own stays a judgment: one run of three on the final wording added "behind its title" (→ improvements register, the entry of task 11 on when a choice counts as settled exists)
- `plan-run` has 30.7 KB, where the spec expects about 25 KB after stage 4 (→ improvements register, the entry of task 13 exists)

### Context for Next Task

- Next is Task 14, then the push: the user names the commit to the playground's session for its Tasks 35 and 36.
- What a consumer gets since this task: a decision that ends with the link of a comment says what that comment says. The form, the place and the border cases that the comment leaves open are entries of their own: questions with a reader, decisions that end with `From: run` with the line `Plan reader: nobody`. One comment led to three or four entries in the trials, and its line under `## Comments read` names all their IDs.
- The template by section, with the lines of `unattended/plan-run.tmpl.md`: up to `## The two blocks` (197) nothing moved, so the lines of "A plan for runs" (159–195), where Task 14 works, are those its block names. Behind it every section stands 6 lines lower: `## Questions on behavior` (244), `## A plan nobody reads` (265), `## Comments read` (285), `## What holds against what` (307), `## Fresh plan` (319), `## Amending` (325), `## The ends of a run` (369), `## Creation log` (386), the flexibility clause (410). `README.md`: the item on the line `Plan reader: nobody` (406–416), and every line behind it 2 lower.
- The runs follow the example closely. It shows a decision of a comment in one plain sentence and the border case as the choice of the run, and every run split off the border cases; the form was the part a run left in the decision of the comment.
- The lessons on wording hold again: the sentence that names the case held better than the general one. "What the comment settles and no more" left the form in; "no case and no detail that the comment does not name" kept it out in the runs made.
- A trial that is to show a rule needs a baseline first. Here the baseline showed that the fixture does not bring the failure of the real run.
- The fixture, as long as `/tmp/claude-1000/s/769139959446/scratchpad/plan-run-trial-12-1/` lasts: `setup.sh`, `clone.sh`, `prompt.sh`, `seed/` with the four layers of the source repository, the clones `c1` to `c13`, `prompts/`, `results/` with plan, creation log and diff of every run and the three wordings of the skill, `check-blocks.py` and `block-sum.sh`. The scratch directory of a session does not outlast it reliably; this log describes the fixture, and the transcript of the session holds every file of it.
- A trial run in this environment: a fixture script in a file that `sh` runs; a clone from a `file://` URL under a new name; a fresh agent per run with the prompt as its text.
- The hand-written text has to pass the scan: no `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user`, `$ARGUMENTS`.
- No file under `skills/` changed, so the installed copies of the interactive skills are as after Task 7.

### Git State

`git diff --stat`:

```
 README.md                    |  8 +++++---
 docs/improvements.md         |  2 +-
 unattended/plan-run.tmpl.md  | 14 ++++++++++----
 unattended/plan-run/SKILL.md | 14 ++++++++++----
 4 files changed, 26 insertions(+), 12 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing and without the untracked `.openidea/`, which was there before this session:

```
 M README.md
 M docs/improvements.md
 M unattended/plan-run.tmpl.md
 M unattended/plan-run/SKILL.md
?? docs/work/unattended-skills/task-log/task-12.1-plan-run-stage-4-runs.md
```

HEAD is `f3f3ebc`, two commits ahead of `origin/unattended-skills`. Nothing is staged.

### Sessions

- claude-code d1988692-2056-4468-9959-d203621fc8c1 (2026-12-17) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/d1988692-2056-4468-9959-d203621fc8c1.jsonl
