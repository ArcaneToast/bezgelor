# Doomthorn the Ancient (retired)

A launch-era Galeras world boss. Reloaded (29 Sep 2015) replaced him with King
Plush. Labels as in [the raids README](../raids/README.md).

| | | Label |
|---|---|---|
| Creature | 45570 "Doomthorn the Ancient", internal "[WB] Retired - Doomthorn the Ancient - Boss **Corpse**" (difficulty 0, level 50). The client keeps only the corpse. | derived (Creature2 45570) |
| Corpse spawn | nf-worlddb `Alizar/Galeras.sql`: world 51, area 980 Mudraker Roost (Crosswind Fields, Eastern Galeras), (6251.9, -896.7, -2468.1) | derived (nf-worlddb capture) |
| Location (public record) | the wiki gives "ca. (6247 - 2485)", which matches the corpse spawn above | reference: https://wildstar.gamepedia.com/Doomthorn_the_Ancient (archive) |
| Public event | 591 "Kill Doomthorn the Ancient" on jabbithole. **Not present** in this client's PublicEvent table. | reference: jabbithole (archive); derived (absence) |
| Stats (2014) | level 22 Prime, 2,902,520 HP. He used the stemdragon spell list (Lashing Jaw 6562, Whipping Bite 6561, Net of Thorns, Pollinate, Psychotropic Spores). | reference: jabbithole (archive) |
| Respawn (2014) | "respawn[s] much more frequently" than the others | reference: http://dulfy.net/2014/07/24/wildstar-world-boss-raid-attunement-guide/ |
| Achievement | "Doom Go Boom", title "Doomfeller" | reference: Patch 09/11/2014 (https://wildstar.fandom.com/wiki/Patch_09/11/2014) |

**Recommendation:** don't build him. Spawn the corpse as decoration at the
captured position, as the 2017 client does.

## Level 2 (2026-10-13)

Level 1 and Level 2 are the same for him: there is no fight to build. Full account:
`docs/research/2026-10-13-world-bosses-level-2b.md`; the check is `test/bezgelor_world/script/doomthorn_test.exs`.

* **The final game has no Doomthorn encounter.** The Reloaded patch (2015-09-29) replaced him with King Plush, and the client's tables
  keep only the corpse: Creature2 45570 is "[WB] Retired - Doomthorn the Ancient - Boss Corpse" (difficulty 0); no `[WB]` Spell4 row names him (the stemdragon kit of 2014 is gone; the only other trace is Creature2 57056,
  "[OLD][WB] Retired - Doomthorn the Ancient - Crazy Eyes Hallucination", the same family as Dreamspore's vegetable 57055); and there
  is no PublicEvent 591 (Jabbithole's event for him) in the table. Derived (the tables) and
  reference (patch notes).
* **What the server does: the corpse.** Creature2 45570 stands at the captured position (6251.9, -896.7, -2468.1) in Eastern (world 51,
  Mudraker Roost): the zone spawn from the NexusForever world database capture, faction 241, with the capture's stat overrides. Nothing
  scripts it, it gives no credit and starts no event. Derived (capture).
* **Older facts, kept as history** (launch era, Drop 1 to 5): level 22 Prime, 2,902,520 health (Jabbithole, archived), "around 2.9 million HP"
  and a short respawn (Dulfy, 2014-07-24), spells Lashing Jaw, Whipping Bite and Pollinate; the achievement "Doom Go Boom" and the title
  Doomfeller (patch of 2014-09-11: the world boss quest tracks him). Not for the final game.
* **Not built, on purpose:** a launch-era fight (wrong era; the spells are not in the final tables) and the achievement (the Reloaded
  patch converted the world boss achievements, "all associated titles are still accessible").
