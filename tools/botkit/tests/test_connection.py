"""The world connection against a stand-in server: framing, both keys, a request and a reply.

The stand-in plays the world server's side as `BezgelorProtocol.Connection` does it:
ServerHello inside ServerRealmEncrypted with the build key, the session key after
ClientHelloRealm, and the golden ServerCharacterList as the answer to ClientCharacterList.
"""

from __future__ import annotations

import asyncio
import json
import struct
import unittest
from pathlib import Path

from bezgelor_botkit import Bot
from bezgelor_botkit import opcodes as op
from bezgelor_botkit.bitstream import BitReader
from bezgelor_botkit.connection import frame
from bezgelor_botkit.crypto import PacketCrypt, key_from_auth_build, key_from_ticket

VECTORS = {v["name"]: v for v in json.loads((Path(__file__).parent / "golden/vectors.json").read_text())["server"]}
SESSION_KEY = bytes(range(16))


class StandInWorld:
    def __init__(self) -> None:
        self.crypt = PacketCrypt(key_from_auth_build())
        self.received: list[tuple[int, bytes]] = []
        self.hello_realm = asyncio.Event()

    async def send(self, writer: asyncio.StreamWriter, name: str) -> None:
        v = VECTORS[name]
        inner = self.crypt.encrypt(struct.pack("<H", v["opcode"]) + bytes.fromhex(v["hex"]))
        writer.write(frame(op.ServerRealmEncrypted, struct.pack("<I", len(inner) + 4) + inner))
        await writer.drain()

    async def handle(self, reader: asyncio.StreamReader, writer: asyncio.StreamWriter) -> None:
        await self.send(writer, "ServerHello")
        try:
            while True:
                size, opcode = struct.unpack("<IH", await reader.readexactly(6))
                payload = await reader.readexactly(size - 6)
                assert opcode == op.ClientEncrypted, op.name(opcode)
                inner = self.crypt.decrypt(payload[4:])
                (inner_opcode,) = struct.unpack_from("<H", inner)
                self.received.append((inner_opcode, inner[2:]))
                if inner_opcode == op.ClientHelloRealm:
                    self.crypt = PacketCrypt(key_from_ticket(SESSION_KEY))
                    await self.send(writer, "ServerMovementControl")
                elif inner_opcode == op.ClientCharacterList:
                    await self.send(writer, "ServerCharacterList")
        except asyncio.IncompleteReadError:
            pass
        finally:
            writer.close()


class WorldConnection(unittest.IsolatedAsyncioTestCase):
    async def test_hello_keys_request_and_reply(self) -> None:
        world = StandInWorld()
        server = await asyncio.start_server(world.handle, "127.0.0.1", 0)
        port = server.sockets[0].getsockname()[1]
        bot = Bot("127.0.0.1")
        try:
            bot._email = "bot@example.com"
            await bot._connect_world("127.0.0.1", port, SESSION_KEY, 3)
            characters = await bot.characters()
            self.assertEqual(characters.characters[0].name, "Botkitsample")

            for _ in range(100):  # the acknowledgement may still be on its way
                if any(o == op.Server0635 for o, _ in world.received):
                    break
                await asyncio.sleep(0.01)
            names = [op.name(o) for o, _ in world.received]
            self.assertEqual(names[0], "ClientHelloRealm")
            self.assertIn("ClientCharacterList", names)
            self.assertIn("Server0635", names, "ServerMovementControl acknowledged")
            ack = next(p for o, p in world.received if o == op.Server0635)
            self.assertEqual(BitReader(ack).u32(), 5, "with its ticket")
        finally:
            await bot.close()
            server.close()
            await server.wait_closed()

    async def test_walking_sends_positions_at_the_servers_rate_and_stops(self) -> None:
        from bezgelor_botkit.entity_commands import Cmd, read_command
        from bezgelor_botkit.state import EntityType, Unit

        world = StandInWorld()
        server = await asyncio.start_server(world.handle, "127.0.0.1", 0)
        port = server.sockets[0].getsockname()[1]
        bot = Bot("127.0.0.1")
        try:
            bot._email = "bot@example.com"
            await bot._connect_world("127.0.0.1", port, SESSION_KEY, 3)
            bot.world.guid = 1
            bot.world.units[1] = Unit(1, EntityType.PLAYER, position=(0.0, 0.0, 0.0))
            bot.world.update_interval_ms = 50

            end = await bot.move_to((0.0, 0.0, -1.0), speed=10.0, within=0.01)  # 0.5 m a step: two steps
            self.assertEqual(end, (0.0, 0.0, -1.0))

            walk = asyncio.create_task(bot.move_to((100.0, 0.0, 0.0), speed=10.0))
            await asyncio.sleep(0.12)
            await bot.stop()
            stopped = await walk
            self.assertGreater(stopped[0], 0.0)
            self.assertLess(stopped[0], 100.0)
            await asyncio.sleep(0.05)

            moves = []
            for opcode, payload in world.received:
                if opcode == op.ClientEntityCommand:
                    r = BitReader(payload)
                    r.u32()
                    moves.append([read_command(r) for _ in range(r.u32())])
            positions = [c.fields["vector"] for m in moves for c in m if c.command == Cmd.SET_POSITION]
            self.assertEqual(positions[:2], [(0.0, 0.0, -0.5), (0.0, 0.0, -1.0)])
            first = {c.command for c in moves[0]}
            self.assertEqual(first, {Cmd.SET_POSITION, Cmd.SET_VELOCITY, Cmd.SET_ROTATION})
            self.assertEqual({c.command for c in moves[1]}, {Cmd.SET_POSITION}, "unchanged values are not repeated")
            last = moves[-1]
            self.assertEqual([c.fields["vector"] for c in last if c.command == Cmd.SET_VELOCITY], [(0.0, 0.0, 0.0)])
        finally:
            await bot.close()
            server.close()
            await server.wait_closed()


if __name__ == "__main__":
    unittest.main()
