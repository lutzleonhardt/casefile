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
