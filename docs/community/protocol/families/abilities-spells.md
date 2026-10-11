# Abilities & Spells

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

74 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0096 | [ClientGameCommand](#0x0096) | C→S | 5 | emulator-verified |
| 0x0097 | [ClientActivateUnitCast](#0x0097) | C→S | 2 | emulator-verified |
| 0x0098 | [ClientCastBindPointSpell](#0x0098) | C→S | 2 | emulator-verified |
| 0x009a | [ClientCastSpell](#0x009a) | C→S | 4 | emulator-verified |
| 0x009b | [ClientMoveToCast](#0x009b) | C→S | 5 | emulator-verified |
| 0x009d | [ClientCastObjectiveAbility](#0x009d) | C→S | 4 | emulator-verified |
| 0x00b1 | [ClientRequestActionSetChanges](#0x00b1) | C→S | 7 | emulator-verified |
| 0x00b2 | [ServerActionSetClearCache](#0x00b2) | S→C | 1 | emulator-verified |
| 0x00b3 | [ClientActivateUnit](#0x00b3) | C→S | 1 | emulator-verified |
| 0x00c2 | [ClientCastServiceToken](#0x00c2) | C→S | 2 | emulator-verified |
| 0x00e3 | [ClientCastDefaultAttack](#0x00e3) | C→S | 1 | emulator-verified |
| 0x0143 | [ServerSpell0x143](#0x0143) | S→C | 0 | emulator-verified |
| 0x014a | [ServerAbilityRemove](#0x014a) | S→C | 2 | emulator-verified |
| 0x0151 | [ClientRespecAmps](#0x0151) | C→S | 3 | emulator-verified |
| 0x0152 | [ServerAmpRespecResult](#0x0152) | S→C | 3 | emulator-verified |
| 0x0169 | [ServerAbilityPoints](#0x0169) | S→C | 2 | oracle-verified |
| 0x016a | [ClientNonSpellActionSetChanges](#0x016a) | C→S | 4 | emulator-verified |
| 0x016c | [ServerShowActionBar](#0x016c) | S→C | 3 | emulator-verified |
| 0x016f | [ClientSetStance](#0x016f) | C→S | 1 | emulator-verified |
| 0x0172 | [ServerPlaneVisibilitySpellSlingerVoid](#0x0172) | S→C | 2 | emulator-verified |
| 0x0174 | [ClientSetSpec](#0x0174) | C→S | 1 | emulator-verified |
| 0x0175 | [ServerSpecChanged](#0x0175) | S→C | 2 | emulator-verified |
| 0x017a | [ClientAbilityBookActivateSpell](#0x017a) | C→S | 2 | emulator-verified |
| 0x017b | [ServerSpellUpdate](#0x017b) | S→C | 4 | oracle-verified |
| 0x019d | [ServerActionSet](#0x019d) | S→C | 5 | oracle-verified |
| 0x019f | [ServerStanceChanged](#0x019f) | S→C | 1 | emulator-verified |
| 0x01a0 | [ServerAbilityBook](#0x01a0) | S→C | 2 | oracle-verified |
| 0x01a1 | [ServerAmpPowerUpdate](#0x01a1) | S→C | 1 | emulator-verified |
| 0x01a2 | [ClientCommitAmpSpec](#0x01a2) | C→S | 2 | emulator-verified |
| 0x01a3 | [ServerAmpList](#0x01a3) | S→C | 3 | oracle-verified |
| 0x0237 | [ServerInteractionChange](#0x0237) | S→C | 1 | oracle-verified |
| 0x025f | [ServerMissileActorAdd](#0x025f) | S→C | 7 | emulator-verified |
| 0x0260 | [ServerMissileActorListAdd](#0x0260) | S→C | 2 | emulator-verified |
| 0x0261 | [ServerSpellVisualListAdd](#0x0261) | S→C | 2 | emulator-verified |
| 0x0263 | [ServerSpellVisualAdd](#0x0263) | S→C | 7 | emulator-verified |
| 0x0264 | [ServerSpellVisualGroupAdd](#0x0264) | S→C | 5 | emulator-verified |
| 0x04db | [ClientCastSpellContinuous](#0x04db) | C→S | 3 | emulator-verified |
| 0x0551 | [ServerSpellList](#0x0551) | S→C | 2 | emulator-verified |
| 0x077d | [ServerMissileActorRemove](#0x077d) | S→C | 1 | emulator-verified |
| 0x077e | [ServerSpellVisualEffectRemoveList](#0x077e) | S→C | 2 | emulator-verified |
| 0x0784 | [ServerSpellVisualEffectRemove](#0x0784) | S→C | 1 | emulator-verified |
| 0x0785 | [ServerSpellVisualEffectRemoveFromUnit](#0x0785) | S→C | 1 | emulator-verified |
| 0x07f4 | [ServerSpellGo](#0x07f4) | S→C | 12 | oracle-verified |
| 0x07f5 | [ServerSpellEffectExecute](#0x07f5) | S→C | 3 | emulator-verified |
| 0x07f6 | [ServerSpellReflect](#0x07f6) | S→C | 5 | emulator-verified |
| 0x07f7 | [ServerSpellEffectRemove](#0x07f7) | S→C | 3 | emulator-verified |
| 0x07f8 | [ServerSpellEffectResultAnnounce](#0x07f8) | S→C | 5 | emulator-verified |
| 0x07f9 | [ServerSpellInterrupted1](#0x07f9) | S→C | 4 | oracle-verified |
| 0x07fa | [ServerSpellInterrupted2](#0x07fa) | S→C | 3 | emulator-verified |
| 0x07fb | [ServerSpellRemove](#0x07fb) | S→C | 3 | emulator-verified |
| 0x07fc | [ServerSpellCastResult](#0x07fc) | S→C | 3 | oracle-verified |
| 0x07fd | [ServerSpellConfirmCast](#0x07fd) | S→C | 9 | emulator-verified |
| 0x07fe | [ServerSpellFinish](#0x07fe) | S→C | 1 | oracle-verified |
| 0x07ff | [ServerSpellStart](#0x07ff) | S→C | 15 | oracle-verified |
| 0x0801 | [ClientSpellStopCast](#0x0801) | C→S | 3 | emulator-verified |
| 0x0802 | [ClientCancelEffect](#0x0802) | C→S | 1 | emulator-verified |
| 0x0804 | [ServerSpellCooldownStart](#0x0804) | S→C | 4 | oracle-verified |
| 0x0805 | [ClientSpellClientSideInteraction](#0x0805) | C→S | 3 | emulator-verified |
| 0x080e | [ServerSpellDisableCooldowns](#0x080e) | S→C | 1 | emulator-verified |
| 0x080f | [ServerSpellBuffsAdd](#0x080f) | S→C | 2 | emulator-verified |
| 0x0810 | [ServerSpellBuffsUpdate](#0x0810) | S→C | 2 | emulator-verified |
| 0x0811 | [ServerSpellBuffRemove](#0x0811) | S→C | 3 | oracle-verified |
| 0x0812 | [ServerSpellUpdateEffectDuration](#0x0812) | S→C | 4 | emulator-verified |
| 0x0813 | [ServerSpellBuffRemoveSingle](#0x0813) | S→C | 2 | emulator-verified |
| 0x0814 | [ServerSpellThresholdClear](#0x0814) | S→C | 2 | oracle-verified |
| 0x0815 | [ServerSpellThresholdCancel](#0x0815) | S→C | 1 | emulator-verified |
| 0x0816 | [ServerSpellThresholdStart](#0x0816) | S→C | 4 | oracle-verified |
| 0x0817 | [ServerSpellThresholdUpdate](#0x0817) | S→C | 2 | oracle-verified |
| 0x0818 | [ServerSpellExecute](#0x0818) | S→C | 2 | emulator-verified |
| 0x0819 | [ServerSpellAuraCancel](#0x0819) | S→C | 2 | emulator-verified |
| 0x0832 | [ServerAnnounceCommandOnCooldown](#0x0832) | S→C | 1 | emulator-verified |
| 0x0914 | [ServerSpellAbilityCharges](#0x0914) | S→C | 2 | oracle-verified |
| 0x091b | [ServerCooldownList](#0x091b) | S→C | 2 | oracle-verified |
| 0x094f | [ClientCastGuildBossToken](#0x094f) | C→S | 3 | emulator-verified |

<a id="0x0096"></a>
### 0x0096 ClientGameCommand

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientGameCommand` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ClientSpellCastUniqueId | uint | 32 |  |
| 1 | AbilityItemIndex | uint | 4 |  |
| 2 | LimitedActionSetId | uint | 4 |  |
| 3 | TargetUnitId | uint | 32 |  |
| 4 | Struct_1400a89e0 | [Struct_1400a89e0](../structs.md#c2s-struct-1400a89e0) | 96 |  |

Fixed size: 168 bits (21 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
ClientSpellCastUniqueId = read_bits(32)
AbilityItemIndex = read_bits(4)
LimitedActionSetId = read_bits(4)
TargetUnitId = read_bits(32)
Struct_1400a89e0 = read_Struct_1400a89e0()
```

</details>

<a id="0x0097"></a>
### 0x0097 ClientActivateUnitCast

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ClientSpellCastUniqueId | uint | 32 |  |
| 1 | UnitId | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0098"></a>
### 0x0098 ClientCastBindPointSpell

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ClientSpellCastUniqueId | uint | 32 |  |
| 1 | UnitId | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x009a"></a>
### 0x009a ClientCastSpell

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ClientSpellCastUniqueId | uint | 32 |  |
| 1 | BagIndex | uint | 16 |  |
| 2 | TargetUnitId | uint | 32 |  |
| 3 | ButtonPressed | bool | 1 | client writes (value != 0) |

Fixed size: 81 bits (11 bytes after padding).

<a id="0x009b"></a>
### 0x009b ClientMoveToCast

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientMoveToCast` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ClientSpellCastUniqueId | uint | 32 |  |
| 1 | BagIndex | uint | 16 |  |
| 2 | Field2 | float | 32 |  |
| 3 | Field3 | float | 32 |  |
| 4 | Field4 | float | 32 |  |

Fixed size: 144 bits (18 bytes after padding).

<a id="0x009d"></a>
### 0x009d ClientCastObjectiveAbility

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientCastObjectiveAbility` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ClientSpellCastUniqueId | uint | 32 |  |
| 1 | Spell4Id | uint | 18 |  |
| 2 | TargetUnitId | uint | 32 |  |
| 3 | Struct_1400a89e0 | [Struct_1400a89e0](../structs.md#c2s-struct-1400a89e0) | 96 |  |

Fixed size: 178 bits (23 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
ClientSpellCastUniqueId = read_bits(32)
Spell4Id = read_bits(18)
TargetUnitId = read_bits(32)
Struct_1400a89e0 = read_Struct_1400a89e0()
```

</details>

<a id="0x00b1"></a>
### 0x00b1 ClientRequestActionSetChanges

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Count | uint | 4 |  |
| 1 | Actions | bytes | 8·n | length = `Count` × 4 bytes |
| 2 | ActionSetIndex | uint | 3 |  |
| 3 | Count2 | uint | 5 |  |
| 4 | ActionTier | array | var | count = `Count2` |
| 4.0 | &emsp;↳ ActionTier | [ActionTier](../structs.md#c2s-actiontier) | 26 |  |
| 5 | Count3 | uint | 7 |  |
| 6 | Amps | bytes | 8·n | length = `Count3` × 2 bytes |

<details><summary>Structure (pseudocode)</summary>

```
Count = read_bits(4)
Actions = read_bytes(Count * 4)
ActionSetIndex = read_bits(3)
Count2 = read_bits(5)
repeat Count2 times:  # ActionTier[]
    ActionTier = read_ActionTier()
Count3 = read_bits(7)
Amps = read_bytes(Count3 * 2)
```

</details>

<a id="0x00b2"></a>
### 0x00b2 ServerActionSetClearCache

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GenerateChatLogMessage | uint | 1 |  |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x00b3"></a>
### 0x00b3 ClientActivateUnit

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x00c2"></a>
### 0x00c2 ClientCastServiceToken

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Spell4Id | uint | 18 | **NF model: 32 bits** (implicit default) |
| 1 | ClientSpellCastUniqueId | uint | 32 |  |

Fixed size: 50 bits (7 bytes after padding).

<a id="0x00e3"></a>
### 0x00e3 ClientCastDefaultAttack

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ButtonPressed | bool | 1 | client writes (value != 0) |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x0143"></a>
### 0x0143 ServerSpell0x143

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x014a"></a>
### 0x014a ServerAbilityRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Location | uint | 9 |  |
| 1 | BagIndex | uint | 32 |  |

Fixed size: 41 bits (6 bytes after padding).

<a id="0x0151"></a>
### 0x0151 ClientRespecAmps

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SpecIndex | uint | 3 |  |
| 1 | RespecType | uint | 3 |  |
| 2 | Value | uint | 32 |  |

Fixed size: 38 bits (5 bytes after padding).

<a id="0x0152"></a>
### 0x0152 ServerAmpRespecResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ResultsCount | uint | 7 |  |
| 1 | Results | bytes | 8·n | length = `ResultsCount` bytes |
| 2 | Results2 | bytes | 8·n | length = `ResultsCount` bytes |

<details><summary>Structure (pseudocode)</summary>

```
ResultsCount = read_bits(7)
Results = read_bytes(ResultsCount)
Results2 = read_bytes(ResultsCount)
```

</details>

<a id="0x0169"></a>
### 0x0169 ServerAbilityPoints

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AbilityPoints | uint | 32 |  |
| 1 | TotalAbilityPoints | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/ability_packets_test.exs`).

<a id="0x016a"></a>
### 0x016a ClientNonSpellActionSetChanges

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ActionBarIndex | uint | 6 |  |
| 1 | ShortcutType | uint | 4 |  |
| 2 | ObjectId | uint | 32 |  |
| 3 | SpecIndex | uint | 3 | **NF model: 4 bits** (explicit) |

Fixed size: 45 bits (6 bytes after padding).

<a id="0x016c"></a>
### 0x016c ServerShowActionBar

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ShortcutSet | uint | 4 |  |
| 1 | ActionBarShortcutSetId | uint | 14 |  |
| 2 | AssociatedUnitId | uint | 32 |  |

Fixed size: 50 bits (7 bytes after padding).

<a id="0x016f"></a>
### 0x016f ClientSetStance

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InnateIndex | uint | 8 |  |

Fixed size: 8 bits (1 bytes after padding).

<a id="0x0172"></a>
### 0x0172 ServerPlaneVisibilitySpellSlingerVoid

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PlanesCanBeSeen | uint | 8 | **NF model: 32 bits** (implicit default) |
| 1 | PlanesCanSee | uint | 8 | **NF model: 32 bits** (implicit default) |

Fixed size: 16 bits (2 bytes after padding).

<a id="0x0174"></a>
### 0x0174 ClientSetSpec

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SpecIndex | uint | 3 |  |

Fixed size: 3 bits (1 bytes after padding).

<a id="0x0175"></a>
### 0x0175 ServerSpecChanged

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ActionSetIndex | uint | 3 |  |
| 1 | SpecError | uint | 32 |  |

Fixed size: 35 bits (5 bytes after padding).

<a id="0x017a"></a>
### 0x017a ClientAbilityBookActivateSpell

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Spell4Id | uint | 18 |  |
| 1 | Active | bool | 1 | client writes (value != 0) |

Fixed size: 19 bits (3 bytes after padding).

<a id="0x017b"></a>
### 0x017b ServerSpellUpdate

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Spell4BaseId | uint | 18 |  |
| 1 | TierIndex | uint | 4 |  |
| 2 | SpecIndex | uint | 3 |  |
| 3 | Activated | uint | 1 |  |

Fixed size: 26 bits (4 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/ability_packets_test.exs`).

<a id="0x019d"></a>
### 0x019d ServerActionSet

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SpecIndex | uint | 3 |  |
| 1 | Unlocked | uint | 2 |  |
| 2 | Result | uint | 6 |  |
| 3 | ActionsCount | uint | 6 |  |
| 4 | Actions | array | var | count = `ActionsCount` |
| 4.0 | &emsp;↳ ShortcutType | uint | 4 |  |
| 4.1 | &emsp;↳ ItemLocation | [ItemLocation](../structs.md#s2c-itemlocation) | 41 |  |
| 4.2 | &emsp;↳ ObjectId | uint | 32 |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/ability_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
SpecIndex = read_bits(3)
Unlocked = read_bits(2)
Result = read_bits(6)
ActionsCount = read_bits(6)
repeat ActionsCount times:  # Actions[]
    ShortcutType = read_bits(4)
    ItemLocation = read_ItemLocation()
    ObjectId = read_bits(32)
```

</details>

<a id="0x019f"></a>
### 0x019f ServerStanceChanged

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InnateIndex | uint | 2 |  |

Fixed size: 2 bits (1 bytes after padding).

<a id="0x01a0"></a>
### 0x01a0 ServerAbilityBook

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SpellsCount | uint | 32 |  |
| 1 | Spells | array | var | count = `SpellsCount` |
| 1.0 | &emsp;↳ Spell4BaseId | uint | 18 |  |
| 1.1 | &emsp;↳ TierIndexAchieved | uint | 4 |  |
| 1.2 | &emsp;↳ SpecIndex | uint | 3 |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/ability_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
SpellsCount = read_bits(32)
repeat SpellsCount times:  # Spells[]
    Spell4BaseId = read_bits(18)
    TierIndexAchieved = read_bits(4)
    SpecIndex = read_bits(3)
```

</details>

<a id="0x01a1"></a>
### 0x01a1 ServerAmpPowerUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | BonusPower | uint | 16 |  |

Fixed size: 16 bits (2 bytes after padding).

<a id="0x01a2"></a>
### 0x01a2 ClientCommitAmpSpec

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Count | uint | 7 |  |
| 1 | Amps | bytes | 8·n | length = `Count` × 2 bytes |

<details><summary>Structure (pseudocode)</summary>

```
Count = read_bits(7)
Amps = read_bytes(Count * 2)
```

</details>

<a id="0x01a3"></a>
### 0x01a3 ServerAmpList

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SpecIndex | uint | 3 |  |
| 1 | AmpsCount | uint | 7 |  |
| 2 | Amps | bytes | 8·n | length = `AmpsCount` × 2 bytes |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/ability_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
SpecIndex = read_bits(3)
AmpsCount = read_bits(7)
Amps = read_bytes(AmpsCount * 2)
```

</details>

<a id="0x0237"></a>
### 0x0237 ServerInteractionChange

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InteractionUnitId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/mount_packets_test.exs`).

<a id="0x025f"></a>
### 0x025f ServerMissileActorAdd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Spell4ClientMissileId | uint | 16 |  |
| 1 | UnitId_1 | uint | 32 |  |
| 2 | Vector3 | [Vector3](../structs.md#s2c-vector3) | 96 |  |
| 3 | UnitId_2 | uint | 32 |  |
| 4 | Vector32 | [Vector3](../structs.md#s2c-vector3) | 96 |  |
| 5 | MissileActorId | uint | 32 |  |
| 6 | TimeElapsed | uint | 32 |  |

Fixed size: 336 bits (42 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Spell4ClientMissileId = read_bits(16)
UnitId_1 = read_bits(32)
Vector3 = read_Vector3()
UnitId_2 = read_bits(32)
Vector32 = read_Vector3()
MissileActorId = read_bits(32)
TimeElapsed = read_bits(32)
```

</details>

<a id="0x0260"></a>
### 0x0260 ServerMissileActorListAdd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MissileActorsCount | uint | 32 |  |
| 1 | MissileActors | array | var | count = `MissileActorsCount` |
| 1.0 | &emsp;↳ ServerMissileActorAdd | [ServerMissileActorAdd](../structs.md#s2c-servermissileactoradd) | 336 |  |

<details><summary>Structure (pseudocode)</summary>

```
MissileActorsCount = read_bits(32)
repeat MissileActorsCount times:  # MissileActors[]
    ServerMissileActorAdd = read_ServerMissileActorAdd()
```

</details>

<a id="0x0261"></a>
### 0x0261 ServerSpellVisualListAdd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SpellVisualListCount | uint | 32 |  |
| 1 | SpellVisualList | array | var | count = `SpellVisualListCount` |
| 1.0 | &emsp;↳ ServerSpellVisualAdd | [ServerSpellVisualAdd](../structs.md#s2c-serverspellvisualadd) | 243 |  |

<details><summary>Structure (pseudocode)</summary>

```
SpellVisualListCount = read_bits(32)
repeat SpellVisualListCount times:  # SpellVisualList[]
    ServerSpellVisualAdd = read_ServerSpellVisualAdd()
```

</details>

<a id="0x0263"></a>
### 0x0263 ServerSpellVisualAdd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SpellVisualEffectClientId | uint | 32 |  |
| 1 | UnitId | uint | 32 |  |
| 2 | VisualEffectId | uint | 17 | **NF model: 11 bits** (explicit) |
| 3 | VisualEffectIdSound | uint | 17 | **NF model: 11 bits** (explicit) |
| 4 | Spell4VisualId | uint | 17 | **NF model: 11 bits** (explicit) |
| 5 | Unk14 | uint | 32 |  |
| 6 | Vector3 | [Vector3](../structs.md#s2c-vector3) | 96 |  |

Fixed size: 243 bits (31 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
SpellVisualEffectClientId = read_bits(32)
UnitId = read_bits(32)
VisualEffectId = read_bits(17)
VisualEffectIdSound = read_bits(17)
Spell4VisualId = read_bits(17)
Unk14 = read_bits(32)
Vector3 = read_Vector3()
```

</details>

<a id="0x0264"></a>
### 0x0264 ServerSpellVisualGroupAdd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | Spell4VisualGroupId | uint | 16 |  |
| 2 | Unknown | uint | 32 |  |
| 3 | SpellVisualEffectUniqueIdsCount | uint | 32 |  |
| 4 | SpellVisualEffectUniqueIds | bytes | 8·n | length = `SpellVisualEffectUniqueIdsCount` × 4 bytes |

<details><summary>Structure (pseudocode)</summary>

```
UnitId = read_bits(32)
Spell4VisualGroupId = read_bits(16)
Unknown = read_bits(32)
SpellVisualEffectUniqueIdsCount = read_bits(32)
SpellVisualEffectUniqueIds = read_bytes(SpellVisualEffectUniqueIdsCount * 4)
```

</details>

<a id="0x04db"></a>
### 0x04db ClientCastSpellContinuous

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | BagIndex | uint | 16 |  |
| 1 | TargetUnitId | uint | 32 |  |
| 2 | ButtonPressed | bool | 1 | client writes (value != 0) |

Fixed size: 49 bits (7 bytes after padding).

<a id="0x0551"></a>
### 0x0551 ServerSpellList

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SpellInitDataCount | uint | 32 |  |
| 1 | SpellInitData | array | var | count = `SpellInitDataCount` |
| 1.0 | &emsp;↳ SpellInit | [SpellInit](../structs.md#s2c-spellinit) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
SpellInitDataCount = read_bits(32)
repeat SpellInitDataCount times:  # SpellInitData[]
    SpellInit = read_SpellInit()
```

</details>

<a id="0x077d"></a>
### 0x077d ServerMissileActorRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MissileActorId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x077e"></a>
### 0x077e ServerSpellVisualEffectRemoveList

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SpellVisualEffectUniqueIdsCount | uint | 32 |  |
| 1 | SpellVisualEffectUniqueIds | bytes | 8·n | length = `SpellVisualEffectUniqueIdsCount` × 4 bytes |

<details><summary>Structure (pseudocode)</summary>

```
SpellVisualEffectUniqueIdsCount = read_bits(32)
SpellVisualEffectUniqueIds = read_bytes(SpellVisualEffectUniqueIdsCount * 4)
```

</details>

<a id="0x0784"></a>
### 0x0784 ServerSpellVisualEffectRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SpellVisualEffectUniqueId | uint | 32 | **NF model: 18 bits** (explicit) |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0785"></a>
### 0x0785 ServerSpellVisualEffectRemoveFromUnit

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TargetUnitId | uint | 32 | **NF model: 18 bits** (explicit) |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x07f4"></a>
### 0x07f4 ServerSpellGo

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ServerUniqueId | uint | 32 |  |
| 1 | BIgnoreCooldown | uint | 1 |  |
| 2 | Vector3 | [Vector3](../structs.md#s2c-vector3) | 96 |  |
| 3 | TargetInfoDataCount | uint | 8 |  |
| 4 | TargetInfoData | array | var | count = `TargetInfoDataCount` |
| 4.0 | &emsp;↳ TargetInfo | [TargetInfo](../structs.md#s2c-targetinfo) | var |  |
| 5 | InitialPositionDataCount | uint | 8 |  |
| 6 | InitialPositionData | array | var | count = `InitialPositionDataCount` |
| 6.0 | &emsp;↳ InitialPosition | [InitialPosition](../structs.md#s2c-initialposition) | 200 |  |
| 7 | TelegraphPositionDataCount | uint | 8 |  |
| 8 | TelegraphPositionData | array | var | count = `TelegraphPositionDataCount` |
| 8.0 | &emsp;↳ TelegraphPosition | [TelegraphPosition](../structs.md#s2c-telegraphposition) | 216 |  |
| 9 | MissileInfoDataCount | uint | 8 |  |
| 10 | MissileInfoData | array | var | count = `MissileInfoDataCount` |
| 10.0 | &emsp;↳ MissileInfo | [MissileInfo](../structs.md#s2c-missileinfo) | 257 |  |
| 11 | Phase | uint | 8 |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/combat_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
ServerUniqueId = read_bits(32)
BIgnoreCooldown = read_bits(1)
Vector3 = read_Vector3()
TargetInfoDataCount = read_bits(8)
repeat TargetInfoDataCount times:  # TargetInfoData[]
    TargetInfo = read_TargetInfo()
InitialPositionDataCount = read_bits(8)
repeat InitialPositionDataCount times:  # InitialPositionData[]
    InitialPosition = read_InitialPosition()
TelegraphPositionDataCount = read_bits(8)
repeat TelegraphPositionDataCount times:  # TelegraphPositionData[]
    TelegraphPosition = read_TelegraphPosition()
MissileInfoDataCount = read_bits(8)
repeat MissileInfoDataCount times:  # MissileInfoData[]
    MissileInfo = read_MissileInfo()
Phase = read_bits(8)
```

</details>

<a id="0x07f5"></a>
### 0x07f5 ServerSpellEffectExecute

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CastingId | uint | 32 |  |
| 1 | CasterUnitId | uint | 32 |  |
| 2 | SpellEffectUniqueId | uint | 32 |  |

Fixed size: 96 bits (12 bytes after padding).

<a id="0x07f6"></a>
### 0x07f6 ServerSpellReflect

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SpellUniqueId | uint | 32 |  |
| 1 | Spell4EffectId | uint | 19 |  |
| 2 | CasterUnitId | uint | 32 |  |
| 3 | TargetUnitId | uint | 32 |  |
| 4 | SpellEffectResult | [SpellEffectResult](../structs.md#s2c-spelleffectresult) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
SpellUniqueId = read_bits(32)
Spell4EffectId = read_bits(19)
CasterUnitId = read_bits(32)
TargetUnitId = read_bits(32)
SpellEffectResult = read_SpellEffectResult()
```

</details>

<a id="0x07f7"></a>
### 0x07f7 ServerSpellEffectRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Spell4EffectId | uint | 32 |  |
| 1 | CastingId | uint | 32 |  |
| 2 | SpellEffectUniqueId | uint | 32 |  |

Fixed size: 96 bits (12 bytes after padding).

<a id="0x07f8"></a>
### 0x07f8 ServerSpellEffectResultAnnounce

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CastingId | uint | 32 |  |
| 1 | Spell4EffectId | uint | 19 |  |
| 2 | TargetUnitId | uint | 32 |  |
| 3 | SpellEffectResultsCount | uint | 8 |  |
| 4 | SpellEffectResults | array | var | count = `SpellEffectResultsCount` |
| 4.0 | &emsp;↳ SpellEffectResult | [SpellEffectResult](../structs.md#s2c-spelleffectresult) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
CastingId = read_bits(32)
Spell4EffectId = read_bits(19)
TargetUnitId = read_bits(32)
SpellEffectResultsCount = read_bits(8)
repeat SpellEffectResultsCount times:  # SpellEffectResults[]
    SpellEffectResult = read_SpellEffectResult()
```

</details>

<a id="0x07f9"></a>
### 0x07f9 ServerSpellInterrupted1

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ServerUniqueId | uint | 32 |  |
| 1 | CastResult | uint | 9 |  |
| 2 | CasterUnitId | uint | 32 |  |
| 3 | CancelCast | uint | 1 |  |

Fixed size: 74 bits (10 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/spell_packets_test.exs`).

<a id="0x07fa"></a>
### 0x07fa ServerSpellInterrupted2

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CastingId | uint | 32 |  |
| 1 | Spell4CastResultId | uint | 9 |  |
| 2 | CasterUnitId | uint | 32 |  |

Fixed size: 73 bits (10 bytes after padding).

<a id="0x07fb"></a>
### 0x07fb ServerSpellRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CastingId | uint | 32 |  |
| 1 | TargetDodgeResultsCount | uint | 32 |  |
| 2 | TargetDodgeResults | array | var | count = `TargetDodgeResultsCount` |
| 2.0 | &emsp;↳ TargetUnitId | uint | 32 |  |
| 2.1 | &emsp;↳ SpellDodged | uint | 4 |  |
| 2.2 | &emsp;↳ AdditionalSoundDelay | uint | 32 |  |

<details><summary>Structure (pseudocode)</summary>

```
CastingId = read_bits(32)
TargetDodgeResultsCount = read_bits(32)
repeat TargetDodgeResultsCount times:  # TargetDodgeResults[]
    TargetUnitId = read_bits(32)
    SpellDodged = read_bits(4)
    AdditionalSoundDelay = read_bits(32)
```

</details>

<a id="0x07fc"></a>
### 0x07fc ServerSpellCastResult

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ClientSpellCastUniqueId | uint | 32 |  |
| 1 | Spell4Id | uint | 18 |  |
| 2 | CastResult | uint | 9 |  |

Fixed size: 59 bits (8 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/spell_packets_test.exs`).

<a id="0x07fd"></a>
### 0x07fd ServerSpellConfirmCast

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ClientSpellCastUniqueId | uint | 32 |  |
| 1 | CastingId | uint | 32 |  |
| 2 | CasterId | uint | 32 |  |
| 3 | Vector3 | [Vector3](../structs.md#s2c-vector3) | 96 |  |
| 4 | Yaw | float | 32 |  |
| 5 | InitialPositionDataCount | uint | 8 |  |
| 6 | InitialPositionData | array | var | count = `InitialPositionDataCount` |
| 6.0 | &emsp;↳ InitialPosition | [InitialPosition](../structs.md#s2c-initialposition) | 200 |  |
| 7 | TelegraphPositionDataCount | uint | 8 |  |
| 8 | TelegraphPositionData | array | var | count = `TelegraphPositionDataCount` |
| 8.0 | &emsp;↳ TelegraphPosition | [TelegraphPosition](../structs.md#s2c-telegraphposition) | 216 |  |

<details><summary>Structure (pseudocode)</summary>

```
ClientSpellCastUniqueId = read_bits(32)
CastingId = read_bits(32)
CasterId = read_bits(32)
Vector3 = read_Vector3()
Yaw = read_float32()
InitialPositionDataCount = read_bits(8)
repeat InitialPositionDataCount times:  # InitialPositionData[]
    InitialPosition = read_InitialPosition()
TelegraphPositionDataCount = read_bits(8)
repeat TelegraphPositionDataCount times:  # TelegraphPositionData[]
    TelegraphPosition = read_TelegraphPosition()
```

</details>

<a id="0x07fe"></a>
### 0x07fe ServerSpellFinish

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ServerUniqueId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/spell_packets_test.exs`).

<a id="0x07ff"></a>
### 0x07ff ServerSpellStart

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ServerUniqueId | uint | 32 |  |
| 1 | Spell4Id | uint | 18 |  |
| 2 | RootSpell4Id | uint | 18 |  |
| 3 | ParentSpell4Id | uint | 18 |  |
| 4 | CasterId | uint | 32 |  |
| 5 | Unused | uint | 16 |  |
| 6 | PrimaryTargetId | uint | 32 |  |
| 7 | Vector3 | [Vector3](../structs.md#s2c-vector3) | 96 |  |
| 8 | Yaw | float | 32 |  |
| 9 | InitialPositionDataCount | uint | 8 |  |
| 10 | InitialPositionData | array | var | count = `InitialPositionDataCount` |
| 10.0 | &emsp;↳ InitialPosition | [InitialPosition](../structs.md#s2c-initialposition) | 200 |  |
| 11 | TelegraphPositionDataCount | uint | 8 |  |
| 12 | TelegraphPositionData | array | var | count = `TelegraphPositionDataCount` |
| 12.0 | &emsp;↳ TelegraphPosition | [TelegraphPosition](../structs.md#s2c-telegraphposition) | 216 |  |
| 13 | UserInitiatedSpellCast | uint | 1 |  |
| 14 | UseCreatureOverrides | uint | 1 |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/spell_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
ServerUniqueId = read_bits(32)
Spell4Id = read_bits(18)
RootSpell4Id = read_bits(18)
ParentSpell4Id = read_bits(18)
CasterId = read_bits(32)
Unused = read_bits(16)
PrimaryTargetId = read_bits(32)
Vector3 = read_Vector3()
Yaw = read_float32()
InitialPositionDataCount = read_bits(8)
repeat InitialPositionDataCount times:  # InitialPositionData[]
    InitialPosition = read_InitialPosition()
TelegraphPositionDataCount = read_bits(8)
repeat TelegraphPositionDataCount times:  # TelegraphPositionData[]
    TelegraphPosition = read_TelegraphPosition()
UserInitiatedSpellCast = read_bits(1)
UseCreatureOverrides = read_bits(1)
```

</details>

<a id="0x0801"></a>
### 0x0801 ClientSpellStopCast

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ServerUniqueId | uint | 32 |  |
| 1 | CastResult | uint | 9 |  |
| 2 | Cancelled | bool | 1 | client writes (value != 0) |

Fixed size: 42 bits (6 bytes after padding).

<a id="0x0802"></a>
### 0x0802 ClientCancelEffect

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ServerUniqueId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0804"></a>
### 0x0804 ServerSpellCooldownStart

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 3 |  |
| 1 | SpellId | uint | 18 |  |
| 2 | TypeId | uint | 32 |  |
| 3 | TimeRemaining | uint | 32 |  |

Fixed size: 85 bits (11 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/spell_packets_test.exs`).

<a id="0x0805"></a>
### 0x0805 ClientSpellClientSideInteraction

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ServerUniqueId | uint | 32 |  |
| 1 | CSIResponse | uint | 3 |  |
| 2 | Spell4IdBaseIdBaseSpell | uint | 32 |  |

Fixed size: 67 bits (9 bytes after padding).

<a id="0x080e"></a>
### 0x080e ServerSpellDisableCooldowns

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | DisableCooldowns | uint | 1 |  |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x080f"></a>
### 0x080f ServerSpellBuffsAdd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | BuffsCount | uint | 32 |  |
| 1 | Buffs | array | var | count = `BuffsCount` |
| 1.0 | &emsp;↳ Struct_140080bf0 | [Struct_140080bf0](../structs.md#s2c-struct-140080bf0) | 96 |  |

<details><summary>Structure (pseudocode)</summary>

```
BuffsCount = read_bits(32)
repeat BuffsCount times:  # Buffs[]
    Struct_140080bf0 = read_Struct_140080bf0()
```

</details>

<a id="0x0810"></a>
### 0x0810 ServerSpellBuffsUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | BuffsCount | uint | 32 |  |
| 1 | Buffs | array | var | count = `BuffsCount` |
| 1.0 | &emsp;↳ Struct_140080bf0 | [Struct_140080bf0](../structs.md#s2c-struct-140080bf0) | 96 |  |

<details><summary>Structure (pseudocode)</summary>

```
BuffsCount = read_bits(32)
repeat BuffsCount times:  # Buffs[]
    Struct_140080bf0 = read_Struct_140080bf0()
```

</details>

<a id="0x0811"></a>
### 0x0811 ServerSpellBuffRemove

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ServerUniqueId | uint | 32 |  |
| 1 | TargetsCount | uint | 32 |  |
| 2 | Targets | bytes | 8·n | length = `TargetsCount` × 4 bytes |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/aura_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
ServerUniqueId = read_bits(32)
TargetsCount = read_bits(32)
Targets = read_bytes(TargetsCount * 4)
```

</details>

<a id="0x0812"></a>
### 0x0812 ServerSpellUpdateEffectDuration

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ServerUniqueId | uint | 32 |  |
| 1 | SpellEffectUniqueId | uint | 32 |  |
| 2 | TimeRemaining | uint | 32 |  |
| 3 | TargetUnitId | uint | 32 |  |

Fixed size: 128 bits (16 bytes after padding).

<a id="0x0813"></a>
### 0x0813 ServerSpellBuffRemoveSingle

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ServerUniqueId | uint | 32 |  |
| 1 | TargetUnitId | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0814"></a>
### 0x0814 ServerSpellThresholdClear

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Spell4Id | uint | 18 |  |
| 1 | ProcessCooldown | uint | 1 |  |

Fixed size: 19 bits (3 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/spell_packets_test.exs`).

<a id="0x0815"></a>
### 0x0815 ServerSpellThresholdCancel

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SpellId | uint | 18 |  |

Fixed size: 18 bits (3 bytes after padding).

<a id="0x0816"></a>
### 0x0816 ServerSpellThresholdStart

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Spell4Id | uint | 18 |  |
| 1 | RootSpell4Id | uint | 18 |  |
| 2 | ParentSpell4Id | uint | 18 |  |
| 3 | ServerUniqueId | uint | 32 |  |

Fixed size: 86 bits (11 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/spell_packets_test.exs`).

<a id="0x0817"></a>
### 0x0817 ServerSpellThresholdUpdate

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Spell4Id | uint | 18 |  |
| 1 | CurrentThreshold | uint | 8 |  |

Fixed size: 26 bits (4 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/spell_packets_test.exs`).

<a id="0x0818"></a>
### 0x0818 ServerSpellExecute

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CastingId | uint | 32 |  |
| 1 | TargetInfo | [TargetInfo](../structs.md#s2c-targetinfo) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
CastingId = read_bits(32)
TargetInfo = read_TargetInfo()
```

</details>

<a id="0x0819"></a>
### 0x0819 ServerSpellAuraCancel

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TargetUnitId | uint | 32 |  |
| 1 | ServerUniqueId | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0832"></a>
### 0x0832 ServerAnnounceCommandOnCooldown

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CooldownTime | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0914"></a>
### 0x0914 ServerSpellAbilityCharges

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SpellId | uint | 18 |  |
| 1 | AbilityChargeCount | uint | 32 |  |

Fixed size: 50 bits (7 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/spell_packets_test.exs`).

<a id="0x091b"></a>
### 0x091b ServerCooldownList

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CooldownsCount | uint | 32 |  |
| 1 | Cooldowns | array | var | count = `CooldownsCount` |
| 1.0 | &emsp;↳ Cooldown | [Cooldown](../structs.md#s2c-cooldown) | 85 |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/ability_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
CooldownsCount = read_bits(32)
repeat CooldownsCount times:  # Cooldowns[]
    Cooldown = read_Cooldown()
```

</details>

<a id="0x094f"></a>
### 0x094f ClientCastGuildBossToken

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Item2Id | uint | 18 | **NF model: 32 bits** (implicit default) |
| 2 | ClientSpellCastUniqueId | uint | 32 |  |

Fixed size: 128 bits (16 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Item2Id = read_bits(18)
ClientSpellCastUniqueId = read_bits(32)
```

</details>

