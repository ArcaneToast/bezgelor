"""The packet cipher, RC4 and SRP6 against values the server's crypto code produced."""

from __future__ import annotations

import json
import unittest
from pathlib import Path

from bezgelor_botkit.crypto import (
    RC4,
    PacketCrypt,
    game_token_bytes,
    key_from_auth_build,
    key_from_ticket,
    srp6_respond,
    srp6_verify_server,
)

CRYPTO = json.loads((Path(__file__).parent / "golden/vectors.json").read_text())["crypto"]


class PacketCipher(unittest.TestCase):
    def test_keys(self) -> None:
        self.assertEqual(key_from_auth_build(), CRYPTO["auth_key"])
        self.assertEqual(key_from_ticket(bytes.fromhex(CRYPTO["session_key"])), CRYPTO["ticket_key"])

    def test_encrypt_matches_the_server(self) -> None:
        sample = CRYPTO["sample"].encode()
        self.assertEqual(PacketCrypt(CRYPTO["auth_key"]).encrypt(sample).hex(), CRYPTO["encrypted_auth"])
        self.assertEqual(PacketCrypt(CRYPTO["ticket_key"]).encrypt(sample).hex(), CRYPTO["encrypted_ticket"])

    def test_decrypt_inverts_the_server(self) -> None:
        crypt = PacketCrypt(CRYPTO["ticket_key"])
        self.assertEqual(crypt.decrypt(bytes.fromhex(CRYPTO["encrypted_ticket"])), CRYPTO["sample"].encode())

    def test_round_trip_any_length(self) -> None:
        crypt = PacketCrypt(key_from_auth_build())
        for n in (0, 1, 7, 8, 9, 127, 128, 129, 1000):
            data = bytes(range(256)) * 4
            self.assertEqual(crypt.decrypt(crypt.encrypt(data[:n])), data[:n])


class Rc4(unittest.TestCase):
    def test_state_carries_over_like_the_server(self) -> None:
        rc4 = RC4(bytes.fromhex(CRYPTO["rc4_key"]))
        self.assertEqual(rc4.process(b"first message").hex(), CRYPTO["rc4"][0])
        self.assertEqual(rc4.process(b"second message").hex(), CRYPTO["rc4"][1])


class Srp6(unittest.TestCase):
    def test_the_server_accepts_the_proof_and_both_sides_share_the_key(self) -> None:
        s = CRYPTO["srp"]
        proof = srp6_respond(
            s["email"], s["password"], bytes.fromhex(s["salt"]), bytes.fromhex(s["b"]), private_a=int(s["a_private"], 16)
        )
        self.assertEqual(proof.a.hex(), s["a"])
        self.assertEqual(proof.m1.hex(), s["m1"], "M1 the server's SRP6 verified")
        self.assertEqual(proof.session_key.hex(), s["key"], "the server's session key")
        self.assertTrue(srp6_verify_server(proof, bytes.fromhex(s["m2"])), "the server's M2")

    def test_a_wrong_password_gives_another_proof(self) -> None:
        s = CRYPTO["srp"]
        proof = srp6_respond(s["email"], "wrong", bytes.fromhex(s["salt"]), bytes.fromhex(s["b"]), private_a=int(s["a_private"], 16))
        self.assertNotEqual(proof.m1.hex(), s["m1"])


class GameToken(unittest.TestCase):
    def test_guid_to_the_bytes_the_auth_server_matches(self) -> None:
        token = CRYPTO["game_token"]
        self.assertEqual(game_token_bytes(token["guid"]).hex(), token["bytes"])


if __name__ == "__main__":
    unittest.main()
