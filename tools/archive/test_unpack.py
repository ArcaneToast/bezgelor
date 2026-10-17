"""Tests for unpack.py.

    python3 -I -m unittest discover -s tools/archive

The archives used here are built in the tests from the format described in
docs/community/protocol/archive-format.md, so no client is needed. One extra test
runs against a real client when WILDSTAR_CLIENT_DIR points at the directory that
holds ClientData.index (the "Patch" folder of your install).
"""

import hashlib
import io
import lzma
import os
import struct
import sys
import tempfile
import unittest
from contextlib import redirect_stderr, redirect_stdout

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import unpack  # noqa: E402


def pack_file(blocks, info_block):
    """Serialise a PACK container: header, block data, block table at the end."""
    body = bytearray(unpack.HEADER_SIZE)
    offsets = []
    for data in blocks:
        offsets.append((len(body), len(data)))
        body += data
    table_off = len(body)
    for off, size in offsets:
        body += struct.pack("<QQ", off, size)
    body[0:8] = b"KCAP" + struct.pack("<I", 1)
    struct.pack_into("<5Q", body, 0x208, len(body), 0, table_off, len(blocks), info_block)
    return bytes(body)


def lzma_stored(data):
    """What the archives hold for a compressed file: LZMA properties + raw stream."""
    filt = [{"id": lzma.FILTER_LZMA1, "lc": 3, "lp": 0, "pb": 2, "dict_size": 1 << 20}]
    raw = lzma.compress(data, format=lzma.FORMAT_RAW, filters=filt)
    return bytes([(2 * 5 + 0) * 9 + 3]) + struct.pack("<I", 1 << 20) + raw


def directory_block(subdirs, files):
    """subdirs: [(name, block)], files: [(name, flags, size, stored_size, sha1)]"""
    names = bytearray()
    offs = {}

    def add(n):
        offs[n] = len(names)
        names.extend(n.encode() + b"\0")

    for n, _ in subdirs:
        add(n)
    for f in files:
        add(f[0])
    out = struct.pack("<II", len(subdirs), len(files))
    for n, b in subdirs:
        out += struct.pack("<II", offs[n], b)
    for n, flags, size, stored, sha1 in files:
        out += unpack.FILE_ENTRY.pack(offs[n], flags, 0x01D449FA94FA5B12, size, stored, sha1, 0)
    return out + bytes(names)


class Fixture:
    """Builds an .index/.archive pair in a temporary directory."""

    def __init__(self, tmp, files):
        """files: {path: (bytes, flags)}"""
        self.files = files
        archive_blocks = [b"", b"", b""]  # 0 unused, 1 info, 2 hash table (filled below)
        table = b""
        hashes = {}
        entries = {}  # path -> tuple for directory_block
        for path, (content, flags) in files.items():
            stored = content if flags == unpack.FLAG_STORED else lzma_stored(content)
            sha1 = hashlib.sha1(stored).digest()
            if sha1 not in hashes:
                archive_blocks.append(stored)
                hashes[sha1] = len(archive_blocks) - 1
                table += struct.pack("<I20sQ", hashes[sha1], sha1, len(stored))
            entries[path] = (flags, len(content), len(stored), sha1)
        archive_blocks[1] = b"CRAA" + struct.pack("<III", 2, len(hashes), 2)
        archive_blocks[2] = table
        self.archive_bytes = pack_file(archive_blocks, 1)

        # directory tree: block 0 unused, 1 info, 2 root, then one block per directory
        tree = {}
        for path in files:
            parts = path.split("/")
            node = tree
            for p in parts[:-1]:
                node = node.setdefault(p, {})
            node[parts[-1]] = None
        index_blocks = [b"", b"", None]

        def build(node, prefix):
            idx = len(index_blocks)
            index_blocks.append(None)
            subs = []
            fls = []
            for name, child in node.items():
                if child is None:
                    flags, size, stored, sha1 = entries[prefix + name]
                    fls.append((name, flags, size, stored, sha1))
                else:
                    subs.append((name, build(child, prefix + name + "/")))
            index_blocks[idx] = directory_block(subs, fls)
            return idx

        root = build(tree, "")
        index_blocks[2] = index_blocks[root]
        index_blocks[1] = b"XDIA" + struct.pack("<III", 1, 16042, 2)
        self.index_bytes = pack_file(index_blocks, 1)
        self.index = os.path.join(tmp, "Test.index")
        self.archive = os.path.join(tmp, "Test.archive")
        with open(self.index, "wb") as fh:
            fh.write(self.index_bytes)
        with open(self.archive, "wb") as fh:
            fh.write(self.archive_bytes)


def run(*argv):
    out, err = io.StringIO(), io.StringIO()
    with redirect_stdout(out), redirect_stderr(err):
        code = unpack.main(list(argv))
    return code, out.getvalue(), err.getvalue()


# 3.2 MB: more than two read chunks, repetitive so that compressing it is quick
BIG = b"".join(hashlib.sha256(struct.pack("<I", i)).digest() for i in range(10000)) * 10

FILES = {
    "DB/Spell4.tbl": (b"tbl data " * 100, unpack.FLAG_LZMA),
    "DB/Item2.tbl": (b"stored bytes", unpack.FLAG_STORED),
    "DB/Sub/Deep.tbl": (b"deep", unpack.FLAG_LZMA),
    "en-US.bin": (b"\x00language" * 50, unpack.FLAG_LZMA),
    "Art/big.dat": (BIG, unpack.FLAG_LZMA),
    "Art/big_stored.dat": (BIG[:2_500_000], unpack.FLAG_STORED),
    "Art/empty.txt": (b"", unpack.FLAG_STORED),
}


class UnpackTest(unittest.TestCase):
    def setUp(self):
        self._tmp = tempfile.TemporaryDirectory()
        self.tmp = self._tmp.name
        self.fx = Fixture(self.tmp, FILES)

    def tearDown(self):
        self._tmp.cleanup()

    def read(self, *parts):
        with open(os.path.join(self.tmp, *parts), "rb") as fh:
            return fh.read()

    def test_index_entries(self):
        idx = unpack.Index(self.fx.index)
        got = {e.path: (e.size, e.flags) for e in idx.entries}
        self.assertEqual(got, {p: (len(c), f) for p, (c, f) in FILES.items()})
        self.assertEqual(idx.build, 16042)

    def test_list(self):
        code, out, _ = run("list", self.fx.index)
        self.assertEqual(code, 0)
        lines = out.splitlines()
        self.assertEqual(len(lines), len(FILES))
        self.assertIn("%12d %s" % (12, "DB/Item2.tbl"), lines)

    def test_extract_glob_flat(self):
        out = os.path.join(self.tmp, "out")
        code, msg, _ = run("extract", self.fx.index, "DB/*.tbl", out, "--flat")
        self.assertEqual(code, 0)
        self.assertEqual(sorted(os.listdir(out)), ["Item2.tbl", "Spell4.tbl"])  # Sub/Deep.tbl is deeper
        self.assertEqual(self.read("out", "Spell4.tbl"), FILES["DB/Spell4.tbl"][0])
        self.assertEqual(self.read("out", "Item2.tbl"), b"stored bytes")
        self.assertIn("Extracted 2 files", msg)

    def test_extract_keeps_paths(self):
        out = os.path.join(self.tmp, "out")
        self.assertEqual(run("extract", self.fx.index, "db/**/*.TBL", out)[0], 0)
        self.assertEqual(self.read("out", "DB", "Sub", "Deep.tbl"), b"deep")
        self.assertEqual(self.read("out", "DB", "Item2.tbl"), b"stored bytes")

    def test_root_file(self):
        out = os.path.join(self.tmp, "out")
        self.assertEqual(run("extract", self.fx.index, "en-US.bin", out, "--flat")[0], 0)
        self.assertEqual(self.read("out", "en-US.bin"), FILES["en-US.bin"][0])

    def test_big_files_stream_in_chunks(self):
        out = os.path.join(self.tmp, "out")
        self.assertEqual(run("extract", self.fx.index, "Art/*", out, "--flat")[0], 0)
        self.assertEqual(self.read("out", "big.dat"), BIG)
        self.assertEqual(self.read("out", "big_stored.dat"), BIG[:2_500_000])
        self.assertEqual(self.read("out", "empty.txt"), b"")

    def test_glob_regex(self):
        rx = unpack.glob_to_regex("DB\\*.tbl")
        self.assertTrue(rx.match("db/x.TBL"))
        self.assertFalse(rx.match("DB/a/x.tbl"))
        self.assertFalse(rx.match("x.tbl"))
        self.assertTrue(unpack.glob_to_regex("**/x.tbl").match("x.tbl"))
        self.assertTrue(unpack.glob_to_regex("a?c").match("abc"))
        self.assertFalse(unpack.glob_to_regex("a.c").match("abc"))

    def test_corrupt_stored_data_is_reported(self):
        data = bytearray(self.fx.archive_bytes)
        needle = b"stored bytes"
        data[data.index(needle)] ^= 0xFF
        with open(self.fx.archive, "wb") as fh:
            fh.write(data)
        out = os.path.join(self.tmp, "out")
        code, _, err = run("extract", self.fx.index, "DB/Item2.tbl", out)
        self.assertEqual(code, 1)
        self.assertIn("SHA-1", err)
        self.assertFalse(os.path.exists(os.path.join(out, "DB", "Item2.tbl")))

    def test_unknown_flag(self):
        fx = Fixture(self.tmp, {"a.bin": (b"x", 3)})
        out = os.path.join(self.tmp, "out2")
        code, _, err = run("extract", fx.index, "a.bin", out)
        self.assertEqual(code, 1)
        self.assertIn("unknown compression flag 3", err)

    def test_not_a_pack_file(self):
        bad = os.path.join(self.tmp, "bad.index")
        with open(bad, "wb") as fh:
            fh.write(b"\0" * 1000)
        code, _, err = run("list", bad)
        self.assertEqual(code, 1)
        self.assertIn("not a PACK file", err)

    def test_refuses_to_leave_outdir(self):
        with self.assertRaises(unpack.ArchiveError):
            unpack.safe_join(self.tmp, "../evil")


@unittest.skipUnless(os.environ.get("WILDSTAR_CLIENT_DIR"), "WILDSTAR_CLIENT_DIR not set")
class RealClientTest(unittest.TestCase):
    def test_tables_and_language(self):
        d = os.environ["WILDSTAR_CLIENT_DIR"]
        with tempfile.TemporaryDirectory() as tmp:
            code, out, err = run("extract", os.path.join(d, "ClientData.index"), "DB/*.tbl", tmp, "--flat")
            self.assertEqual((code, err), (0, ""))
            tbls = [n for n in os.listdir(tmp) if n.endswith(".tbl")]
            self.assertGreater(len(tbls), 100)
            with open(os.path.join(tmp, "Spell4.tbl"), "rb") as fh:
                self.assertEqual(fh.read(4), b"LBTD")  # table magic
            en = os.path.join(d, "ClientDataEN.index")
            if os.path.exists(en):
                code, out, err = run("extract", en, "en-US.bin", tmp, "--flat")
                self.assertEqual((code, err), (0, ""))
                self.assertGreater(os.path.getsize(os.path.join(tmp, "en-US.bin")), 1000000)


if __name__ == "__main__":
    unittest.main()
