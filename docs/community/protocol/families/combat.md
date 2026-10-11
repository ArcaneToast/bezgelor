# Combat

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

14 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00e4 | [ClientResurrectRequest](#0x00e4) | C→S | 0 | emulator-verified |
| 0x0100 | [ServerResurrectionState](#0x0100) | S→C | 2 | oracle-verified |
| 0x015a | [ClientResurrectAccept](#0x015a) | C→S | 3 | emulator-verified |
| 0x015b | [ServerResurrectRequest](#0x015b) | S→C | 9 | emulator-verified |
| 0x01ab | [ServerResurrectionUpdate](#0x01ab) | S→C | 2 | emulator-verified |
| 0x01b3 | [ServerResurrectionShow](#0x01b3) | S→C | 8 | oracle-verified |
| 0x0247 | [ServerCombatLog](#0x0247) | S→C | 2 | oracle-verified |
| 0x0876 | [ServerEntityAggroSwitch](#0x0876) | S→C | 2 | oracle-verified |
| 0x088c | [ServerEntityDeathState](#0x088c) | S→C | 4 | oracle-verified |
| 0x089a | [ServerUnitEnteredCombat](#0x089a) | S→C | 2 | oracle-verified |
| 0x0909 | [ServerEntityThreatListUpdate](#0x0909) | S→C | 3 | emulator-verified |
| 0x090a | [ServerEntityThreatUpdate](#0x090a) | S→C | 3 | emulator-verified |
| 0x092f | [ServerPlayerHealthUpdate](#0x092f) | S→C | 3 | oracle-verified |
| 0x0937 | [ServerEntityHealthUpdate](#0x0937) | S→C | 3 | oracle-verified |

<a id="0x00e4"></a>
### 0x00e4 ClientResurrectRequest

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0100"></a>
### 0x0100 ServerResurrectionState

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Forbidden | uint | 1 |  |
| 1 | RezType | uint | 8 | **NF model: 64 bits** (implicit default) |

Fixed size: 9 bits (2 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/resurrection_packets_test.exs`).

<a id="0x015a"></a>
### 0x015a ClientResurrectAccept

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientResurrectAccept` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x015a-c2s)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 7 |  |
| 2 | Field2 | uint | 32 |  |

Fixed size: 71 bits (9 bytes after padding).

<a id="0x015b"></a>
### 0x015b ServerResurrectRequest

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | SpellId | uint | 18 |  |
| 2 | TimeUntilRez | uint | 32 |  |
| 3 | PercentageHealthRestored | float | 32 |  |
| 4 | PercentageEnergyRestored | float | 32 |  |
| 5 | PositionX | float | 32 |  |
| 6 | PositionY | float | 32 |  |
| 7 | PositionZ | float | 32 |  |
| 8 | Field8 | uint | 1 |  |

Fixed size: 243 bits (31 bytes after padding).

<a id="0x01ab"></a>
### 0x01ab ServerResurrectionUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ShowRezFlags | uint | 8 |  |
| 1 | HasCasterRezRequest | uint | 1 |  |

Fixed size: 9 bits (2 bytes after padding).

<a id="0x01b3"></a>
### 0x01b3 ServerResurrectionShow

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GhostId | uint | 32 |  |
| 1 | RezCost | uint | 32 |  |
| 2 | TimeUntilRezMs | uint | 32 |  |
| 3 | Dead | uint | 1 |  |
| 4 | ShowRezFlags | uint | 8 |  |
| 5 | HasCasterRezRequest | uint | 1 |  |
| 6 | TimeUntilWakeHereMs | uint | 32 |  |
| 7 | TimeUntilForceRezMs | uint | 32 |  |

Fixed size: 170 bits (22 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/resurrection_packets_test.exs`).

<a id="0x0247"></a>
### 0x0247 ServerCombatLog

**Direction:** server → client · **Confidence:** oracle-verified

> NexusForever's `ServerCombatLog` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0247-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 6 |  |
| 1 | CombatLog | union | var | selected by `Type` |

Cases of `CombatLog` (selected by `Type`):

| Value(s) | Structure | Bits | NexusForever model(s) |
|---|---|---|---|
| 0, 14, 35 | [Struct_14009f120](../structs.md#s2c-struct-14009f120) | 118 | CombatLogAbsorption (0), CombatLogModifyInterruptArmor (14), CombatLogHealingAbsorption (35) |
| 1 | [CombatLogCCState](../structs.md#s2c-combatlogccstate) | 142 | CombatLogCCState |
| 2 | [CombatLogCCStateBreak](../structs.md#s2c-combatlogccstatebreak) | 37 | CombatLogCCStateBreak |
| 3, 4, 6, 7 | [Struct_14009f280](../structs.md#s2c-struct-14009f280) | 292 | CombatLogDamage (3), CombatLogMultiHit (6), CombatLogMultiHitShields (7) |
| 5 | [CombatLogReflect](../structs.md#s2c-combatlogreflect) | 291 | CombatLogReflect |
| 8 | [Struct_14007a040](../structs.md#s2c-struct-14007a040) | 64 | CombatLogFallingDamage |
| 9 | [Struct_140080bf0](../structs.md#s2c-struct-140080bf0) | 96 | CombatLogLifesteal |
| 10, 18, 21 | [Struct_14009f4f0](../structs.md#s2c-struct-14009f4f0) | 86 | CombatLogDelayDeath (10), CombatLogImmune (18), CombatLogKillPvP (21) |
| 11 | [Struct_14009f500](../structs.md#s2c-struct-14009f500) | 137 | CombatLogDispel |
| 12, 13 | [Struct_14009f580](../structs.md#s2c-struct-14009f580) | 190 | CombatLogHeal (12), CombatLogMultiHeal (13) |
| 15 | [Struct_14009f6b0](../structs.md#s2c-struct-14009f6b0) | var | CombatLogTransference |
| 16 | [CombatLogVitalModifier](../structs.md#s2c-combatlogvitalmodifier) | 124 | CombatLogVitalModifier |
| 17, 25 | [Struct_14009f8a0](../structs.md#s2c-struct-14009f8a0) | 87 | CombatLogDeflect (17), CombatLogMount (25) |
| 19 | [CombatLogInterrupted](../structs.md#s2c-combatloginterrupted) | 113 | CombatLogInterrupted |
| 20 | [CombatLogKillStreak](../structs.md#s2c-combatlogkillstreak) | 69 | CombatLogKillStreak |
| 22, 23, 31, 34 | [Struct_14007ab50](../structs.md#s2c-struct-14007ab50) | 32 | CombatLogDeath (22), CombatLogResurrect (23), CombatLogLAS (31) |
| 24 | [Struct_14007c340](../structs.md#s2c-struct-14007c340) | 33 | CombatLogStealth |
| 26 | [CombatLogPet](../structs.md#s2c-combatlogpet) | 88 | CombatLogPet |
| 27 | [CombatLogExperience](../structs.md#s2c-combatlogexperience) | 160 | CombatLogExperience |
| 28 | [CombatLogModifying](../structs.md#s2c-combatlogmodifying) | 114 | CombatLogModifying |
| 29 | [CombatLogDurabilityLoss](../structs.md#s2c-combatlogdurabilityloss) | 64 | CombatLogDurabilityLoss |
| 30 | [Struct_140080e80](../structs.md#s2c-struct-140080e80) | 50 | CombatLogCrafting |
| 32 | [CombatLogBuildSwitch](../structs.md#s2c-combatlogbuildswitch) | 35 | CombatLogBuildSwitch |
| 33 | [CombatLogDatacube](../structs.md#s2c-combatlogdatacube) | 36 | CombatLogDatacube |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/combat_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
Type = read_bits(6)
switch Type:  # CombatLog
    case 0, 14, 35: read_Struct_14009f120()
    case 1: read_CombatLogCCState()
    case 2: read_CombatLogCCStateBreak()
    case 3, 4, 6, 7: read_Struct_14009f280()
    case 5: read_CombatLogReflect()
    case 8: read_Struct_14007a040()
    case 9: read_Struct_140080bf0()
    case 10, 18, 21: read_Struct_14009f4f0()
    case 11: read_Struct_14009f500()
    case 12, 13: read_Struct_14009f580()
    case 15: read_Struct_14009f6b0()
    case 16: read_CombatLogVitalModifier()
    case 17, 25: read_Struct_14009f8a0()
    case 19: read_CombatLogInterrupted()
    case 20: read_CombatLogKillStreak()
    case 22, 23, 31, 34: read_Struct_14007ab50()
    case 24: read_Struct_14007c340()
    case 26: read_CombatLogPet()
    case 27: read_CombatLogExperience()
    case 28: read_CombatLogModifying()
    case 29: read_CombatLogDurabilityLoss()
    case 30: read_Struct_140080e80()
    case 32: read_CombatLogBuildSwitch()
    case 33: read_CombatLogDatacube()
```

</details>

<a id="0x0876"></a>
### 0x0876 ServerEntityAggroSwitch

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | TargetId | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/creature_combat_packets_test.exs`).

<a id="0x088c"></a>
### 0x088c ServerEntityDeathState

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | Dead | uint | 1 |  |
| 2 | Reason | uint | 5 |  |
| 3 | RezHealth | uint | 32 |  |

Fixed size: 70 bits (9 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/combat_packets_test.exs`).

<a id="0x089a"></a>
### 0x089a ServerUnitEnteredCombat

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | InCombat | uint | 1 |  |

Fixed size: 33 bits (5 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/creature_combat_packets_test.exs`).

<a id="0x0909"></a>
### 0x0909 ServerEntityThreatListUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SrcUnitId | uint | 32 |  |
| 1 | ThreatUnitIds | bytes | 160 | length = 20 bytes |
| 2 | ThreatLevels | bytes | 160 | length = 20 bytes |

Fixed size: 352 bits (44 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
SrcUnitId = read_bits(32)
ThreatUnitIds = read_bytes(20)
ThreatLevels = read_bytes(20)
```

</details>

<a id="0x090a"></a>
### 0x090a ServerEntityThreatUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | TargetId | uint | 32 |  |
| 2 | ThreatLevel | uint | 32 |  |

Fixed size: 96 bits (12 bytes after padding).

<a id="0x092f"></a>
### 0x092f ServerPlayerHealthUpdate

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | Health | uint | 32 |  |
| 2 | Mask | uint | 18 |  |

Fixed size: 82 bits (11 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/creature_combat_packets_test.exs`).

<a id="0x0937"></a>
### 0x0937 ServerEntityHealthUpdate

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | Health | uint | 32 |  |
| 2 | Unknown0 | uint | 1 |  |

Fixed size: 65 bits (9 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/combat_packets_test.exs`).

