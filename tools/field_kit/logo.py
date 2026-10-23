#!/usr/bin/env python3
"""The Field Kit's title logo: the Bezgelor logo, upright, as the add-on's own texture
(docs/design/field-kit.md, "The title logo").

    python3 -I tools/field_kit/logo.py            # write addons/BezgelorFieldKit/FieldKitLogo.tga
    python3 -I tools/field_kit/logo.py --check    # fail when the committed texture is stale
    python3 -I tools/field_kit/logo.py --preview out.png   # also write a PNG to look at

From apps/bezgelor_portal/priv/static/images/bezgelor_logotype_b_squash.png (our own art, 1024x1024
RGBA): trimmed to the art, scaled to fit REGION less PAD on each side, and placed at the top left
of a SIZE x SIZE canvas. The sprite (FieldKitSprites.xml) shows the REGION part of the canvas, so
its frame's x4/x5 and y4/y5 are REGION's width and height. Written as an uncompressed 32-bit TGA
with alpha, bottom-left origin: the client reads an add-on's own image file through D3DX
(D3DXCreateTextureFromFileInMemoryEx), which takes it as it is.

Standard library only (zlib), so the output is the same on every machine: a PNG reader for the
8-bit RGBA source, an area-average scale, a TGA writer.
"""
import argparse
import math
import os
import struct
import sys
import zlib

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SOURCE = os.path.join(ROOT, "apps/bezgelor_portal/priv/static/images/bezgelor_logotype_b_squash.png")
OUTPUT = os.path.join(ROOT, "addons/BezgelorFieldKit/FieldKitLogo.tga")

SIZE = 256  # the texture, a power of two
REGION = (256, 170)  # the part the sprite shows: about the art's own shape (1.51 : 1)
PAD = 2  # clear pixels around the art, so the edges do not bleed when scaled


# -- PNG ----------------------------------------------------------------------------------------


def read_png(path):
    """(width, height, rows): rows of RGBA bytes, for an 8-bit RGBA or RGB, non-interlaced PNG."""
    with open(path, "rb") as f:
        data = f.read()
    if data[:8] != b"\x89PNG\r\n\x1a\n":
        raise ValueError("not a PNG")
    pos, idat, header = 8, [], None
    while pos < len(data):
        (length,) = struct.unpack(">I", data[pos : pos + 4])
        kind = data[pos + 4 : pos + 8]
        body = data[pos + 8 : pos + 8 + length]
        pos += 12 + length
        if kind == b"IHDR":
            header = struct.unpack(">IIBBBBB", body)
        elif kind == b"IDAT":
            idat.append(body)
        elif kind == b"IEND":
            break
    width, height, depth, colour, _comp, _filter, interlace = header
    if depth != 8 or colour not in (2, 6) or interlace != 0:
        raise ValueError("only 8-bit RGB or RGBA, non-interlaced PNGs are read")
    bpp = 4 if colour == 6 else 3
    raw = zlib.decompress(b"".join(idat))
    stride = width * bpp
    rows, prev, pos = [], bytearray(stride), 0
    for _ in range(height):
        kind = raw[pos]
        line = bytearray(raw[pos + 1 : pos + 1 + stride])
        pos += 1 + stride
        unfilter(kind, line, prev, bpp)
        rows.append(line if bpp == 4 else to_rgba(line))
        prev = line
    return width, height, rows


def unfilter(kind, line, prev, bpp):
    n = len(line)
    if kind == 1:
        for i in range(bpp, n):
            line[i] = (line[i] + line[i - bpp]) & 255
    elif kind == 2:
        for i in range(n):
            line[i] = (line[i] + prev[i]) & 255
    elif kind == 3:
        for i in range(n):
            left = line[i - bpp] if i >= bpp else 0
            line[i] = (line[i] + ((left + prev[i]) >> 1)) & 255
    elif kind == 4:
        for i in range(n):
            a = line[i - bpp] if i >= bpp else 0
            b = prev[i]
            c = prev[i - bpp] if i >= bpp else 0
            p = a + b - c
            pa, pb, pc = abs(p - a), abs(p - b), abs(p - c)
            pred = a if pa <= pb and pa <= pc else (b if pb <= pc else c)
            line[i] = (line[i] + pred) & 255
    elif kind != 0:
        raise ValueError("bad PNG filter %d" % kind)


def to_rgba(line):
    out = bytearray()
    for i in range(0, len(line), 3):
        out += line[i : i + 3] + b"\xff"
    return out


def write_png(path, width, height, pixels):
    """pixels: a flat list of (r, g, b, a) floats 0..1, row by row from the top."""
    raw = bytearray()
    for y in range(height):
        raw.append(0)
        for x in range(width):
            raw += bytes(to_byte(c) for c in pixels[y * width + x])

    def chunk(kind, body):
        return struct.pack(">I", len(body)) + kind + body + struct.pack(">I", zlib.crc32(kind + body) & 0xFFFFFFFF)

    with open(path, "wb") as f:
        f.write(b"\x89PNG\r\n\x1a\n")
        f.write(chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 6, 0, 0, 0)))
        f.write(chunk(b"IDAT", zlib.compress(bytes(raw), 9)))
        f.write(chunk(b"IEND", b""))


# -- images: flat lists of premultiplied (r, g, b, a) floats ------------------------------------


def to_byte(v):
    return max(0, min(255, int(round(v * 255.0))))


def premultiplied(width, height, rows):
    out = []
    for row in rows:
        for x in range(width):
            r, g, b, a = row[4 * x : 4 * x + 4]
            af = a / 255.0
            out.append((r / 255.0 * af, g / 255.0 * af, b / 255.0 * af, af))
    return out


def trim(width, height, pixels, threshold=0.03):
    """The smallest box holding every pixel more opaque than threshold: (x0, y0, x1, y1)."""
    xs, ys = [], []
    for y in range(height):
        base = y * width
        for x in range(width):
            if pixels[base + x][3] > threshold:
                xs.append(x)
                ys.append(y)
    return min(xs), min(ys), max(xs) + 1, max(ys) + 1


def crop(width, pixels, box):
    x0, y0, x1, y1 = box
    out = []
    for y in range(y0, y1):
        out.extend(pixels[y * width + x0 : y * width + x1])
    return x1 - x0, y1 - y0, out


def scale(width, height, pixels, new_w, new_h):
    """Area-average resample (each output pixel averages the source area it covers)."""
    out = []
    sx, sy = width / new_w, height / new_h
    for oy in range(new_h):
        fy0, fy1 = oy * sy, (oy + 1) * sy
        for ox in range(new_w):
            fx0, fx1 = ox * sx, (ox + 1) * sx
            acc = [0.0, 0.0, 0.0, 0.0]
            total = 0.0
            for y in range(int(fy0), min(height, int(math.ceil(fy1)))):
                wy = min(fy1, y + 1) - max(fy0, y)
                if wy <= 0:
                    continue
                base = y * width
                for x in range(int(fx0), min(width, int(math.ceil(fx1)))):
                    wx = min(fx1, x + 1) - max(fx0, x)
                    if wx <= 0:
                        continue
                    w = wx * wy
                    p = pixels[base + x]
                    acc[0] += p[0] * w
                    acc[1] += p[1] * w
                    acc[2] += p[2] * w
                    acc[3] += p[3] * w
                    total += w
            out.append(tuple(c / total for c in acc) if total else (0.0, 0.0, 0.0, 0.0))
    return out



# -- the logo -----------------------------------------------------------------------------------


def logo(source=SOURCE):
    """The finished SIZE x SIZE canvas: premultiplied (r, g, b, a) floats, row by row from the top,
    with the upright art centred in REGION (top left) and nothing outside it."""
    width, height, rows = read_png(source)
    pixels = premultiplied(width, height, rows)
    width, height, pixels = crop(width, pixels, trim(width, height, pixels))

    fit = min((REGION[0] - 2 * PAD) / width, (REGION[1] - 2 * PAD) / height)
    small_w = max(1, int(round(width * fit)))
    small_h = max(1, int(round(height * fit)))
    pixels = scale(width, height, pixels, small_w, small_h)

    ox = (REGION[0] - small_w) // 2
    oy = (REGION[1] - small_h) // 2
    out = [(0.0, 0.0, 0.0, 0.0)] * (SIZE * SIZE)
    for y in range(small_h):
        for x in range(small_w):
            out[(oy + y) * SIZE + ox + x] = pixels[y * small_w + x]
    return out


def unpremultiplied(pixel):
    r, g, b, a = pixel
    if a <= 0:
        return (0.0, 0.0, 0.0, 0.0)
    return (r / a, g / a, b / a, a)


def tga_bytes(pixels):
    """An uncompressed 32-bit TGA (type 2), bottom-left origin, 8 alpha bits, BGRA."""
    header = struct.pack("<BBBHHBHHHHBB", 0, 0, 2, 0, 0, 0, 0, 0, SIZE, SIZE, 32, 8)
    body = bytearray()
    for y in range(SIZE - 1, -1, -1):
        for x in range(SIZE):
            r, g, b, a = unpremultiplied(pixels[y * SIZE + x])
            body += bytes((to_byte(b), to_byte(g), to_byte(r), to_byte(a)))
    return header + bytes(body)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    parser.add_argument("--check", action="store_true", help="fail when the committed texture is stale")
    parser.add_argument("--preview", help="also write the logo as a PNG to this path")
    parser.add_argument("--out", default=OUTPUT)
    args = parser.parse_args(argv)

    pixels = logo()
    data = tga_bytes(pixels)

    if args.preview:
        write_png(args.preview, SIZE, SIZE, [unpremultiplied(p) for p in pixels])

    if args.check:
        try:
            with open(args.out, "rb") as f:
                current = f.read()
        except OSError:
            current = None
        if current != data:
            print("%s is stale: run python3 -I tools/field_kit/logo.py" % os.path.relpath(args.out, ROOT))
            return 1
        print("%s is up to date" % os.path.relpath(args.out, ROOT))
        return 0

    with open(args.out, "wb") as f:
        f.write(data)
    print("wrote %s (%d x %d, %d bytes)" % (os.path.relpath(args.out, ROOT), SIZE, SIZE, len(data)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
