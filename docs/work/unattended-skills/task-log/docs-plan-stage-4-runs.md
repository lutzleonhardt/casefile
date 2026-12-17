# docs-plan-stage-4-runs

### Task

Extended spec and plan by Task 12.1 from the records of the playground's runs on stage 4: one rule and one example of `plan-run`, carried by decision 57 of the spec.

### Status

DONE

Spec and plan are amended and the register has one more entry. Nothing is built: the templates, the generated skills, the files under `skills/` and the README are unchanged. Until Task 12.1 lands, a plan run may write its own choice on what a comment leaves open into the decision of that comment. Task 12.1 starts only when the record of the playground's Task 34 is there. No independent review has been performed. Nothing is committed.

### Root Cause

The plan ended with Tasks 13 and 9.1. Three records for the kit had come in since, and the kit had taken in none of them:

- The user pasted the report of the playground's Task 33.2, the feedback runs on the pin `8d5f4c4`, and wanted to know whether the kit changes for it.
- Reading for the amendment showed the parts for the kit in the logs of the playground's Tasks 29, the sixth test point, and 32, both on the pin `863a85a`. The spec still said "No run has read a comment."

All three hold one finding. `plan-run` defines a question on behavior as a choice that neither the spec nor a comment nor the plan settles, and "A plan nobody reads" turns "a question the run would write" into a decision that ends with `From: run`. Nothing holds the entry of a comment to what the comment says. So three of six runs took such a choice as part of working the comment in: one wrote it into a task block, two into the decision of the comment. The playground's description of a pull request then lists a choice of a run under "Decided in comments".

### Files Modified

- `docs/specs/unattended-skills.md` (modified) — the status line; decision 57 with what stays unchanged and why; in "`plan-run`" the example and one bullet of the two blocks and one clause of the plan nobody reads; one sentence of the item on `Plan reader: nobody` under "What a consumer relies on"; under "Stages and checkpoint" the sixth test and the runs on the second pin; the measured sizes; one follow-up outside the kit; the open point on stage 4 rewritten, one sentence added to the one on the number of questions, a new one on the size of `plan-run`
- `docs/work/unattended-skills/plan.md` (modified) — preamble: Task 12.1, its records and the push after it; the new block of Task 12.1 between Tasks 12 and 13; `Touches` of XC-02, XC-10 and XC-11. Every other block is unchanged
- `docs/improvements.md` (modified) — one new entry, on the line `End of this run:`
- `docs/work/unattended-skills/task-log/docs-plan-stage-4-runs.md` (new) — this log

### Files Read (Context Only)

- `unattended/plan-run.tmpl.md` — in full; `unattended/task-run.tmpl.md` (480–496), the bullet on a line `Visual check`
- `docs/specs/unattended-skills.md` (1–177, 352–443, 836–976); the sections on `task-run`, `task-review`, `task-quality` and the inventory were not read
- `docs/work/unattended-skills/plan.md` (1–31), the blocks of Tasks 9.1, 12 and 13 and the cross-cutting section; `docs/improvements.md` — in full
- `docs/work/unattended-skills/task-log/docs-plan-fourth-test-point.md` — in full, the model of this log; of the logs of Tasks 9.1, 12 and 13 "Context for Next Task"; the logs of Tasks 10 to 13 by `grep`
- `README.md` (386–420)
- The size of `plan-run` and `task-run` at each commit that changed them, by `git show <commit>:<path> | wc`
- `jira-clone-angular`, working tree at `4fc7fd1`, under `docs/work/master/task-log/`:
  - `task-33.2-feedback-run-in-implement-workflow.md` — in full
  - `task-29-plan-run-reads-issue-comments.md` — Status, line 136 and 238–284, the part for the kit
  - `task-32-plan-run-reads-pull-request-comments.md` — Status and 257–275, the part for the kit
  - the logs of Tasks 30, 31 and 33.1 by `grep` for the kit
  - `docs/work/master/plan.md` — the headings of Tasks 34 to 35

### Key Decisions

Decided by the user, on 2026-12-17:

- **The finding gets one rule and a changed example, and nothing else of the records gets text.** The session recommended it, and the user's yes took it as Task 12.1.
- **The skills are not to get fatter and more complicated.** The user's words: "Wir müssen auch langsam aufpassen, dass die Skills nicht zu fett und kompliziert werden." `plan-run` grew from 15.7 KB to 30.2 KB and `task-run` from 24.4 KB to 50.9 KB. `plan-run` is 5 KB above what the spec expected after stage 4; `task-run` meets its 51 KB there, after it had ended each earlier stage above its figure.
- **Task 12.1 is built after the record of the playground's Task 34,** as one task with what that record shows, so that the playground moves its pin once.

Decided while writing the amendment:

- **Three records, not one.** The user pointed to Task 33.2. The parts for the kit of Tasks 29 and 32 were found while reading, and the session sorted their items without a further yes: decision 57 lists each as not changed, with its reason.
- **The block is written now and carries a start condition,** as the block of Task 13 did for the playground's probe of a browser. The user works with a fresh session per step, so a task that exists only in a conversation would be lost. Not taken: writing the block when the record of Task 34 is there.
- **The two sentences stand at the bullet on a new comment in "The two blocks",** the place a run reads when it writes an entry. The definition in "Questions on behavior" already covers the case and stays as it is.
- **The example is a state a plan can reach,** which closes the register entry of Task 12: a comment answered `OQ-01`, a run with the line wrote `PD-02` and `PD-03`, a later run with a reader wrote `OQ-02`. `PD-02` has a link of its own, `…#discussion_r457`, so the example of `## Comments read` stays as it is. A first draft changed that example as well and added a sentence on the IDs of a comment; both were taken back, because no consumer reads them.
- **T12.1-AC-05 holds the size:** the rendered skill differs by the two sentences and the example, and by nothing else.
- **A third trial, a comment without a gap.** The rule adds entries, and the line between what a comment settles and what a run adds is a judgment. The trial shows whether every comment now gets two entries.
- **The line `End of this run:` stays.** No real run wrote it and every run ended right, so it is a candidate for a cut and no finding. A cut needs a trial of a run with nothing to change; the register has the entry.
- **A pass that cuts `plan-run` is proposed and not decided.** The session proposed three working rules: a finding changes an example or a standing sentence before it adds a rule; a register entry becomes work only when a real run shows damage; one pass cuts `plan-run` after the playground's Task 35. The user's yes was for Task 12.1. The spec names the pass under "Open points" as proposed.
- **The open point "Stage 4 before its first real runs" is rewritten,** not extended: what the three records show moved out of "untried".
- **No new cross-cutting item.** Task 12.1 contributes to XC-02, XC-10 and XC-11, as Task 12 does.
- **No runtime model in this log.** The change is planned, not built.

No correction is recorded: no review took place, and the user corrected nothing. The session corrected two statements of its own first answer, which it had judged from the record of Task 33.2 alone:

- "No run has shown the finding with a reader." Two runs of the sixth test point had.
- "'Decisions to confirm' says `none`." That line is of the description of the fixture; for pull request 57 the record says only that the choice stands under "Decided in comments".

Both are of the kind the log `docs-plan-fourth-test-point` records with `no check`: a judgment about which sources a diagnosis reads.

### Review Focus

- **Behavior claims:**
  - The plan has the block of Task 12.1 between Tasks 12 and 13, with a start condition on the record of the playground's Task 34, and every other block is unchanged.
  - By decision 57 and the block, an entry with the link of a comment says what the comment settles, and a choice on behavior the comment leaves open is an entry of its own: a question, or with `Plan reader: nobody` a decision that ends with `From: run`.
  - Nothing is built: the generator's check passes on the unchanged templates.
- **Plan deviations:** No plan (fix lane). The change is the amendment that the preamble calls for after a test point.
- **Assumptions / choices:**
  - The logs of the playground's Tasks 29 and 32 were read in parts, Status and the part for the kit. The plans those runs wrote, on `factory/fq-65` and `factory/fq-55`, were not read.
  - That the plan run of Task 32 ran on the pin `863a85a` is an inference: its log names the skill at that commit, and the pin moved with Task 33.2.
  - "Six plan runs read a new comment of a human" is counted from the three records: two of Task 29, one of Task 32, three of Task 33.2.
  - The two sentences are the session's words. No agent has read them, and where a run draws the line between a comment and its own choice is unknown.
  - That the example is reachable is argued from the rules, not shown by a run.
- **Scope notes:**
  - The spec gains a follow-up for the playground's Task 35 that no session there has seen.
  - The register gains an entry that this amendment does not plan.
  - Nothing under `unattended/`, `skills/` or `tools/` changed, nor `README.md`.
- **Read next:**
  - `docs/work/unattended-skills/plan.md`, the block of Task 12.1, instruction 1 — the two sentences and the example a run will read.
  - `docs/specs/unattended-skills.md`, decision 57, the two "Not changed" items — what the three records showed and the kit leaves as it is.
  - `docs/specs/unattended-skills.md`, "Open points", "The size of `plan-run`" — the pass that is proposed and not decided.

### Test Evidence

On the final text of spec, plan and register, on 2026-12-17.

- `python3 tools/build-unattended.py --check` → no output, exit 0. No template changed, so the generated skills are those of `8d5f4c4`.
- `sh tests/unattended.sh` → `all tests passed`, exit 0.
- `sh tools/check-canon.sh` → `ok` for each skill, exit 0.
- `casefile check` → `no checks in …/docs/checks`, exit 0.
- `git diff --check` → no output, exit 0.
- `grep -n '^## Task' docs/work/unattended-skills/plan.md` → Task 12 (1599), Task 12.1 (1653), Task 13 (1730), in this order.
- `git diff -U0 docs/work/unattended-skills/plan.md | grep '^@@'` → five hunks: at the lines 7 and 9 (preamble), after 1652 (the new block) and at the old lines 1711 and 1719–1720 (the cross-cutting items). No block of another task holds a hunk.
- The preamble has 31 lines before the first task heading, as before.
- `grep -c` for each of T12.1-AC-01 to T12.1-AC-05 as an entry → 1 each. `grep -c '^57\. '` on the spec → 1.
- The key locations of the block were resolved by `grep -n` and `sed -n`: in `unattended/plan-run.tmpl.md` the phase Draft (111) with "Settle for each new comment" (132), `## The two blocks` (197) with the fence of its example (202, 211) and the bullet on a new comment (234), `## Questions on behavior` (238), `## A plan nobody reads` (259), `## Comments read` (279); in `README.md` `## Unattended skills` (310), "Taking them" (364) and the item on the line (406); the entry of `docs/improvements.md` (40).
- `git diff --cached --quiet` → nothing staged.
- The function `scan` of `tools/build-unattended.py`, called on instruction 1 of the block with its two sentences and the example → no hit. The import left `tools/__pycache__/`, which is removed.
- No other probe was used.

Not tested: nothing of Task 12.1 is built, so no trial run was made.

### Open Issues

- The record of the playground's Task 34 is still to come; the block of Task 12.1 is checked against it before the task starts (→ Task 12.1)
- Whether the two sentences keep a run's choice out of the decision of a comment, and whether a comment without a gap stays one entry, shows only in runs (→ Task 12.1, then the playground's Task 35)
- The pass that cuts `plan-run`, and the two working rules next to it, are proposed and not decided (→ the user; the spec names the pass under "Open points")
- Promoted: decide in that pass whether the line `End of this run:` stays (→ improvements register)
- Three register entries point at the plans of the sixth test point, which has run: a cap on the questions of a plan, when a choice counts as settled, and the comments as an input. No session has read those plans for them (→ improvements register, the entries exist)
- `main` is at `f4a26f0` and not fast-forwarded, though the sixth test point ran on `863a85a` and the plan states the fast-forward after each test point as the rule (→ the user)

### Context for Next Task

- Next: when the record of the playground's Task 34 is there, read its part for the kit, check the block of Task 12.1 against it, amend spec and block where it calls for a change, then `/start-task 12.1`. After the task the user pushes and names the commit to the playground's session for its Task 35.
- Where the records for the kit lie: a part headed "What the run(s) show, for the kit" in a task log under `docs/work/master/task-log/` in `jira-clone-angular`. `grep -n 'for the kit'` over that directory lists them. Those of Tasks 29 and 32 had not been taken in before this session.
- The template is unchanged since `e435f6c`: `## Inputs` (16), `## Rules of a run` (51), `## Phases` (89), `## A plan for runs` (159), `## The two blocks` (197), `## Questions on behavior` (238), `## A plan nobody reads` (259), `## Comments read` (279), `## What holds against what` (301), `## Amending` (319), `## The ends of a run` (363), `## Creation log` (380).
- The spec holds the two sentences and the example in "`plan-run`"; the block of Task 12.1 repeats them, because a task session does not load the spec.
- What the consumer does with the form: the playground's closing skill lists a decision that ends with a link under "Decided in comments" and one that ends with `From: run` under "Decisions to confirm". Its T33.2-AC-05 is open until a feedback run writes such an entry.
- Sizes before Task 12.1: `plan-run` 30.2 KB, `task-run` 50.9 KB.
- The lessons on wording still hold: a rule written as a condition was skipped and held as a step with an output; the sentence that names the case held.

### Git State

`git diff --stat`:

```
 docs/improvements.md                |  1 +
 docs/specs/unattended-skills.md     | 41 ++++++++++++-----
 docs/work/unattended-skills/plan.md | 87 ++++++++++++++++++++++++++++++++++---
 3 files changed, 114 insertions(+), 15 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing and without the untracked `.openidea/`, which was there before this session:

```
 M docs/improvements.md
 M docs/specs/unattended-skills.md
 M docs/work/unattended-skills/plan.md
?? docs/work/unattended-skills/task-log/docs-plan-stage-4-runs.md
```

HEAD is `8d5f4c4`, level with `origin/unattended-skills`; `main` is at `f4a26f0`. Nothing is staged.

### Sessions

- claude-code 0134d3a4-8691-4788-9230-846db92e1aff (2026-12-17) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/0134d3a4-8691-4788-9230-846db92e1aff.jsonl
