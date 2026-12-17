# Casefile

**AI-assisted development that `git blame` can explain.**

Casefile combines agent skills with a small Python CLI. The
skills record why a change was made; `casefile why FILE:LINE`
retrieves that record later through `git blame`.

> *casefile — the file a lawyer keeps on their own side of the desk, deliberately separate from the official record.*

Run in [native-federation/devtools](https://github.com/native-federation/devtools), a repo built with casefile:

![git blame gives a sha — casefile why prints the task log behind it](docs/assets/why.gif)

<details>
<summary>The same run as copyable text</summary>

```
$ casefile why projects/devtools-ui/src/app/app.html:7 --head 8
projects/devtools-ui/src/app/app.html:7 -> bae1956e (task-4: hide the Diagnostics tab)
tasklog: docs/work/graph-view/task-log/task-4-hide-diagnostics-tab.md (co-committed)
  ### Task

  Presentation-only nav change: the Diagnostics entry is removed from the
  panel navigation while the placeholder route stays reachable by direct
  URL (no redirect); the existing app/shell pins are extended in place and
  source comments record that the tab returns when resolution-model
  Task 10 (canonical Diagnostics) lands.

  … (177 more lines: git show bae1956e:docs/work/graph-view/task-log/task-4-hide-diagnostics-tab.md)
```

</details>

One command answered *why the Diagnostics tab is hidden* — and when it
comes back. The answer was not written for this question. It is the
task log that was committed together with the change, found via
`git blame` — [read it in full](https://github.com/native-federation/devtools/blob/main/docs/work/graph-view/task-log/task-4-hide-diagnostics-tab.md)
to see every section of a real log. Reading provenance needs no AI:
plain git and a single-file Python CLI.

Or hand the question to an agent. One real `claude -p` run in the same
repo, answer unedited:

```
$ claude -p 'Why is the Diagnostics tab hidden? Use /why on projects/devtools-ui/src/app/app.html:7'
```

<details>
<summary>The full answer — Answer · Evidence · Caveat</summary>

> **Answer:** The Diagnostics tab was deliberately removed from the panel nav in graph-view Task 4 as a presentation-only change ahead of the 2026-08-25 demo: the view behind it was still an honest placeholder, so the tab is hidden until resolution-model **Task 10 (canonical Diagnostics)** lands and restores it. The route itself was left untouched — no redirect, no guard — so the placeholder stays reachable by direct deep link at `#/diagnostics` (hash routing; a path-based `/diagnostics` URL falls back to Packages). The deferral rationale is recorded in `docs/work/resolution-model/plan.md` under "Plan amendment (2026-08-23): demo resequencing".
>
> **Evidence:** `projects/devtools-ui/src/app/app.html:7` → `bae1956e` ("task-4: hide the Diagnostics tab") → `docs/work/graph-view/task-log/task-4-hide-diagnostics-tab.md` — sections *Task* and *Key Decisions* ("Route code untouched, comment only" and "Return-note placement").
>
> **Caveat:** Task 10 still hasn't landed (current sequence on `feature/resolution-model` is Task 12 next, then 10), so the hidden state is still the intended one. A known leftover from that decision: the capture-status strip can still show a plain-text `Diagnostics` label — deliberately left untouched per your call at the time, to be reconciled when Task 10 restores the tab.

</details>

The agent read the full log, pulled the deferral rationale from the
plan, and knew what has *not* happened yet. None of that context was in
the question.

The scope is deliberately narrow. Casefile does not help write the
spec; discovery, requirements, and design happen elsewhere. It starts
where a spec already exists and owns everything after: slicing it into
commit-sized tasks that build on each other, step-by-step execution,
and the audit trail of intent behind every change.

## Every commit carries its case

Each task ends with one structured log — the intent behind the diff:
what changed and why, key decisions with the alternatives that were
rejected and why they lost, deviations from the plan, test evidence,
acceptance coverage, open issues, and context for the next task. A diff
shows what the code became; the log records why it became this and not
something else. It competes with no ticket system: it holds exactly
what is written down nowhere else, and it is linked to the commit that
made the change.

Closing a task also archives the **raw agent-session transcripts**
that produced it, listed in the log's Sessions section and stored
next to the log in the private casefile repo (in both modes), never
in the code repo. The log is the curated record. The transcript is
the raw evidence behind it, including the paths that were tried and
abandoned, kept before the agent tool expires it. Transcripts capture
everything the agent saw, client code included. Whether archiving
them is appropriate for a given engagement is a contract question
the operator answers, not the tool: pass `--no-session` to
`casefile link` (or skip `casefile archive`) and the transcripts
stay out.

| | **Home mode** | **Casefile mode** |
|---|---|---|
| Artifacts live | `docs/work/<scope>/` inside the repo | a private casefile repo outside it |
| Commit ↔ log link | log committed next to the code; a split series carries it in its first commit, later commits resolve by their `task-N:` subject | git notes (never pushed to origin), one per commit |
| For | your own projects | client repos that must stay clean — zero committed footprint |

In casefile mode the commit ↔ log link lives in **local git notes**:
the client repo never sees the logs *or* the notes ref; `casefile
link` pushes its notes backup into the private casefile only. On the
operator's machine it looks like this
([native-federation-website](https://github.com/native-federation/native-federation-website)
is developed in casefile mode):

```
$ git log -1 --show-notes --format=short 4bf926e
commit 4bf926eb9a768d08ec2f12276b4b8800bbf824a7
Author: Lutz Leonhardt <kontakt@lutzleonhardt.de>

    feat: link the published Chrome Web Store listing

Notes:
    tasklog: native-federation/native-federation-website/work/webstore-link/task-log/feat-add-link-to-store.md
```

The [same commit on GitHub](https://github.com/native-federation/native-federation-website/commit/4bf926eb9a768d08ec2f12276b4b8800bbf824a7)
shows no note, and the repo carries no work directory at all. Unlike
the demo at the top, this one is deliberately *not* reproducible from
a clone: the provenance never left the operator's machine. Three edge
cases to know:

- **A fresh clone has no notes.** Notes do not travel with
  `git clone`; the links are still safe — every `casefile link`
  backs the notes ref up into the casefile repo, `casefile doctor`
  flags the gap after a re-clone, `casefile restore` brings them back.
- **The casefile repo itself has no remote.** `casefile link` backs
  the notes ref up *into* the local casefile repo; pushing that repo
  somewhere safe is the operator's responsibility.
- **Squash merges need a new link in casefile mode.** After a pull or
  merge request is squash-merged, stay on the original feature branch
  and run `/finalize-squash <sha>`.
  The skill writes a summary with an index of the scope's logs, links
  it to the supplied squash commit, and backs up the note. Server-side
  rebase merges also mint new commits and are not covered by this
  workflow. Merge commits and fast-forwards retain the original SHAs
  and their links. In home mode, task-log files included in the squash
  remain available through the co-committed channel.

## Tasks build on the record

The second half of the system is the loop that writes those logs. A
spec is sliced into isolated, commit-sized tasks, and each task is
briefed from a small context: its own plan block (not the sibling
tasks, not the spec) plus the predecessor's log and a bounded
relevance search across older logs and git history. The context
window is spent on the task at hand; everything else stays
retrievable through the record.

```mermaid
flowchart LR
    P["/plan\nspec → sized tasks"] --> S["/start-task N\nbriefing, wait for approval"]
    S --> I["implement + verify"]
    I --> W["/wrap-up N\nstructured task log"]
    W --> R["/review\nguided review brief"]
    R --> C["/commit N  ·  /commit-split N\ncode + log, staged from the log"]
    C -. "git notes: commit ↔ log" .-> W
    W -. "task N+1 starts from this log" .-> S
```

The loop is not bound to one session — or one agent. `/wrap-up N` is
safe to run repeatedly before the commit: when the log already exists,
the new session's findings are merged into it under session markers:
decisions and evidence accumulate, acceptance coverage upgrades,
resolved issues drop out. A task that outgrows its session is handed
off through its own log: a fresh session rebuilds the context from it,
continues, and wraps up again. The same merge joins the wrap-ups of
different agents on one task into a single log, and absorbs `/review`
findings before `/commit N` runs.

A task lands as one commit by default. When its change set reads
better as a short series, `/commit-split N` cuts it into slices by
intent in dependency order — the refactoring that prepares a change
and the change itself usually touch the same files and land as two
slices — each labelled mechanical or behavioral and each verified
green on its own, with the log in the first commit. The task keeps
one plan block, one log and one acceptance set; only the history gets
finer. Review fixes made after the split are folded into the slice
that owns the lines they touch, before anything is pushed.

Not everything grows from a plan. A sporadic bugfix or chore, one
commit with no task number, gets the same provenance through the fix
lane: `/wrap-up fix-<slug>` (or `chore-…`, `docs-…`) writes a slimmed
log with a **Root Cause** section in place of acceptance coverage, and
`/commit fix` links it like any task. Trivial diffs without a
diagnosis need no log. The test is whether someone will plausibly ask
in six months why this line is the way it is.

Anthropic's [AI-Native SDLC playbook](https://claude.com/blog/the-ai-native-sdlc-playbook)
chains versioned artifacts forward (intent, spec, plan, diff, review
findings) and keeps standing knowledge in a short `CLAUDE.md`.
Casefile adds the layer both leave out: the decision history. `CLAUDE.md`
holds state, not the reasons; the playbook's artifacts trace a feature
forward, but nothing routes from a line of code back to the decision
behind it, or hands one task's discoveries to the next. One log per
task, linked to its commit, does both.

## One task, as it actually runs

The diagram hides the rhythm that makes the log worth writing: the
log is written *before* the review, because it is the reviewer's
briefing. Nothing is committed until the end; the unstaged working
tree is the review surface.

1. `/start-task N` — read the briefing, approve it, then let the
   session implement and verify.
2. `/wrap-up N` right away — intent, decisions and plan deviations
   are recorded while they are fresh.
3. Review in parallel, in other sessions or with another agent (the
   kit installs its skills for Codex as well): `/review quick` reads
   the diff *and* the log, so it checks the code against its stated
   intent, not only against itself. Add the project's other gates
   here — a code-health tool, a full test run.
4. Hand the findings back to the implementing session: weigh them,
   fix what deserves fixing, decline the rest with a reason. The
   author reads along and asks their own questions in the same
   session.
5. `/wrap-up N` again — the merge records findings, fixes and
   declined proposals in the one log.
6. `/commit N`, or `/commit-split N` when the task reads better as a
   short series of commits.

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/lutzleonhardt/casefile/main/install.sh | sh
casefile skills install
```

The first line installs the `casefile` CLI (single-file Python, stdlib
only) to `~/.local/bin` and nothing else. The second step is separate
on purpose: it writes the kit's skills for the agents it finds, Claude
Code (`~/.claude/skills/`) and Codex (`~/.codex/skills/`), overwriting
the bundled names. Read both before running them. Re-running either is
the update.

## First five minutes

After the install, this is the loop, once per task. Commands use Claude
Code's `/skill` syntax; in Codex, invoke the same skills as `$plan`,
`$wrap-up`, and so on.

<details>
<summary>Home mode — your own repo</summary>

Write a short spec (`docs/specs/feature.md`), then in Claude Code:
`/plan docs/specs/feature.md` → approve the task list →
`/start-task 1` → approve the briefing, let it implement →
`/wrap-up 1` → `/review` → `/commit 1`. The plan and log land in
`docs/work/<scope>/` (scope derived from the branch), committed next
to the code. From then on, `casefile why <file>:<line>` answers from
the log. Only the session transcripts go to the casefile, under a
project folder derived from the `origin` remote; `casefile root -v`
prints that folder as `archive`.

`/review` defaults to a quick per-task triage; `/review full` is the
deeper pre-PR pass, `/review coverage` maps a large diff into an
ordered walkthrough. It reads best from a session that did not write
the code: run it in a fresh agent session and hand the findings back
to the implementing session to assess and, where you approve, fix.

</details>

<details>
<summary>Casefile mode — a client repo</summary>

Once per repo: `casefile enable <client>/<project>` — creates the
private casefile repo at `~/casefile` if needed; config lives in
`.git/config`, never committed. The task loop is identical; `/commit`
ends with `casefile link`, which attaches the git note, commits the
casefile repo, and backs up the notes ref. `casefile doctor` checks
the setup; `casefile disable` turns it off.

**After a pull request (PR) or merge request (MR) is squash-merged,
run `/finalize-squash` once for the completed scope.** Keep the original
local feature branch checked out and pass the hash of the resulting
squash commit on the target branch, such as `main` or `develop`:

```text
/finalize-squash <squash-commit-hash>
```

In Codex, use `$finalize-squash <squash-commit-hash>`. Keep the local
feature branch until finalization succeeds; it identifies the scope.

This one invocation reads the scope's logs and planning, writes
`task-log/squash-<full-sha>.md`, and links it to the supplied commit
through a Git Note with a backup in the private casefile. The agent
runs the CLI steps for you. No GitHub, GitLab, or Azure DevOps
integration is required; only the resulting commit hash is needed.
Existing task logs and session archives stay in their original scope.
Home mode does not need this step: task-log files included in the
squash remain in the source repository.

</details>

## The skills

| Skill | Job |
|---|---|
| `/plan` | Slice a spec into right-sized, testable tasks; key locations verified against the code; writes only after approval. |
| `/start-task N` | Brief the task from the plan block, the predecessor log, and bounded history — then wait for approval. |
| `/wrap-up N` | Write or extend the task log; merges across sessions; records plan deviations; fix lane for unplanned work; handles BLOCKED with a re-plan. |
| `/review` | Guided review brief — quick per task, full before a PR, coverage for large diffs. Cross-checks the log's claims. |
| `/commit N` | Stage code + log from the log's own record, show the plan, commit after confirmation; casefile mode links via git notes. |
| `/commit-split N` | Optional alternative to `/commit`: land the task as a short series of atomic commits cut by intent in dependency order, each verified green on its own; log in the first commit; later fixes fold into the slice that owns the lines. |
| `/finalize-squash SHA` | Casefile mode: run after a PR/MR squash merge, from the original feature branch. Writes a summary with a log index, links the document to the supplied squash commit, and backs up the Git Note. |
| `/why FILE:LINE` | The demo above, as a skill: blame → commit → log → answer, with the evidence chain cited. |

## Unattended skills

The skills above assume a person in the session: they brief, wait for
approval and hand decisions back. A run without a person, such as an
agent started by a CI workflow, needs the same rules without the
waiting. Those variants live in `unattended/`:

| Skill | Job |
|---|---|
| `plan-run` | Plan the spec from the prompt, and the comments on the work where a caller hands them over: writes `plan.md` and a creation log with the run's own decisions. Above its first task the plan holds the blocks `Decisions` and `Open questions`, what a comment decided and every question on behavior with the answer the run proposes, and at its end it names every comment it read. Presents no draft and does not commit. |
| `task-run` | Execute one task of the plan in six phases: Brief writes the briefing into the task log before the first code change, Implement makes the change, Log adds the result and the run's own decisions, Review has a reviewer read the change and fixes the findings that a fixed table sorts as to fix, Quality has a quality helper measure the change and fixes or accepts what the change made, Commit lands code and log as one commit `task-<N>:`. |
| `task-review` | Review the uncommitted change of a task: a reviewer, a helper with a fresh context, reads the change and its log and writes a findings file, with a place, a claim, a trigger and four ratings per finding. It changes no file of the repository. |
| `task-quality` | Measure the uncommitted change of a task: a quality helper, a helper with a fresh context, has the quality tool of the repository measure each source file of the change, classes every finding as `introduced`, `worsened` or `existed` by a second measurement of the file at its base, and writes a quality file. It changes no file of the repository. |

A caller may place steps of its own between two phases of `task-run`,
such as its gate between Implement and Log. Two steps inside the phase
Review are the caller's as well: the start of the reviewer, and the
gate after a round of corrections. The phase Quality has the same two:
the start of the quality helper, and the gate after the fixes.

A task run that cannot finish its task stops, and `task-run` lists
every stop in one place. A stopped run makes no commit and stages
nothing, so the commit `task-<N>:` on the work branch tells a caller
whether the task is closed. The run writes one report: the reason, the
evidence, and a proposal. The report goes to the channel the caller
names for it, such as a comment tool, and it is the final message
where the caller names none. Where a changed plan lets the task
finish, the proposal holds complete task blocks inside one fenced code
block, which can be put into the plan as they stand. A stop after the
briefing also leaves the task log untracked, with `outcome: blocked`
and the report under `### Blocked`. A review that leaves no findings
file is such a stop: no run commits a change whose review it cannot
read. So is a quality tool that cannot be called: the quality file
then ends with `tool: failed`, and no run commits a change that its
caller wanted measured and that nothing measured.

- **Generated.** Each skill is rendered from
  `unattended/<name>.tmpl.md`: the template states the procedure of a
  run by hand and includes the rules it shares with the interactive
  skill. In a source skill, the shared block ends at the line that
  starts with `<!-- shared-block-end`; that comment names where the
  block starts. Keep the block free of wording that waits for a person.
- **Regenerate and check.** After a change to a template or a source
  skill:

  ```sh
  python3 tools/build-unattended.py          # writes unattended/<name>/SKILL.md
  python3 tools/build-unattended.py --check  # exits with 1 on drift; CI runs it
  ```

  The generator also fails when a rendered skill contains a phrase
  that waits for a person.
- **Not installed.** `casefile skills install` copies the interactive
  skills only.
- **Taking them.** What a consumer relies on:
  - A skill is `unattended/<name>/SKILL.md` at a full commit. gh-aw
    takes it as
    `lutzleonhardt/casefile/unattended/<name>/SKILL.md@<commit>`; the
    suffix names the exact path, because the skill does not lie under
    a `skills/` directory.
  - The CLI is the single file `casefile` of the same commit, on the
    `PATH` of the run. All kit skills of one workflow name that
    commit, and an update moves skills and CLI together.
  - Installers rewrite the front matter, so only the body of a skill
    is stable.
  - `plan-run` takes the comments on the work as an input. The caller
    reads them, filters them and hands them over in the prompt, oldest
    first: per comment its link and its text, its author and its date
    where it has them, for a comment on a line of a change the path
    and the line, and the excerpt of the diff where it has one, and
    for a reply the link of the comment it answers. It may hand over
    all of them on every run, and the plan tells which are new. A
    comment without a link stops the run.
  - A plan holds the link of a comment as handed over, character for
    character, under `## Comments read` at its end, also for a comment
    that changed nothing. So a caller finds a named comment by its
    link in the text of `plan.md`; the run looks for it as a whole
    word, `grep -cwF`, so that a link which is the start of a longer
    one does not count as named. A run with nothing to change writes
    no file.
  - Fixed names in a plan of `plan-run`: the two headings
    `## Decisions` and `## Open questions` above the first `## Task`
    heading, each with its entries or the one line `none`. An entry is
    one line. Its head is `- **PD-<NN>** — ` for a decision and
    `- **OQ-<NN>** — ` for a question, and a replaced decision has
    `(replaced by PD-<MM>)` behind its ID. A decision ends with
    `From:` and the link of its comment as handed over, or with
    `From: run` where the run decided. A question
    names `Proposal:` with the answer the run proposes, and both name
    `Tasks:`. The line of a comment under `## Comments read` names the
    IDs of its entries next to its tasks.
  - A question on behavior is asked at the plan and not left to a
    task: the task blocks are written on the proposals, so whoever
    starts the tasks accepts them. A recorded decision holds against a
    later edit of the spec; a comment changes it, and such an edit
    does not.
  - A caller whose tasks start without a person reading the plan
    first gives `plan-run` the line `Plan reader: nobody` in the
    prompt. The run then decides every question itself: each proposal
    becomes an entry of `## Decisions`, the questions the plan held
    included, and `## Open questions` holds `none`. Such a decision of
    a run ends with `From: run`, and one of a human ends with the link
    of a comment, so the last part of the line tells them apart. A
    decision that ends with the link of a comment holds what that
    comment settles, and what a run chose beyond it is an entry of its
    own. Without the line, or with another value in it, the questions
    stay open.
  - Every task block that `plan-run` writes has a line that starts
    with `**Visual check** — `, after the quick functional check. It
    has two forms. A task that changes what a user sees names where
    to go in the application and what is to be seen there, separated
    by a colon: a route as its path, without a host and a port, and
    one state per line. Where the application does not start in that
    state, the line names the input that brings it. Any other task
    has `none`. No kit skill executes the line by itself: the look
    and a picture of the change are the caller's, and without a step
    of its caller a task run starts no application and no browser
    for the line. A caller may place a step for the check between
    the phases Implement and Log of a task run, and the log then
    holds one line on it under `Test Evidence`. A block from before
    this rule has no such line.
  - The findings file is the contract between a reviewer and a run:
    the reviewer writes it to a path the caller names, outside the
    working tree, and its last line is the number of its findings.
  - `task-run` names the skill `task-review`, so a workflow takes both
    at one commit. The caller names the path of the findings file and
    says how a reviewer is started.
  - The quality file is the contract between a quality helper and a
    run: the helper writes it to a path the caller names, outside the
    working tree, and its last line is the number of its findings, or
    `tool: failed` where the tool could not be called.
  - `task-quality` calls one tool, `code-health`, with the input
    `path`, one file. The repository defines the tool for its runs,
    and the tool holds the credential. A repository with another
    quality tool brings a skill of its own that writes the same file.
  - `task-run` names no quality skill, no tool and no vendor, so a
    workflow that wants the kit's lists `task-quality` at the same
    commit. The caller names the quality skill, the path of the
    quality file and a scratch directory, and says how a quality
    helper is started. A caller that names none gets a run without a
    measurement, whose log says so.
  - Fixed names, for a caller and for a later reader of a task log:
    the phases Brief, Implement, Log, Review, Quality and Commit; in a
    task log the field `gate`, the section `### Own decisions`, the
    section `### Review findings` with the states `fixed`, `declined`
    and `open` of a finding, and the sections `### Quality result` and
    `### Quality findings` with the states `fixed`, `accepted` and
    `registered`.
  - The repository stays readable without credentials, and a pinned
    commit stays reachable from a branch.
  - A task run does not run `casefile check`. A repository with checks
    under `docs/checks` runs them in the gate of its caller, and a
    gate of the caller is the verification of a task run.

## Evidence

devtools is developed with casefile in home mode, in the open: browse
the [task logs](https://github.com/native-federation/devtools/tree/main/docs/work/resolution-model/task-log)
or a [single commit](https://github.com/native-federation/devtools/commit/76eca17)
carrying code, design doc, and log together. The demo at the top is
reproducible: clone devtools, install casefile, run the command.

## Status

A reference setup, extracted from daily use — not a framework looking
for users. Read the skills, adapt them, keep what earns its place.
Issues and discussion welcome; roadmap promises not included.

Built by [Lutz Leonhardt](https://lutzleonhardt.de/). MIT.
