#!/usr/bin/env python3
"""Tests for logo.py (the Field Kit's title logo). Run:

    python3 -I tools/field_kit/test_logo.py
"""
import os
import re
import struct
import sys
import unittest

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import logo  # noqa: E402

ADDON = os.path.join(logo.ROOT, "addons/BezgelorFieldKit")


class Pieces(unittest.TestCase):
    def test_the_area_average_keeps_the_mean(self):
        pixels = [(0.0, 0.0, 0.0, float(i % 2)) for i in range(16)]
        out = logo.scale(4, 4, pixels, 2, 2)
        for p in out:
            self.assertAlmostEqual(p[3], 0.5)

    def test_trim_finds_the_opaque_box(self):
        pixels = [(0.0, 0.0, 0.0, 0.0)] * 25
        pixels[1 * 5 + 2] = (1.0, 1.0, 1.0, 1.0)
        pixels[3 * 5 + 3] = (1.0, 1.0, 1.0, 1.0)
        self.assertEqual(logo.trim(5, 5, pixels), (2, 1, 4, 4))


class Logo(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.pixels = logo.logo()
        cls.tga = logo.tga_bytes(cls.pixels)

    def test_the_texture_is_a_power_of_two_uncompressed_32_bit_tga_with_8_alpha_bits(self):
        (id_len, cmap_type, kind, _cmap_first, _cmap_len, _cmap_bits, _x, _y, width, height, bpp,
         descriptor) = struct.unpack("<BBBHHBHHHHBB", self.tga[:18])
        self.assertEqual((id_len, cmap_type, kind), (0, 0, 2))  # no id, no palette, true colour
        self.assertEqual((width, height), (logo.SIZE, logo.SIZE))
        self.assertEqual(width & (width - 1), 0)
        self.assertEqual(bpp, 32)
        self.assertEqual(descriptor & 0x0F, 8)  # 8 alpha bits
        self.assertEqual(descriptor & 0x20, 0)  # bottom-left origin, the TGA default
        self.assertEqual(len(self.tga), 18 + logo.SIZE * logo.SIZE * 4)

    def test_the_art_is_upright_fills_the_region_and_nothing_is_outside_it(self):
        size = logo.SIZE
        rw, rh = logo.REGION
        opaque = [i for i, p in enumerate(self.pixels) if p[3] > 0.5]
        xs = [i % size for i in opaque]
        ys = [i // size for i in opaque]
        self.assertGreater(max(xs) - min(xs), rw * 0.9)
        self.assertGreater(max(ys) - min(ys), rh * 0.85)
        outside = [p for i, p in enumerate(self.pixels) if (i % size) >= rw or (i // size) >= rh]
        self.assertTrue(all(p[3] == 0.0 for p in outside))

    def test_the_lettering_is_level(self):
        # The yellow lettering: its left and right ends sit at about the same height (the art's
        # own rise of a few degrees, not the old badge's 30).
        size = logo.SIZE
        yellow = []
        for i, p in enumerate(self.pixels):
            r, g, b, a = logo.unpremultiplied(p)
            if a > 0.9 and r > 0.8 and g > 0.55 and b < 0.35:
                yellow.append((i % size, i // size))
        left = [y for x, y in yellow if x < logo.REGION[0] * 0.3]
        right = [y for x, y in yellow if x > logo.REGION[0] * 0.6]
        self.assertTrue(left and right)
        rise = sum(left) / len(left) - sum(right) / len(right)
        self.assertLess(abs(rise), logo.REGION[1] * 0.12)

    def test_the_sprite_frames_show_the_region_of_this_texture(self):
        with open(os.path.join(ADDON, "FieldKitSprites.xml")) as f:
            sheet = f.read()
        frames = re.findall(r"<Frame [^>]*/>", sheet)
        self.assertTrue(frames)
        rw, rh = logo.REGION
        for frame in frames:
            attrs = dict(re.findall(r'(\w+)="([^"]*)"', frame))
            self.assertEqual(attrs["Texture"], "BezgelorFieldKit\\FieldKitLogo.tga")
            self.assertEqual([attrs["x%d" % i] for i in range(6)], ["0", "0", "0", "0", str(rw), str(rw)])
            self.assertEqual([attrs["y%d" % i] for i in range(6)], ["0", "0", "0", "0", str(rh), str(rh)])

    def test_the_committed_texture_is_current(self):
        with open(logo.OUTPUT, "rb") as f:
            self.assertEqual(f.read(), self.tga, "run python3 -I tools/field_kit/logo.py")


if __name__ == "__main__":
    unittest.main()
