#!/usr/bin/env python3
"""Checks the translated .arb files against lib/l10n/app_en.arb.

Usage: python3 tool/check_l10n.py [file.arb ...]   (default: lib/l10n/app_*.arb)

Every message must exist, use the same placeholders and the same select keys,
and have the plural forms its language needs.
"""
import glob
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
# The plural forms whole numbers need, besides "other".
PLURALS = {
    'ar': {'zero', 'one', 'two', 'few', 'many'},
    'ru': {'one', 'few', 'many'},
    **{k: {'one'} for k in 'en es fr pt de tr hi mr bn ur te ta sw fil'.split()},
}
FORM = {'=0': 'zero', '=1': 'one', '=2': 'two'}


def parse(text):
    """Returns (placeholders, [(variable, kind, {case: text})])."""
    names, blocks = set(), []

    def walk(s):
        i = 0
        while i < len(s):
            if s[i] == '}':
                raise ValueError('unbalanced }')
            if s[i] != '{':
                i += 1
                continue
            depth, j = 1, i + 1
            while j < len(s) and depth:
                depth += (s[j] == '{') - (s[j] == '}')
                j += 1
            if depth:
                raise ValueError('unbalanced {')
            inner = s[i + 1:j - 1]
            m = re.match(r'\s*(\w+)\s*,\s*(plural|select)\s*,(.*)$', inner, re.S)
            if m:
                names.add(m[1])
                cases, rest = {}, m[3]
                while rest.strip():
                    c = re.match(r'\s*(=?\w+)\s*\{', rest)
                    if not c:
                        raise ValueError('bad case near ' + rest[:30])
                    depth, k = 1, c.end()
                    while k < len(rest) and depth:
                        depth += (rest[k] == '{') - (rest[k] == '}')
                        k += 1
                    if depth:
                        raise ValueError('unbalanced case ' + c[1])
                    cases[c[1]] = rest[c.end():k - 1]
                    walk(cases[c[1]])
                    rest = rest[k:]
                blocks.append((m[1], m[2], cases))
            elif re.fullmatch(r'\w+', inner):
                names.add(inner)
            else:
                raise ValueError('bad placeholder {' + inner[:30] + '}')
            i = j

    walk(text)
    return names, blocks


def load(path):
    def unique(pairs):
        keys = [k for k, _ in pairs]
        dup = {k for k in keys if keys.count(k) > 1}
        if dup:
            raise ValueError('duplicate keys: %s' % sorted(dup))
        return dict(pairs)

    with open(path, encoding='utf-8') as f:
        data = json.load(f, object_pairs_hook=unique)
    return data['@@locale'], {k: v for k, v in data.items() if k[0] != '@'}


def check(path, en):
    locale, tr = load(path)
    errors = ['missing: ' + k for k in en if k not in tr]
    errors += ['unknown: ' + k for k in tr if k not in en]
    for k in en:
        if k not in tr:
            continue
        try:
            names, blocks = parse(tr[k])
            want, want_blocks = parse(en[k])
        except ValueError as e:
            errors.append(f'{k}: {e}')
            continue
        if not tr[k].strip():
            errors.append(f'{k}: empty')
        if names != want:
            errors.append(f'{k}: placeholders {sorted(names)}, want {sorted(want)}')
        if ('\n' in en[k]) != ('\n' in tr[k]):
            errors.append(f'{k}: line break differs')
        for var, kind, cases in want_blocks:
            if kind != 'select':
                continue
            got = next((c for v, t, c in blocks if v == var and t == kind), {})
            if set(got) != set(cases):
                errors.append(f'{k}: select keys differ: {sorted(set(got) ^ set(cases))}')
            errors += [f'{k}: {c} is empty' for c, t in got.items() if c != 'other' and not t.strip()]
        for var, kind, cases in blocks:
            if kind != 'plural':
                continue
            if 'other' not in cases:
                errors.append(f'{k}: no "other" form')
            lacks = PLURALS.get(locale, set()) - {FORM.get(c, c) for c in cases}
            # One wording for every number is fine, if it is the only one.
            if lacks and set(cases) != {'other'}:
                errors.append(f'{k}: missing plural forms {sorted(lacks)}')
            if locale == 'ru' and '=1' in cases:
                errors.append(f'{k}: use one{{...}} not =1 (21 is "one" too)')
    return errors


def main():
    _, en = load(os.path.join(ROOT, 'lib/l10n/app_en.arb'))
    bad = 0
    for path in sys.argv[1:] or sorted(glob.glob(os.path.join(ROOT, 'lib/l10n/app_*.arb'))):
        try:
            errors = check(path, en)
        except (ValueError, KeyError) as e:
            errors = [f'cannot read: {e}']
        bad += bool(errors)
        print(os.path.basename(path), 'OK' if not errors else f'{len(errors)} problem(s)')
        for e in errors:
            print('  ' + e)
    sys.exit(1 if bad else 0)


if __name__ == '__main__':
    main()
