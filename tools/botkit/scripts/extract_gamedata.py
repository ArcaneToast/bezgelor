#!/usr/bin/env python3
"""Make the bot kit's knowledge file from your own WildStar client.

Reads the client's tables with the repository's offline extractors
(tools/tbl_extractor) and keeps only what a bot needs: creature names, factions
and quest givers, quest titles and prerequisites, the faction tree, the
character creation options and ability names.

    python3 -I tools/botkit/scripts/extract_gamedata.py \\
        --client-db ~/.local/share/bezgelor/client-data/DB \\
        --lang ~/.local/share/bezgelor/client-data/lang/en-US.bin \\
        --out botkit-data.json

`--client-db` is the folder of .tbl files unpacked from ClientData.archive,
`--lang` the en-US.bin unpacked from ClientDataEN.archive (tools/tbl_extractor/README.md
says how to get them). The output is made from your client: keep it to yourself.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

EXTRACTORS = Path(__file__).resolve().parents[2] / "tbl_extractor"


def load_extractors(path: Path):
    sys.path.insert(0, str(path))
    try:
        from language_extractor import LanguageExtractor  # type: ignore[import-not-found]
        from tbl_extractor import TblExtractor  # type: ignore[import-not-found]
    finally:
        sys.path.pop(0)
    return TblExtractor, LanguageExtractor


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--client-db", required=True, type=Path, help="folder of the client's .tbl files")
    parser.add_argument("--lang", required=True, type=Path, help="the client's en-US.bin")
    parser.add_argument("--out", required=True, type=Path, help="knowledge file to write")
    parser.add_argument("--extractors", type=Path, default=EXTRACTORS, help="tools/tbl_extractor of this repository")
    args = parser.parse_args()

    TblExtractor, LanguageExtractor = load_extractors(args.extractors)

    def table(name: str) -> list[dict]:
        rows = TblExtractor(str(args.client_db / f"{name}.tbl")).extract()
        print(f"{name}: {len(rows)} rows", file=sys.stderr)
        return rows

    texts = LanguageExtractor(str(args.lang)).extract()
    print(f"texts: {len(texts)}", file=sys.stderr)

    def text(text_id: int) -> str:
        return texts.get(text_id, "") if text_id else ""

    creatures = {}
    for row in table("Creature2"):
        given = [v for k, v in row.items() if k.startswith("questIdGiven") and v]
        received = [v for k, v in row.items() if k.startswith("questIdReceive") and v]
        name = text(row.get("localizedTextIdName", 0))
        if name or given or received:
            creatures[row["ID"]] = [name, row.get("factionId", 0), given, received]

    quests = {}
    for row in table("Quest2"):
        required = [row.get(k, 0) for k in ("preq_quest0", "preq_quest01", "preq_quest02") if row.get(k, 0)]
        quests[row["ID"]] = [
            text(row.get("localizedTextIdTitle", 0)),
            row.get("conLevel", 0),
            row.get("preq_level", 0),
            required,
            row.get("type", 0),
            row.get("prerequisiteId", 0),
        ]

    factions = {row["ID"]: row.get("faction2IdParent", 0) for row in table("Faction2")}
    relationships = [
        [row["factionId0"], row["factionId1"], row["factionLevel"]] for row in table("Faction2Relationship")
    ]
    creations = [
        [
            row["ID"],
            row["classId"],
            row["raceId"],
            row["sex"],
            row["factionId"],
            row["characterCreationStartEnum"],
            1 if row.get("enabled") else 0,
        ]
        for row in table("CharacterCreation")
    ]
    spells = {}
    for row in table("Spell4Base"):
        name = text(row.get("localizedTextIdName", 0))
        if name:
            spells[row["ID"]] = name

    data = {
        "source": "your WildStar client's tables (tools/botkit/scripts/extract_gamedata.py)",
        "creatures": creatures,
        "quests": quests,
        "factions": factions,
        "relationships": relationships,
        "creations": creations,
        "spells": spells,
    }
    args.out.write_text(json.dumps(data, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    print(f"wrote {args.out} ({args.out.stat().st_size // 1024} KB)", file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main())
