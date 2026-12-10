# fix-unattended-tests-dash

### Task

Made the generator tests pass under `dash`, whose `echo` interprets backslashes in the output they check.

### Status

DONE

The fix is in the working tree and passes locally, also with an `echo` that behaves like the one of `dash`. CI has not run on it: the first push of the branch, at `4a26f66`, failed in the step `unattended tests`, and the next push shows whether the fix holds. No independent review has been performed.

### Root Cause

`tests/unattended.sh` handed the output of the generator to `grep` with `echo "$out" | grep ...`. POSIX leaves it to the implementation what `echo` does with a backslash. The builtin of `dash`, which is `sh` on the CI runner, interprets escape sequences; the one of `bash`, which is `sh` on the machine the script was written on, does not.

In the scan case the output is the hit the generator reports, `unattended/w/SKILL.md:7: \bwait(s|ing)? for\b`. Under `dash` each `\b` became a backspace character, the fixed-string `grep` for the pattern found nothing, and the case failed with `scan write: must report file, line and pattern`. It is the last case of the script and the only one whose output holds a backslash, so every case before it passed and the local runs never showed it.

### Files Modified

- `tests/unattended.sh` (modified) — the six places that pipe `$out` into `grep` print it with `printf '%s\n' "$out"` instead of `echo "$out"`

### Files Read (Context Only)

- `tests/unattended.sh` — in full, for other constructs that differ under `dash`
- `tests/roundtrip.sh` — by `grep`, for the same form
- The CI run 48554953369 through `gh run list` and `gh run view`: status and conclusion of each step

### Key Decisions

- **All six places changed, not only the failing one.** Five of them never held a backslash, but an error message of the generator quotes the directive of a template, so a later fixture could bring one.
- **`tests/roundtrip.sh` stays as it is.** It has the same form in 18 places and passes under `dash` in CI on `main`; its output holds no backslash, and the script is outside this fix.
- **No check script.** No review and no user correction found this; the CI step that runs the tests under `dash` did, and it guards the case from now on.

### Review Focus

- **Behavior claims:**
  - `tests/unattended.sh` passes when `echo` interprets backslashes, and still passes when it does not.
  - No place of the script pipes `$out` through `echo` any more.
- **Plan deviations:** No plan (fix lane)
- **Assumptions / choices:**
  - The failing line is inferred from a reproduction, not read from the CI log: the log was not readable from the session (HTTP 403).
  - The reproduction uses `bash --posix -O xpg_echo`, which gives `echo` the behavior of `dash` for backslashes. It does not show other differences of `dash`.
- **Scope notes:** None
- **Read next:**
  - `tests/unattended.sh`, the loop of the scan case at the end — the one place where the output holds `\b`.

### Test Evidence

- CI run 48554953369 on `4a26f66` (push of the branch): `python syntax`, `shell syntax`, `canon drift` and `unattended drift` succeeded, `unattended tests` failed, `round-trip tests` was skipped.
- Before the fix, `bash --posix -O xpg_echo tests/unattended.sh` → every case up to `template without front matter` passed, then `FAIL: scan write: must report file, line and pattern: unattended/w/SKILL.md:7: wait(s|ing)? for`, with the `\b` of the pattern gone from the message.
- On the final code:
  - `bash --posix -O xpg_echo tests/unattended.sh` → `all tests passed`.
  - `sh tests/unattended.sh` → `all tests passed`.
  - `sh -n tests/unattended.sh` → no error.
  - `grep -n 'echo "\$out"' tests/unattended.sh` → no line.
  - `python3 tools/build-unattended.py --check` → exit 0.
  - `casefile check` → `no checks`, exit 0.
- Limits: `dash` is not installed on this machine, and the CI log could not be read. Whether the script has a second place that differs under `dash` is shown by the next push; reading the script found none.
- No probe is left in the tree.

### Open Issues

- Not shown by CI yet: the fix under `dash`, and `round-trip tests` on this branch, which the failed run skipped. The next push shows both (→ Task 3, at the checkpoint).

### Context for Next Task

- In a test script for `sh`, print a variable with `printf '%s\n' "$var"`, not with `echo`: the generator's scan output holds `\b`, and `dash` turns it into a backspace.
- `sh` is `bash` on this machine and hides the difference. `bash --posix -O xpg_echo <script>` shows it for `echo`.
- The step `unattended drift` succeeded in the CI run on `4a26f66`, with the template of `plan-run` in the tree. That is the CI evidence T1-AC-06 lacked.

### Git State

`git diff --stat`:

```
 tests/unattended.sh | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)
```

`git status --short`, without the dot-files the command sandbox adds to the listing:

```
 M tests/unattended.sh
?? docs/work/unattended-skills/task-log/fix-unattended-tests-dash.md
```

### Sessions

- claude-code 30ff3f28-2853-4dc6-a8d1-e52b9ecb74aa (2026-12-10) — transcript: ~/.claude/projects/-home-lutz-projects-skill-kit-agentic-workflow/30ff3f28-2853-4dc6-a8d1-e52b9ecb74aa.jsonl
