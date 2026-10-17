# Unpacking your WildStar client

Bezgelor's table and language extractors read files that live inside the WildStar client's archives.
`unpack.py` takes them out. You need your own copy of the client; we do not ship any game data.

It is one Python 3 file with no dependencies beyond the standard library.

## Where the archives are

In your WildStar install, the `Patch` folder holds the pairs `ClientData.index` /
`ClientData.archive` (about 13 GB) and `ClientDataEN.index` / `ClientDataEN.archive`. Give the
script the `.index` file; it finds the `.archive` with the same name next to it (or pass
`--archive FILE`). Nothing is written to your install.

## Commands

```bash
# what is in an index: size and path of every file
python3 tools/archive/unpack.py list <install>/Patch/ClientData.index

# extract files whose whole path matches a pattern
python3 tools/archive/unpack.py extract <install>/Patch/ClientData.index 'DB/*.tbl' out/ --flat
python3 tools/archive/unpack.py extract <install>/Patch/ClientDataEN.index 'en-US.bin' out/lang --flat
```

Patterns match the whole path with `/` between folders, ignoring case. `*` and `?` stay inside one
folder, `**` crosses folders. Quote patterns so your shell leaves them alone. Without `--flat` the
folders are recreated under the output directory; with it only file names are written.

The two extractions above are what the table and language extractors in `tools/tbl_extractor/` need.
Each extracted file is checked against the SHA-1 in the index; a damaged archive is reported as an
error and the exit status is 1.

Reading is done in pieces, so memory use stays around 100 MB however large the archive is.

## Tests

```bash
python3 -I -m unittest discover -s tools/archive
WILDSTAR_CLIENT_DIR=<install>/Patch python3 -I -m unittest discover -s tools/archive   # also uses your client
```

The format is written down in [docs/community/protocol/archive-format.md](../../docs/community/protocol/archive-format.md).
