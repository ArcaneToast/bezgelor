# Dungeon and adventure research generators

These scripts produced the derived parts of `docs/dungeons/*.md` and the files
`apps/bezgelor_data/priv/data/instances/<slug>.json` for the 5-player dungeons
and adventures. `docs/dungeons/README.md` explains the joins.

Environment: `WILDSTAR_DATA` (default `$XDG_DATA_HOME/bezgelor/client-data`, with `DB/` and
`ClientData_listing.txt`), `DUNGEON_SCRATCH` (default
`~/.cache/bezgelor-dungeon-research`), `BEZGELOR_ROOT` (default: this repo).

1. `./extract.sh` extracts the client tables with `tools/tbl_extractor`.
2. `./runall.sh` writes a per-instance dump (`$DUNGEON_SCRATCH/dump/<slug>.txt`
   and `.pkl`): world, zones, public events and objectives, creatures by tag,
   tagged spells with telegraphs and effects, WorldLocation2 anchors with reverse
   references, quests, portals.
3. `./tables_all.sh` (dungeons) and `./tables_adv.sh` (adventures) write the
   ability tables (`gen_spells.py`) and the derived doc parts (`gen_parts.py`).
4. `python3 gen_json.py <slug> guesses/<module>.py` writes the instance JSON.
   The guess modules hold every reference and guess fact with its basis.
   Regenerating reproduces the committed JSON (checked for stormtalons-lair).
5. `python3 votes.py` decodes PublicEventVote (adventure choices).

`assemble.py` merged hand-written templates with the generated parts to make the
docs. The templates are not kept: the docs in `docs/dungeons/` are the source
from now on; regenerate only the parts you need and paste them in.
