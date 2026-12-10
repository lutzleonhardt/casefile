#!/usr/bin/env python3
"""Render unattended/<name>.tmpl.md to unattended/<name>/SKILL.md.

A template is a complete skill file with include directives that copy a
file, or a range of one, from the repository. Format and rules:
docs/specs/unattended-skills.md, section "Generator".
"""
import argparse
import re
import sys
from pathlib import Path

TEMPLATE_SUFFIX = '.tmpl.md'
DIRECTIVE_START = '{{ include'
WHOLE = re.compile(r'\{\{ include (\S+) \}\}')
RANGE = re.compile(r'\{\{ include (\S+) from "([^"]*)" until "([^"]*)" \}\}')
NOTICE = ('<!-- Generated from {template} by tools/build-unattended.py. '
          'Do not edit by hand. -->')

# A tripwire for wording that waits for a person, not a proof.
WAIT_PATTERNS = [
    r'\basks?\b',
    r'\bwait(s|ing)? for\b',
    r'\bconfirm(s|ation)?\b',
    r'\bto the user\b',
    r'\$ARGUMENTS',
]


class TemplateError(Exception):
    pass


def read_lines(path):
    # Bytes in, bytes out: no newline translation on any platform.
    lines = path.read_bytes().decode('utf-8').split('\n')
    if lines[-1] == '':
        lines.pop()
    return lines


def drop_trailing_blank(lines):
    while lines and not lines[-1].strip():
        lines = lines[:-1]
    return lines


def anchor_index(lines, anchor, role, where):
    matches = [i for i, line in enumerate(lines) if line.startswith(anchor)]
    if len(matches) != 1:
        raise TemplateError(
            f'{where}: {role} anchor "{anchor}" matches {len(matches)} lines')
    return matches[0]


def expand(root, template, directive):
    where = f'{template}: {directive}'
    match = WHOLE.fullmatch(directive) or RANGE.fullmatch(directive)
    if not match:
        raise TemplateError(f'{where}: not a valid include directive')
    source = root / match.group(1)
    if not source.is_file():
        raise TemplateError(f'{where}: no such file')
    lines = read_lines(source)
    if match.re is RANGE:
        start = anchor_index(lines, match.group(2), 'from', where)
        end = anchor_index(lines, match.group(3), 'until', where)
        if end <= start:
            raise TemplateError(
                f'{where}: the until line ({end + 1}) does not follow '
                f'the from line ({start + 1})')
        lines = lines[start:end]
    return drop_trailing_blank(lines)


def front_matter_end(lines):
    if not lines or lines[0].rstrip() != '---':
        return None
    for i in range(1, len(lines)):
        if lines[i].rstrip() == '---':
            return i
    return None


def render(root, template_path):
    template = template_path.relative_to(root).as_posix()
    lines = read_lines(template_path)
    closing = front_matter_end(lines)
    if closing is None:
        raise TemplateError(f'{template}: no front matter')
    out = []
    for i, line in enumerate(lines):
        if line.startswith(DIRECTIVE_START):
            out.extend(expand(root, template, line.rstrip()))
        else:
            out.append(line)
        if i == closing:
            out.append(NOTICE.format(template=template))
    return '\n'.join(out) + '\n'


def render_all(root):
    rendered = {}
    for template_path in sorted((root / 'unattended').glob('*' + TEMPLATE_SUFFIX)):
        name = template_path.name[:-len(TEMPLATE_SUFFIX)]
        rendered[root / 'unattended' / name / 'SKILL.md'] = render(root, template_path)
    return rendered


def scan(generated, text):
    hits = []
    for number, line in enumerate(text.split('\n'), start=1):
        for pattern in WAIT_PATTERNS:
            if re.search(pattern, line, re.IGNORECASE):
                hits.append(f'{generated}:{number}: {pattern}')
    return hits


def is_current(path, text):
    return path.is_file() and path.read_bytes() == text.encode('utf-8')


def check(root, rendered):
    stale = [path for path, text in rendered.items() if not is_current(path, text)]
    for path in stale:
        state = 'differs from its template' if path.is_file() else 'is missing'
        print(f'{path.relative_to(root).as_posix()}: {state}', file=sys.stderr)
    return 1 if stale else 0


def write(root, rendered):
    for path, text in rendered.items():
        if is_current(path, text):
            continue
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(text.encode('utf-8'))
        print(f'wrote {path.relative_to(root).as_posix()}')


def parse_args(argv):
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--check', action='store_true',
                        help='write nothing; exit with 1 when a generated file '
                             'is missing or differs')
    parser.add_argument('--root', type=Path,
                        default=Path(__file__).resolve().parent.parent,
                        help='read and write below this directory '
                             '(default: the repository of this script)')
    return parser.parse_args(argv)


def main(argv=None):
    args = parse_args(argv)
    root = args.root.resolve()
    # Everything is rendered and scanned before the first write, so an
    # error in one template leaves the output of every template untouched.
    try:
        rendered = render_all(root)
    except TemplateError as error:
        print(f'error: {error}', file=sys.stderr)
        return 1
    hits = [hit for path, text in rendered.items()
            for hit in scan(path.relative_to(root).as_posix(), text)]
    if hits:
        print('\n'.join(hits), file=sys.stderr)
        return 1
    if args.check:
        return check(root, rendered)
    write(root, rendered)
    return 0


if __name__ == '__main__':
    sys.exit(main())
