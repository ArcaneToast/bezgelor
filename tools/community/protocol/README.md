# Protocol reference generator

Builds the WildStar client protocol reference (`docs/community/protocol/`) from a local
reverse-engineering workspace. Nothing it reads is redistributed. Decompiled code stays in
the git-ignored `build/` directory, and the published output contains only derived layouts.

The generator builds on [NexusForever](https://github.com/NexusForever/NexusForever): it reads their message
models for names and for the comparison in `layout-notes.md`, and the generated pages credit and link them.

## Inputs

| Variable | Default | What |
|---|---|---|
| `WS_RE_DIR` | `$XDG_DATA_HOME/bezgelor/re/ghidra` | Ghidra workspace: `env.sh` (JAVA_HOME, GHIDRA_HOME), `project/` (analysed `WildStar64.exe`), `message_table.csv` (the client's message registration), `handler_switch.csv` (its dispatcher cases), `venv/` |
| `WS_CLIENT_EXE` | `$XDG_DATA_HOME/bezgelor/client/Client64/WildStar64.exe` | Retail client (build 16042), used for emulation and string hints |
| `NF_DIR` | `$XDG_DATA_HOME/bezgelor/nexusforever` | NexusForever checkout (names, comparison) |
| `BEZGELOR_DIR` | the checkout this tool is in | Bezgelor checkout (`client_oracle` tests mark messages oracle-verified) |
| `WS_PROTO_BUILD` | `./build` | Scratch directory (Ghidra project copy, decompiled tree, intermediate JSON) |
| `PYTHON` | `$WS_RE_DIR/venv/bin/python` | Python with `unicorn`, `pefile` and `capstone` |

## Running

```sh
./run_all.sh                 # writes ../../../docs/community/protocol
./run_all.sh /some/out/dir   # or anywhere else
```

The whole run takes well under a minute. The stages:

1. `decomp_tree.sh` + `DecompMessageTree.java`: headless Ghidra on a *copy* of the project.
   Decompiles every message reader/writer, everything they call (depth 8), and the targets of
   union dispatch tables. Before writing, the decompiler's parameter inference is committed, so
   nested calls show their full argument lists.
2. `build_layouts.py`: `cparse.py` (a small parser for Ghidra's C output) and `extract.py`
   (symbolic interpretation: struct offsets, loops, array counts, union tables, conditions)
   produce per-function layouts. `layout.py` resolves field references, and `verify.py` replays
   each layout through the client's own function under Unicorn: every union case, both sides of
   every condition, plus a pattern run with an offset check. A few wrapper messages are
   hand-described in `MANUAL`.
3. `hints.py`: neighbours, shared parsers, and strings near the dispatcher case for unnamed ids.
4. `gen_docs.py` + `nf_parse.py` + `join.py` + `render.py`: parse the NexusForever models,
   align them with the client layouts (names, layout differences), and render the Markdown pages and
   `messages.json`. `README.template.md` is the published README. `name_overlay.json` holds
   hand-curated names, with sources, for structures whose NexusForever model does not line up with the client's layout.

Checks: `check_links.py <docs dir>` validates every relative link and anchor.
`show_message.py <messages.json> 0x0262` prints a message as pseudocode for spot checks.
