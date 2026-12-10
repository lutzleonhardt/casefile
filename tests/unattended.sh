#!/bin/sh
# Tests for the generator of the unattended skills.
# Runs on throwaway fixtures under mktemp; safe to run anywhere.
set -eu

KIT="$(cd "$(dirname "$0")/.." && pwd)"
S="$(mktemp -d)"
trap 'rm -rf "$S"' EXIT

gen() { python3 "$KIT/tools/build-unattended.py" --root "$R" "$@"; }
# For a run that may fail: status in $st, both streams in $out.
run() { st=0; out="$(gen "$@" 2>&1)" || st=$?; }
fail() { echo "FAIL: $*" >&2; exit 1; }
pass() { echo "ok    $*"; }

# A fresh root in $R with the source files every fixture includes from.
new_root() {
  R="$S/$1"
  mkdir -p "$R/src" "$R/unattended"
  cat > "$R/src/steps.md" <<'EOF'
# Steps

1. **First step.** Load the plan.
   - **Casefile mode — notes-driven log retrieval:** read the note.
   - **Other mode:** nothing.

## Task-sizing rules (apply to EACH task)

Keep each task small.


## After the rules

Tail.
EOF
  printf 'Whole file line one.\nWhole file line two.\n\n\n' > "$R/src/whole.md"
}

# A template in $R whose body is the given lines.
template() {
  name="$1"; shift
  {
    printf -- '---\nname: %s\ndescription: Demo skill for a run.\n---\n' "$name"
    printf '%s\n' "$@"
  } > "$R/unattended/$name.tmpl.md"
}

# ── no template: nothing to do ───────────────────────────────────────
R="$S/empty"
mkdir -p "$R"
gen || fail 'no template: a plain run must exit 0'
gen --check || fail 'no template: --check must exit 0'
[ ! -e "$R/unattended" ] || fail 'no template: nothing may be created'
pass 'no template: both modes exit 0 and create nothing'

# ── rendering: whole file, range, generated notice ───────────────────
new_root render
template demo \
  '' \
  '# Demo' \
  '' \
  '{{ include src/whole.md }}' \
  '' \
  '{{ include src/steps.md from "## Task-sizing rules" until "## After the rules" }}' \
  '' \
  '{{ include src/steps.md from "1. **First step.**" until "   - **Casefile mode — notes-driven log retrieval" }}' \
  '' \
  'End of the template.'
cat > "$S/expected.md" <<'EOF'
---
name: demo
description: Demo skill for a run.
---
<!-- Generated from unattended/demo.tmpl.md by tools/build-unattended.py. Do not edit by hand. -->

# Demo

Whole file line one.
Whole file line two.

## Task-sizing rules (apply to EACH task)

Keep each task small.

1. **First step.** Load the plan.

End of the template.
EOF
generated="$R/unattended/demo/SKILL.md"
gen >/dev/null || fail 'render: the generator failed on a valid template'
diff "$S/expected.md" "$generated" \
  || fail 'render: the generated skill differs from the expected text'
pass 'render: whole file and range are copied, the until line is left out'
pass 'render: the notice follows the front matter and names the template'
pass 'render: an anchor is a line prefix; leading spaces and an em dash match'
pass 'scan: the word "task" is not a hit'

# ── two runs in a row ────────────────────────────────────────────────
cp "$generated" "$S/first.md"
run
[ "$st" -eq 0 ] || fail "idempotence: the second run failed: $out"
[ -z "$out" ] || fail "idempotence: the second run reported a write: $out"
cmp -s "$S/first.md" "$generated" || fail 'idempotence: the second run changed the file'
pass 'idempotence: a second run changes nothing'

# ── --check ──────────────────────────────────────────────────────────
gen --check || fail '--check: must exit 0 when the generated file matches'
printf 'hand edit\n' >> "$generated"
cp "$generated" "$S/edited.md"
run --check
[ "$st" -eq 1 ] || fail '--check: a hand edit must exit 1'
printf '%s\n' "$out" | grep -Fq 'unattended/demo/SKILL.md' \
  || fail "--check: a hand edit must name the file: $out"
cmp -s "$S/edited.md" "$generated" || fail '--check: must not repair a hand edit'
rm "$generated"
run --check
[ "$st" -eq 1 ] || fail '--check: a missing file must exit 1'
printf '%s\n' "$out" | grep -Fq 'unattended/demo/SKILL.md' \
  || fail "--check: a missing file must be named: $out"
[ ! -e "$generated" ] || fail '--check: must not write a missing file'
pass '--check: 0 on a match, 1 with the file name after an edit or a loss, no write'

# ── template errors write nothing, also not for a valid template ─────
new_root errors
template a-good '{{ include src/whole.md }}'

# Renders b-bad with the given body line and expects an error whose
# message contains every further argument.
expect_error() {
  label="$1"; shift
  template b-bad "$1"; shift
  run
  [ "$st" -ne 0 ] || fail "$label: must exit non-zero"
  for part in "$@"; do
    printf '%s\n' "$out" | grep -Fq -- "$part" || fail "$label: message lacks '$part': $out"
  done
  [ ! -e "$R/unattended/a-good" ] && [ ! -e "$R/unattended/b-bad" ] \
    || fail "$label: must write no file, also not for the valid template"
  pass "$label"
}

expect_error 'anchor without a match: names template, directive and 0 matches' \
  '{{ include src/steps.md from "## Missing" until "## After the rules" }}' \
  'unattended/b-bad.tmpl.md' 'include src/steps.md from "## Missing"' 'matches 0 lines'
expect_error 'anchor with two matches: names the number' \
  '{{ include src/steps.md from "# Steps" until "   - **" }}' \
  'unattended/b-bad.tmpl.md' 'until anchor "   - **" matches 2 lines'
expect_error 'until line before the from line' \
  '{{ include src/steps.md from "## After the rules" until "## Task-sizing rules" }}' \
  'unattended/b-bad.tmpl.md' 'does not follow'
expect_error 'directive that fits neither form' \
  '{{ include src/steps.md from "# Steps" }}' \
  'unattended/b-bad.tmpl.md' 'not a valid include directive'
expect_error 'include of a file that does not exist' \
  '{{ include src/nowhere.md }}' \
  'unattended/b-bad.tmpl.md' 'no such file'

printf '# No front matter\n' > "$R/unattended/b-bad.tmpl.md"
run
[ "$st" -ne 0 ] || fail 'front matter: a template without it must fail'
printf '%s\n' "$out" | grep -Fq 'unattended/b-bad.tmpl.md: no front matter' \
  || fail "front matter: the message must name the template: $out"
[ ! -e "$R/unattended/a-good" ] || fail 'front matter: must write no file'
pass 'template without front matter'

# ── wait-phrase scan ─────────────────────────────────────────────────
new_root scan
printf 'Each task stays small.\nWait for approval first.\n' > "$R/src/wait.md"
template w '{{ include src/wait.md }}'
for mode in '' --check; do
  run $mode
  [ "$st" -eq 1 ] || fail "scan ${mode:-write}: a wait phrase must exit 1"
  printf '%s\n' "$out" | grep -Fq 'unattended/w/SKILL.md:7: \bwait(s|ing)? for\b' \
    || fail "scan ${mode:-write}: must report file, line and pattern: $out"
  if printf '%s\n' "$out" | grep -q ':6:'; then
    fail "scan ${mode:-write}: the word \"task\" must not be a hit: $out"
  fi
  [ ! -e "$R/unattended/w" ] || fail "scan ${mode:-write}: must write no file"
done
pass 'scan: a wait phrase in any case fails both modes with file, line and pattern'

echo 'all tests passed'
