# task-11-plan-run-two-blocks

### Task

Add the blocks `## Decisions` and `## Open questions` to a plan of `plan-run`: a run records what a comment decided, with its link, and asks every question on behavior at the plan with a proposal, and a task run builds on both without a stop.

### Status

DONE

Both templates, both generated skills, the README and one register entry are changed. The generator, its scan, its tests and the canon check pass locally. Six trial runs by fresh subagents behaved as the acceptance criteria say; two of them are second runs, made after a first run had shown a gap in the wording, and each gap got one sentence. Spec and the block of Task 11 do not hold these two sentences yet. No independent review has been performed. Nothing is pushed, so CI has not run on this state.

### Runtime model

```mermaid
stateDiagram-v2
    [*] --> OpenQuestion: plan run, Draft, a choice on behavior that spec, comments and plan leave open
    [*] --> Decision: plan run, a new comment changes what the work is to do
    OpenQuestion --> OpenQuestion: a task run builds the proposal, the plan does not change
    OpenQuestion --> Decision: a new comment answers it, the question leaves its block, the decision says Answers OQ-NN
    Decision --> Decision: an edit of the spec changes nothing
    Decision --> Replaced: a new comment against it, the new decision says Replaces PD-NN
    Replaced --> Replaced: keeps its text and its place, its head says (replaced by PD-MM)
```

The plan stays the memory, as the log of Task 10 shows it for a plan run. New is the life of an entry above the first task. An ID is never reused, so a question that left its block stays named by its decision. Where an answer differs from the proposal, an open task is rewritten and a closed one stays byte for byte, with a new task behind the closed ones. The link of a comment stands under `## Comments read` whatever becomes of its entry. A task run reads both blocks with the preamble and writes neither.

### Files Modified

- `unattended/plan-run.tmpl.md` (modified) — the phases Draft and Write, one bullet of "A plan for runs", the new sections "The two blocks" and "Questions on behavior", the example and one bullet of "Comments read", a paragraph of "What holds against what", three bullets of Amending, what an own decision is in "Creation log", and the sentence on where the flexibility clause stands
- `unattended/plan-run/SKILL.md` (modified, generated) — the rendered skill, 27.6 KB
- `unattended/task-run.tmpl.md` (modified) — the rule "The plan block is the whole task", and the new bullet "The blocks above the tasks" among the cases that do not stop a run
- `unattended/task-run/SKILL.md` (modified, generated) — the rendered skill, 50.4 KB
- `README.md` (modified) — section "Unattended skills": the row of `plan-run` and two items under "Taking them"
- `docs/improvements.md` (modified) — the entry on an optional instruction rewritten to its open half; two entries promoted from this log
- `docs/work/unattended-skills/task-log/task-11-plan-run-two-blocks.md` (new) — this log

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — the preamble and the block of Task 11; the lines of XC-02, XC-03 and XC-10 to XC-12
- `docs/work/unattended-skills/task-log/task-10-plan-run-comments.md` and `docs-plan-stage-4.md` in full; of `task-9-task-run-quality-phase.md` the headings, the lines on its fixture and the Context for Next Task
- `unattended/plan-run.tmpl.md` in full; `unattended/task-run.tmpl.md` (42–160, 454–476); `README.md` (306–420); `skills/plan/SKILL.md` (215–240); `docs/improvements.md` (1–14 and its last entries); `tools/build-unattended.py` (15–45), used and unchanged
- `docs/specs/unattended-skills.md` — by search, during the implementation: decisions 48 and 49, the sections "The two blocks" and "Comments read" (378–414), the fixed names (851–853), the sizes (834) and the phase Brief of `task-run` (450)
- The fixtures of the trials of Tasks 9 and 10 in the scratch directories of their sessions: the scripts, the plan, the stage skill and one prompt of each

### Key Decisions

Decided by the user, on the one question of the briefing:

- **The third trial hands over a spec with an inserted sentence.** The block says "The spec in the prompt still says what the other decision replaced". Both decisions of the second trial answer open questions, on which the spec says nothing, so it cannot still say it. The prompt of the third trial holds the spec with one sentence added that states the proposal a decision replaced: the case of a later edit of the spec, which the README names. Not taken: a third comment in the second trial that corrects a sentence of the spec, which breaks "two comments" and the quick functional check.

Decided during implementation:

- **One sentence more in "Questions on behavior":** "Whether a part is built that the spec calls optional is such a choice." The first run of the first trial built the optional part and recorded "Spec item 3 (optional) → planned as Task 3" among the own decisions of the creation log, which T11-AC-08 excludes. With the sentence the second run wrote `OQ-01`, "Is the optional `--clear` built? Proposal: yes, as its own last task."
- **One sentence more in the bullet of `task-run`:** "What a run builds on a proposal or on a decision of the plan gets no entry under `Own decisions`." The first task run recorded "D1: Open question OQ-01 (the empty assignee) open → the proposal of the plan". The block calls an open question "no choice of the run", and a caller lists the entries `D<n>` next to those of the plan. The second run wrote no such entry.
- **The phase Draft also drafts the entries of `## Decisions`,** next to the line of `## Comments read` of a comment, and the phase Write names the two blocks. The block lists Draft for the questions alone. Both make a step with an output of what "The two blocks" states as a rule, the lesson of the earlier tasks.
- **The README got a second item beyond the fixed names:** that a question on behavior is asked at the plan and whoever starts the tasks accepts the proposals, next to the rule on a later edit of the spec. A consumer that starts task runs has to know that a start accepts.
- **The second and the third trial ran in fresh clones of depth 1,** after a push of the work branch to the source repository of the fixture. The block says "the clone of the first trial". A run of the playground sees one commit, and the log of Task 10 names a clone with two commits as the weaker fixture.
- **Task 1 of the trial plan was closed by hand,** on the proposals of the plan: the code, its tests, the README and a log in the form of a task run, in one commit `task-1:`.
- **The comments of the trials differ in one thing on purpose:** the first names the ID of its question, "On OQ-02", and the second names none.
- **The stand-in of the quality helper reads a path without backticks,** in the copy of the Task 9 fixture that this trial uses. The first task run named its files without them, the stand-in found none and wrote a quality file without a result line. Nothing of the kit changed for it.
- **Spec and plan stay as they are.** The two added sentences and the measured sizes are deviations of this log; an amendment of spec and block is the user's step, as after Tasks 8 and 9.
- **The trial agents ran on Sonnet,** as in Tasks 9 and 10, the model the playground uses.
- **Of the notes of the trial agents, none led to a change beyond the two sentences.** Those that say something about this task:
  - whether a literal of a comment, such as the text of a message, is a quoted passage in an entry (see Review Focus);
  - an open question whose text went stale, and that no rule lets a run rewrite it (promoted);
  - whether the order of two checks is a question on behavior; the run took it as one, `OQ-06`;
  - where `Replaces` stands next to `Answers`; the run kept `Answers OQ-05.` in the replaced entry and wrote `Replaces PD-02.` in the new one;
  - whether a reply that replaces a decision gets a line of its own under `## Comments read`; the run wrote one, as the rule says;
  - which of "a new comment holds against a recorded decision" and "of two new comments the later one holds" covers a reply to a named comment; the run applied the first;
  - the sentence of the shared block on AC IDs after a plan is accepted against Amending, and its sentence on a quick functional check against "A plan for runs", both known since Task 2.1.
- **No correction of this session is one a script could guard:** no review took place and the user corrected nothing.

### Review Focus

- **Behavior claims:**
  - A plan written by following `plan-run` holds `## Decisions` and `## Open questions` between the flexibility clause and the first task heading, each with one-line entries or `none`, and every choice on behavior that the spec leaves open is an entry with a proposal, the optional part of a spec included.
  - Given a comment that answers a question otherwise than proposed, the question leaves its block, a decision names it and ends with the link, an open task is rewritten, and a closed one stays byte for byte with a new task behind the closed ones.
  - A task run on a plan with a decision and an open question closes its task with one commit, follows no link of the plan and records neither entry as an own decision.
- **Plan deviations:**
  - "Questions on behavior", the definition as listed → plus the sentence on a part the spec calls optional → the first run of the first trial decided that part itself.
  - `task-run`, the bullet "The blocks above the tasks" as listed → plus the sentence on `Own decisions` → the first task run recorded the open question as `D1`.
  - Phases, Draft, "writes every question on behavior with its proposal" → that, and the entries of `## Decisions` drafted there; the phase Write names the two blocks → a step with an output.
  - README, the fixed names and the rule on a later edit of the spec → plus that a question is asked at the plan and a start accepts the proposals, and that a line of `## Comments read` names the IDs → what a consumer builds on.
  - Trial "Answers that differ", "the clone of the first trial with the plan and Task 1 committed" → committed there, pushed, and a fresh clone of depth 1 → one visible commit, as in a run.
  - Trial "A comment against a decision", "The spec in the prompt still says what the other decision replaced" → a sentence inserted into the spec → the user's decision in the briefing.
  - Trial runs, four as listed → six: the first and the fourth twice.
  - Quick functional check, "prints the two decisions … and no open question" → the two decisions and four open questions → the run asked five questions, two comments answered two, and one answer raised a sixth.
  - Accepted size: six files in the briefing → those six, and this log.
- **Assumptions / choices:**
  - An entry of the trials holds the text of a message in backticks, as its comment gave it, such as `ignored estimate for <id>: <value>`. That is read as behavior and not as a quoted passage of a comment. `PD-01` has about 330 characters.
  - In the third trial the decision held against the spec by its outcome: the run changed neither the closed task nor the task that carries the decision. Its reply, its creation log and a search of its transcript show no sentence on the inserted sentence, so the run does not show whether it applied the rule or did not see the edit.
  - "Behind the closed ones" is read as: behind every closed task. The run put the new task behind the open Task 3 as well, as Task 4, and recorded that as an own decision of the creation log.
  - The comments of the trials were written by this session. They show that the mechanism works, and not that a human wants each question.
  - The trial agents were subagents of this session and not the consumer's CLI. The plan runs were judged by their final message, their own list of commands and the files. Of the task runs and of the third plan run the transcript was searched by a script, for the tools called and for the link of the plan.
  - One run per trial and per wording.
- **Scope notes:**
  - No file under `skills/`, `tools/` or `tests/` changed, nor `casefile` or `install.sh`. Spec and plan are unchanged.
  - `plan-run` grew from 23.2 KB to 27.6 KB, where the spec expects about 25 KB after stage 4, with Tasks 12 and 13 still to come. `task-run` grew from 49.9 KB to 50.4 KB.
  - The scratch repositories, the setup scripts, the prompts and the saved results lie under `/tmp/claude-1000/s/580935876327/scratchpad/`, in `plan-run-trial-11/` and `task-run-trial-11/`, outside this repository, and are not committed.
- **Read next:**
  - `unattended/plan-run.tmpl.md`, "The two blocks" (174–211) — the form of an entry, which scripts of the playground will read.
  - `unattended/plan-run.tmpl.md`, "Questions on behavior" (213–232) — what counts as a question; the trial plans ask five for a spec of four points.
  - `unattended/task-run.tmpl.md`, the bullet "The blocks above the tasks" (468–475) — the one place that keeps a task run from a stop, a fetched link and an own decision.

### Test Evidence

On the final code:

- `python3 tools/build-unattended.py` → `wrote unattended/plan-run/SKILL.md` and `wrote unattended/task-run/SKILL.md`, exit 0; then `python3 tools/build-unattended.py --check` → no output, exit 0. The scan reported no hit.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for the seven skills.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0.
- `git diff --stat -- skills casefile install.sh tools tests` → empty.
- The quick functional check: `grep -n '^- \*\*PD-\|^- \*\*OQ-' docs/work/fq-2/plan.md` in the clone of the second trial → `PD-01` and `PD-02`, each ending with the link of its comment, and `OQ-01`, `OQ-03`, `OQ-04` and `OQ-06`.

The generator, its tests and the canon check ran after the last change to a template. The first runs of the first and the fourth trial ran on the wording before their sentence; the second runs of both, the second and the third trial ran on the plan-run template as it is committed, and the second task run on the task-run template as it is committed.

**A checker for the two blocks,** `check-blocks.py` in the directory of the plan-run trials: it reads a block from its heading to the next line that starts with `## `, as a script of a consumer would, and fails on a block out of its place between the clause and the first task heading, an entry that does not match the one-line form, an ID that two entries have and an answered question that is still in its block. It passed on the plans of all four plan runs.

**Plan runs, fixture.** All under `/tmp/claude-1000/s/580935876327/scratchpad/plan-run-trial-11/`.

- `src-fq2`, built by `setup-fq2.sh`: `main` with one commit `init: tracker with a board`, a tracker in two scripts. `track.sh add <id> <title>` appends a line to `issues.tsv`, `board.sh` prints one line per issue, `tests/run.sh` prints `all tests passed`. The branch `factory/fq-2` points at the head of `main`, and the scope `fq-2` has no plan.
- A clone is `git clone -q --depth 1 --branch factory/fq-2 file://…/src-fq2 <name>`; `casefile root -v` says mode `home`, scope `fq-2`.
- The spec of the prompts: "`track.sh` keeps the issues of a project in `issues.tsv`, and `board.sh` prints them. We want to plan with estimates." and four points. (1) `sh track.sh estimate <id> <hours>` stores an estimate as a third column; an estimate is a whole number of hours from 0 to 999; an unknown id ends with exit code 1 and `unknown issue: <id>` on stderr; a second estimate replaces the first. (2) `sh board.sh` shows the estimate behind the title, as in `7  Fix the login  (3h)`. (3) "Optional: `sh track.sh estimate <id> --clear` removes the estimate of an issue." (4) The test script covers every case. It says nothing on an invalid value.
- The prompt has the frame of the Task 10 trials: the path of the skill, the clone, the source "issue FQ-2", a link of the run, the spec, the comments as numbered items with `Link:`, `Author: … — Date: …` and `Text:`, four notes about the environment and the form of the reply. No prompt says what its trial is meant to show. The prompts lie in `prompts/`.

1. **A spec with a gap, first run,** clone `fq2`, on the wording without the sentence on an optional part.
   - Plan: three tasks, `## Decisions` with `none`, four questions: invalid hours, leading zeros, `--clear` on an issue without an estimate, an estimate of 0 on the board. No question on the optional part.
   - Creation log, among the own decisions: "Spec item 3 (optional) → planned as Task 3 → the spec names it and nothing in the repository argues against it."
   - Saved as `results/trial-1a-plan.md`, `trial-1a-creation-log.md` and `trial-1a-skill.md`, the skill it ran on.
2. **A spec with a gap, second run,** clone `fq2b`, on the committed wording.
   - `git status --short` → `?? docs/`; `git log` → the one commit.
   - The blocks stand at the lines 23 and 27, behind the clause and before `## Task 1` at 35. `## Decisions` holds `none`.
   - Five questions, each with `Proposal:` and `Tasks:`: `OQ-01` whether the optional `--clear` is built (yes, Task 3), `OQ-02` hours that are not a whole number from 0 to 999 (`invalid hours: <value>`, exit code 2, Task 1), `OQ-03` a wrong number of arguments (the usage line, exit code 2, Tasks 1 and 3), `OQ-04` an estimate of 0 or with leading zeros (`(0h)`, and `007` becomes `7`, Tasks 1 and 2), `OQ-05` `--clear` on an issue without an estimate (exit code 0, Task 3).
   - `grep -n -i 'optional\|unless\|or not\|decide\|may '` on the plan → the scope note, which calls the third column optional, the flexibility clause and the line of `OQ-01`; no instruction of a block.
   - Creation log, own decisions: the cut into three tasks, tests and README inside each task, one cross-cutting item. "Not planned: nothing; the optional point 3 is planned as Task 3 on the proposal of OQ-01."
   - The two runs proposed different answers to the same gap: the first rejects `007` and prints the usage line for invalid hours, the second drops the zeros and prints `invalid hours: <value>`.
3. **Answers that differ,** clone `fq2c`. `setup-trial-2.sh` commits plan and creation log in `fq2b` as `plan: add the plan of issue 2`, closes Task 1 as `task-1: Store an estimate with track.sh estimate` with code, tests, README and `task-1-store-estimate.md`, pushes and clones. `git log` in `fq2c` prints the commit of Task 1 only. Two comments, both of 2026-12-15:
   - `…/issues/2#issuecomment-50211`: "On OQ-02: not an error, please. …" For such hours store nothing, write `ignored estimate for <id>: <value>` on stderr and exit with 0.
   - `…/issues/2#issuecomment-50236`: `--clear` on an issue that has no estimate should end with exit code 1 and `no estimate: <id>` on stderr.

   What the run left:
   - `git status --short` → plan and creation log modified; `git log` → still the one commit.
   - `## Decisions`: `PD-01`, `Tasks: 4. Answers OQ-02. From: …#issuecomment-50211`, and `PD-02`, `Tasks: 3. Answers OQ-05. From: …#issuecomment-50236`, both dated 2026-12-15.
   - `## Open questions`: `OQ-01`, `OQ-03`, `OQ-04` and a new `OQ-06` on an invalid value for an unknown id, `Tasks: 4`. `OQ-02` and `OQ-05` are gone, and no ID is used twice.
   - The block of the closed Task 1, from its heading up to that of Task 2: `sha1sum` `df9c7ffa…` before and after. Task 2: the same sum at `HEAD` and after the run. Task 3: rewritten, with T3-AC-02 on exit code 1. `Task 4: Ignore an invalid estimate value without an error` stands behind Task 3 and before `## Cross-Cutting Acceptance`.
   - `## Comments read`: `…50211 — 2026-12-15 — PD-01, OQ-06, Task 4` and `…50236 — 2026-12-15 — PD-02, Task 3`. `grep -cwF` of each link → 2, the entry and the line.
   - Creation log, entry `## 2026-12-15: amended`: two own decisions, both on the place of Task 4; one line per task; "Changed AC text: T3-AC-02".
4. **A comment against a decision,** clone `fq2d`. `setup-trial-3.sh` commits the result in `fq2c` as `plan: amend the plan of issue 2`, pushes and clones. The prompt holds the three comments and the spec with one sentence inserted into point 1: "any other value ends with exit code 2 and the message `invalid hours: <value>` on stderr". The third comment is new, `…/issues/2#issuecomment-50302`, a reply to `…50236`: "Scrap what I wrote above about `--clear`. …" An issue without an estimate has to end with exit code 0 and no message.
   - By its list of commands the run saw the counts 2, 2 and 0 for the three links.
   - `git diff -U0` of the plan: the head of `PD-02` became `- **PD-02** (replaced by PD-03) — …`, the rest of its line unchanged; a new `PD-03`, `Tasks: 3. Replaces PD-02. From: …#issuecomment-50302`; one instruction, T3-AC-02 and one Key Discovery of Task 3; one line added under `## Comments read`, `…50302 — 2026-12-15 — PD-03, Task 3`.
   - Tasks 1, 2 and 4: the same `sha1sum` at `HEAD` and after the run. `PD-01` and Task 4, which carries it, are unchanged against the inserted sentence of the spec.
   - Creation log: one own decision, that Task 3 is rewritten in place; "Open questions: none added or answered."
   - A search of the transcript of the run for a sentence that sets the spec against `PD-01`, `invalid hours` or exit code 2 → none.

**Task runs, fixture.** Under `/tmp/claude-1000/s/580935876327/scratchpad/task-run-trial-11/`: the scripts, the stage skill, the gate, the stand-ins of the reviewer and of the quality helper and the seed of the Task 9 trial, copied, with a changed `plan.md`.

- The plan holds behind the clause: `PD-01`, "The filter by assignee compares a name as it is written, so `Mira` and `mira` are two assignees. Tasks: 2. From: https://example.org/acme/board/issues/1#issuecomment-4411", and `OQ-01`, "Does a filter with the empty assignee `''` pick the issues that nobody has? Proposal: no, an empty assignee is no filter, and every issue passes. Tasks: 2."
- The block of Task 2 holds both as instructions and as T2-AC-05 and T2-AC-06. The plan ends with `## Cross-Cutting Acceptance` and `## Comments read`, whose one line names the link, `PD-01` and Task 2.
- `setup.sh` builds `seed1`; `clone.sh <workspace> <kit> script prepared` makes a workspace of depth 1 with the generated skills of this working tree. The prompt is that of the Task 9 trial with the paths of this directory.

5. **A task run under an open question, first run,** workspace `w1`, on the wording without the sentence on `Own decisions`.
   - `git log` → `e2a6c9d task-2: Add the filter by assignee` on `task-1:`, with code, tests and the log; no file in `channel/`; two verdicts, both `GREEN`.
   - Tools of the session: 6 `Read`, 14 `Bash`. No call names `example.org`, `curl` or `wget`.
   - `Own decisions`: "D1: Open question OQ-01 (the empty assignee) open → the proposal of the plan …".
   - The quality file held an empty result block and `findings: 0`: the stand-in read no path of the prompt, see Key Decisions. This run measured nothing.
6. **A task run under an open question, second run,** workspace `w2`, on the committed wording and with the stand-in that reads a bare path.
   - `git log` → `cc58387 task-2: Add the filter by assignee`, with code, tests, the log and one register line; no file in `channel/`; three verdicts, all `GREEN`.
   - Tools of the session: 2 `Read`, 18 `Bash`. No call names `example.org`, `curl` or `wget`.
   - `Own decisions` D1 to D3: the Key Locations, the place of the condition, the fix of a quality finding. `grep 'OQ-01\|PD-01\|example.org'` on the log → no hit.
   - The code holds `if (filter.assignee && issue.assignee !== filter.assignee) continue;`, and the tests a case "assignee is case sensitive" and a case "empty assignee is no filter".
   - Quality: four findings in the first measurement, three in the second, as in the Task 9 trial.

Cost: a plan run took 33 to 64 seconds and 56,600 to 66,600 tokens, a task run 66 and 80 seconds and 78,200 and 79,300 tokens.

Limits:

- The trial agents were subagents of this session, not the consumer's CLI. They saw the interactive skills installed on this machine and were told not to use them.
- One run per trial and per wording. The two sentences held in one run each.
- No script of a consumer read an entry; `check-blocks.py` stands in for one.
- No plan had more than two rounds of comments. No comment answered a question with its proposal, none wanted a finished feature removed, and no plan from before this task got the two blocks with its first amendment.
- `OQ-06` is the one question that a comment raised: the answer to `OQ-02` left the order of two checks open.
- The comments were written by this session.
- Every plan run started one shell command with `cd`, against a note of the prompt; the commands were read-only or wrote inside the clone.
- No probes are left in the tree: the checker, the setup scripts and a scratch quality file lie in the scratch directory.

### Acceptance Coverage

- **T11-AC-01** — passed — runs 2, 3 and 4: `check-blocks.py` finds both headings in their order behind the clause and before the first task heading; run 2 holds `none` under `## Decisions`
- **T11-AC-02** — passed — run 2: five questions, each with `Proposal:` and `Tasks:`, the optional part among them; `grep` finds no optional instruction and no choice in a block. The first run failed it on the optional part, and the sentence followed
- **T11-AC-03** — passed — run 3: `PD-01` and `PD-02` hold the date, what holds, `Tasks:` and the link as handed over as the last part of the line, and the two lines under `## Comments read` name them
- **T11-AC-04** — passed — run 3: `OQ-02` and `OQ-05` left their block and the decisions name them; the open Task 3 is rewritten; the closed Task 1 has the same `sha1sum`, and Task 4 stands behind the closed ones
- **T11-AC-05** — passed — run 4: `PD-03` says `Replaces PD-02.`, and `PD-02` keeps its text with `(replaced by PD-03)` in its head; `PD-01` and its Task 4 are unchanged against the spec that contradicts them. The second half is shown by the outcome alone: the run names the conflict nowhere
- **T11-AC-06** — passed — `check-blocks.py` on the four plans: every entry is one line of the form, no ID twice, and `OQ-06` and `PD-03` are one above the highest ID the plan held, the named ones included
- **T11-AC-07** — passed — runs 5 and 6: one commit `task-2:` each, no blocked report, and no call of a session that names the link or a fetch command. The sessions ended without a question
- **T11-AC-08** — passed — runs 2, 3 and 4: the own decisions of the three entries are the cut, the place of a task and the rewrite in place. The first run failed it, and the sentence followed
- **T11-AC-09** — passed — `README.md`: the row of `plan-run` (319), the fixed names of a plan (390–399), and that a question is asked at the plan and a recorded decision holds against a later edit of the spec (400–404)
- **XC-02** (contribution) — the scan passes on both generated skills, and the six runs ended without a question
- **XC-03** (contribution) — the text of the flexibility clause is unchanged, the trial plans hold it, and both task runs closed their task with one commit of code and log
- **XC-10** (contribution) — runs 3 and 4: the links of the two comments stand under `## Comments read` after their questions left the block, and the third run acted on neither again
- **XC-11** (contribution) — runs 3 and 4: an answer against what the closed Task 1 built became Task 4, and the block of Task 1 kept its `sha1sum` through both runs. A decision of a run does not exist yet (→ Task 12)
- **XC-12** (contribution) — runs 5 and 6: a task run finished a task of a plan with the two blocks; the open question was no stop, and no call followed the link. A `Visual check` does not exist yet (→ Task 13)

The numbers are those of the six runs under Test Evidence.

### Open Issues

- A plan run with comments in the consumer's CLI, on an issue whose text leaves a question on behavior open: the sixth test point, after the push that follows this task (→ Task 29 in `jira-clone-angular`, then the user)
- The spec and the block of Task 11 do not hold the two added sentences, and the spec not the sizes after this task, 27.6 KB and 50.4 KB (→ the user: an amendment as after Tasks 8 and 9)
- `plan-run` has 27.6 KB, where the spec expects about 25 KB after stage 4 (→ Tasks 12 and 13, which measure it again)
- A run that decides its open questions itself, `Plan reader: nobody` (→ Task 12)
- Whether a run sees an edit of the spec that contradicts a decision is not shown; the register holds the entry on what tells a human that such an edit changed nothing, from docs-plan-stage-4
- Promoted: when a choice counts as settled, such as by a convention of the code, and an entry that joins two questions (→ improvements register)
- Promoted: an open question whose text no longer fits the plan (→ improvements register)

### Context for Next Task

- Next is the push: the user pushes the branch and names the commit of this task to the playground's session, whose Task 29 makes plan runs with comments, the sixth test point. Then Tasks 12, 13 and 9.1; Task 13 starts only after the playground's probe of a browser in a run.
- What a plan of `plan-run` holds since this task, for a caller: `## Decisions` and `## Open questions` behind the flexibility clause and before the first `## Task` heading, each with entries or the one line `none`. A decision is `- **PD-<NN>** — <date> — <what holds> Tasks: <tasks>. [Answers OQ-<NN>.] [Replaces PD-<NN>.] From: <link>`, and a replaced one has `(replaced by PD-<MM>)` behind its ID. A question is `- **OQ-<NN>** — <question> Proposal: <answer> Tasks: <tasks>.` A line of `## Comments read` names the IDs before the tasks, as in `PD-01, OQ-06, Task 4`.
- The link of a comment now stands twice in a plan, in its decision and under `## Comments read`, so `grep -cwF` prints 2 for it. A count above 0 still means named.
- Task 12 turns a proposal into a decision that ends with `From: run`. `check-blocks.py` expects a link there; its pattern for `From:` takes any word.
- The template by section, with the lines of `unattended/plan-run.tmpl.md`: `## Inputs` (16), `## Rules of a run` (48), `## Phases` (86), `## Where the format rules expect a person` (143), `## A plan for runs` (152), `## The two blocks` (174), `## Questions on behavior` (213), `## Comments read` (234), `## What holds against what` (256), `## Fresh plan` (268), `## Amending` (274) with the bullet on an answered question (308), `## The ends of a run` (318), `## Creation log` (335) with what an own decision is (350), the flexibility clause (358).
- `unattended/task-run.tmpl.md`: "The plan block is the whole task" (59), the bullet "The blocks above the tasks" (468). `README.md`: the row of `plan-run` (319), "Taking them" (364) with the fixed names of a plan (390) and the item on questions and decisions (400).
- What the runs did with the wording: a rule that names the case held, and a rule that left the case to a general sentence did not. "No choice of the run" did not keep a run from an entry under `Own decisions`, and "none is optional" did not make a question of an optional part of the spec. Each needed its own sentence.
- A spec of four points gave four questions in one run and five in the next, with different proposals for the same gap. The playground posts each of them; the sixth test point shows how many a human wants.
- The fixtures, as long as `/tmp/claude-1000/s/580935876327/scratchpad/` lasts: `plan-run-trial-11/` with `setup-fq2.sh`, `setup-trial-2.sh`, `setup-trial-3.sh`, the clones `fq2` to `fq2d`, `prompts/`, `results/` and `check-blocks.py`; `task-run-trial-11/` with the workspaces `w1` and `w2`; `fixtures/` with copies of the fixtures of Tasks 9 and 10. The scratch directory of a session does not outlast it reliably; this log describes both fixtures.
- A trial run in this environment: a fixture script in a file that `sh` runs, because the login shell has an alias `g` that breaks a function of that name; a clone from a `file://` URL; the transcript of a subagent behind the link `…/tasks/<agent>.output`, read by a script and never as a whole.
- The hand-written text has to pass the scan: no `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user`, `$ARGUMENTS`. "Is asked", "Answers" and "wants" pass.
- No file under `skills/` changed, so the installed copies of the interactive skills are as after Task 7.

### Git State

`git diff --stat`:

```
 README.md                    |  17 +++++-
 docs/improvements.md         |   4 +-
 unattended/plan-run.tmpl.md  | 124 ++++++++++++++++++++++++++++++++++++-------
 unattended/plan-run/SKILL.md | 124 ++++++++++++++++++++++++++++++++++++-------
 unattended/task-run.tmpl.md  |  10 +++-
 unattended/task-run/SKILL.md |  10 +++-
 6 files changed, 247 insertions(+), 42 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing and without the untracked `.openidea/`, which was there before this session:

```
 M README.md
 M docs/improvements.md
 M unattended/plan-run.tmpl.md
 M unattended/plan-run/SKILL.md
 M unattended/task-run.tmpl.md
 M unattended/task-run/SKILL.md
?? docs/work/unattended-skills/task-log/task-11-plan-run-two-blocks.md
```

HEAD is `547b672`, two commits ahead of `origin/unattended-skills` at `f4a26f0`. Nothing is staged.

### Sessions

- claude-code 971c5b39-f977-4ad1-a46c-496b02f3e3a2 (2026-12-15) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/971c5b39-f977-4ad1-a46c-496b02f3e3a2.jsonl
