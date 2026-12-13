---
name: task-review
description: Review the change of a task inside a run without a human
  in the session, and write the result as a findings file.
---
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

{{ include skills/review/SKILL.md from "### Hotspots" until "<!-- shared-block-end" }}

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

{{ include unattended/findings-file.md }}
