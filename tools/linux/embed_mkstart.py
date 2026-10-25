#!/usr/bin/env python3
"""Copy tools/linux/mkstart.py into the emit_mkstart block of bezgelor-linux.sh (one file to download).

    python3 -I tools/linux/embed_mkstart.py          rewrite the block
    python3 -I tools/linux/embed_mkstart.py --check  exit 1 when the block differs from mkstart.py
"""
import os
import sys

here = os.path.dirname(os.path.abspath(__file__))
script = os.path.join(here, "bezgelor-linux.sh")
src = open(os.path.join(here, "mkstart.py")).read()
if not src.endswith("\n"):
    src += "\n"
text = open(script).read()
head = "  cat <<'MKSTART_PY'\n"
tail = "MKSTART_PY\n}"
a = text.index(head) + len(head)
b = text.index(tail, a)
if "--check" in sys.argv:
    sys.exit(0 if text[a:b] == src else 1)
open(script, "w").write(text[:a] + src + text[b:])
