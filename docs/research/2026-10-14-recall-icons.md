# Recall flyout icons (issue 395)

Client test, 2026-10-14: in the Recall flyout the house entry has its own icon, but the entries
the player read as "Thayd" and "the bind point" showed the same generic icon.

## What the client does

* `RecallFrame.lua` builds every button with `SetContentId(<recall command>)` on an
  `ActionBarButton` of `ContentType="GCBar"`; it has no sprite of its own. Commands: BindPoint
  0x12, House 0x13, Warplot 0x15, Illium 0x1C, Thayd 0x1D (`CodeEnumRecallCommand`).
* Each command's content class names one spell through a GameFormula and runs the same draw path
  (`0x1405c8ec0`, case 3): the formula's `dataint0` is a Spell4 id (`0x1405c7960` ->
  `0x1405c7620` stores it and its Spell4Base id), then the button needs an Ability item whose item
  id is that Spell4Base id (`0x1403c1780`). No item: strings cleared, nothing drawn.

  | Command | Update function | GameFormula | Spell4 | Spell4Base | Spell4Base icon |
  |---|---|---|---|---|---|
  | BindPoint | `0x14077f830` | 777 | 8568 "Recall - Transmat" | 7575 | `Icon_SkillMisc_UI_recall_transmat` |
  | House | `0x14077f8d0` | 778 | 38408 "Teleport to house" | 22919 | `ClientSprites:Icon_SkillMisc_UI_recall_housing` |
  | EscapeHouse | `0x14077faa0` | 801 | 41323 "Housing Escape" | 25520 | `Icon_ItemMisc_UI_Item_Crystal2` |
  | Warplot | `0x14077f9b0` | 838 | 42408 "Teleport to Warplot" | 26599 | `Icon_SkillMisc_Warplot_Recall` |
  | Illium | `0x14077fd60` | 1112 | 70865 "Teleport - Dominion - Illium - [10s cast]" | 47769 | `IconSprites:Icon_SkillMisc_Scientist_CreatePortal_HomeCity_Illium` |
  | Thayd | `0x14077fdd0` | 1111 | 70864 "Teleport - Exiles - Thayd - [10s cast]" | 47768 | `IconSprites:Icon_SkillMisc_Scientist_CreatePortal_HomeCity_Thayd` |

  (Thayd and Illium: 10 s cast, 30 min cooldown, `GameLib.GetTeleportThaydSpell` /
  `GetTeleportIlliumSpell` return the Spell4 of GameFormula 1111 / 1112, `0x1406fbf90` /
  `0x1406fbf40`.) The `/stuck` Recall spells 49881 / 49882 (GameFormula 971 / 972, base 32757 /
  32758) carry the same two icons as 7575 / 22919.
* The client's own art has one distinct texture per command: `UI/Icon/Skill/Misc/UI_recall_transmat`,
  `UI_recall_housing`, `Warplot_Recall`, `Scientist_CreatePortal_HomeCity_Thayd` and `_Illium`
  (`ClientData_listing.txt`). So retail data and art give distinct icons; identical icons would
  not be correct.
* The flyout lists Thayd or Illium only when `AbilityBook.GetAbilitiesList(Misc)` holds an active
  entry whose id is the base of that teleport spell. That list is the client's ability-book map
  (`0x1407478d0` -> `0x1403bb990`), filled from what the server sends.

## What we send

`AbilityPackets.system_abilities/0` gives every character three Ability items and book entries,
from GameFormula 777, 778 and 801: bases 7575, 22919 and 25520 (slots 500 to 502). These are the
spells the client's own formulas name, so Bind and House are right.

We send nothing for GameFormula 1111 / 1112 (bases 47768 / 47769), and `SpellLevel` has no row
for them, so a character never has a Thayd or Illium entry in the flyout from us. The
flyout therefore cannot show a real Thayd or Illium command today; whatever the player read as
"Thayd" was another entry (candidates: the bind point's text, or the house entry).

## Finding

* Not a wrong spell or item for Bind and House: they follow the client's formulas, and the data
  gives them different icons (`recall_transmat` vs `recall_housing`).
* The data does not give Thayd and the bind point the same icon (`HomeCity_Thayd` vs
  `recall_transmat`), so this cannot be closed as "same icon in retail".
* The cause of the shared generic icon is not settled from the decompile: the icon sprite is set
  by the button's content class through a virtual call we have not resolved (no vtable
  references in the Ghidra project), so we cannot say whether the client draws the spell's
  Spell4Base icon or the Ability item's. Both are consistent with the bind entry using the
  unprefixed name `Icon_SkillMisc_UI_recall_transmat` while the house entry uses
  `ClientSprites:Icon_SkillMisc_UI_recall_housing`; this is a guess, not evidence.

## Client check (for the next test)

Open the Recall flyout and hover each entry: write down how many entries there are, the
tooltip title of each and which icon each shows (house, a crystal, a recall-shard art, a
question mark). With a bind point and a house the expected entries are exactly two. A third
entry named Thayd would contradict the server code above and tell us a book entry for
47768 reaches the client by some other route.

## Open

Whether retail gave every character the Thayd / Illium teleport (and at which level or by which
unlock) is not settled; no retail source was found for it. Granting 47768 / 47769 needs that
answer first, and a handler for the game command (`GameCommandHandler` only knows 0x12, 0x13
and 0x14).
