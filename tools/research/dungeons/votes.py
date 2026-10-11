import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ws import *
v = tbl('PublicEventVote')
out = []
for i, r in sorted(v.items()):
    opts = []
    for k in range(5):
        o = tx(r[f'localizedTextIdOption0{k}']); lab = tx(r[f'localizedTextIdLabel0{k}'])
        if o or lab:
            opts.append(f"[{k}] {lab} :: {o}")
    out.append(f"VOTE {i} '{tx(r['localizedTextIdTitle'])}' ({r['durationMS']//1000}s) -- {tx(r['localizedTextIdDescription'])}\n    " + "\n    ".join(opts))
open(S + '/dump/votes.txt', 'w').write('\n'.join(out) + '\n')
print(len(out))
