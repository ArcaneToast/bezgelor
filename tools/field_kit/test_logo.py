#!/usr/bin/env python3
"""Tests for logo.py (the Field Kit's corner badge). Run:

    python3 -I tools/field_kit/test_logo.py
"""
import math
import os
import struct
import sys
import unittest

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import logo  # noqa: E402


class Pieces(unittest.TestCase):
    def test_a_turn_keeps_a_solid_square_solid_in_the_middle_and_grows_the_canvas(self):
        solid = [(1.0, 0.0, 0.0, 1.0)] * (10 * 10)
        w, h, out = logo.rotate(10, 10, solid, 45.0)
        self.assertEqual((w, h), (15, 15))
        self.assertAlmostEqual(out[7 * w + 7][3], 1.0)
        self.assertEqual(out[0][3], 0.0)  # the corners stay empty

    def test_a_counter_clockwise_turn_lifts_the_right_end(self):
        # A bar along the top-left to top-right edge, turned 90 degrees counter-clockwise, ends up
        # along the left edge (screen coordinates, y down).
        w, h = 4, 2
        bar = [(0.0, 0.0, 0.0, 1.0 if y == 0 else 0.0) for y in range(h) for x in range(w)]
        nw, nh, out = logo.rotate(w, h, bar, 90.0)
        self.assertEqual(nh, 4)
        left = [out[y * nw + x][3] for y in range(nh) for x in range(nw // 2)]
        right = [out[y * nw + x][3] for y in range(nh) for x in range((nw + 1) // 2, nw)]
        self.assertGreater(sum(left), sum(right))

    def test_the_area_average_keeps_the_mean(self):
        pixels = [(0.0, 0.0, 0.0, float(i % 2)) for i in range(16)]
        out = logo.scale(4, 4, pixels, 2, 2)
        for p in out:
            self.assertAlmostEqual(p[3], 0.5)

    def test_a_box_blur_spreads_but_keeps_the_sum(self):
        values = [0.0] * 81
        values[40] = 1.0
        out = logo.box_blur(9, 9, values, 1)
        self.assertAlmostEqual(sum(out), 1.0)
        self.assertAlmostEqual(out[40], 1.0 / 9)


class Badge(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.pixels = logo.badge()
        cls.tga = logo.tga_bytes(cls.pixels)

    def test_the_texture_is_a_256_square_32_bit_tga_with_alpha(self):
        header = struct.unpack("<BBBHHBHHHHBB", self.tga[:18])
        self.assertEqual(header[2], 2)  # uncompressed true colour
        self.assertEqual((header[8], header[9]), (logo.SIZE, logo.SIZE))
        self.assertEqual((header[10], header[11]), (32, 8))
        self.assertEqual(len(self.tga), 18 + logo.SIZE * logo.SIZE * 4)

    def test_the_art_fills_the_canvas_less_the_shadow_room_and_the_corners_are_clear(self):
        size = logo.SIZE
        opaque = [i for i, p in enumerate(self.pixels) if p[3] > 0.5]
        xs = [i % size for i in opaque]
        ys = [i // size for i in opaque]
        self.assertGreater(max(xs) - min(xs), size * 0.75)
        self.assertGreater(max(ys) - min(ys), size * 0.5)
        for x, y in ((0, 0), (size - 1, 0), (0, size - 1), (size - 1, size - 1)):
            self.assertLess(self.pixels[y * size + x][3], 0.01)

    def test_the_lettering_rises_to_the_right(self):
        # The yellow lettering: its right end sits higher than its left end.
        size = logo.SIZE
        yellow = []
        for i, p in enumerate(self.pixels):
            r, g, b, a = logo.unpremultiplied(p)
            if a > 0.9 and r > 0.8 and g > 0.55 and b < 0.35:
                yellow.append((i % size, i // size))
        left = [y for x, y in yellow if x < size * 0.35]
        right = [y for x, y in yellow if x > size * 0.65]
        self.assertTrue(left and right)
        slope = (sum(left) / len(left) - sum(right) / len(right)) / (size * 0.5)
        self.assertGreater(math.degrees(math.atan(slope)), 20.0)

    def test_the_shadow_falls_below_and_right(self):
        size = logo.SIZE
        below = sum(p[3] for i, p in enumerate(self.pixels) if i // size > size * 0.85)
        above = sum(p[3] for i, p in enumerate(self.pixels) if i // size < size * 0.05)
        self.assertGreater(below, above)

    def test_the_committed_texture_is_current(self):
        with open(logo.OUTPUT, "rb") as f:
            self.assertEqual(f.read(), self.tga, "run python3 -I tools/field_kit/logo.py")


if __name__ == "__main__":
    unittest.main()
