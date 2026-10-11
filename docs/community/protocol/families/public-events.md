# Public Events

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

28 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00d6 | [ServerPublicEventEnd](#0x00d6) | S→C | 13 | emulator-verified |
| 0x0112 | [ServerPublicEventStart](#0x0112) | S→C | 11 | emulator-verified |
| 0x0113 | [ServerPublicEventLeave](#0x0113) | S→C | 2 | emulator-verified |
| 0x0130 | [ServerPublicEventStatsUpdate](#0x0130) | S→C | 5 | emulator-verified |
| 0x0131 | [ServerPublicEventLocationUpdate](#0x0131) | S→C | 3 | emulator-verified |
| 0x0132 | [ServerPublicEventObjectiveUpdate](#0x0132) | S→C | 9 | emulator-verified |
| 0x0133 | [ServerPublicEventObjectiveNotificationMode](#0x0133) | S→C | 2 | emulator-verified |
| 0x0134 | [ServerPublicEventObjectiveStatusUpdate](#0x0134) | S→C | 2 | emulator-verified |
| 0x0135 | [ServerPublicEventTeamMultiplier](#0x0135) | S→C | 2 | emulator-verified |
| 0x0136 | [ServerPublicEventTimeUpdate](#0x0136) | S→C | 3 | emulator-verified |
| 0x0137 | [ServerPublicEventPersonalStatsUpdate](#0x0137) | S→C | 2 | emulator-verified |
| 0x0138 | [ServerPublicEventMapRegionUpdate](#0x0138) | S→C | 3 | emulator-verified |
| 0x013a | [ServerPublicEventResetObjectiveState](#0x013a) | S→C | 2 | emulator-verified |
| 0x013b | [ServerPublicEventPersonalStatUpdate](#0x013b) | S→C | 3 | emulator-verified |
| 0x06ee | [ClientPublicEventVote](#0x06ee) | C→S | 4 | emulator-verified |
| 0x06f1 | [ServerPublicEventVoteInitate](#0x06f1) | S→C | 3 | emulator-verified |
| 0x06f5 | [ServerPublicEventBombDropped](#0x06f5) | S→C | 2 | emulator-verified |
| 0x06f6 | [ServerPublicEventBombStatus](#0x06f6) | S→C | 3 | emulator-verified |
| 0x06f9 | [ServerPublicEventObjectiveStart](#0x06f9) | S→C | 1 | emulator-verified |
| 0x06fa | [ClientPublicEventRequestScoreboard](#0x06fa) | C→S | 2 | emulator-verified |
| 0x06fd | [ServerPublicEventVoteEnd](#0x06fd) | S→C | 3 | emulator-verified |
| 0x06fe | [ServerPublicEventDetailedVoteInitiate](#0x06fe) | S→C | 7 | emulator-verified |
| 0x06ff | [ServerPublicEventVoteTally](#0x06ff) | S→C | 3 | emulator-verified |
| 0x0700 | [ServerPublicEventTriggerUiUpdates](#0x0700) | S→C | 2 | emulator-verified |
| 0x0848 | [ServerMapTrackedUnitDisable](#0x0848) | S→C | 1 | emulator-verified |
| 0x0849 | [ServerMapTrackedUnitUpdate](#0x0849) | S→C | 5 | emulator-verified |
| 0x08bb | [ServerPublicEventUnitAdd](#0x08bb) | S→C | 3 | emulator-verified |
| 0x08bc | [ServerPublicEventUnitUpdate](#0x08bc) | S→C | 3 | emulator-verified |

<a id="0x00d6"></a>
### 0x00d6 ServerPublicEventEnd

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerPublicEventEnd` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x00d6-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PublicEventId | uint | 14 |  |
| 1 | Reason | uint | 32 |  |
| 2 | ElapsedTimeMs | uint | 32 |  |
| 3 | Struct_14007b930 | [Struct_14007b930](../structs.md#s2c-struct-14007b930) | var |  |
| 4 | TeamStatsCount | uint | 32 |  |
| 5 | TeamStats | array | var | count = `TeamStatsCount` |
| 5.0 | &emsp;↳ Struct_14007b9e0 | [Struct_14007b9e0](../structs.md#s2c-struct-14007b9e0) | var |  |
| 6 | ParticipantStatsCount | uint | 32 |  |
| 7 | ParticipantStats | array | var | count = `ParticipantStatsCount` |
| 7.0 | &emsp;↳ Struct_14007ba50 | [Struct_14007ba50](../structs.md#s2c-struct-14007ba50) | var |  |
| 8 | ObjectiveStatusCount | uint | 32 |  |
| 9 | ObjectiveStatus | array | var | count = `ObjectiveStatusCount` |
| 9.0 | &emsp;↳ ObjectiveId | uint | 15 |  |
| 9.1 | &emsp;↳ Status | uint | 32 |  |
| 10 | RewardTier | uint | 32 |  |
| 11 | RewardType | uint | 32 |  |
| 12 | RewardThreshold | bytes | 96 | length = 12 bytes |

<details><summary>Structure (pseudocode)</summary>

```
PublicEventId = read_bits(14)
Reason = read_bits(32)
ElapsedTimeMs = read_bits(32)
Struct_14007b930 = read_Struct_14007b930()
TeamStatsCount = read_bits(32)
repeat TeamStatsCount times:  # TeamStats[]
    Struct_14007b9e0 = read_Struct_14007b9e0()
ParticipantStatsCount = read_bits(32)
repeat ParticipantStatsCount times:  # ParticipantStats[]
    Struct_14007ba50 = read_Struct_14007ba50()
ObjectiveStatusCount = read_bits(32)
repeat ObjectiveStatusCount times:  # ObjectiveStatus[]
    ObjectiveId = read_bits(15)
    Status = read_bits(32)
RewardTier = read_bits(32)
RewardType = read_bits(32)
RewardThreshold = read_bytes(12)
```

</details>

<a id="0x0112"></a>
### 0x0112 ServerPublicEventStart

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerPublicEventStart` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0112-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PublicEventId | uint | 14 |  |
| 1 | PublicEventTeamId | uint | 14 |  |
| 2 | ElapsedTimeMs | uint | 32 |  |
| 3 | Busy | uint | 1 |  |
| 4 | ObjectivesCount | uint | 32 |  |
| 5 | Objectives | array | var | count = `ObjectivesCount` |
| 5.0 | &emsp;↳ Struct_14007b490 | [Struct_14007b490](../structs.md#s2c-struct-14007b490) | var |  |
| 6 | LocationsCount | uint | 32 |  |
| 7 | Locations | bytes | 8·n | length = `LocationsCount` × 4 bytes |
| 8 | Field8 | uint | 32 | **NF model: 64 bits** (implicit default) |
| 9 | RewardThreshold | bytes | 96 | length = 12 bytes |
| 10 | WorldSocketId | uint | 14 |  |

<details><summary>Structure (pseudocode)</summary>

```
PublicEventId = read_bits(14)
PublicEventTeamId = read_bits(14)
ElapsedTimeMs = read_bits(32)
Busy = read_bits(1)
ObjectivesCount = read_bits(32)
repeat ObjectivesCount times:  # Objectives[]
    Struct_14007b490 = read_Struct_14007b490()
LocationsCount = read_bits(32)
Locations = read_bytes(LocationsCount * 4)
Field8 = read_bits(32)
RewardThreshold = read_bytes(12)
WorldSocketId = read_bits(14)
```

</details>

<a id="0x0113"></a>
### 0x0113 ServerPublicEventLeave

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PublicEventId | uint | 14 |  |
| 1 | Reason | uint | 32 |  |

Fixed size: 46 bits (6 bytes after padding).

<a id="0x0130"></a>
### 0x0130 ServerPublicEventStatsUpdate

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerPublicEventStatsUpdate` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0130-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PublicEventId | uint | 14 |  |
| 1 | TeamStatsCount | uint | 32 |  |
| 2 | TeamStats | array | var | count = `TeamStatsCount` |
| 2.0 | &emsp;↳ Struct_14007b9e0 | [Struct_14007b9e0](../structs.md#s2c-struct-14007b9e0) | var |  |
| 3 | ParticipantStatsCount | uint | 32 |  |
| 4 | ParticipantStats | array | var | count = `ParticipantStatsCount` |
| 4.0 | &emsp;↳ Struct_14007ba50 | [Struct_14007ba50](../structs.md#s2c-struct-14007ba50) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
PublicEventId = read_bits(14)
TeamStatsCount = read_bits(32)
repeat TeamStatsCount times:  # TeamStats[]
    Struct_14007b9e0 = read_Struct_14007b9e0()
ParticipantStatsCount = read_bits(32)
repeat ParticipantStatsCount times:  # ParticipantStats[]
    Struct_14007ba50 = read_Struct_14007ba50()
```

</details>

<a id="0x0131"></a>
### 0x0131 ServerPublicEventLocationUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ObjectId | uint | 32 | **NF model: 14 bits** (explicit) |
| 1 | Operation | uint | 3 |  |
| 2 | WorldLocation2Id | uint | 17 |  |

Fixed size: 52 bits (7 bytes after padding).

<a id="0x0132"></a>
### 0x0132 ServerPublicEventObjectiveUpdate

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerPublicEventObjectiveUpdate` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0132-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 15 |  |
| 1 | Struct_14007b2d0 | [Struct_14007b2d0](../structs.md#s2c-struct-14007b2d0) | var |  |
| 2 | Busy | uint | 1 |  |
| 3 | ElapsedTimeMs | uint | 32 |  |
| 4 | NotificationMode | uint | 32 |  |
| 5 | LocationsCount | uint | 32 |  |
| 6 | Locations | bytes | 8·n | length = `LocationsCount` × 4 bytes |
| 7 | MapRegionsCount | uint | 32 |  |
| 8 | MapRegions | array | var | count = `MapRegionsCount` |
| 8.0 | &emsp;↳ MapRegion | [MapRegion](../structs.md#s2c-mapregion) | 31 |  |

<details><summary>Structure (pseudocode)</summary>

```
Field0 = read_bits(15)
Struct_14007b2d0 = read_Struct_14007b2d0()
Busy = read_bits(1)
ElapsedTimeMs = read_bits(32)
NotificationMode = read_bits(32)
LocationsCount = read_bits(32)
Locations = read_bytes(LocationsCount * 4)
MapRegionsCount = read_bits(32)
repeat MapRegionsCount times:  # MapRegions[]
    MapRegion = read_MapRegion()
```

</details>

<a id="0x0133"></a>
### 0x0133 ServerPublicEventObjectiveNotificationMode

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ObjectiveId | uint | 15 | **NF model: 14 bits** (explicit) |
| 1 | NotificationMode | uint | 32 |  |

Fixed size: 47 bits (6 bytes after padding).

<a id="0x0134"></a>
### 0x0134 ServerPublicEventObjectiveStatusUpdate

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerPublicEventObjectiveStatusUpdate` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0134-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 15 |  |
| 1 | Struct_14007b2d0 | [Struct_14007b2d0](../structs.md#s2c-struct-14007b2d0) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Field0 = read_bits(15)
Struct_14007b2d0 = read_Struct_14007b2d0()
```

</details>

<a id="0x0135"></a>
### 0x0135 ServerPublicEventTeamMultiplier

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | EventId | uint | 14 |  |
| 1 | TeamMultiplier | uint | 32 |  |

Fixed size: 46 bits (6 bytes after padding).

<a id="0x0136"></a>
### 0x0136 ServerPublicEventTimeUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | EventId | uint | 14 |  |
| 1 | Busy | uint | 1 |  |
| 2 | ElapsedTimeMs | uint | 32 |  |

Fixed size: 47 bits (6 bytes after padding).

<a id="0x0137"></a>
### 0x0137 ServerPublicEventPersonalStatsUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | Struct_14007b930 | [Struct_14007b930](../structs.md#s2c-struct-14007b930) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Field0 = read_bits(14)
Struct_14007b930 = read_Struct_14007b930()
```

</details>

<a id="0x0138"></a>
### 0x0138 ServerPublicEventMapRegionUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ObjectiveId | uint | 32 |  |
| 1 | Operation | uint | 3 |  |
| 2 | MapRegion | [MapRegion](../structs.md#s2c-mapregion) | 31 |  |

Fixed size: 66 bits (9 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
ObjectiveId = read_bits(32)
Operation = read_bits(3)
MapRegion = read_MapRegion()
```

</details>

<a id="0x013a"></a>
### 0x013a ServerPublicEventResetObjectiveState

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PublicEventId | uint | 14 |  |
| 1 | PublicEventTeamId | uint | 14 |  |

Fixed size: 28 bits (4 bytes after padding).

<a id="0x013b"></a>
### 0x013b ServerPublicEventPersonalStatUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | EventId | uint | 14 |  |
| 1 | StatType | uint | 32 |  |
| 2 | Value | uint | 32 |  |

Fixed size: 78 bits (10 bytes after padding).

<a id="0x06ee"></a>
### 0x06ee ClientPublicEventVote

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | EventId | uint | 14 |  |
| 1 | VoteId | uint | 14 |  |
| 2 | TeamId | uint | 14 |  |
| 3 | Choice | uint | 32 |  |

Fixed size: 74 bits (10 bytes after padding).

<a id="0x06f1"></a>
### 0x06f1 ServerPublicEventVoteInitate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | EventId | uint | 14 |  |
| 1 | VoteId | uint | 14 |  |
| 2 | TeamId | uint | 14 |  |

Fixed size: 42 bits (6 bytes after padding).

<a id="0x06f5"></a>
### 0x06f5 ServerPublicEventBombDropped

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CarrierUnitId | uint | 32 |  |
| 1 | Unknown | uint | 1 |  |

Fixed size: 33 bits (5 bytes after padding).

<a id="0x06f6"></a>
### 0x06f6 ServerPublicEventBombStatus

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerPublicEventBombStatus` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x06f6-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | CarrierUnitId | uint | 32 |  |
| 2 | TimeInMs | uint | 32 |  |

Fixed size: 78 bits (10 bytes after padding).

<a id="0x06f9"></a>
### 0x06f9 ServerPublicEventObjectiveStart

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ObjectiveId | uint | 15 |  |

Fixed size: 15 bits (2 bytes after padding).

<a id="0x06fa"></a>
### 0x06fa ClientPublicEventRequestScoreboard

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | EventId | uint | 14 |  |
| 1 | Subscribe | bool | 1 | client writes (value != 0) |

Fixed size: 15 bits (2 bytes after padding).

<a id="0x06fd"></a>
### 0x06fd ServerPublicEventVoteEnd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | EventId | uint | 14 |  |
| 1 | VoteId | uint | 14 |  |
| 2 | Winner | uint | 32 |  |

Fixed size: 60 bits (8 bytes after padding).

<a id="0x06fe"></a>
### 0x06fe ServerPublicEventDetailedVoteInitiate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | EventId | uint | 14 |  |
| 1 | VoteId | uint | 14 |  |
| 2 | TeamId | uint | 14 |  |
| 3 | TalliesCount | uint | 32 |  |
| 4 | Tallies | array | var | count = `TalliesCount` |
| 4.0 | &emsp;↳ Struct_14007a040 | [Struct_14007a040](../structs.md#s2c-struct-14007a040) | 64 |  |
| 5 | CanPlayerVote | uint | 1 |  |
| 6 | ElapsedTimeMs | uint | 32 |  |

<details><summary>Structure (pseudocode)</summary>

```
EventId = read_bits(14)
VoteId = read_bits(14)
TeamId = read_bits(14)
TalliesCount = read_bits(32)
repeat TalliesCount times:  # Tallies[]
    Struct_14007a040 = read_Struct_14007a040()
CanPlayerVote = read_bits(1)
ElapsedTimeMs = read_bits(32)
```

</details>

<a id="0x06ff"></a>
### 0x06ff ServerPublicEventVoteTally

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | EventId | uint | 14 |  |
| 1 | VoteId | uint | 14 |  |
| 2 | Choice | uint | 32 |  |

Fixed size: 60 bits (8 bytes after padding).

<a id="0x0700"></a>
### 0x0700 ServerPublicEventTriggerUiUpdates

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | EventId | uint | 32 | **NF model: 14 bits** (explicit) |
| 1 | Start | uint | 1 |  |

Fixed size: 33 bits (5 bytes after padding).

<a id="0x0848"></a>
### 0x0848 ServerMapTrackedUnitDisable

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TrackedUnitId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0849"></a>
### 0x0849 ServerMapTrackedUnitUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TrackedUnitId | uint | 32 |  |
| 1 | PositionX | float | 32 |  |
| 2 | PositionY | float | 32 |  |
| 3 | PositionZ | float | 32 |  |
| 4 | PublicEventObjectiveId | uint | 15 | **NF model: 14 bits** (explicit) |

Fixed size: 143 bits (18 bytes after padding).

<a id="0x08bb"></a>
### 0x08bb ServerPublicEventUnitAdd

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerPublicEventUnitAdd` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x08bb-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Operations | array | var | count = `Field1` |
| 2.0 | &emsp;↳ ObjectId | uint | 32 |  |
| 2.1 | &emsp;↳ Operation | uint | 3 |  |

<details><summary>Structure (pseudocode)</summary>

```
Field0 = read_bits(32)
Field1 = read_bits(32)
repeat Field1 times:  # Operations[]
    ObjectId = read_bits(32)
    Operation = read_bits(3)
```

</details>

<a id="0x08bc"></a>
### 0x08bc ServerPublicEventUnitUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | EventId | uint | 32 |  |
| 2 | Operation | uint | 3 |  |

Fixed size: 67 bits (9 bytes after padding).

