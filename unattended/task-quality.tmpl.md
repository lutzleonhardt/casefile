---
name: task-quality
description: Have the quality tool of a repository measure the change
  of a task inside a run without a human in the session, and write the
  result as a quality file.
---
# Measure a Change in a Run

A run has no human in the session. A quality helper is a helper with a
fresh context that follows this skill: it has the quality tool of the
repository measure the files of an uncommitted change, classes each
finding by a second measurement of the file at its base, and writes
one file, the quality file. This skill is the run version of `/cs`.

## Inputs

All come from the prompt:

- **The files to measure:** a list of paths, and for a modified file
  the way to print its base, the file as the last commit holds it. A
  new file has no base; the prompt says that it is new.
- **A scratch directory** outside the working tree, for the copies of
  a base.
- **The path of the quality file.**

## The tool

This skill calls one tool, `code-health`. The repository defines it
for its runs, and the tool holds the credential: a helper sees none.

- **Input:** `path`, one file, relative to the root of the repository
  or absolute. The tool reads a file of the working tree and a file of
  the scratch directory.
- **Answer:** the JSON of `cs review --output-format json` for that
  file: a `score`, and under `review` one entry per category with its
  `functions`, each with a `title`, the `details` and its lines. Each
  function of a category is one finding.

  ```json
  {"score": 9.09,
   "review": [{"category": "Deep, Nested Complexity",
               "functions": [{"title": "matchIssues", "details": "Nesting depth = 7 conditionals",
                              "start-line": 24, "end-line": 44, "url": ""}],
               "description": "…", "indication": 3}]}
  ```

  A file without a finding answers `{"score":10.0,"review":[]}`.
- **A `title` may end with a line,** as in `parseFilter:9`: the
  function is the name before the colon, and the quality file names
  it without the line.
- **A `title` may hold a class,** as in `IssueUrgencyUtil.score`: the
  function is the title as it stands, and the quality file names it
  so.
- **An entry may hold further keys,** such as `url` and `indication`:
  the helper copies them with the answer and reads none of them.
- **A category without `functions`** is one finding of the file as a
  whole. The sentence of its `description` that holds a value of the
  file stands in for its `details`, such as "In this module, 83 % of
  all function arguments are string types."
- **The language of a file** is taken from its name, so a copy of a
  file keeps the name.
- **A call that fails** answers with an error text in place of the
  JSON.
- **Under a harness** the tool may show under a longer name, be held
  back until it is searched for, and have its answer wrapped. A helper
  then searches its tools for `code_health`, and takes the JSON from
  the text field of the answer that holds it.

## Rules of a measurement

- **Nobody answers.** The helper shows no question.
- **Nothing in the repository changes:** no fix, no note in a log,
  nothing staged, no commit. The helper writes the quality file and
  the copies of a base in the scratch directory, and nothing else.
- **The tool is called as a tool.** No `cs` in a shell, and no command
  that needs a credential. A helper that does not find the tool
  measures in no other way.
- **Measure and class, do not judge:** no pass or fail, no threshold
  of its own and no advice on a fix. What happens to a finding is the
  run's.
- **The file is the result.** The run does not read the answer of the
  helper. A measurement without a finding writes the file as well, and
  so does one whose tool could not be called.
- **Inputs come from the prompt.** This skill reads no skill
  arguments, resolves no roots and invokes no skill.

## Procedure

1. **Find the tool:** by its name, then through the tool search of the
   harness. Without it the tool cannot be called, and
   `## A call that fails` says what the helper writes.
2. **Pick the files.** A file of source code is measured. Any other
   file of the prompt is listed as `not measured`, with the reason: a
   document, configuration, data, a lockfile, generated output.
3. **Measure each file as the change left it,** one call per file and
   one call at a time: the answer of a call is read before the next
   call is sent, and no turn holds two calls of the tool.
4. **Measure the base** of every modified file whose answer holds a
   finding. Write the copy first, with `git show HEAD:<path>` to
   `<scratch directory>/base/<path>`. Call the tool with that path
   once the command that wrote the copy has returned, never in the
   turn of that command. A new file has no base, and a file without a
   finding needs none.
5. **Class every finding** by the rules of `## The quality file`. Two
   findings are the same one where their category and their function
   agree; where several agree, they pair in the order of their lines.
   One is worse than its base where the number in its `details` is
   larger, and also where the two texts differ and no number compares.
6. **Write the quality file** to the path the prompt names, in the
   format of `## The quality file`.

## A call that fails

- **A refused path** is a mistake of the call: where the answer says
  that the tool refuses the path, the helper corrects the path and
  calls again.
- **A type the tool does not measure** is no failure: where the
  answer says that the type of the file is not supported, the file is
  listed as `not measured`, with that reason.
- **Any other call that fails** is repeated once, before any other
  call: with one call at a time, the repeat is the next call of the
  helper. Where it fails again, the tool cannot be called.
- **A tool that cannot be called:** the helper measures no further
  file. It writes the quality file in the form that
  `## The quality file` shows for this case, with the path of the call
  and the answer of the tool verbatim under `## Failed call` and the
  last line `tool: failed`, and ends.

## The quality file

{{ include unattended/quality-file.md }}
