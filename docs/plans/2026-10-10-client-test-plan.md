# Client test plan (2026-10-10, evening)

Everything below is on `main` (local commits only) and the dev server runs it.
Each section says what to do, what you should see, and what to report if it
doesn't happen. Sections are independent; skip any you like.

Every server packet involved was checked against the client's own parser (the
oracle), and each feature has end-to-end tests in a zone instance. What the
tests can't tell is whether the client *behaves* as expected, which is what
this plan is for.

## Setup (already done)

- Dev database migrated (inventory locations). A backup from before the
  migration is in `~/bezgelor-backups/bezgelor_dev_before_inventory_migration.dump`
  (restore with `pg_restore -c -h localhost -p 5433 -U bezgelor -d bezgelor_dev <file>`).
- Tester has 25 gold (250000 copper) for vendor tests.
- Server restarted on the latest code.

**Tester is Exile** (faction 167; NexusForever's Faction enum has Exile = 167,
Dominion = 166; an earlier summary had this backwards). The Exile NPCs around
the crash site are friendly, and the Exile quests below are Tester's. The Yetis
near Tester are *neutral*: they only fight back when hit. The nearest creatures
that attack Exiles on sight are the Dominion soldiers (Swordsmen, Engineers,
Blasterbots, levels 5–6) about 240 units east, around (4380, -717, -5315).

## A. Combat

1. **Right-click pacing.** Hold right-click on a Yeti. Expected: one swing per
   second (the auto-attack has its own 1 s timer), not the earlier ~0.4 s. Key 1
   right after a swing should not be delayed by it.
2. **Corpses.** Kill a Yeti: the corpse fades out after 30 s, and the Yeti
   respawns at its spot after 5 minutes (its NexusForever respawn time).
   Verified 2026-10-10.
3. **Kinetic Energy.** After login, Rampage (key 2) is dim. Two Relentless
   Strikes hits (key 1) should light it up (the Kinetic Energy bar fills about
   180 per hit). Pressing Rampage with too little shows "Not enough Kinetic Energy".
4. **Mobs fight back (new).** Hit a Yeti (they're neutral) and stop. Expected:
   - it targets you, runs to you if needed and swings about every 2.5 s (the
     Yeti auto-attack, alternating its two swings);
   - your health bar drops (roughly 50–60 per hit against 600 health);
   - you show as in combat (combat UI / weapon out).
   For aggro, walk toward the Dominion soldiers east of the crash (see Setup):
   within about 15 units they attack you on their own (they use a generic
   one-handed sword attack; creatures' real abilities aren't in any client table).
   Report: no attack, wrong or missing animation, damage that seems far off, or
   creatures sliding instead of running.
5. **Chase and leash (new).** Get a Yeti on you and run away. It should chase
   at running speed and keep hitting when it catches you. Run more than about
   40 units from where the fight started: it gives up, runs back and heals to
   full, then resumes its patrol.
6. **Neutral creatures.** Creatures that aren't hostile only fight back when hit.
7. **Health regeneration (new).** Out of combat your health refills (about 2%
   per second).
8. **Kill experience (new).** Each kill gives experience: about 36 for a
   same-level Yeti (24 plus the 50% rest bonus). The XP bar should move and
   the combat log or chat may show the experience gained.

9. **Level up (new).** Tester is level 2 with 1400 experience; level 3 comes
   at 1710 (about nine Yeti kills, or quest C.5). Expected on level up: the
   level on your unit frame changes, your maximum health rises (character
   sheet stats follow the new level), and at levels 4, 5, 6... the new
   Warrior abilities appear in the ability book (Limited Action Set screen).
10. **Action bar edits (new).** Open the Limited Action Set screen, drag an
    ability onto the bar (or rearrange), confirm. Relog: the bar is as you
    left it (tiers, AMPs and action sets: section Q). With a different builder in slot 1, right-click attacks should
    use it (the auto-attack casts whichever builder is on the bar).

## B. Death and resurrection (new)

1. Let creatures kill you (stand in a group of Yetis).
2. Expected: you die (death animation), the resurrection window appears with
   **Wake Here** (free, no timer), and you control a ghost where you fell.
3. Click Wake Here. Expected: you're alive at that spot with half health, the
   ghost disappears and you control your character again. Creatures that
   killed you have gone back to their spots.
4. Report:
   - whether the resurrection window appears at all;
   - whether you could move the ghost (and whether moving it looks right);
   - any "Unhandled network message" in the client log.
   This flow is ported from NexusForever but has never been seen in a client.

## C. Quests

From `docs/research/2026-10-10-quests.md`; positions are in-game x, y, z.

1. **Commander Durek** (4125.6, -687.0, -5246.5): his dialog offers
   "Reporting for Duty". Accept: it shows in the tracker with two objectives.
2. Kill 8 yetis around (4161, -718, -5342): each kill moves the yeti objective
   by 1/8. **Note exactly what the tracker shows after the first kill.**
3. Free 3 Trapped Survivors (interact with them; they're among the yetis).
   Each should count toward the objective. Report whether a cast bar appears
   (the survivor's activate spell has a 2 s cast; the server credits the
   objective as soon as the client asks, like NexusForever) and whether the
   survivor reacts. With both objectives done, the quest turns in at Deadeye
   Brightland (4185.6, -722.7, -5695.5): 152 XP, 83 copper.
4. Relog: the quest and its progress are kept (test before turning in). Abandon it: it disappears and
   Durek offers it again.
5. **Nooks Barkbiter** (4208.9, -746.9, -5592.7): "Wreckage Refuge" completes
   at once: +76 XP, +20 copper; not offered again; kept after relog.
6. Optional: "Body in the Snow" (object at 3993.3, -653.9, -5674.0) and
   "Final Farewell" (Trooper Renzo at 4539.0, -732.1, -5724.0) for more XP;
   crossing 1710 total XP shows level 3 on the unit frame.
7. Report server log lines starting with `[Quest]`.

## D. Inventory and equipment

From `docs/research/2026-10-10-inventory.md`.

1. Log in: sword in the weapon slot, shield and armor in theirs, 25g shown,
   16 empty bag slots.
2. Drag the sword into the bag: it leaves your model and left-click punches.
   Equip it again: Sword Strike returns. Other players (if any) see the change.
3. Move items between bag slots; swap two items. Dropping the shield on the
   weapon slot is refused. Destroy an item. Relog: everything where you left it.
4. If hair or skin disappears after an equip change, report it.

## GM commands (new)

Typed in Say, open to everyone on the dev server. `!help` lists them.

- `!character level <n>` / `!character xp <amount>`: level up the normal way
  (stats, new abilities), e.g. `!character level 3` for Rapid Transport.
- `!item add <itemId> [quantity]`: into your bag.
- `!currency character add credits <amount>`.
- `!teleport ...`: see E.

## E. Travel (new)

GM chat commands are open to everyone on the dev server (`gm_commands_for_all`
in `config/dev.exs`). Type them in Say. Full details in
`docs/research/2026-10-10-travel.md`.

1. `!tele location 8911`: a short load, then you're about 75 m away. Fight
   something and check your ability bar (no duplicates or gaps).
2. Type it twice quickly: the second should give a "pending teleport" error.
3. `!tele coordinates 4150 -724 -5383` brings you back;
   `!tele coordinates 40000 0 0` gives an invalid-destination error and you
   can still move.
4. `!tele location 4552`: Gallow, Algoroc (another world). Relog: you log in
   there.
5. `!tele location 999999999`, `!tele`, `!nope`: each answers with a System
   chat line.
6. Rapid Transport needs level 3. From Gallow open Rapid Transport (interface
   menu), report whether nodes show as unlocked, pick Tremor Ridge: a 5 s cast,
   a load, arrival, and about a 1 h cooldown on the map afterwards.
7. While dead, `!tele` is refused.
8. Recall: decoded and logged only (the stuck window's buttons); report the
   `Recall request not handled` log lines.

## F. Vendors

Supply Officer Mazzu (creature 24491) is the only vendor with stock data
(NexusForever has no other). Get there with
`!tele coordinates -7663.98 -942.842 -683.979 870`, right-click him: 4
categories, 24 items. Buy item 13179 (−525 copper), sell it (+78, appears
under buyback), buy it back (−78).

## G. Since the first walkthrough (new)

1. **Creature attack animation (#62).** Hit a Yeti. Creatures now take the
   combat stance (StandState Stand, weapons out) when they enter combat, and
   drop it when they leave. Do Yeti swings animate now? Try
   `!creature attack 33251` as well. Does the Yeti look different in combat?
   Once it has evaded or died, does it look normal again?
2. **Kick knockdown.** Kick (key 3) a Yeti that's attacking you. It should be
   knocked down for 3 s (no attacks, no movement), with a debuff icon on its
   frame, then fight on. Report the icon and whether the knockdown animation
   plays. The small Kick icon above your own health bar from the last session:
   is it still there?
3. **Damage over time.** Any ability whose tooltip mentions damage over time
   should show a debuff on the target and tick numbers until it expires.
   (Warrior's low levels may have none; this is mainly for other classes.)
4. **Chat.** Say, Yell and `/e` emote text reach players within 155 units;
   Zone chat reaches the whole zone. With one client, check that your own
   line appears once (not twice) and that nothing errors.
5. **Emotes.** `/wave`, `/dance`: your character plays them. A second
   client in the zone should see them too.
6. **Rested experience.** Log out for at least 75 minutes and log back in:
   the XP bar shows a rested section, and kills give about 50% bonus XP until
   the section is used up. Quest XP doesn't use it.
7. **Level-up benefits.** After a level up, open the character sheet. Health
   and stats should follow the new level. At level 4 a new Warrior ability
   appears in the ability book.

## H. Flight-path taxis (new)

Details and the RE behind them: `docs/research/2026-10-10-taxis.md`. The
flight flies your own unit along the route's spline at 30 u/s (no table says
which taxi vehicle retail used).

1. `!tele location 4552` (Gallow, next to Flight Master Markus), then
   `!currency character add credits 2000`.
2. Right-click Markus: does the Taxi Vendor map open? Gallow should show as
   the origin, and Tremor Ridge, Prosperity and the Celestion nodes as
   unlocked. Prices: Tremor Ridge 531, Prosperity 132, Sylvan Glade 663 (via
   Prosperity).
3. Pick Tremor Ridge: the map closes, 531 credits are charged, and you fly
   for about 25 s and land at (3802, -999, -4550) with control back.
   **Report how the flight looks**: movement, height, animation, client
   errors.
4. During the flight, moving, jumping and `!tele` do nothing. Log out
   mid-flight: you log back in at the destination.
5. Not enough credits gives an error. Walking more than 30 m from Markus
   before picking a node gives "too far".
6. If the flight is broken: set `taxi_flight: :teleport` in `config/dev.exs`
   and restart. Taxis then teleport you to the destination.

## I. Groups, party chat, quest sharing (new)

Needs a second Exile character on a second account in a second client.
The full checklist is in `docs/research/2026-10-10-groups.md`.

1. `/invite Second`: Tester sees a one-member group frame, Second an invite.
   Decline, expiry (30 s) and accept all work. After accepting, both see a
   two-member frame with names, levels, health and the crown on the leader.
2. Health, level and map position of the other member update on your frame.
3. `/p hello` reaches the other member's Party channel.
4. A kill with the other member within 100 m gives both players full XP and
   quest kill credit.
5. Share Reporting for Duty from the quest log: the other member gets a share
   dialog and can accept it.
6. Promote, kick, leave, and logout/login (shown offline, then rejoined).
7. With one client: `/invite Nobody` gives "not found", `/invite Tester`
   gives "can't invite yourself".

## J. Paths (new)

Tester is a Soldier. Full checklist: `docs/research/2026-10-10-paths.md`.

1. Open the path log: Soldier, level 1, with the Northern Wilds episode.
2. `!path` lists the episode's missions with teleport ids.
3. `!path xp 300`: the path XP bar fills and level-up toasts appear, item 12886
   arrives at path level 3, and "Back into the Fray" appears in the ability book
   and path slot at level 4.
4. `!path mission complete 33` completes the mission (with sound) and adds
   path XP.
5. `!path unlock explorer`, `!path activate explorer`: the Explorer episode
   shows. `!path activate soldier` switches back.
6. `!character level 6`, `!teleport location 14686` (Algoroc). Kill creatures
   20931/20932: SWAT mission 716 counts to 5/5 and completes.
7. Relog: path XP, level, missions and abilities are kept.

## K. More quests (new)

Objective types beyond NexusForever: activating, entering areas and zones,
spell success, collecting items, communicator calls. Full notes and checklist:
`docs/research/2026-10-10-quest-objectives.md`. Report `[Quest]` log lines.

1. **Scattered Supplies (3741).** `!tele coordinates 4339 -751 -5679` takes you
   to Commander Durek (11066); accept it. Use 6 Exile Supply Crates nearby,
   e.g. (4327, -735, -5504), (4387, -742, -5518), (4437, -744, -5495). Each
   takes about a 2 s cast, and the tracker counts 1/6 to 6/6. Turn in at Durek.
2. **The Tower (3667), then Empowered Tower (3486).** These need Reporting for
   Duty done.
   - Deadeye Brightland gives The Tower. Use the Master Control Panel at
     (4146.6, -722.0, -5729.9) and turn it in there.
   - The panel then gives Empowered Tower. Walk north along the cables
     toward (4109, -683, -5881) and **note where the objective completes**
     (the area trigger radius is our design).
   - Kill 5 Crystal Guardians around (4026–4199, -695, -5830…-5919) and turn
     in at the panel.
3. **Securing the Area (3797).** From Durek after step 2: 8 yetis or
   Rootbrutes, 1/8 each. This never counted before.
4. **Communicator.** On a character without Reporting for Duty, cross into
   another Northern Wilds zone. Durek's call should come in, and you should be
   able to accept it with no NPC nearby. Abandon the quest: it comes back as a
   missed call.
5. Optional, **Fiery Distraction (3886)**: torch near (4560, -731, -5670), burn
   huts near (4622–4796, -725, …). Report what the tracker shows per hut.

## L. Mounts (new)

Ported from NexusForever; full notes in `docs/research/2026-10-10-mounts.md`.

1. `!mount unlock 2823`: a mount button appears above the action bar.
2. Click it (or `!mount summon 2823`): a 1.5 s cast bar, then you're riding
   the Equivar. WASD moves the mount, faster than running.
3. The dismount button (or `!mount dismount`): the mount goes and you stand
   where it was.
4. Mounted, press key 1: you dismount and Relentless Strikes goes off.
   Mounted, let a yeti hit you: you're knocked off.
5. Mounted, `!tele coordinates 4150 -724 -5383`: you arrive on foot and can move.
6. Relog: the mount button is still there. Optional: `!mount unlock 38544`
   (Flux hoverboard).
7. Report: no button, no cast, an invisible mount, the character moving
   instead of the mount, "Unhandled network message".

## M. Other classes (new)

Engineer, Esper, Medic, Stalker and Spellslinger: channels (Electrocute),
multiphase casts (Pulse Blast, Quick Draw), Charged Shot (hold and release),
ability charges, class resources and Focus, heals, absorbs, Gate. Steps in
`docs/research/2026-10-10-other-classes.md` (Client test checklist).
`!character resource <vital> <amount>` fills a resource (6: Psi Points /
Volatility / Actuators / Kinetic Energy, 8: Suit Power, 9: Spell Power, 15: Focus).

## O. Spell effects and auras, level 15 kits (new)

Buffs and debuffs with stacks and timers, absorb icons, interrupt armor
pips, stealth, Spell Surge, Engineer bots and the Geist, shields, knockback,
taunt, resource decay out of combat. Per class at level 15
(`!character level 15`, relog): steps in
`docs/research/2026-10-10-spell-effects.md` (Client test checklist). The
admin portal's character page has a Spells tab with the live auras.

## N. Admin portal announcements and zone instances (new)

The F1 cleanup removed the invented subsystems. The portal's announcements
used to be dropped silently. They now go out as ServerRealmBroadcast. Steps
are in `docs/research/2026-10-10-portal-audit.md` ("Client test
checklist"):

1. Broadcast at each of the three display tiers.
2. Broadcast to one zone.
3. Zone Instances page: player list and kick.
4. Item grant to an offline character.

Report what each tier shows: window, centre text, chat line.

## O. Friends, ignore, presence, whispers, channels, /who, chat moderation (new)

Needs a second Exile character on a second account in a second client. The
full checklist (26 steps, including the admin portal) and the open questions
are in `docs/research/2026-10-11-social.md`. The short version:

1. Login: Zone, Trade and Nexus channels exist and are named after the zone.
2. `/friend Second`: invite popup, accept, mutual; friends come online and go
   offline with a chat line; their zone and level update.
3. Ignore: whispers, channel lines, zone chat and group invites from an ignored
   player don't arrive, and the ignored player isn't told.
4. `/w`, reply, whisper to an offline name, away/busy auto-response, invisible.
5. `/join Tanks`, talk, owner/moderator/mute/kick/password; `/trade`, `/nexus`, `/z`.
6. `/who`, `/who Name`, `/who 3-5`.
7. Portal `/admin/social` and `/admin/chat`: log search, mute (the player is
   told, chat refused, ends by itself), GM whisper, announcement.

## P. Zone scripts: intro cinematics and the Kraggar world boss (new)

The full checklist and open questions are in
`docs/research/2026-10-11-scripting.md`. The short version:

1. `!script cinematic northern_wilds`: the drop-pod arrival plays (camera
   path, two subtitles, about 11 s) and control returns. Then
   `!script cinematic everstar` followed at once by `!script cinematic levian`:
   each waits for the previous one to end.
2. `!character level 50`, `!teleport coordinates 3545 -928 -3314 51`,
   `!script signal spawn_now`: Kraggar appears. Attack him: cast bars and red
   telegraphs that land where drawn, and he stands still while casting.
3. `!script damage 30` three times: a new phase each time (Tectonic Fracture,
   then Earthquake / Mega Quake / Giga Quake). `!script damage 100`: he dies
   ("has been defeated!"), experience.
4. Pull him again and run 60+ units away: he vanishes, "is reforming!", back
   2 minutes later at full health.
5. Portal `/admin/scripts`: the scripts of your zone, Trigger hook, Reload.

## Q. Bank, durability, repair, bind points and recall (new)

Full checklist with the `!teleport` commands for a banker, repair vendors and a
Transmat Terminal in Gallow and Thayd: `docs/research/2026-10-11-services.md`.

1. Gallow banker: right-click the Personal Depositron; the bank opens; deposit,
   withdraw, `!bank buyslot` (5 gold, a new bag slot opens), equip a bag in it.
2. `!durability set 15` / `set 0`: HUD damaged and broken alerts; broken gear gives
   no stats. Dying costs 10% per piece and shows "Your equipped items suffer a
   minor durability loss".
3. Gallow's Armorer Thaako or Weaponsmith Dunpepper: the Repair tab lists damaged
   items; compare its prices with `!durability`; repair one, repair all; a damaged
   item sells for less by its repair cost.
4. Gallow's Transmat Terminal: right-click, Yes; the Recall button appears. Recall
   from the vendors: 10 s cast, you arrive at the terminal, 20 min cooldown that
   survives a relog.
5. Portal: the character page's Bank, Durability and Bind point tabs and the
   player's read-only Services tab.

## R. Ability tiers, AMPs, action sets, stance (new)

Tester at level 15 (`!character level 15`, relog; `!currency character add
credits 10000` for respecs). The full checklist (11 steps, including the admin
portal's Abilities tab) and the open questions are in
`docs/research/2026-10-11-amps.md`. The short version:

1. Login: no ActionSetError, 6 ability points, 12 AMP power, action set 2 open.
2. Spend tier points on Relentless Strikes (first two upgrade pips), Save; the
   points drop, the pips persist, the cast uses the higher tier's numbers.
3. Take Assault AMPs along a chain; a second-ring AMP unlocks after 3 power
   in the first ring; stats change; relog keeps them.
4. Respec an AMP: the price is shown (about 137 copper per power) and charged.
5. Switch action sets with the arrows: separate bars, tiers and AMPs; refused
   within 5 s and in combat.
6. Change stance: the old buff leaves, the new one appears; relog keeps it.
7. Items, mounts and macros dragged on the action bars survive a relog.

## S. Public events and challenges (new)

Full checklist, the events of every starting world and their teleports:
`docs/research/2026-10-11-events-challenges.md`.

1. `!teleport coordinates 4392 -699 -5135 426` (Camp Icefury): the tracker
   shows "Dominion Ultrabot". Kill it (`!script damage 100` on it): the event
   completes, experience and credits, a medal in the summary; click the
   completed row for the scoreboard.
2. Log in to Northern Wilds: "Unlocked" for Rootbrute Slayer once. Kill a
   Rootbrute Grimspore (`!teleport coordinates 4495 -746 -5486 426`): the
   challenge starts (5:00), five kills give bronze and a reward, then a
   30-minute cooldown in the log.
3. `!challenge unlock 77`, `!challenge start 77`, `!challenge advance 77 3`
   twice and `2`: bronze, silver, gold.
4. Portal `/admin/events`: Start/Advance/End an event, the history; the
   character page's Events & Challenges tab.

## T. Path missions: holdouts, scans, vistas, settler builds (new)

Full checklist per path, GM commands and every starter mission's
`!teleport location`: `docs/research/2026-10-11-path-missions.md`.

1. Soldier: `!teleport location 8866`, right-click the beacon (or `!path holdout
   156`): holdout window, four yeti waves (boss last), "complete", mission 156
   done. `!path holdout 34` (timed, 60 s); leave a holdout: it fails.
2. Explorer (`!path activate explorer`): `!teleport location 8912`, path action
   at the overlook: vista 35 complete.
3. Scientist (`!path activate scientist`): scanbot key, `!teleport location
   16909`, target a Vitalium Crystal: 20% after ~3 s and a buff; five crystals.
4. Settler (`!path activate settler`): `!teleport location 17542`, right-click a
   Salvaged Machine Parts node; at the Settler's Reach depot (`!teleport
   coordinates 4250 -742 -5658 426`) right-click it, build the Medical Station
   (5 parts): mission 650 1/4, health buff around the depot.
5. Portal: character page Paths tab: missions, Complete / Reset (audited).
## U. Instanced maps, resets, lockouts; world entry (new)

Full steps in `docs/research/2026-10-11-instances.md` ("Client test
checklist"). In short:

1. Log in: the health bar's maximum is right from the first frame
   (`!character level 25`, relog: still right at once).
2. `!character level 23`, `!instance enter 3404`: Evil from the Ether's ship,
   at the entrance, populated. `!instance info`. Kill Kondovich (target,
   `!script damage 100`).
3. Right-click the "Return to Nexus" portal by the entrance: back where you
   were in Northern Wilds.
4. Enter again, log out and back in: still on the ship; `!instance leave`.
5. `/resetinstances`, then `!instance enter 3404`: a fresh ship.
6. Two accounts grouped: same ship; one leaves the group: the removal window
   with a 30 s countdown and Leave; a third ungrouped player gets its own ship.
7. Level 20 at Stormtalon's Lair's portal in Galeras
   (`!tele coordinates 5590 -997 -1780 51`): right-click: the instance settings
   window (Normal / Veteran or Prime); Enter: into the dungeon.
8. Level 50, `!instance enter 1462 veteran`, kill Experiment X-89: `/raidinfo`
   shows the save (next Wednesday); re-entering gives the same instance without
   him.
9. Portal: Zone Instances (instanced maps, Reset, teleport a player in), a
   character's Instances tab (lockouts, Reset).

## U. Guilds, circles, the guild bank, perks (new)

Needs a second Exile character on a second account in a second client. The
full checklist (24 steps, including the admin portal) and the open questions
are in `docs/research/2026-10-11-guilds.md`. The short version:

1. Tester (level 12, 10 gold: `!character level 12`,
   `!currency character add credits 100000`): register a guild at a registrar
   in Thayd (or `!guild create Tank Commanders`). The window opens, the
   nameplate and holomark show. If the registrar refuses, `!account
   entitlement add 38 1` and report.
2. Invite Second, accept; promote, demote, notes, message of the day, rank
   editor; guild chat (`/g`) and officer chat (`/o`).
3. `!guild influence 1000000` and `!guild perk 36`: bank tab 1. Deposit an
   item and credits, withdraw as Second, limits, moves inside the bank, the
   bank log; repair at a vendor paid by the guild.
4. Kick, quit, make leader; disband (refused while the bank holds anything).
5. A circle (`!guild circle Raid Night`) and Society chat.
6. Portal `/admin/guilds`: list, detail, GM kick, rename, bank edits,
   influence, perks, disband; the character page tabs; the audit log.

## V. Combat audit: retail rules (new)

The full audit and its 11-item checklist (C1-C11) are in
`docs/research/2026-10-11-combat-audit.md`. The short version, as Tester:

1. **Evade:** pull a yeti and run more than 40 m from where the fight began.
   Hits on it while it runs home show as immune; it gets home at full health.
2. **Moment of Opportunity:** `!character level 10`, target a yeti,
   `!creature attack 3943` (a 3 s charged attack). Kick it mid-cast. Check:
   - the cast bar stops;
   - its health bar turns purple;
   - it stands still about 4 s;
   - your hits deal about 1.5x.
3. **Interrupt armor:** a creature with pips loses one to Kick and regains it
   about 5 s later.
4. **Aggro by level:** at `!character level 8`, level 3-4 hostiles leave you
   alone.
5. **Respawn:** a normal creature comes back after 45-75 s (it was 5 minutes).
6. **Engineer bots:** both the Artillerybot and the Bruiser Bot fight your
   target.
7. **Taunts:** at `!character level 14`, use Atomic Surge (a 4 s taunt) and
   then, within 10 s, Plasma Blast (5 s) on the same creature. The second
   taunt lasts 75% (about 3.75 s).

## W. Housing core: residence, decor, remodel, privacy, plugs, neighbours (new)

Full steps in `docs/research/2026-10-11-housing.md` ("Client test
checklist"). In short:

1. Level 3: no House in the recall menu. `!character level 14`, relog: House
   appears (and `/stuck` Home); `!house info`.
2. `!house`: the sky plot, the housing bar, the datachron panel (if the
   loading screen hangs, report it). Escape on the bar: back out. Recall menu
   House and `/stuck` Home: home again.
3. `!house decor add 29 3`: place, move, rotate, scale, crate, destroy;
   relog: kept. Buy from the Vendor with credits.
4. Remodel roof, door, sky, music; rename; plugs (`!house plug 0 80`, a Water
   Well on a small plot).
5. Privacy Private / Public. Second account: neighbour invite and accept,
   roommate, visit (sees the decor move), sent out when made private, evict;
   the random list.
6. Portal `/admin/housing`: detail, add/remove decor, privacy, teleport,
   reset; character Housing tabs; audit log.

## X. Tradeskills, gathering and crafting (new)

Full steps in `docs/research/2026-10-11-crafting.md` ("Client test
checklist"). In short:

1. `!teleport coordinates 4205 -1041.9 -3980.8 51` (Gallow station).
   Tradeskills window: Cooking, Farmer, Runecrafting known.
2. Learn Mining and Relic Hunter (trainer or `!tradeskill learn 13`, `18`);
   swap and relearn (progress kept, cost, 24 h cooldown).
3. Gather the iron node, a relic node and Yellowbell near Gallow: pinatas,
   satchel, XP; refused without the tradeskill; respawn in 3-5 minutes.
4. Craft Yellowbell Serum (Technologist) at the station; a cooking grid craft
   (cursor, additives, hot/cold, discovery); a Weaponsmith circuit craft.
5. Talents (`!tradeskill points 1 6`): pick, refuse a second pick, reset.
6. Relog mid-craft (resume); portal tabs; the Fallen Trees of "A Fiery
   Escape" (#91).

## Y. Battlegrounds: Walatiki Temple (new)

Full steps in `docs/research/2026-10-12-battlegrounds.md` ("Client test
checklist"). Needs two clients. In short:

1. `!character level 10` on both; client 1: `!matching force 27 fast <name of 2>`.
   Both load into Walatiki Temple on opposite teams (Red/Blue) with a 10 s
   preparation; no damage in the preparation; the other player is an enemy.
2. In the match: take the neutral mask from a bowl (3 s cast, carrier buff, no
   sprint), place it at your totem (+1), steal the other totem's mask, drop one
   by dying, the other side takes or returns it; the tracker icons follow.
3. Fight: damage, the kill notice, no Death window, back at the base with the
   next wave (10 s with `fast`).
4. Five masks: scoreboard first, then the Victory/Defeat banner; Prestige paid;
   Leave works; leaving early blocks the queue for 15 minutes.
5. `/admin/matching`: teams, state, masks, kills; Close match; Force match.
## Z. Marketplace: commodity exchange and auction house (new)

Full steps in `docs/research/2026-10-12-marketplace.md` ("Client test
checklist"). In short (two accounts help):

1. `!teleport coordinates 4030 -842.4 -1831 51` (Thayd market square),
   `!currency character add credits 200000`, `!item add 15891 40`,
   `!item add 13176 3`.
2. Auctioneer Jazper: list the weapon (min bid, buyout; the cost shown equals
   the credits taken), search it, sort and page; a second account bids (too
   low is refused), outbids, buys out. Sales proceeds less 12%, bought items,
   refunds and returned items all arrive by mail from "Auction House".
3. Commodities Broker Dusa: sell 20 materials at 1 silver, a Buy Now, a buy
   order that partly fills (the seller is told), cancel (credits back by mail,
   the tax is not), the three-orders-per-side limit, "no orders found".
4. Portal `/admin/marketplace`: orders, auctions, charts, switches (windows
   close), GM cancels with refunds, audit log; the character Marketplace tab.
5. Restart with orders open: nothing lost, still matching.

## Test the guesses first

[docs/community/wildstar-delta.md](../community/wildstar-delta.md) lists everything
in Bezgelor that is not straight from retail data, by game area, with the basis
of every guess (boss ability cadences, pack placements, vendor stock, drop
pools, public event wiring, battleground rules). Where a section above touches
one of those areas, test the guesses first: they are the likeliest to be wrong,
and a screenshot, a video timestamp or a remembered number from retail turns a
guess into a reference. Report what you saw against the line in the document
(file and record are named there). The document is regenerated by
`python -I tools/provenance/report.py`; the convention is in
[docs/design/provenance.md](../design/provenance.md).

## Not in this round

- Loot tables: kills give credits and, half the time, a family junk item
  (designed; no real loot tables exist).
- Being merged as they finish (they get their own sections): other
  classes' cast methods and resources.
- Timed quests (none in the starting zones).
- Paths: holdouts, scans, vistas, datacubes and settler builds.
- Mail is in its own section; recall and bank are in P. Kinetic Energy draining
  out of combat.

## What I can test without you now

A headless client (`apps/bezgelor_world/test/e2e`) logs in through the real
protocol (encryption included), enters Northern Wilds, fights a Yeti, dies,
resurrects and teleports by chat command, with every packet the server sends
checked by the real client's parser. It found one broken login packet
(achievements) on its first run. What it can't tell is how the client
*behaves* (animations, UI, whether a window opens), which is what this plan
asks you to look at.
