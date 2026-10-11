"""Assemble docs/dungeons/<slug>.md from a hand-written template and generated parts.

Placeholders in the template (each on its own line):
  <!--PARTS:identity-->  <!--PARTS:events-->  <!--PARTS:creatures-->  <!--PARTS:anchors-->
  <!--TABLE:<group label>-->   (a group from <slug>.tables.md)
  <!--TABLES:REST-->            (all groups not yet used, each with its heading)
usage: assemble.py <slug> <template.md>
"""
import os, sys, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ws import REPO, S
S = os.environ.get("DUNGEON_SCRATCH", os.path.expanduser("~/.cache/bezgelor-dungeon-research"))
slug, tpl = sys.argv[1], sys.argv[2]
parts_txt = open(f"{S}/dump/{slug}.parts.md").read()
keys = [('identity', '**Client identity'), ('events', '**Public event objectives'), ('creatures', '**Creatures'), ('anchors', '**WorldLocation2 anchors')]
parts = {}
idx = [(k, parts_txt.find(h)) for k, h in keys]
for n, (k, start) in enumerate(idx):
    end = idx[n + 1][1] if n + 1 < len(idx) else len(parts_txt)
    parts[k] = parts_txt[start:end].strip() if start >= 0 else ''
tables = {}
order = []
cur = None
for ln in open(f"{S}/dump/{slug}.tables.md").read().split('\n'):
    if ln.startswith('#### '):
        cur = ln[5:].strip(); tables[cur] = []; order.append(cur)
    elif cur is not None and ln.strip():
        tables[cur].append(ln)
used = set()
out = []
for ln in open(tpl).read().split('\n'):
    m = re.match(r'<!--PARTS:(\w+)-->$', ln.strip())
    t = re.match(r'<!--TABLE:(.+)-->$', ln.strip())
    if m:
        out.append(parts[m.group(1)])
    elif t:
        lab = t.group(1)
        if lab in tables:
            out.append('\n'.join(tables[lab])); used.add(lab)
        else:
            out.append(f"(no client spells matched `{lab}`)")
    elif ln.strip() == '<!--TABLES:REST-->':
        for lab in order:
            if lab not in used and tables[lab]:
                out.append(f"\n#### {lab}\n")
                out.append('\n'.join(tables[lab]))
    else:
        out.append(ln)
open(f"{REPO}/docs/dungeons/{slug}.md", 'w').write('\n'.join(out) + '\n')
print('assembled', slug, 'unused tables:', [l for l in order if l not in used])
