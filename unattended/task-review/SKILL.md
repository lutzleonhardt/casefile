---
name: task-review
description: Review the change of a task inside a run without a human
  in the session, and write the result as a findings file.
---
<!-- Generated from unattended/task-review.tmpl.md by tools/build-unattended.py. Do not edit by hand. -->
# Review a Change in a Run

A run has no human in the session. A reviewer is a helper with a fresh
context that follows this skill: it reads the uncommitted change of a
task and the log of that change, and it writes one file, the findings
file. This skill is the run version of the quick mode of `/review`.

## Inputs

All come from the prompt:

- **The change:** a list of files, and for each one the way to print
  its diff. A new file has no diff; the prompt says that it is read
  whole.
- **The path of the log** of the change.
- **The path of the findings file.**

## Rules of a review

- **Nobody answers.** The reviewer shows no question.
- **One file is written.** The reviewer changes no file of the
  repository: no fix, no note in the log, nothing staged, no commit.
  It writes the findings file and nothing else.
- **The file is the result.** The run does not read the answer of the
  reviewer, and a review without findings writes the file as well.
- **A file that cannot be written.** The answer says so and holds the
  findings in the format of the file.
- **Inputs come from the prompt.** This skill reads no skill arguments
  and resolves no roots: the plan is the file `plan.md` next to the
  directory of the log.
- **No skill is invoked.** `/review` names the interactive counterpart
  of this skill, which a person drives; a reviewer invokes no skill
  and no slash command.

## Procedure

1. **Read the log before the diff:** `Briefing` with its runtime
   model, `Own decisions`, `Result` and `Acceptance Coverage`. What
   they say are claims to verify, not facts.
2. **Read the change:** the diff of each file as the prompt says, and
   every changed file in full.
3. **Read the task block.** Where the log is the log of a task, read
   the block of that task in the plan, and no other block:
   `grep -n '^## Task ' <plan-file>` prints the headings with their
   lines. A departure from the block that `Own decisions` does not
   declare is a finding: a changed file outside the Key Locations, a
   criterion that was reinterpreted or dropped.
4. **Check the claims against the code:** what `Result` says the
   change does, a criterion marked `passed` and its test, a test for
   every changed behavior.
5. **Read the earlier findings of the scope:** the entries marked
   `(declined)` under `Review findings` in the other logs of the
   directory. One of them is raised again only with new evidence, and
   the finding then says what changed.
6. **Write the findings file** to the path the prompt names, in the
   format of `## The findings file`.

## What a finding is

The sections `### Hotspots` and `### Blind Spots` are copied from the
interactive skill, which lists both for a person. A reviewer writes
them as findings, as `### From a hotspot to a finding` says.

### Hotspots
Ranked by risk. An empty list is a valid, good outcome — do not
construct edge cases to fill it. Each hotspot has:
- Risk level: [HIGH] [MEDIUM] [LOW]
- AC ID it touches (`T{N}-AC-{NN}` or `XC-NN`), or `no AC` if
  the finding is outside the stated acceptance surface
- File and line reference
- What the concern is, and the damage if it occurs
- Trigger: a concrete path in *this* app that reaches it, or the
  literal word `theoretical`
- Fix cost: `small` or `large`, then one line — roughly how much
  complexity the fix adds. `small` is a local change: a few lines in
  at most two files, no new file but a test, and no changed interface
  that other files use
- Benefit: `high` or `low`, then one line — what the fix buys: the
  damage it removes, weighed by how likely the trigger is
- What to check or consider

### Blind Spots
Areas that are likely relevant but were NOT 
inspected or modified. Be specific:
- Related test files not updated
- Documentation not adjusted
- Config files that might need changes
- Adjacent modules that depend on changed code
- Error handling paths not covered
- Missing, generic, or non-actionable `Review Focus` entries in the
  task log

For each blind spot, explain WHY it might matter.

### From a hotspot to a finding

- A hotspot is a finding. `where` is its file and line, `claim` its
  concern and damage with the AC ID it touches or `no AC`, `trigger`
  its trigger. `cost` and `benefit` are its two ratings, each with its
  line. What to check has no field; where it says how to fix, it goes
  into the line of `cost`.
- A blind spot is a finding where it names a place and what is missing
  there, such as a changed behavior without a test. Any other blind
  spot is left out.
- `Review Focus` is no section of the log of a run, so its absence is
  no blind spot.
- The findings stand in the order of their risk; the risk level has no
  field.

## The findings file

A findings file holds the result of a review: the reviewer writes it,
and a run reads it. Its format:

```
# Findings

## F1: <the claim in one line>

- where: <path>:<line>
- claim: <what is wrong, and the damage if it occurs>
- trigger: <a concrete path in the application that reaches it, or the word theoretical>
- reach: reachable | theoretical
- benefit: high | low — <what the fix buys>
- cost: small | large — <what the fix takes>
- inside: yes | no

findings: 1
```

- The file starts with the line `# Findings` and ends with the line
  `findings: <n>`, the number of its findings. A file without that
  last line is no findings file. A review without findings writes
  those two lines, with `findings: 0`.
- One section per finding, with the IDs `F1`, `F2`, … in the order of
  the file.
- `reach`, `benefit`, `cost` and `inside` start with one of the two
  words of their set. `reach` is `reachable` where `trigger` names a
  concrete path. `inside` is `yes` where the fix touches only files of
  the change under review and stays within what the briefing of its
  log says the change is for.
