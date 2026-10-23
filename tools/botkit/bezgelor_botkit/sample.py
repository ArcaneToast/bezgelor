"""The sample bot: log in, walk, fight one creature, loot it, talk to an NPC and take a quest.

    python3 -m bezgelor_botkit.sample --email me@example.com --data botkit-data.json

It prints every event it sees. The password comes from BOTKIT_PASSWORD or a
prompt. With a knowledge file (`--data`, see README) the bot finds a hostile
creature and a quest giver by itself; without one, name them:
`--creature 12345 --quest-giver 23456 --quest 3456`.
"""

from __future__ import annotations

import argparse
import asyncio
import getpass
import math
import os
import random
import string
import sys
import time

from . import events as ev
from .client import Bot, BotError
from .gamedata import START_VETERAN, Class, Faction, GameData, Race
from .state import QuestState, Unit, distance

CLASSES = {name.lower(): value for name, value in vars(Class).items() if not name.startswith("_")}
RACES = {name.lower(): value for name, value in vars(Race).items() if not name.startswith("_")}
FACTIONS = {"exile": Faction.EXILE, "dominion": Faction.DOMINION}
#: Faction2 "Friendly To All": neutral to players, but not a creature to pick a fight with.
FRIENDLY_TO_ALL = 219


def parse_args(argv: list[str] | None = None) -> argparse.Namespace:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--host", default="127.0.0.1", help="the server (login and auth servers)")
    p.add_argument("--sts-port", type=int, default=6600)
    p.add_argument("--auth-port", type=int, default=23115)
    p.add_argument("--world-host", help="use this address for the world server instead of the one handed out")
    p.add_argument("--email", required=True)
    p.add_argument("--password", help="default: $BOTKIT_PASSWORD, else asked")
    p.add_argument("--realm", type=int, help="move to this realm id first")
    p.add_argument("--name", help="play this character; created when missing (default: a new random name)")
    p.add_argument("--creation-id", type=int, help="CharacterCreation row for a new character")
    p.add_argument("--class", dest="class_name", default="warrior", choices=sorted(CLASSES))
    p.add_argument("--race", default="human", choices=sorted(RACES))
    p.add_argument("--faction", default="exile", choices=sorted(FACTIONS))
    p.add_argument("--data", help="knowledge file from scripts/extract_gamedata.py (names, factions, quest givers)")
    p.add_argument("--walk", type=float, default=8.0, help="metres to walk first (default 8)")
    p.add_argument("--creature", type=int, action="append", default=[], help="Creature2 id to fight (repeatable)")
    p.add_argument("--quest-giver", type=int, action="append", default=[], help="Creature2 id of a quest giver")
    p.add_argument("--quest", type=int, action="append", default=[], help="quest id to accept")
    p.add_argument("--search", type=float, default=250.0, help="how far to look for a creature or an NPC (metres)")
    p.add_argument("--quiet-moves", action="store_true", help="leave unit movements out of the printed stream")
    return p.parse_args(argv)


class Sample:
    def __init__(self, args: argparse.Namespace) -> None:
        self.args = args
        self.data = GameData.load(args.data) if args.data else None
        self.bot = Bot(args.host, sts_port=args.sts_port, auth_port=args.auth_port, world_host=args.world_host)
        self.started = time.monotonic()
        self.summary: list[str] = []
        # What happened, for scripts and tests that run the sample.
        self.walked = 0.0
        self.killed: Unit | None = None
        self.looted: list[ev.LootTaken] = []
        self.accepted: int | None = None

    # -- output ----------------------------------------------------------------------------------------

    def say(self, text: str) -> None:
        print(f"[{time.monotonic() - self.started:7.2f}] == {text}", flush=True)

    def describe(self, unit: Unit | None) -> str:
        if unit is None:
            return "nothing"
        name = self.data.creature_name(unit.creature_id) if self.data and unit.creature_id else None
        return f"{name} ({unit})" if name else str(unit)

    async def print_events(self) -> None:
        async for event in self.bot.events():
            if self.args.quiet_moves and isinstance(event, ev.UnitMoved):
                continue
            text = str(event)
            if isinstance(event, ev.UnitAppeared) and self.data:
                text = f"appeared: {self.describe(event.unit)}"
            elif isinstance(event, ev.QuestChanged) and self.data:
                title = self.data.quest_title(event.quest_id)
                text = f"{event} {title!r}" if title else text
            print(f"[{time.monotonic() - self.started:7.2f}] {text}", flush=True)

    # -- steps -------------------------------------------------------------------------------------------

    async def log_in(self) -> None:
        a = self.args
        password = a.password or os.environ.get("BOTKIT_PASSWORD") or getpass.getpass(f"password for {a.email}: ")
        info = await self.bot.login(a.email, password)
        self.say(f"logged in: account {info.account_id}, realm {info.realm_name!r}, world server {info.host}:{info.port}")
        realms = await self.bot.realms()
        for realm in realms:
            self.say(f"realm {realm.realm_id} {realm.name!r} status {realm.status}, {realm.character_count} characters")
        if a.realm is not None and a.realm != (self.bot.character_list.realm_id if self.bot.character_list else None):
            new = await self.bot.select_realm(a.realm)
            self.say(f"moved to realm {new.realm_name!r} at {new.host}:{new.port}")

    async def choose_character(self):
        a = self.args
        listed = await self.bot.characters()
        for c in listed.characters:
            self.say(f"character {c.id} {c.name!r} level {c.level} in world {c.world_id}")
        if a.name:
            for c in listed.characters:
                if c.name == a.name:
                    return c
        creation_id = a.creation_id
        if creation_id is None and self.data:
            creation_id = self.data.creation_id(
                CLASSES[a.class_name], RACES[a.race], FACTIONS[a.faction], start=START_VETERAN
            )
        if creation_id is None:
            raise BotError("to create a character, pass --creation-id or a knowledge file with --data")
        name = a.name or "Botkit" + "".join(random.choice(string.ascii_lowercase) for _ in range(5))
        character = await self.bot.create_character(name, creation_id)
        self.say(f"created {character.name!r} (character {character.id}, CharacterCreation {creation_id})")
        self.summary.append(f"created character {character.name} ({character.id})")
        return character

    async def walk(self) -> None:
        me = self.bot.me
        start = me.position
        yaw = me.rotation[0]
        # Forward along the facing (yaw 0 faces -z in the game's convention).
        goal = (start[0] - math.sin(yaw) * self.args.walk, start[1], start[2] - math.cos(yaw) * self.args.walk)
        self.say(f"walking {self.args.walk:.0f} m from {fmt(start)} to {fmt(goal)}")
        end = await self.bot.move_to(goal)
        self.walked = distance(start, end)
        self.summary.append(f"walked {self.walked:.1f} m to {fmt(end)}")

    def fight_rank(self, unit: Unit) -> int | None:
        """0 for a hostile creature, 1 for a neutral one the bot may fight, None for the rest."""
        if not unit.is_creature or not unit.alive or unit.creature_id is None:
            return None
        if self.args.creature:
            return 0 if unit.creature_id in self.args.creature else None
        if not self.data or (unit.level or 0) < 2:
            return None  # without knowledge, or an object (drop pods and the like are level 1)
        if self.data.quests_given(unit.creature_id) or self.data.quests_received(unit.creature_id):
            return None  # a quest giver or receiver: not to be fought
        if unit.faction == FRIENDLY_TO_ALL:
            return None  # only the ones some quest asks to kill can be fought (BezgelorWorld.Faction)
        return {"hostile": 0, "neutral": 1}.get(self.data.disposition(self.bot.me.faction, unit.faction))

    async def fight(self) -> Unit | None:
        bot = self.bot
        here = bot.me.position
        candidates = [
            u for u in bot.world.units.values()
            if self.fight_rank(u) is not None and distance(u.position, here) <= self.args.search
        ]
        candidates.sort(key=lambda u: (self.fight_rank(u), distance(u.position, here)))
        if not candidates:
            self.say("no creature to fight in reach; skipping the fight (name one with --creature)")
            return None
        for target in candidates[:3]:
            if await self.fight_one(target):
                return target
        return None

    async def fight_one(self, target: Unit) -> bool:
        bot = self.bot
        self.say(f"fighting {self.describe(target)}")
        await bot.move_near(target, 2.5)
        await bot.target(target)
        bot.start_auto_attack()
        start_health = target.health
        started = time.monotonic()
        slot_turn = 0
        try:
            while target.alive and target.guid in bot.world.units and bot.me.alive:
                elapsed = time.monotonic() - started
                if elapsed > 120 or (elapsed > 20 and target.health == start_health):
                    break  # out of reach, not attackable, or not hurt: try another
                if distance(bot.me.position, target.position) > 4.0:
                    await bot.move_near(target, 2.5)
                else:
                    await bot.face(target)
                slots = sorted(s for s in bot.world.action_set if s < 8)
                if slots:
                    slot = slots[slot_turn % len(slots)]
                    slot_turn += 1
                    try:
                        reply = await bot.cast(slot, target, timeout=2.0)
                        self.say(f"slot {slot}: {reply}")
                    except BotError as error:
                        self.say(f"slot {slot}: {error}")
                await asyncio.sleep(0.6)
        finally:
            await bot.stop_auto_attack()
        if target.alive and target.guid in bot.world.units:
            self.say(f"giving up on {self.describe(target)}")
            self.summary.append(f"fought {self.describe(target)} without killing it")
            return False
        self.say(f"killed {self.describe(target)}")
        self.killed = target
        self.summary.append(f"killed {self.describe(target)}")
        return True

    async def loot(self, victim: Unit) -> None:
        bot = self.bot
        # The pinatas come with the death; give them a moment.
        for _ in range(10):
            if any(entry.owner_unit_id == victim.guid for entry in bot.world.loot.values()):
                break
            await asyncio.sleep(0.3)
        mine = {uid: entry for uid, entry in bot.world.loot.items() if entry.owner_unit_id == victim.guid}
        if not mine:
            self.say("it dropped nothing")
            self.summary.append("no loot dropped")
            return
        taken = await bot.vacuum()
        for uid, entry in mine.items():
            if uid in bot.world.loot and uid in bot.world.units:
                # Not vacuumed (out of reach or not vacuumable): walk over and click the pinata.
                await bot.move_near(uid, 1.5)
                try:
                    taken.append(await bot.loot(uid))
                except BotError as error:
                    self.say(f"pinata {uid}: {error}")
        own = sum(1 for e in taken if e.grant.item.loot_unit_id in mine)
        self.say(f"took {own} of the {len(mine)} pinatas it dropped ({len(taken)} pinatas in all)")
        self.looted = taken
        self.summary.append("loot: " + (", ".join(str(t) for t in taken) or "nothing taken"))

    def offers(self, unit: Unit) -> list[int]:
        """The quests to try with a unit: --quest, or what the knowledge file says it gives that looks open."""
        if unit.creature_id is None or not unit.is_creature:
            return []
        if self.args.quest_giver and unit.creature_id not in self.args.quest_giver:
            return []
        if self.args.quest:
            return list(self.args.quest) if self.args.quest_giver else []
        if not self.data:
            return []
        world = self.bot.world
        level = self.bot.me.level or 1
        return [q.id for q in self.data.offers(unit.creature_id, level, world.completed_quests, set(world.quests))]

    def needs_prerequisite(self, quest_id: int) -> bool:
        q = self.data.quest(quest_id) if self.data else None
        return bool(q and q.prerequisite_id)

    async def take_quest(self) -> None:
        bot = self.bot
        here = bot.me.position
        givers = [
            u for u in bot.world.units.values()
            if self.offers(u) and distance(u.position, here) <= self.args.search
        ]
        # A giver with a quest that has no Prerequisite row first, then the nearest.
        givers.sort(key=lambda u: (self.needs_prerequisite(self.offers(u)[0]), distance(u.position, here)))
        if not givers:
            self.say("no quest giver in reach; skipping (name one with --quest-giver and --quest)")
            return
        for giver in givers[:3]:
            self.say(f"talking to {self.describe(giver)}")
            await bot.move_near(giver, 3.0)
            await bot.talk_to(giver)
            for quest_id in self.offers(giver):
                title = self.data.quest_title(quest_id) if self.data else None
                try:
                    change = await bot.accept_quest(quest_id, timeout=5.0)
                except BotError as error:
                    self.say(f"quest {quest_id} {title!r}: {error}")
                    continue
                state = QuestState(change.state).name.lower() if change.state else "?"
                self.say(f"accepted quest {quest_id} {title!r} ({state})")
                self.accepted = quest_id
                self.summary.append(f"accepted quest {quest_id} {title!r} from {self.describe(giver)}")
                return
        self.summary.append("no quest accepted")

    async def run(self) -> int:
        printer = asyncio.create_task(self.print_events())
        try:
            await self.log_in()
            character = await self.choose_character()
            me = await self.bot.enter_world(character)
            self.say(f"in the world as {me}")
            await asyncio.sleep(2.0)  # let the creatures around arrive
            await self.walk()
            victim = await self.fight()
            if victim is not None:
                await self.loot(victim)
            await self.take_quest()
            await self.bot.say("Botkit sample: done.")
            await asyncio.sleep(1.0)
        finally:
            await self.bot.close()
            await asyncio.sleep(0)
            printer.cancel()
        print("\nSummary:")
        for line in self.summary:
            print(f"  - {line}")
        return 0


def fmt(p: tuple[float, float, float]) -> str:
    return f"({p[0]:.1f}, {p[1]:.1f}, {p[2]:.1f})"


def main(argv: list[str] | None = None) -> int:
    try:
        return asyncio.run(Sample(parse_args(argv)).run())
    except BotError as error:
        print(f"error: {error}", file=sys.stderr)
        return 1
    except KeyboardInterrupt:
        return 130


if __name__ == "__main__":
    sys.exit(main())
