# Leap's landing, cut short: repeated cast ids

Client report (after the delayed-Proxy fix of `2026-10-13-leap-landing.md`, #321): "Leap landed and
did damage, but the landing animation still felt a bit cut off."

**Cause.** The server numbered each caster's casts from 1 (`Spell.Caster` `next_cast_id`, one counter
per player or creature, and a new one per zone instance). The client keeps every spell object in one
table keyed by that id and, when a ServerSpellStart carries an id it already holds, re-uses the old
object and replays the old spell's start visuals on the old caster. The creature Leap lands on swings
back about 200 ms after the landing; its swing carried the id of one of the player's earlier casts
(in the zone test, Leap's own id 1), so the client played that earlier ability (or Leap's start again)
on the player, cutting the landing.

**Fix.** Cast ids now come from one server-wide sequence (`Caster.next_cast_id/0`, the VM's monotonic
unique integer, wrapped to 1..2^32-1), as NexusForever's `GlobalSpellManager.NextCastingId`.

## What the client does with the cast id (WildStar64.exe 1.7.8.16042)

* **One table for all casters.** The spell manager (global at 0x140c65b70) looks spells up by the id
  alone (0x140561c30, a hash map at +0x7a0). ServerSpellGo, ServerSpellFinish (0x1403ee438),
  ServerSpellInterrupted (0x1405a5550), ServerSpellBuffRemove (0x1405a5aa0), ServerSpellRemove
  (0x1403ee1fe) and ServerSpellBuffRemoveSingle (0x1403ee349) all find their spell that way.
* **A repeated id re-uses the old object.** ServerSpellStart's handler (0x1405a51a0) calls
  0x140561780: when the id is already in the table it does not create a spell but re-links the old one
  to its old caster (0x14053fbf0) and re-schedules its telegraphs (0x14053d850). The handler then
  overwrites the positions and starts that object again (0x14053dd00 -> 0x140540c10), which plays the
  OLD spell's start visuals, its primary caster animation among them, on the OLD caster (spell +0x154).
  The following ServerSpellGo runs the old spell's Go visuals.
* **Nothing is ever dropped without a packet.** A spell leaves the table only on ServerSpellFinish,
  ServerSpellInterrupted, its last target's ServerSpellBuffRemove, a failed ServerSpellCastResult or the
  caster's removal; there is no timeout. We send ServerSpellFinish only for channels and multiphase
  casts (#392), so every id a client has seen stays taken for the whole session, and with per-caster
  counters any creature's early casts collided with the player's.
* NexusForever: `Spell` takes `CastingId = GlobalSpellManager.Instance.NextCastingId`, one counter for
  the server.

## The packets of a Leap at a creature (zone test `test/spell/leap_landing_test.exs`)

| t (ms) | Packet | Cast id before | Cast id now |
|---|---|---|---|
| 0 | ServerSpellStart 32128 Leap | 1 | unique |
| ~11 | ServerSpellCooldownStart, ServerSpellGo 32128 | 1 | |
| ~11 | ServerSpellStart / Go 43051 (ForcedMove: the client jumps), ServerEntityCommand SetPosition (others) | 2 | unique |
| ~720 | ServerUnitEnteredCombat, ServerSpellStart / Go 43046 (landing hit), ServerCombatLog | 3 | unique |
| ~730 | ServerSpellStart / Go 54606 (Add Cell), ServerEntityStatUpdateFloat | 4 | unique |
| **~890** | ServerEntityAggroSwitch, the creature's ServerSpellStart / Go 33251 (Yeti auto-attack) | **1, Leap's id** | unique |

The new test fails on the old code with exactly that: `a cast id repeats: [{.., 32128, 1}, {.., 43051, 2},
{.., 43046, 3}, {.., 54606, 4}, {.., 33251, 1}]`. In a real session the player's counter runs higher
than a fresh creature's, so the creature's swing replays an older ability of the player's rather than
Leap; either way the landing is cut. The dev log of the report (2026-10-14 09:20:21) shows the timing:
landing hit at 22.560, the player entering combat at 22.786.

The test also checks that no ServerSpellFinish / Interrupted / Remove / BuffRemove goes out for Leap's
casts in the 1.5 s window, that the landing hit comes 650-1,100 ms after the jump at the landing point,
and the client oracle accepts every packet.

## The other candidates, ruled out

* **The server ending the cast.** No ServerSpellFinish, Interrupted, Remove or CastResult goes out for
  Leap's casts. Finish would not stop the visuals anyway (reason 8 skips the visual stop 0x14053fd20).
* **Movement.** The SetPosition sent at take-off is dropped by the caster's own client (0x14057a830
  applies ServerEntityCommand only when unit +0xD50 is 0; the ForcedMove mover 0x14039fff0 runs only
  when it isn't). The client makes the jump itself and tells the server with its own entity commands
  (0x14057a190). The server sends no movement control or correction during the jump.
* **Timing.** The landing hit at 700 ms matches the tables (Spell4Effects 99534 delayTime 700) and the
  client's own timeline for Leap (camera shake VisualEffect 23920, startDelay 700).
* **A missing landing visual.** Leap's visuals, the 2H_Cast_Action_06 sequence (VisualEffect 6368)
  included, belong to 32128 and the client plays them itself; 43046's group 8565 has only target
  visuals, 54606 none.
* **Entering combat.** For a unit on the ground ServerUnitEnteredCombat changes the idle set and the
  combat state (0x14045c500); the sheath animations (Default_Sheath / Unsheath, ModelSequence
  6708-6710) are only for other movement modes.

## Found on the way (filed)

* #392: ordinary casts never get ServerSpellFinish, so the client keeps every spell object.
* #393: the player's own casts are answered with ServerSpellStart, not ServerSpellConfirmCast, so the
  object the client creates when the player casts is never bound.
* #394: ServerSpellGo target entries always carry TargetFlags 1; the client plays target visuals (hit
  reactions, impacts) only for bit 0x4.

## Designed values

* "Cast ids (ServerUniqueId) come from one server-wide sequence, wrapped to 1..2^32-1"
  (docs/design/designed-values.md, Spells: auras and effects): the single sequence is NexusForever's
  and the client's; the wrap is ours.

## Client test checklist (#391)

As Exile Warrior "Tester", Northern Wilds:

1. `!character level 4` if Leap isn't on the bar. Use a few other abilities first, so there are
   earlier casts on record.
2. Leap at a hostile creature 15-20 m away (or `!creature attack` one). The slam should play to its end
   (ground-hit burst, camera shake); the creature's first swing back shouldn't interrupt it or make your
   character play a different ability.
3. Fight on for a minute: when creatures hit you, your character shouldn't flash into one of your own
   ability animations, and the creatures' attack animations should play.
4. Leap again from out of combat in Sprint mode (sprint stops as you enter combat): the landing should
   still play out.
