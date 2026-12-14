A quality file holds the result of a measurement: the quality helper
writes it, and a run reads it. Its format:

````
# Quality

## Results

```
src/app/issue.ts: {"score":9.09,"review":[{"category":"Deep, Nested Complexity","functions":[…],"description":"…"}]}
src/app/issue.spec.ts: {"score":10.0,"review":[]}
docs/notes.md: not measured, no source code
```

## Q1: Deep, Nested Complexity in `matchIssues`

- where: src/app/issue.ts:24-44
- now: Nesting depth = 7 conditionals
- before: none
- class: introduced | worsened | existed

findings: 1
````

- The file starts with the line `# Quality` and ends with the line
  `findings: <n>`, the number of its findings, or with the line
  `tool: failed`. A file without one of these last lines is no quality
  file.
- `## Results` holds one line per file the prompt names, in its order:
  the path, then the answer of the tool for the file as the change
  left it, as it came and without its line breaks. The example
  shortens an answer with `…`; a quality file holds it whole. A file
  that was not measured has `not measured` and the reason in place of
  the answer.
- One section per finding, with the IDs `Q1`, `Q2`, … in the order of
  the results. Its title is the category and the function. A finding
  without a function is one of the file as a whole: its title is the
  category alone.
- `where` is the path with the lines of the function in the file as
  the change left it, and the path alone for a finding of the file as
  a whole. `now` is what the tool reports there, and `before` what it
  reports at the base, or `none`.
- `class` is one word of its set. `introduced`: the base holds no such
  finding, or the file is new. `worsened`: the base holds it with a
  better value. `existed`: the base holds it with the same value or a
  worse one.
- A measurement without a finding writes `## Results` and
  `findings: 0`.
- Where the tool could not be called, the file holds the section
  `## Failed call` and no other, and it ends with `tool: failed`:

  ````
  # Quality

  ## Failed call

  - path: src/app/issue.ts

  ```
  <the answer of the tool to that call, verbatim>
  ```

  tool: failed
  ````

  `path` is the input of the call that failed. Where no tool was
  found, one sentence says so in place of `path` and the block.
