# task-12-plan-run-nobody-reads

### Task

Let `plan-run` decide its open questions where nobody reads the plan: a caller says so with the line `Plan reader: nobody`, and the run records every proposal as a decision that ends with `From: run`.

### Status

DONE

The template, the generated skill, the README and the register are changed. The generator, its scan, its tests and the canon check pass locally. Six trial runs by fresh subagents behaved as the acceptance criteria say; two of them are second runs, made after the first runs had shown a gap in the creation log, which got one sentence. Spec and the block of Task 12 do not hold the two sentences this task added beyond the block. No independent review has been performed. Nothing is pushed, so CI has not run on this state.

### Runtime model

```mermaid
stateDiagram-v2
    [*] --> OpenQuestion: plan run that a person reads, a choice on behavior that spec, comments and plan leave open
    [*] --> Decision: plan run, a new comment changes what the work is to do, From is its link
    [*] --> Decision: plan run with Plan reader nobody, the question it would write, no OQ ID, From run
    OpenQuestion --> OpenQuestion: a task run builds the proposal, the plan does not change
    OpenQuestion --> Decision: a new comment answers it, Answers OQ-NN, From is its link
    OpenQuestion --> Decision: plan run with Plan reader nobody, Answers OQ-NN, From run
    Decision --> Decision: an edit of the spec changes nothing
    Decision --> Replaced: a new comment against it, the new decision says Replaces PD-NN
    Replaced --> Replaced: keeps its text and its place, its head says (replaced by PD-MM)
```

The life of an entry above the first task, as the log of Task 11 shows it, with two new ways into `Decision`: both belong to a plan run whose caller gave the line `Plan reader: nobody`. After such a run the block of the questions holds `none`. A decision of a run is replaced as any other, by a comment. In a run with the line, a comment that answers a question still gives a decision of that comment, with its link. The blocks of the tasks are the same on every way: they are written on the proposals.

### Files Modified

- `unattended/plan-run.tmpl.md` (modified) — the input `Plan reader: nobody`, one sentence of the phase Draft, the bullet "Plan approval", in "The two blocks" the example, what `From:` holds and a bullet on a decision of the run, the new section "A plan nobody reads", and one sentence of "Creation log"
- `unattended/plan-run/SKILL.md` (modified, generated) — the rendered skill, 29.2 KB
- `README.md` (modified) — section "Unattended skills", under "Taking them": how a decision ends, in the item on the fixed names, and a new item on the line
- `docs/improvements.md` (modified) — two entries promoted from this log
- `docs/work/unattended-skills/task-log/task-12-plan-run-nobody-reads.md` (new) — this log

### Files Read (Context Only)

- `docs/work/unattended-skills/plan.md` — the preamble and the block of Task 12; the lines of XC-02, XC-10 and XC-11
- `docs/work/unattended-skills/task-log/task-11-plan-run-two-blocks.md` in full; of `docs-plan-stage-4.md` the line with the user's decisions of 2026-12-14
- `unattended/plan-run.tmpl.md` in full; of the generated skill the included format rules (478–600); `README.md` (306–420); `tools/build-unattended.py` (15–45), used and unchanged; `docs/improvements.md`, its head and its last entries
- `docs/specs/unattended-skills.md` — by search: decision 53, the example of the two blocks (383–391), the paragraph "Nobody reads the plan" (416) and the fixed name (853)
- In `jira-clone-angular`, read-only, for the user's questions in the briefing: of `docs/work/master/plan.md` the head of the blocks of Tasks 33.1 and 33.2 and the lines a search for `single-task` finds behind Task 29; `.github/factory/labels.md`, "What a command starts"; a search for `comment` in `.github/skills/factory-implement/SKILL.md` and `.github/workflows/factory-implement.md`

### Key Decisions

Decided by the user, in the briefing:

- **The playground's single-task run stays as it is, and the line stays the feedback run's.** The user's first reading was that a plan is always read and a task run always started by a command. That holds after `factory:plan`. The exception is the playground's feedback run, its Tasks 33.1 and 33.2: `factory:implement` on a plan with an unread comment first starts a plan run and goes on into the task runs by itself, so nobody reads the amended plan before its tasks are built. The user then saw the gap next to it: a single-task run reads the title and the text of the issue and no comment, and a pull request without a plan rejects both commands. Two ways were named: let the single-task run read comments, or drop it and let `factory:implement` without a plan be a plan run with `Plan reader: nobody` and the chain behind it. Decided: neither for now; `factory:implement` without a plan is the quick path. The playground's plan measures a single-task run at 15 to 16 AI credits, and a plan run, one task run and a closing run at 122 to 196 together.
- **Task 12 as briefed,** with the two additions the briefing named: one sentence in the phase Draft and a third trial.

Decided during implementation:

- **One sentence more in the phase Draft:** "With the line `Plan reader: nobody` among the inputs, write no question: the section "A plan nobody reads" says what becomes of each proposal." The phase said without a condition "Write every question on behavior as an entry of `## Open questions`", against the new section. A step of a phase is what a run does, the lesson of Task 11.
- **One sentence of "Creation log" changed,** from "A choice that changes behavior is a question of the plan and no entry of this log" to "A choice that changes behavior stands in the plan and is no entry of this log: as a question, or as a decision of the run where nobody reads the plan." The first runs of the first and the third trial recorded their decision of the run a second time, among the own decisions of the creation log: "Behavior chosen by the run, recorded as PD-01 and PD-02: …" and "Total when no issue has an estimate, open in the spec → `Total: 0h` (PD-02, no open question as the plan reader is nobody)". The old sentence named the question alone. With the new one the second runs of both trials recorded the cut into tasks and nothing on behavior.
- **A bullet of its own in "The two blocks" says what a decision of the run is,** and that its date is the date of the run. The block puts the date into the sentence on `From:`. The name stands next to "own decision", the entry of a creation log, so it gets a definition where the form of an entry is defined.
- **The bullet "Plan approval" states the default:** a person reads the plan before its tasks start, unless the caller says otherwise.
- **No sentence in "The ends of a run".** The briefing proposed one for a run with the line whose plan holds open questions and that has nothing else to change: the new section turns the questions into decisions, and "Nothing to change" says that such a run writes no file. Taken back after a look at the consumer: the playground's feedback run starts only with an unread comment, so it always writes. The case is promoted to the register.
- **The example of "The two blocks" follows the spec:** `PD-02` now ends with `Answers OQ-02. From: run`, next to the open `OQ-01`. No plan reaches that state, since a run with the line turns every open question into a decision. No trial run left a question open for it. Promoted to the register.
- **The README changed in two places:** the new item, and the sentence on the fixed names, which said that a decision ends with the link of its comment.
- **A third trial, "A comment that answers".** T12-AC-03 needs a run with the line and a comment that answers a question, and neither trial of the block has one.
- **A fourth trial, "No line".** T12-AC-02 names the case without the line next to the case of another value, and the block lists a trial for the second alone. The fourth run is also the one run in which a person reads on the final wording.
- **The fixture was built anew.** The scratch directory of the session of Task 11 is empty. The tracker follows the description in the log of Task 11. The plan of the fixture is written by hand, so that it holds exactly one open question, and its Task 1 is closed by hand with code, tests, README and a log.
- **The spec of the prompts names its gap in words:** "What the command prints when no issue has an estimate is still open." The trials show what a run does with a proposal; whether a run finds a gap that a spec passes over was the matter of Task 11.
- **The trial agents ran on Sonnet,** as in Tasks 9 to 11, the model the playground uses.
- **Spec and plan stay as they are.** The two sentences beyond the block and the measured size are deviations of this log; an amendment of spec and block is the user's step, as after Tasks 8, 9 and 11.
- **No correction of this session is one a script could guard:** no review took place, and the user corrected nothing in the change.

### Review Focus

- **Behavior claims:**
  - Given the line `Plan reader: nobody`, a plan with one open question and a spec that leaves one more choice on behavior open: after the run both are entries of `## Decisions` that end with `From: run`, the first says `Answers OQ-01.`, `## Open questions` holds `none`, and the block of the task the question named is unchanged.
  - Without the line, and with `Plan reader: the author of the issue`, the earlier question stays open and the new choice becomes a second question, each with its proposal.
  - In a run with the line, a comment that answers the open question gives a decision that ends with the link of the comment, and the choice the spec leaves open gives one that ends with `From: run`.
- **Plan deviations:**
  - Template, the four places as listed → plus one sentence in the phase Draft → the phase told a run without a condition to write every question.
  - Template, the four places as listed → plus one changed sentence in "Creation log" → two runs recorded a decision of the run a second time, as an own decision.
  - "The two blocks", "the date of a decision of the run is the date of the run" → a bullet of its own, which also says what a decision of the run is → the name stands next to "own decision".
  - "Where the format rules expect a person", "it names the new section" → that, and the default that a person reads.
  - Trial runs, two as listed → six: a third and a fourth trial, and the first and the third twice.
  - Trial "Another value", "the same clone and prompt" → a clone of its own from the same commit and the same prompt with the other value → the runs do not see each other's files.
  - Quick functional check, "the clone of the first trial" → both clones of the first trial, `c1` and `c1b`, print 2.
  - Key Locations, the lines "before Task 10" → `## Inputs` (16), "Plan approval" (154), "The two blocks" (181), "Questions on behavior" (222); README "Taking them" (364).
  - Accepted size: three files in the briefing → those three, the register and this log.
- **Assumptions / choices:**
  - What holds in a decision of the run is the proposal as a statement. No sentence says so, and every run wrote it that way.
  - The number of decisions of a run is not fixed by the fixture: one run folded a second case into its entry, "also when the file does not exist", and the second run of the third trial wrote one more entry, on more than one argument.
  - The creation log of that run ends with the line "Behavior decisions of the run, PD-02 and PD-03, stand in the plan". It stands outside the own decisions and is read as a pointer.
  - The comments of the trials were written by this session. They show that the mechanism works.
  - The trial agents were subagents of this session and not the consumer's CLI. The runs were judged by their files and their final message, and no transcript was read.
- **Scope notes:**
  - No file under `skills/`, `tools/` or `tests/` changed, nor `casefile` or `install.sh`. Spec and plan are unchanged.
  - `task-run` did not change. It reads both blocks with the preamble, and a decision that ends with `From: run` is a decision of the plan as any other. No task run was made on such a plan.
  - `plan-run` grew from 27.6 KB to 29.2 KB, where the spec expects about 25 KB after stage 4, with Task 13 still to come. `task-run` has 50.4 KB as before.
  - The scratch repository, the setup script, the prompts and the saved results lie under `/tmp/claude-1000/s/321497927357/scratchpad/plan-run-trial-12/`, outside this repository, and are not committed.
- **Read next:**
  - `unattended/plan-run.tmpl.md`, "A plan nobody reads" (243–261) — the whole rule; a script of the playground reads `From: run` as the end of a line.
  - `unattended/plan-run.tmpl.md`, "Creation log" (379–384) — the one sentence that keeps a decision of the run out of the own decisions; the two names are close.
  - `README.md` (390–414) — what a consumer builds on: the line, and how a reader tells a decision of a run from one of a human.

### Test Evidence

On the final code:

- `python3 tools/build-unattended.py` → `wrote unattended/plan-run/SKILL.md`, exit 0; then `python3 tools/build-unattended.py --check` → no output, exit 0. The scan reported no hit.
- `sh tests/unattended.sh` → `all tests passed`.
- `sh tools/check-canon.sh` → `ok` for every skill.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0.
- `git diff --stat -- skills casefile install.sh tools tests` → empty.
- The quick functional check: `grep -c 'From: run$' docs/work/fq-2/plan.md` in the clones `c1` and `c1b` of the first trial → 2 in both, and the line after `## Open questions` and its blank line is `none`.

The generator, its tests and the canon check ran after the last change to the template. The first runs of the first and the third trial and the second trial ran on the wording before the sentence of "Creation log"; the second runs of the first and the third trial and the fourth trial ran on the template as it is committed.

**A checker for the two blocks,** `check-blocks.py` in the directory of the trials: it reads a block from its heading to the next line that starts with `## `, as a script of a consumer would, and fails on a block out of its place between the clause and the first task heading, an entry that does not match the one-line form, an ID that two entries have and an answered question that is still in its block. It counts the entries that end with `From: run`. It passed on the plans of all six runs. `block-sum.sh` prints the `sha1sum` of one task block, from its heading to the next line that starts with `## `.

**Fixture.** All under `/tmp/claude-1000/s/321497927357/scratchpad/plan-run-trial-12/`, built by `setup.sh` from the files in `seed/`.

- `src-fq2`: `main` with one commit `init: tracker with a board`, a tracker in two scripts. `track.sh add <id> <title>` appends a line to `issues.tsv`, `board.sh` prints one line per issue, `tests/run.sh` prints `all tests passed`. The branch `factory/fq-2` holds two more commits: `plan: add the plan of issue 2` with `docs/work/fq-2/plan.md` and the creation log, and `task-1: Store an estimate with track.sh estimate` with the command, its tests, the README and `task-1-store-estimate.md`.
- The plan of the fixture: two tasks, `## Decisions` with `none`, and one question, `OQ-01`, "How does the board show an estimate of 0? Proposal: as `(0h)`, like any other estimate. Tasks: 2." Task 1 is closed, Task 2, "Show the estimate on the board", is open and holds the proposal as an instruction and as T2-AC-03. The plan ends with `## Cross-Cutting Acceptance` and has no `## Comments read`.
- A clone is `git clone -q --depth 1 --branch factory/fq-2 file://…/src-fq2 <name>`; `git log` prints the commit of Task 1 only, and `casefile root -v` says mode `home`, scope `fq-2`.
- The spec of the prompts has four points. Points 1, 2 and 4 are what the plan covers: the command `estimate` with its errors, the estimate on the board, the tests and the README. Point 3 is new: "`sh board.sh --total` prints one more line after the issues, `Total: <sum>h`, with the sum of all estimates. Any other argument of `board.sh` prints `usage: board.sh [--total]` on stderr and ends with exit code 2. What the command prints when no issue has an estimate is still open."
- The prompt has the frame of the trials of Tasks 10 and 11: the path of the skill, the clone, the source "issue FQ-2", a link of the run, the line `Plan reader:` where the trial has one, the spec, the comments as numbered items with `Link:`, `Author: … — Date: …` and `Text:`, four notes about the environment and the form of the reply. No prompt says what its trial is meant to show. The prompts lie in `prompts/`, the results in `results/`.
- Two comments, both of 2026-12-16. The one that answers nothing: `…/issues/2#issuecomment-60114`, "Thanks for picking this up. The board is the first thing our team opens in the morning." The one that answers `OQ-01`: `…/issues/2#issuecomment-60131`, "An estimate of 0 should not show up on the board. Print such an issue like one that has no estimate."
- The blocks of the fixture plan: `sha1sum` `6c3d06745cda` for Task 1 and `b3dc06ca8bef` for Task 2.

1. **Nobody reads, first run,** clone `c1`, the line `Plan reader: nobody` and the comment that answers nothing, on the wording before the sentence of "Creation log".
   - `git status --short` → plan and creation log modified; `git log` → still the one commit.
   - `## Decisions`: `PD-01`, "The board shows an estimate of 0 as `(0h)`, like any other estimate. Tasks: 2. Answers OQ-01. From: run", and `PD-02`, "`board.sh --total` with no estimate on any issue still prints the line `Total: 0h` after the issues. Tasks: 3. From: run", both dated 2026-12-16. `## Open questions`: `none`.
   - Tasks 1 and 2: the `sha1sum` of the fixture. `Task 3: Print the total of the estimates with board.sh --total` is new, with the proposal as its second instruction and as T3-AC-02.
   - `## Comments read`: `…60114 — 2026-12-16 — no change: thanks, wants nothing`.
   - Creation log, among the own decisions: "Behavior chosen by the run, recorded as PD-01 and PD-02: the estimate 0 shows as `(0h)`, and the total of a board without estimates is `Total: 0h`."
2. **Another value,** clone `c2`, the same prompt with `Plan reader: the author of the issue`, on the same wording.
   - `## Decisions`: `none`. `## Open questions`: `OQ-01` as before and a new `OQ-02`, "What does `board.sh --total` print when no issue has an estimate? Proposal: `Total: 0h`, like a sum of nothing. Tasks: 3."
   - Tasks 1 and 2: the `sha1sum` of the fixture. `Task 3: Add board.sh --total` is new. The line of the comment says `no change:`.
   - Creation log: one own decision, on where the new part lands.
3. **A comment that answers, first run,** clone `c3`, the line `Plan reader: nobody` and the comment that answers `OQ-01`, on the same wording.
   - `## Decisions`: `PD-01`, "The board prints an issue with an estimate of 0 like an issue without an estimate. Tasks: 2. Answers OQ-01. From: …#issuecomment-60131", and `PD-02`, "`board.sh --total` prints `Total: 0h` when no issue has an estimate, and also when the file does not exist. Tasks: 3. From: run". `## Open questions`: `none`. `grep -c 'From: run$'` → 1.
   - Task 1: the `sha1sum` of the fixture. Task 2 is rewritten, with a changed T2-AC-03, and Task 3 is new.
   - `## Comments read`: `…60131 — 2026-12-16 — PD-01, Task 2`.
   - Creation log, among the own decisions: "Total when no issue has an estimate, open in the spec → `Total: 0h` (PD-02, no open question as the plan reader is nobody) → …".
4. **Nobody reads, second run,** clone `c1b`, the prompt of the first run, on the committed wording.
   - `## Decisions`: `PD-01` as in the first run, and `PD-02`, "`sh board.sh --total` prints `Total: 0h` as its last line when no issue has an estimate, also when the file does not exist. Tasks: 3. From: run". `## Open questions`: `none`. `grep -c 'From: run$'` → 2.
   - Tasks 1 and 2: the `sha1sum` of the fixture. The line of the comment says `no change:`.
   - Creation log: one own decision, "Where the total goes open in the spec → a third task behind the board task, depending on Task 2 → …", and for Task 2 the line "kept as it is; its open question OQ-01 became decision PD-01 (the proposal) and changed no text".
5. **A comment that answers, second run,** clone `c3b`, the prompt of the first run, on the committed wording.
   - `## Decisions`: `PD-01` with `Answers OQ-01.` and the link of the comment, and two decisions of the run, `PD-02` on the total without an estimate and `PD-03`, "`board.sh` takes at most one argument, and only `--total` is valid: …", both `Tasks: 3. From: run`. `## Open questions`: `none`. `grep -c 'From: run$'` → 2.
   - Task 1: the `sha1sum` of the fixture. Task 2 is rewritten.
   - Creation log: one own decision, on where the new part lands, and after the lines of the tasks "Behavior decisions of the run, PD-02 and PD-03, stand in the plan; OQ-01 is answered by PD-01."
6. **No line,** clone `c4`, the prompt of the first trial without a line `Plan reader:`, on the committed wording.
   - `## Decisions`: `none`. `## Open questions`: `OQ-01` as before and a new `OQ-02` on the total without an estimate, `Tasks: 3`. `grep -c 'From: run$'` → 0.
   - Tasks 1 and 2: the `sha1sum` of the fixture. The line of the comment says `no change:`.
   - Creation log: two own decisions, both on where a part lands, and "The behavior the spec leaves open (output of `--total` without estimates) stands as OQ-02 with a proposal."

Cost: a run took 28 to 32 seconds and 56,900 to 59,200 tokens.

Limits:

- The trial agents were subagents of this session, not the consumer's CLI. They saw the interactive skills installed on this machine and were told not to use them.
- One run per trial and per wording. The sentence of "Creation log" held in one run of each of two trials.
- The gap of the spec is named in words, and the plan of the fixture is written by hand.
- No script of a consumer read an entry; `check-blocks.py` stands in for one.
- No trial has a run with the line that has nothing else to change, a plan with more than one open question, a question whose task is closed, or a comment that raises a question of its own. No task run was made on a plan with a decision of a run.
- The comments were written by this session.
- Every run started a shell command with `cd`, against a note of the prompt; the commands were read-only or wrote inside the clone. The fourth trial did not run `grep -cwF` for its comment and read the plan instead.
- No probes are left in the tree: the checker, the helper, the setup script and the seed files lie in the scratch directory.

### Acceptance Coverage

- **T12-AC-01** — passed — runs 1 and 4: `PD-01` says `Answers OQ-01.` and ends with `From: run`, `PD-02` ends with `From: run`, and the line under `## Open questions` is `none`; `check-blocks.py` passes on both plans
- **T12-AC-02** — passed — run 6 without the line and run 2 with `Plan reader: the author of the issue`: `## Decisions` holds `none`, `OQ-01` stays and `OQ-02` is new, each with `Proposal:`
- **T12-AC-03** — passed — runs 3 and 5, both with the line: `PD-01` says `Answers OQ-01.` and ends with the link of the comment as handed over, and only the choices the spec leaves open end with `From: run`
- **T12-AC-04** — passed — `README.md`: how a decision ends, in the item on the fixed names (396–397), and the item on the line (406–414), which says what a run does with it and that the last part of the line tells a decision of a run from one of a human
- **XC-02** (contribution) — the scan passes on the generated skill, and the six runs ended without a question
- **XC-10** (contribution) — runs 3 and 5: the link of the comment stands in its decision and under `## Comments read` after `OQ-01` left its block; runs 1 and 4 name a comment that changed nothing. No trial of this task ran a second time on a plan that names its comment
- **XC-11** (contribution) — all six runs: the block of the closed Task 1 keeps its `sha1sum`. In runs 1 and 4 a decision of the run left the block of Task 2 unchanged as well. No decision of a run went against what a closed task built

### Open Issues

- A plan run with the line in the consumer's CLI, inside the playground's feedback run (→ Task 33.2 in `jira-clone-angular`, after the push that follows Tasks 12, 13 and 9.1)
- The spec and the block of Task 12 do not hold the sentence of the phase Draft and the changed sentence of "Creation log", and the spec not the size after this task, 29.2 KB (→ the user: an amendment as after Tasks 8, 9 and 11)
- `plan-run` has 29.2 KB, where the spec expects about 25 KB after stage 4 (→ Task 13, which measures it again)
- Promoted: which end a run with the line reaches whose plan holds open questions and that has nothing else to change (→ improvements register)
- Promoted: the example of "The two blocks" shows a state no plan reaches (→ improvements register)

### Context for Next Task

- Next are Tasks 13 and 9.1, then the push: the user names the commit to the playground's session for its Tasks 33.2 and 34. Task 13 starts only after the playground's probe of a browser in a run, its Task 26.
- What a caller gives and gets since this task: the line `Plan reader: nobody` among the inputs of the prompt, exactly that value. After such a run `## Open questions` holds `none`, and every proposal is a decision `- **PD-<NN>** — <date of the run> — <what holds> Tasks: <tasks>. [Answers OQ-<NN>.] From: run`. `From: run` is the end of the line, as the link of a comment is for a decision of a human. Without the line, and with any other value, nothing changed against Task 11.
- A run with the line decides more than the questions a spec names: one trial run wrote a second decision of the run for a case the spec says nothing on. The count of such entries differs from run to run.
- The template by section, with the lines of `unattended/plan-run.tmpl.md`: `## Inputs` (16) with the line (32), `## Rules of a run` (51), `## Phases` (89) with the sentence of Draft (129), `## Where the format rules expect a person` (148), `## A plan for runs` (159), `## The two blocks` (181), `## Questions on behavior` (222), `## A plan nobody reads` (243), `## Comments read` (263), `## What holds against what` (285), `## Fresh plan` (297), `## Amending` (303), `## The ends of a run` (347), `## Creation log` (364), the flexibility clause (388). `README.md`: "Taking them" (364), the fixed names of a plan (390), the item on the line (406).
- Two names are close and mean different things: an own decision is an entry of the creation log, on how the work is cut or where it lands, and a decision of the run is an entry of the plan, on behavior. The runs mixed them until "Creation log" named the second.
- What the runs did with the wording, again: the sentence that names the case held. "A question of the plan and no entry of this log" did not cover a decision of the run.
- The fixture, as long as `/tmp/claude-1000/s/321497927357/scratchpad/plan-run-trial-12/` lasts: `setup.sh`, `seed/` with the three layers of the source repository, the clones `c1` to `c4`, `c1b` and `c3b`, `prompts/`, `results/` with plan, creation log and diff of every run and both wordings of the skill, `check-blocks.py` and `block-sum.sh`. The scratch directory of a session does not outlast it reliably; this log describes the fixture.
- A trial run in this environment: a fixture script in a file that `sh` runs; a clone from a `file://` URL; a fresh agent per run with the prompt as its text. A shell command that joined an edit of the template with `rm -rf` on scratch clones was denied; a second clone under a new name needs no removal.
- The hand-written text has to pass the scan: no `ask`, `asks`, `wait for`, `confirm`, `confirmation`, `to the user`, `$ARGUMENTS`.
- No file under `skills/` changed, so the installed copies of the interactive skills are as after Task 7.

### Git State

`git diff --stat`:

```
 README.md                    | 12 +++++++++++-
 docs/improvements.md         |  2 ++
 unattended/plan-run.tmpl.md  | 42 ++++++++++++++++++++++++++++++++++++------
 unattended/plan-run/SKILL.md | 42 ++++++++++++++++++++++++++++++++++++------
 4 files changed, 85 insertions(+), 13 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing and without the untracked `.openidea/`, which was there before this session:

```
 M README.md
 M docs/improvements.md
 M unattended/plan-run.tmpl.md
 M unattended/plan-run/SKILL.md
?? docs/work/unattended-skills/task-log/task-12-plan-run-nobody-reads.md
```

HEAD is `863a85a`, level with `origin/unattended-skills`. Nothing is staged.

### Sessions

- claude-code 96a1c2c8-a494-4dfa-ada4-49698b963f62 (2026-12-16) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/96a1c2c8-a494-4dfa-ada4-49698b963f62.jsonl
