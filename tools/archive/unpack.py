#!/usr/bin/env python3
"""Unpack WildStar client archives (.index + .archive pairs).

    unpack.py list    <file.index>
    unpack.py extract <file.index> <glob> <outdir> [--flat] [--archive FILE]

The file format is described in docs/community/protocol/archive-format.md.
Python 3 standard library only. Archives are read with seek and chunked reads;
only the index (about 130,000 entries for ClientData) and the archive's
hash-to-block table are held in memory.
"""

import argparse
import hashlib
import lzma
import os
import re
import struct
import sys

PACK_MAGIC = b"KCAP"            # first four bytes on disk of every .index and .archive (u32 "PACK")
HEADER_SIZE = 0x240             # we read this much; the interesting words are at 0x200
INDEX_MAGIC = b"AIDX"           # info block of an .index (stored on disk as "XDIA")
ARCHIVE_MAGIC = b"AARC"         # info block of an .archive (stored on disk as "CRAA")

FLAG_STORED = 1                 # file data is stored as is
FLAG_LZMA = 5                   # file data is a raw LZMA stream, see decompress_stream

CHUNK = 1 << 20


class ArchiveError(Exception):
    pass


class PackFile:
    """The container shared by .index and .archive: a header and a table of blocks."""

    def __init__(self, path):
        self.path = path
        self.fh = open(path, "rb")
        head = self.fh.read(HEADER_SIZE)
        if len(head) < HEADER_SIZE or head[:4] != PACK_MAGIC:
            raise ArchiveError("%s: not a PACK file" % path)
        (version,) = struct.unpack_from("<I", head, 4)
        if version != 1:
            raise ArchiveError("%s: unsupported PACK version %d" % (path, version))
        (self.file_size, _, table_off, count, self.info_block) = struct.unpack_from(
            "<5Q", head, 0x208
        )
        actual = os.fstat(self.fh.fileno()).st_size
        if actual < self.file_size:
            raise ArchiveError(
                "%s: truncated (%d bytes, header says %d)" % (path, actual, self.file_size)
            )
        self.fh.seek(table_off)
        raw = self.fh.read(16 * count)
        if len(raw) != 16 * count:
            raise ArchiveError("%s: block table is cut short" % path)
        self.blocks = list(struct.iter_unpack("<QQ", raw))

    def read_block(self, index):
        off, size = self.blocks[index]
        self.fh.seek(off)
        data = self.fh.read(size)
        if len(data) != size:
            raise ArchiveError("%s: block %d is cut short" % (self.path, index))
        return data

    def close(self):
        self.fh.close()


class Entry:
    __slots__ = ("path", "flags", "write_time", "size", "stored_size", "sha1")

    def __init__(self, path, flags, write_time, size, stored_size, sha1):
        self.path = path
        self.flags = flags
        self.write_time = write_time
        self.size = size                # uncompressed size
        self.stored_size = stored_size  # bytes in the archive
        self.sha1 = sha1                # SHA-1 of the stored bytes; the key into the archive

    @property
    def name(self):
        return self.path.rsplit("/", 1)[-1]


FILE_ENTRY = struct.Struct("<IIQQQ20sI")  # name offset, flags, time, size, stored size, sha1, ?


class Index:
    """A parsed .index: the directory tree flattened into a list of Entry."""

    def __init__(self, path):
        pack = PackFile(path)
        try:
            info = pack.read_block(pack.info_block)
            if len(info) < 16 or info[:4][::-1] != INDEX_MAGIC:
                raise ArchiveError("%s: info block is not an index header" % path)
            _, self.build, root = struct.unpack_from("<III", info, 4)
            self.entries = []
            stack = [(root, "")]
            seen = set()
            while stack:
                block, prefix = stack.pop()
                if block in seen:
                    raise ArchiveError("%s: directory loop at block %d" % (path, block))
                seen.add(block)
                self._read_directory(pack.read_block(block), prefix, stack)
        finally:
            pack.close()

    def _read_directory(self, data, prefix, stack):
        sub_count, file_count = struct.unpack_from("<II", data, 0)
        subs = list(struct.iter_unpack("<II", data[8 : 8 + 8 * sub_count]))
        files_at = 8 + 8 * sub_count
        names_at = files_at + FILE_ENTRY.size * file_count

        def name(off):
            end = data.index(b"\0", names_at + off)
            return data[names_at + off : end].decode("utf-8", "replace")

        for i in range(file_count):
            n_off, flags, wt, size, stored, sha1, _ = FILE_ENTRY.unpack_from(
                data, files_at + FILE_ENTRY.size * i
            )
            self.entries.append(Entry(prefix + name(n_off), flags, wt, size, stored, sha1))
        for n_off, block in subs:
            stack.append((block, prefix + name(n_off) + "/"))


class ArchiveData:
    """A .archive: maps the SHA-1 of stored data to the block that holds it."""

    def __init__(self, path):
        self.pack = PackFile(path)
        info = self.pack.read_block(self.pack.info_block)
        if len(info) < 16 or info[:4][::-1] != ARCHIVE_MAGIC:
            raise ArchiveError("%s: info block is not an archive header" % path)
        _, count, root = struct.unpack_from("<III", info, 4)
        table = self.pack.read_block(root)
        if len(table) < 32 * count:
            raise ArchiveError("%s: hash table is cut short" % path)
        self.by_hash = {}
        for block, sha1, size in struct.iter_unpack("<I20sQ", table[: 32 * count]):
            self.by_hash[sha1] = (block, size)

    def locate(self, sha1):
        """Return (offset, size) of the stored bytes for this hash."""
        hit = self.by_hash.get(sha1)
        if hit is None:
            raise ArchiveError("hash %s not in archive" % sha1.hex())
        block, size = hit
        off, blen = self.pack.blocks[block]
        if blen != size:
            raise ArchiveError("block %d: table says %d bytes, block has %d" % (block, size, blen))
        return off, size

    def chunks(self, off, size):
        fh = self.pack.fh
        fh.seek(off)
        left = size
        while left:
            data = fh.read(min(CHUNK, left))
            if not data:
                raise ArchiveError("archive ends inside a file")
            left -= len(data)
            yield data

    def close(self):
        self.pack.close()


def decompress_stream(chunks, size):
    """Yield the uncompressed bytes of a flag-5 file.

    The stored data is five LZMA property bytes (properties byte, 32-bit
    dictionary size) followed directly by the range-coded stream: no length
    field. The length comes from the index, so we put the property bytes and
    that length in front, which makes it a standard .lzma ("LZMA alone") stream.
    """
    dec = lzma.LZMADecompressor(lzma.FORMAT_ALONE)
    first = True
    produced = 0
    for chunk in chunks:
        if first:
            if len(chunk) < 5:
                raise ArchiveError("LZMA stream too short")
            chunk = chunk[:5] + struct.pack("<Q", size) + chunk[5:]
            first = False
        while not dec.eof:
            out = dec.decompress(chunk, CHUNK)
            chunk = b""
            if out:
                produced += len(out)
                yield out
            if dec.needs_input:
                break
    if produced != size:
        raise ArchiveError("LZMA produced %d bytes, expected %d" % (produced, size))


def file_data(archive, entry, verify=True):
    """Yield the uncompressed content of an entry, checking hash and size."""
    off, stored = archive.locate(entry.sha1)
    if stored != entry.stored_size:
        raise ArchiveError("%s: index says %d stored bytes, archive %d" % (entry.path, entry.stored_size, stored))
    sha = hashlib.sha1()

    def raw():
        for c in archive.chunks(off, stored):
            sha.update(c)
            yield c

    if entry.flags == FLAG_STORED:
        if entry.size != stored:
            raise ArchiveError("%s: stored file with two sizes" % entry.path)
        out = raw()
    elif entry.flags == FLAG_LZMA:
        out = decompress_stream(raw(), entry.size)
    else:
        raise ArchiveError("%s: unknown compression flag %d" % (entry.path, entry.flags))
    for piece in out:
        yield piece
    if verify and sha.digest() != entry.sha1:
        raise ArchiveError("%s: SHA-1 of the stored data does not match the index" % entry.path)


def glob_to_regex(pattern):
    """Case-insensitive glob over '/' paths: * and ? stay in one directory, ** crosses."""
    pattern = pattern.replace("\\", "/")
    out = []
    i = 0
    while i < len(pattern):
        c = pattern[i]
        if pattern.startswith("**/", i):
            out.append("(?:.*/)?")
            i += 3
            continue
        if pattern.startswith("**", i):
            out.append(".*")
            i += 2
            continue
        out.append("[^/]*" if c == "*" else "[^/]" if c == "?" else re.escape(c))
        i += 1
    return re.compile("".join(out) + r"\Z", re.IGNORECASE)


def archive_path_for(index_path):
    return os.path.splitext(index_path)[0] + ".archive"


def cmd_list(args):
    index = Index(args.index)
    total = 0
    for e in sorted(index.entries, key=lambda e: e.path.lower()):
        print("%12d %s" % (e.size, e.path))
        total += e.size
    print("# %d files, %d bytes" % (len(index.entries), total), file=sys.stderr)
    return 0


def safe_join(outdir, rel):
    dest = os.path.normpath(os.path.join(outdir, rel))
    root = os.path.normpath(outdir)
    if dest != root and not dest.startswith(root + os.sep):
        raise ArchiveError("refusing to write outside the output directory: %s" % rel)
    return dest


def cmd_extract(args):
    index = Index(args.index)
    rx = glob_to_regex(args.glob)
    wanted = [e for e in index.entries if rx.match(e.path)]
    archive = ArchiveData(args.archive or archive_path_for(args.index))
    count = total = failures = 0
    try:
        for e in wanted:
            dest = safe_join(args.outdir, e.name if args.flat else e.path)
            os.makedirs(os.path.dirname(dest), exist_ok=True)
            try:
                with open(dest, "wb") as fh:
                    for piece in file_data(archive, e):
                        fh.write(piece)
            except ArchiveError as err:
                failures += 1
                print("error: %s" % err, file=sys.stderr)
                os.unlink(dest)
                continue
            count += 1
            total += e.size
    finally:
        archive.close()
    print("Extracted %d files (%.1f MiB) -> %s" % (count, total / 1048576.0, args.outdir))
    return 1 if failures else 0


def main(argv=None):
    ap = argparse.ArgumentParser(description="Unpack WildStar client archives.")
    sub = ap.add_subparsers(dest="cmd", required=True)
    p = sub.add_parser("list", help="print size and path of every file in an index")
    p.add_argument("index")
    p.set_defaults(fn=cmd_list)
    p = sub.add_parser("extract", help="extract files whose path matches a glob")
    p.add_argument("index")
    p.add_argument("glob", help="for example 'DB/*.tbl' or 'en-US.bin' (whole path, case-insensitive)")
    p.add_argument("outdir")
    p.add_argument("--flat", action="store_true", help="write file names only, no directories")
    p.add_argument("--archive", help="the .archive file (default: next to the index, same name)")
    p.set_defaults(fn=cmd_extract)
    args = ap.parse_args(argv)
    try:
        return args.fn(args)
    except (ArchiveError, OSError) as err:
        print("error: %s" % err, file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
