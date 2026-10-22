#!/usr/bin/env python3
"""The Field Kit's corner badge: the Bezgelor logo, turned, with a soft shadow, as the add-on's
own texture (docs/design/field-kit.md, "The badge").

    python3 -I tools/field_kit/logo.py            # write addons/BezgelorFieldKit/FieldKitLogo.tga
    python3 -I tools/field_kit/logo.py --check    # fail when the committed texture is stale
    python3 -I tools/field_kit/logo.py --preview out.png   # also write a PNG to look at

From apps/bezgelor_portal/priv/static/images/bezgelor_logotype_b_squash.png (our own art, 1024x1024
RGBA): trimmed to the art, scaled down, turned ANGLE degrees counter-clockwise (the lettering rises
to the right, a badge slapped on the window's top-left corner), given a soft drop shadow, and
centred on a SIZE x SIZE canvas with room for the shadow. Written as an uncompressed 32-bit TGA
with alpha, the format the client loads from an add-on's folder.

Why the turn is baked in: the client can turn a window (Window:SetRotation, a form's Rotation)
but no shipped add-on turns an image that way, so the look would rest on an unproven path; a
pre-turned texture shows the same in any case. The in-game wobble only turns a few degrees
either side of this, through the sprite's own frame orientation, which shipped sprites use.

Standard library only (zlib), so the output is the same on every machine: a PNG reader for the
8-bit RGBA source, an area-average scale, a bilinear turn on premultiplied colour (supersampled
2x), a box-blur shadow, a TGA writer.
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
ANGLE = 30.0  # degrees, counter-clockwise; the art already rises about 5 degrees
PAD = 14  # room around the art for the shadow
SHADOW_OFFSET = (4, 6)  # pixels right and down
SHADOW_BLUR = 3  # box-blur radius, three passes (close to a Gaussian)
SHADOW_OPACITY = 0.45
SUPERSAMPLE = 2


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


def rotate(width, height, pixels, degrees):
    """Turn counter-clockwise by degrees about the centre, onto a canvas that holds it all;
    bilinear sampling of the premultiplied colour. Returns (w, h, pixels)."""
    t = math.radians(degrees)
    c, s = math.cos(t), math.sin(t)
    new_w = int(math.ceil(abs(width * c) + abs(height * s)))
    new_h = int(math.ceil(abs(width * s) + abs(height * c)))
    cx, cy = width / 2.0, height / 2.0
    ncx, ncy = new_w / 2.0, new_h / 2.0
    empty = (0.0, 0.0, 0.0, 0.0)
    out = []
    for y in range(new_h):
        dy = y + 0.5 - ncy
        for x in range(new_w):
            dx = x + 0.5 - ncx
            # Screen y grows downward: a counter-clockwise turn on screen maps back with +s.
            sx = c * dx - s * dy + cx - 0.5
            sy = s * dx + c * dy + cy - 0.5
            x0, y0 = int(math.floor(sx)), int(math.floor(sy))
            fx, fy = sx - x0, sy - y0
            acc = [0.0, 0.0, 0.0, 0.0]
            for (xx, yy, w) in ((x0, y0, (1 - fx) * (1 - fy)), (x0 + 1, y0, fx * (1 - fy)), (x0, y0 + 1, (1 - fx) * fy), (x0 + 1, y0 + 1, fx * fy)):
                if w and 0 <= xx < width and 0 <= yy < height:
                    p = pixels[yy * width + xx]
                    acc[0] += p[0] * w
                    acc[1] += p[1] * w
                    acc[2] += p[2] * w
                    acc[3] += p[3] * w
            out.append(tuple(acc) if acc[3] > 0 else empty)
    return new_w, new_h, out


def box_blur(width, height, values, radius):
    """One horizontal and one vertical box blur of a flat list of floats."""
    def blur_line(line):
        n = len(line)
        out = [0.0] * n
        size = 2 * radius + 1
        acc = sum(line[0 : min(n, radius + 1)])
        for i in range(n):
            out[i] = acc / size
            right, left = i + radius + 1, i - radius
            if right < n:
                acc += line[right]
            if left >= 0:
                acc -= line[left]
        return out

    rows = [blur_line(values[y * width : (y + 1) * width]) for y in range(height)]
    flat = [v for row in rows for v in row]
    cols = [blur_line(flat[x::width]) for x in range(width)]
    return [cols[x][y] for y in range(height) for x in range(width)]


# -- the badge ----------------------------------------------------------------------------------


def badge(source=SOURCE):
    """The finished SIZE x SIZE badge: premultiplied (r, g, b, a) floats, row by row from the top."""
    width, height, rows = read_png(source)
    pixels = premultiplied(width, height, rows)
    width, height, pixels = crop(width, pixels, trim(width, height, pixels))

    # Scale so the turned box is SUPERSAMPLE times the canvas: the turn runs at that size.
    t = math.radians(ANGLE)
    turned_w = width * math.cos(t) + height * math.sin(t)
    turned_h = width * math.sin(t) + height * math.cos(t)
    fit = SIZE * SUPERSAMPLE / max(turned_w, turned_h)
    work_w = max(1, int(round(width * fit)))
    work_h = max(1, int(round(height * fit)))
    pixels = scale(width, height, pixels, work_w, work_h)
    width, height, pixels = rotate(work_w, work_h, pixels, ANGLE)
    # Trimmed again (the turned box has empty corners), then down to fill the canvas less PAD.
    width, height, pixels = crop(width, pixels, trim(width, height, pixels, 0.004))
    fill = (SIZE - 2 * PAD) / max(width, height)
    small_w = max(1, int(round(width * fill)))
    small_h = max(1, int(round(height * fill)))
    pixels = scale(width, height, pixels, small_w, small_h)

    # Centre it on the canvas, nudged up-left by half the shadow's offset.
    ox = (SIZE - small_w) // 2 - SHADOW_OFFSET[0] // 2
    oy = (SIZE - small_h) // 2 - SHADOW_OFFSET[1] // 2
    art = [(0.0, 0.0, 0.0, 0.0)] * (SIZE * SIZE)
    for y in range(small_h):
        for x in range(small_w):
            art[(oy + y) * SIZE + ox + x] = pixels[y * small_w + x]

    alpha = [0.0] * (SIZE * SIZE)
    sx, sy = SHADOW_OFFSET
    for y in range(SIZE):
        for x in range(SIZE):
            fx, fy = x - sx, y - sy
            if 0 <= fx < SIZE and 0 <= fy < SIZE:
                alpha[y * SIZE + x] = art[fy * SIZE + fx][3]
    for _ in range(3):
        alpha = box_blur(SIZE, SIZE, alpha, SHADOW_BLUR)

    # The art over its shadow (premultiplied "over": the shadow is black).
    out = []
    for i in range(SIZE * SIZE):
        r, g, b, a = art[i]
        shadow = alpha[i] * SHADOW_OPACITY * (1.0 - a)
        out.append((r, g, b, a + shadow))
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
    parser.add_argument("--preview", help="also write the badge as a PNG to this path")
    parser.add_argument("--out", default=OUTPUT)
    args = parser.parse_args(argv)

    pixels = badge()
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
