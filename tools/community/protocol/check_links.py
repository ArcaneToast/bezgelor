#!/usr/bin/env python3
"""Check that every relative link (and #anchor) in the generated markdown resolves.
Usage: check_links.py <docs dir> [extra allowed prefix ...]"""
import os
import re
import sys


def anchors(path, cache={}):
    if path not in cache:
        txt = open(path).read()
        a = set(re.findall(r'<a id="([^"]+)"></a>', txt))
        for h in re.findall(r'^#+\s+(.+)$', txt, re.M):
            g = re.sub(r'[^\w\- ]', '', h.lower()).strip().replace(' ', '-')
            a.add(g)
        cache[path] = a
    return cache[path]


root = sys.argv[1]
allowed = sys.argv[2:]
bad = 0
total = 0
for dp, _, files in os.walk(root):
    for fn in files:
        if not fn.endswith('.md'):
            continue
        p = os.path.join(dp, fn)
        txt = open(p).read()
        txt = re.sub(r'```.*?```', '', txt, flags=re.S)
        for m in re.finditer(r'\]\(([^)\s]+)\)', txt):
            link = m.group(1)
            total += 1
            if re.match(r'^[a-z]+://', link):
                continue
            if any(link.startswith(a) for a in allowed):
                continue
            target, _, anchor = link.partition('#')
            tp = os.path.normpath(os.path.join(dp, target)) if target else p
            if not os.path.exists(tp):
                print(f'{p}: missing file {link}')
                bad += 1
                continue
            if anchor and tp.endswith('.md') and anchor not in anchors(tp):
                print(f'{p}: missing anchor {link}')
                bad += 1
print(f'{total} links, {bad} broken')
sys.exit(1 if bad else 0)
