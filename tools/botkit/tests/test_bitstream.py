"""The bit stream: least significant bit first, no alignment between fields."""

from __future__ import annotations

import unittest

from bezgelor_botkit.bitstream import BitReader, BitWriter, EndOfMessage, pack_half, unpack_half


class Bits(unittest.TestCase):
    def test_fields_straddle_bytes(self) -> None:
        data = BitWriter().bits(3, 5).bits(0x1FFF, 13).bits(1, 1).to_bytes()
        self.assertEqual(data, bytes([0xE3, 0xFF, 0x07]))
        r = BitReader(data)
        self.assertEqual((r.bits(5), r.bits(13), r.bits(1)), (3, 0x1FFF, 1))

    def test_round_trip_every_kind(self) -> None:
        w = (
            BitWriter()
            .bits(5, 3)
            .u16(0xBEEF)
            .u32(0xDEADBEEF)
            .u64(0x0123456789ABCDEF)
            .i32(-2)
            .f32(-658.25)
            .wstring("Nexus é")
            .string("abc")
            .wstring_z("x@y")
            .raw(b"\x01\x02")
            .half(4.0)
        )
        r = BitReader(w.to_bytes())
        self.assertEqual(r.bits(3), 5)
        self.assertEqual(r.u16(), 0xBEEF)
        self.assertEqual(r.u32(), 0xDEADBEEF)
        self.assertEqual(r.u64(), 0x0123456789ABCDEF)
        self.assertEqual(r.i32(), -2)
        self.assertEqual(r.f32(), -658.25)
        self.assertEqual(r.wstring(), "Nexus é")
        self.assertEqual(r.string(), "abc")
        self.assertEqual(r.wstring_z(), "x@y")
        self.assertEqual(r.raw(2), b"\x01\x02")
        self.assertEqual(r.half(), 4.0)

    def test_long_wide_strings_use_the_extended_length(self) -> None:
        text = "a" * 200
        r = BitReader(BitWriter().wstring(text).to_bytes())
        self.assertTrue(r.flag())
        self.assertEqual(r.bits(15), 200)

    def test_reading_past_the_end_fails(self) -> None:
        with self.assertRaises(EndOfMessage):
            BitReader(b"\x00").bits(9)

    def test_packed_floats(self) -> None:
        for value in (0.0, 1.0, -1.0, 4.0, 7.0, 0.5, 100.0):
            self.assertEqual(unpack_half(pack_half(value)), value)


if __name__ == "__main__":
    unittest.main()
