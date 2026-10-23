"""Every message the kit packs or reads, against bytes made by the server's own code.

The vectors in golden/vectors.json come from tools/botkit/golden/generate.exs:
server messages written by the server's encoders, client messages as the server's
test clients send them and as the server's readers read them back.
"""

from __future__ import annotations

import json
import math
import unittest
from pathlib import Path
from typing import Any

from bezgelor_botkit import client_messages as cm
from bezgelor_botkit import opcodes as op
from bezgelor_botkit import server_messages as sm
from bezgelor_botkit.entity_commands import Cmd, EntityCommand

VECTORS = json.loads((Path(__file__).parent / "golden/vectors.json").read_text())


def path_get(obj: Any, path: str) -> Any:
    """`a.0.b`: attributes, list indexes and dict keys (int keys tried first)."""
    for part in path.split("."):
        if isinstance(obj, dict):
            obj = obj[int(part)] if part.lstrip("-").isdigit() and int(part) in obj else obj[part]
        elif isinstance(obj, (list, tuple)):
            obj = obj[int(part)]
        else:
            obj = getattr(obj, part)
    return obj


def plain(value: Any) -> Any:
    """Tuples as lists, bytes as hex, int-keyed dicts with string keys: comparable with JSON."""
    if isinstance(value, (bytes, bytearray)):
        return value.hex()
    if isinstance(value, (list, tuple)):
        return [plain(v) for v in value]
    if isinstance(value, dict):
        return {str(k): plain(v) for k, v in value.items()}
    return value


def close(a: Any, b: Any) -> bool:
    if isinstance(a, float) or isinstance(b, float):
        return isinstance(a, (int, float)) and isinstance(b, (int, float)) and math.isclose(a, b, rel_tol=1e-6, abs_tol=1e-6)
    if isinstance(a, list) and isinstance(b, list):
        return len(a) == len(b) and all(close(x, y) for x, y in zip(a, b))
    if isinstance(a, dict) and isinstance(b, dict):
        return a.keys() == b.keys() and all(close(a[k], b[k]) for k in a)
    return a == b


def build_client(vector: dict) -> cm.Message:
    """The kit's encoder for a client vector, called with the vector's arguments."""
    fn = vector["function"]
    args = dict(vector["args"])
    if fn == "hello_auth":
        return cm.hello_auth(args["email"], bytes.fromhex(args["game_token"]))
    if fn == "hello_realm":
        return cm.hello_realm(args["account_id"], bytes.fromhex(args["session_key"]), args["email"])
    if fn == "entity_command":
        commands = [
            EntityCommand(Cmd.SET_POSITION, {"vector": tuple(args["position"])}),
            EntityCommand(Cmd.SET_ROTATION, {"vector": (args["yaw"], 0.0, 0.0)}),
        ]
        return cm.entity_command(args["time_ms"], commands)
    return getattr(cm, fn)(**args)


class ClientMessages(unittest.TestCase):
    def test_every_client_message_matches_the_server_side_bytes(self) -> None:
        for vector in VECTORS["client"]:
            with self.subTest(vector["name"]):
                opcode, payload = build_client(vector)
                self.assertEqual(opcode, vector["opcode"], "message id")
                self.assertEqual(payload.hex(), vector["hex"], "payload bytes")

    def test_the_server_read_back_what_the_kit_meant(self) -> None:
        reads = {v["name"]: v["read"] for v in VECTORS["client"]}
        self.assertEqual(reads["ClientCharacterCreate"]["character_creation_id"], 339)
        self.assertEqual(reads["ClientCharacterCreate"]["name"], "Botkitsample")
        self.assertEqual(reads["ClientHelloAuth"]["game_token"], "e6098de8edece48501ab23cd45ef6789")
        self.assertEqual(reads["ClientHelloAuth"]["email"], "bot@example.com")
        self.assertEqual(reads["ClientHelloRealm"]["session_key"], "00112233445566778899aabbccddeeff")
        self.assertEqual(reads["ClientCastSpell"]["bag_index"], 3)
        self.assertTrue(reads["ClientCastSpell"]["button_pressed"])
        self.assertEqual(reads["ClientEntityInteract"]["type"], cm.INTERACT_TALK)
        self.assertEqual(reads["ClientQuestAccept"], {"location": 300, "bag_index": 0, "quest_id": 3480})
        self.assertEqual(reads["ClientQuestComplete"]["reward_selection"], 2)
        self.assertEqual(reads["ClientLootItem"]["loot_unit_id"], 1610612801)
        self.assertEqual(reads["ClientChat (say)"]["message"], "Hello, Nexus")
        self.assertEqual(reads["ClientChat (say)"]["channel_type"], cm.ChatChannel.SAY)
        self.assertTrue(reads["ClientEntityCommand"]["complete"])
        self.assertEqual(reads["ClientEntityCommand"]["commands"][0], ["set_position", [4110.5, -658.25, -5145.75]])

    def test_velocity_and_defaults_commands_pack_like_the_union(self) -> None:
        # SetVelocity is three packed floats and a blend bit; the server's reader skips 49 bits.
        _, payload = cm.entity_command(
            1,
            [
                EntityCommand(Cmd.SET_VELOCITY, {"vector": (7.0, 0.0, -3.5)}),
                EntityCommand(Cmd.SET_POSITION, {"vector": (1.0, 2.0, 3.0)}),
            ],
        )
        from bezgelor_botkit.bitstream import BitReader
        from bezgelor_botkit.entity_commands import read_command

        r = BitReader(payload)
        self.assertEqual((r.u32(), r.u32()), (1, 2))
        velocity, position = read_command(r), read_command(r)
        self.assertEqual(velocity.fields["vector"], (7.0, 0.0, -3.5))
        self.assertEqual(position.fields["vector"], (1.0, 2.0, 3.0))
        self.assertEqual(r.position, 64 + 5 + 49 + 5 + 97)


class ServerMessages(unittest.TestCase):
    def test_every_server_message_decodes_to_what_the_server_wrote(self) -> None:
        for vector in VECTORS["server"]:
            with self.subTest(vector["name"]):
                decoded = sm.decode(vector["opcode"], bytes.fromhex(vector["hex"]))
                self.assertIsNotNone(decoded, f"no decoder for {op.name(vector['opcode'])}")
                for path, expected in vector["expect"].items():
                    actual = plain(path_get(decoded, path))
                    self.assertTrue(close(actual, expected), f"{path}: {actual!r} != {expected!r}")

    def test_every_full_decoder_reads_the_whole_payload(self) -> None:
        from bezgelor_botkit.bitstream import BitReader

        for vector in VECTORS["server"]:
            if vector["opcode"] in sm.PARTIAL:
                continue
            with self.subTest(vector["name"]):
                reader = BitReader(bytes.fromhex(vector["hex"]))
                sm.READERS[vector["opcode"]](reader)
                self.assertLess(reader.remaining, 8, "bits left beyond the final byte's padding")

    def test_entity_create_commands_place_the_unit(self) -> None:
        from bezgelor_botkit.entity_commands import position_of

        for vector in VECTORS["server"]:
            if vector["name"].startswith("ServerEntityCreate"):
                with self.subTest(vector["name"]):
                    decoded = sm.decode(vector["opcode"], bytes.fromhex(vector["hex"]))
                    self.assertEqual(len(decoded.commands), 8)
                    self.assertIsNotNone(position_of(decoded.commands))


class Opcodes(unittest.TestCase):
    def test_every_message_the_kit_uses_has_the_servers_id(self) -> None:
        for name, value in VECTORS["opcodes"].items():
            with self.subTest(name):
                self.assertEqual(getattr(op, name), value)

    def test_every_decoder_is_for_a_known_message(self) -> None:
        for opcode in sm.DECODERS:
            self.assertIn(opcode, op.NAMES)


if __name__ == "__main__":
    unittest.main()
