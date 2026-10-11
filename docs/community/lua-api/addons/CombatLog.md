# CombatLog

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Formats combat events into text on the Combat chat channel.

*Files:* `CombatLog.lua`, `CombatLog.xml`, `toc.xml` · 2082 lines of Lua

## Server-driven state it needs

- About 35 CombatLog* events (Damage, Heal, MultiHit, Absorption, Deflect, CCState, Interrupted, Death, Resurrect, Experience, Dispel, Immunity, Pet, Mount, LAS, BuildSwitch and others), each with a tEventArgs table
- Common tEventArgs fields: unitCaster, unitTarget, splCallingSpell, eDamageType, eCombatResult, nDamageAmount, nShield, nAbsorption, nOverkill, nGlanceAmount, bTargetKilled, bPeriodic, bMultiHit

## Notable logic

- Output goes through ChatSystemLib.PostOnChannel(ChatChannel_Combat); filters are console variables such as cmbtlog.disableOtherPlayers
- Also handles FactionFloater (reputation) and UpdatePathXp text

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [CombatLogAbsorption](../events/C.md#ev-combatlogabsorption) | traced (indirect) | ServerCombatLog |
| [CombatLogBuildSwitch](../events/C.md#ev-combatlogbuildswitch) | traced (indirect) | ServerCombatLog |
| [CombatLogCCState](../events/C.md#ev-combatlogccstate) | inferred from naming | ServerCombatLog |
| [CombatLogCCStateBreak](../events/C.md#ev-combatlogccstatebreak) | inferred from naming | ServerCombatLog |
| [CombatLogDamage](../events/C.md#ev-combatlogdamage) | inferred from naming | ServerCombatLog |
| [CombatLogDamageShields](../events/C.md#ev-combatlogdamageshields) | inferred from naming | ServerCombatLog |
| [CombatLogDeath](../events/C.md#ev-combatlogdeath) | traced (indirect) | ServerCombatLog |
| [CombatLogDeflect](../events/C.md#ev-combatlogdeflect) | traced (indirect) | ServerCombatLog |
| [CombatLogDelayDeath](../events/C.md#ev-combatlogdelaydeath) | traced (indirect) | ServerCombatLog |
| [CombatLogDispel](../events/C.md#ev-combatlogdispel) | traced (indirect) | ServerCombatLog |
| [CombatLogDurabilityLoss](../events/C.md#ev-combatlogdurabilityloss) | traced (indirect) | ServerCombatLog |
| [CombatLogElderPointsLimitReached](../events/C.md#ev-combatlogelderpointslimitreached) | inferred from naming | ServerCombatLog |
| [CombatLogExperience](../events/C.md#ev-combatlogexperience) | traced (indirect) | ServerCombatLog |
| [CombatLogFallingDamage](../events/C.md#ev-combatlogfallingdamage) | traced (indirect) | ServerCombatLog |
| [CombatLogHeal](../events/C.md#ev-combatlogheal) | traced (indirect) | ServerCombatLog |
| [CombatLogHealingAbsorption](../events/C.md#ev-combatloghealingabsorption) | traced (indirect) | ServerCombatLog |
| [CombatLogImmunity](../events/C.md#ev-combatlogimmunity) | traced (indirect) | ServerCombatLog |
| [CombatLogInterrupted](../events/C.md#ev-combatloginterrupted) | traced (indirect) | ServerCombatLog |
| [CombatLogKillPVP](../events/C.md#ev-combatlogkillpvp) | traced (indirect) | ServerCombatLog |
| [CombatLogKillStreak](../events/C.md#ev-combatlogkillstreak) | traced (indirect) | ServerCombatLog |
| [CombatLogLAS](../events/C.md#ev-combatloglas) | traced (indirect) | ServerCombatLog |
| [CombatLogLifeSteal](../events/C.md#ev-combatloglifesteal) | traced (indirect) | ServerCombatLog |
| [CombatLogModifyInterruptArmor](../events/C.md#ev-combatlogmodifyinterruptarmor) | traced (indirect) | ServerCombatLog |
| [CombatLogModifying](../events/C.md#ev-combatlogmodifying) | traced (indirect) | ServerCombatLog |
| [CombatLogMount](../events/C.md#ev-combatlogmount) | traced (indirect) | ServerCombatLog |
| [CombatLogMultiHeal](../events/C.md#ev-combatlogmultiheal) | inferred from naming | ServerCombatLog |
| [CombatLogMultiHit](../events/C.md#ev-combatlogmultihit) | inferred from naming | ServerCombatLog |
| [CombatLogMultiHitShields](../events/C.md#ev-combatlogmultihitshields) | inferred from naming | ServerCombatLog |
| [CombatLogPet](../events/C.md#ev-combatlogpet) | traced (indirect) | ServerCombatLog |
| [CombatLogReflect](../events/C.md#ev-combatlogreflect) | traced (indirect) | ServerCombatLog |
| [CombatLogResurrect](../events/C.md#ev-combatlogresurrect) | traced (indirect) | ServerCombatLog |
| [CombatLogStealth](../events/C.md#ev-combatlogstealth) | traced (indirect) | ServerCombatLog |
| [CombatLogString](../events/C.md#ev-combatlogstring) | inferred from naming | ServerCombatLog |
| [CombatLogTransference](../events/C.md#ev-combatlogtransference) | traced (indirect) | ServerCombatLog |
| [CombatLogVitalModifier](../events/C.md#ev-combatlogvitalmodifier) | traced (indirect) | ServerCombatLog |
| [FactionFloater](../events/F.md#ev-factionfloater) | client-internal |  |
| [PetDespawned](../events/P.md#ev-petdespawned) | traced (direct) | ServerPetDespawned |
| [PetSpawned](../events/P.md#ev-petspawned) | traced (direct) | ServerPetSpawned |
| [PlayerEquippedItemChanged](../events/P.md#ev-playerequippeditemchanged) | traced (direct) | ServerItemSwap |
| [UpdatePathXp](../events/U.md#ev-updatepathxp) | traced (direct) | ServerPathUpdateXP |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetConsoleVariable](../libraries/Apollo.md#fn-getconsolevariable) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 141 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 41 |  |
| [Apollo](../libraries/Apollo.md) | [SetConsoleVariable](../libraries/Apollo.md#fn-setconsolevariable) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 1 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PostOnChannel](../libraries/ChatSystemLib.md#fn-postonchannel) | 89 |  |
| [GameLib](../libraries/GameLib.md) | [GetControlledUnit](../libraries/GameLib.md#fn-getcontrolledunit) | 5 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerPets](../libraries/GameLib.md#fn-getplayerpets) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 175 |  |
| [Item](../libraries/Item.md) | [GetItemTypeName](../libraries/Item.md#fn-getitemtypename) | 2 |  |
| [Spell](../libraries/Spell.md) | [IsBeneficial](../libraries/Spell.md#m-isbeneficial) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetInterruptArmorValue](../libraries/Unit.md#m-getinterruptarmorvalue) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetVitalTable](../libraries/Unit.md#fn-getvitaltable) | 2 |  |
| [Unit](../libraries/Unit.md) | [IsMounted](../libraries/Unit.md#m-ismounted) | 5 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 16 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 12 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 2 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (15), `ButtonUncheck` (15), `ButtonSignal` (1)
