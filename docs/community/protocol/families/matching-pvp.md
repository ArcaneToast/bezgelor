# Matching & PvP

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

59 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00c1 | [ServerDuelCancelWarning](#0x00c1) | S→C | 0 | emulator-verified |
| 0x00e8 | [ClientDuelAccept](#0x00e8) | C→S | 0 | emulator-verified |
| 0x00e9 | [ClientDuelDecline](#0x00e9) | C→S | 0 | emulator-verified |
| 0x00ea | [ClientDuelForfeit](#0x00ea) | C→S | 0 | emulator-verified |
| 0x00eb | [ServerDuelFailure](#0x00eb) | S→C | 1 | emulator-verified |
| 0x00ec | [ClientDuelInitate](#0x00ec) | C→S | 0 | emulator-verified |
| 0x0114 | [ServerDuelLeftArea](#0x0114) | S→C | 0 | emulator-verified |
| 0x013c | [ServerPveRatingUpdate](#0x013c) | S→C | 2 | emulator-verified |
| 0x013d | [ServerPvpCooldownClear](#0x013d) | S→C | 0 | emulator-verified |
| 0x013e | [ServerPvpCooldownUpdate](#0x013e) | S→C | 1 | emulator-verified |
| 0x0140 | [ServerPvpRatingUpdate](#0x0140) | S→C | 2 | emulator-verified |
| 0x0170 | [ClientSetIgnoreDuelRequests](#0x0170) | C→S | 1 | emulator-verified |
| 0x0173 | [ClientPvpToggleFlags](#0x0173) | C→S | 1 | emulator-verified |
| 0x05b0 | [ServerMatchingManager0x5B0](#0x05b0) | S→C | 1 | emulator-verified |
| 0x05b2 | [ClientMatchingRoleCheckResponse](#0x05b2) | C→S | 3 | emulator-verified |
| 0x05b8 | [ServerMatchingEligibilityChanged](#0x05b8) | S→C | 1 | emulator-verified |
| 0x05bc | [ServerMatchingMatchReadyCancel](#0x05bc) | S→C | 0 | emulator-verified |
| 0x05be | [ServerMatchingMatchFinished](#0x05be) | S→C | 0 | emulator-verified |
| 0x05bf | [ServerMatchingMatchEntered](#0x05bf) | S→C | 1 | emulator-verified |
| 0x05c0 | [ServerMatchingMatchExited](#0x05c0) | S→C | 0 | emulator-verified |
| 0x05c4 | [ServerMatchingMatchInProgressReady](#0x05c4) | S→C | 3 | emulator-verified |
| 0x05c6 | [ServerMatchingMatchJoined](#0x05c6) | S→C | 1 | emulator-verified |
| 0x05c8 | [ClientMatchingMatchReadyResponse](#0x05c8) | C→S | 1 | emulator-verified |
| 0x05ca | [ServerMatchingMatchReady](#0x05ca) | S→C | 3 | emulator-verified |
| 0x05cc | [ServerMatchingMatchParticipantCountUpdate](#0x05cc) | S→C | 1 | emulator-verified |
| 0x05d1 | [ClientMatchingMatchInitiateVoteToKick](#0x05d1) | C→S | 1 | emulator-verified |
| 0x05d3 | [ClientMatchingMatchInitiateVoteToSurrender](#0x05d3) | C→S | 0 | emulator-verified |
| 0x05d5 | [ClientMatchingMatchInitiateLookingForReplacements](#0x05d5) | C→S | 1 | emulator-verified |
| 0x05d9 | [ServerMatchingPenaltyUpdated](#0x05d9) | S→C | 1 | emulator-verified |
| 0x05da | [ClientMatchingMatchLeave](#0x05da) | C→S | 0 | emulator-verified |
| 0x05dc | [ServerMatchingMatchLeft](#0x05dc) | S→C | 1 | emulator-verified |
| 0x05e5 | [ServerMatchingMatchPvpPoolUpdated](#0x05e5) | S→C | 1 | emulator-verified |
| 0x05e6 | [ServerMatchingPvpInactivityAlert](#0x05e6) | S→C | 1 | emulator-verified |
| 0x05e7 | [ServerMatchingPvpKillNotification](#0x05e7) | S→C | 6 | emulator-verified |
| 0x05e8 | [ServerMatchingMatchPvpStateInitial](#0x05e8) | S→C | 2 | emulator-verified |
| 0x05e9 | [ServerMatchingMatchPvpFinished](#0x05e9) | S→C | 3 | emulator-verified |
| 0x05ea | [ServerMatchingMatchPvpStateUpdated](#0x05ea) | S→C | 2 | emulator-verified |
| 0x05ed | [ServerMatchingPvpRatingUpdated](#0x05ed) | S→C | 5 | emulator-verified |
| 0x05ee | [ServerMatchingPvpTeamInfoUpdate](#0x05ee) | S→C | 2 | emulator-verified |
| 0x05f1 | [ServerMatchingRoleCheckStarted](#0x05f1) | S→C | 1 | emulator-verified |
| 0x0600 | [ServerMatchingGroupMemberRoleSelection](#0x0600) | S→C | 3 | emulator-verified |
| 0x0602 | [ClientMatchingStopLookingForReplacements](#0x0602) | C→S | 0 | emulator-verified |
| 0x060d | [ServerMatchingMatchVoteKickCancelled](#0x060d) | S→C | 0 | emulator-verified |
| 0x0612 | [ServerMatchingMatchVoteKickFailed](#0x0612) | S→C | 0 | emulator-verified |
| 0x0614 | [ServerMatchingMatchVoteKickBegin](#0x0614) | S→C | 4 | emulator-verified |
| 0x0616 | [ServerMatchingMatchKickCooldownUpdate](#0x0616) | S→C | 2 | emulator-verified |
| 0x0617 | [ClientMatchingMatchCastVoteKick](#0x0617) | C→S | 2 | emulator-verified |
| 0x061a | [ServerMatchingMatchVoteKickSucceeded](#0x061a) | S→C | 0 | emulator-verified |
| 0x061f | [ServerMatchingMatchVoteSurrenderFailed](#0x061f) | S→C | 0 | emulator-verified |
| 0x0621 | [ServerMatchingMatchVoteSurrenderBegin](#0x0621) | S→C | 0 | emulator-verified |
| 0x0623 | [ServerMatchingMatchOperationResult](#0x0623) | S→C | 2 | emulator-verified |
| 0x0624 | [ClientMatchingMatchCastVoteSurrender](#0x0624) | C→S | 1 | emulator-verified |
| 0x0628 | [ServerMatchingAverageWaitTimeUpdate](#0x0628) | S→C | 2 | emulator-verified |
| 0x0893 | [ServerDuelCountdown](#0x0893) | S→C | 2 | emulator-verified |
| 0x0894 | [ServerDuelResult](#0x0894) | S→C | 3 | emulator-verified |
| 0x0895 | [ServerDuelStart](#0x0895) | S→C | 2 | emulator-verified |
| 0x0896 | [ServerDuelChallenge](#0x0896) | S→C | 2 | emulator-verified |
| 0x08bd | [ServerUnitPvpStateChange](#0x08bd) | S→C | 2 | emulator-verified |
| 0x0954 | [ServerWarPartyMatchResults](#0x0954) | S→C | 1 | emulator-verified |

<a id="0x00c1"></a>
### 0x00c1 ServerDuelCancelWarning

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x00e8"></a>
### 0x00e8 ClientDuelAccept

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x00e9"></a>
### 0x00e9 ClientDuelDecline

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x00ea"></a>
### 0x00ea ClientDuelForfeit

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x00eb"></a>
### 0x00eb ServerDuelFailure

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Reason | uint | 5 |  |

Fixed size: 5 bits (1 bytes after padding).

<a id="0x00ec"></a>
### 0x00ec ClientDuelInitate

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0114"></a>
### 0x0114 ServerDuelLeftArea

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x013c"></a>
### 0x013c ServerPveRatingUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PveRatingsCount | uint | 32 |  |
| 1 | PveRatings | array | var | count = `PveRatingsCount` |
| 1.0 | &emsp;↳ PveRating | [PveRating](../structs.md#s2c-pverating) | 168 |  |

<details><summary>Structure (pseudocode)</summary>

```
PveRatingsCount = read_bits(32)
repeat PveRatingsCount times:  # PveRatings[]
    PveRating = read_PveRating()
```

</details>

<a id="0x013d"></a>
### 0x013d ServerPvpCooldownClear

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x013e"></a>
### 0x013e ServerPvpCooldownUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CooldownRemaining | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0140"></a>
### 0x0140 ServerPvpRatingUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PvpRatingsCount | uint | 32 |  |
| 1 | PvpRatings | array | var | count = `PvpRatingsCount` |
| 1.0 | &emsp;↳ PvpRating | [PvpRating](../structs.md#s2c-pvprating) | 139 |  |

<details><summary>Structure (pseudocode)</summary>

```
PvpRatingsCount = read_bits(32)
repeat PvpRatingsCount times:  # PvpRatings[]
    PvpRating = read_PvpRating()
```

</details>

<a id="0x0170"></a>
### 0x0170 ClientSetIgnoreDuelRequests

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Ignore | bool | 1 | client writes (value != 0) |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x0173"></a>
### 0x0173 ClientPvpToggleFlags

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Value | bool | 1 | client writes (value != 0) |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x05b0"></a>
### 0x05b0 ServerMatchingManager0x5B0

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Unknown | uint | 1 |  |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x05b2"></a>
### 0x05b2 ClientMatchingRoleCheckResponse

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 5 |  |
| 1 | Roles | uint | 32 | **NF model: 64 bits** (implicit default) |
| 2 | Response | bool | 1 | client writes (value != 0) |

Fixed size: 38 bits (5 bytes after padding).

<a id="0x05b8"></a>
### 0x05b8 ServerMatchingEligibilityChanged

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MatchingEligibilityFlags | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x05bc"></a>
### 0x05bc ServerMatchingMatchReadyCancel

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x05be"></a>
### 0x05be ServerMatchingMatchFinished

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x05bf"></a>
### 0x05bf ServerMatchingMatchEntered

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MatchingGameMapId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x05c0"></a>
### 0x05c0 ServerMatchingMatchExited

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x05c4"></a>
### 0x05c4 ServerMatchingMatchInProgressReady

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MatchType | uint | 5 |  |
| 1 | PendingAllies | uint | 32 |  |
| 2 | CurrentAllies | uint | 32 |  |

Fixed size: 69 bits (9 bytes after padding).

<a id="0x05c6"></a>
### 0x05c6 ServerMatchingMatchJoined

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MatchingGameMapId | uint | 14 | **NF model: 32 bits** (implicit default) |

Fixed size: 14 bits (2 bytes after padding).

<a id="0x05c8"></a>
### 0x05c8 ClientMatchingMatchReadyResponse

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Response | bool | 1 | client writes (value != 0) |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x05ca"></a>
### 0x05ca ServerMatchingMatchReady

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MatchType | uint | 5 |  |
| 1 | PendingAllies | uint | 32 |  |
| 2 | PendingEnemies | uint | 32 |  |

Fixed size: 69 bits (9 bytes after padding).

<a id="0x05cc"></a>
### 0x05cc ServerMatchingMatchParticipantCountUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Ally | uint | 1 |  |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x05d1"></a>
### 0x05d1 ClientMatchingMatchInitiateVoteToKick

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |

Fixed size: 78 bits (10 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
```

</details>

<a id="0x05d3"></a>
### 0x05d3 ClientMatchingMatchInitiateVoteToSurrender

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x05d5"></a>
### 0x05d5 ClientMatchingMatchInitiateLookingForReplacements

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Roles | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x05d9"></a>
### 0x05d9 ServerMatchingPenaltyUpdated

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MatchingPenaltyTimesMS | bytes | 512 | length = 64 bytes |

Fixed size: 512 bits (64 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
MatchingPenaltyTimesMS = read_bytes(64)
```

</details>

<a id="0x05da"></a>
### 0x05da ClientMatchingMatchLeave

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x05dc"></a>
### 0x05dc ServerMatchingMatchLeft

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 5 |  |

Fixed size: 5 bits (1 bytes after padding).

<a id="0x05e5"></a>
### 0x05e5 ServerMatchingMatchPvpPoolUpdated

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerMatchingMatchPvpPoolUpdated` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x05e5-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | bytes | 64 | length = 8 bytes |

Fixed size: 64 bits (8 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Field0 = read_bytes(8)
```

</details>

<a id="0x05e6"></a>
### 0x05e6 ServerMatchingPvpInactivityAlert

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RemainingTimeMs | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x05e7"></a>
### 0x05e7 ServerMatchingPvpKillNotification

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | KillerType | uint | 2 |  |
| 1 | Variant | union | var | selected by `KillerType` |
| 2 | VictimType | uint | 2 |  |
| 3 | Variant2 | union | var | selected by `VictimType` |
| 4 | VictimTeam | uint | 2 |  |
| 5 | DeathReason | uint | 3 |  |

Cases of `Variant` (selected by `KillerType`):

| Value(s) | Structure | Bits |
|---|---|---|
| 0 | [Struct_1400993d0](../structs.md#s2c-struct-1400993d0) | 83 |
| 1 | [Struct_140080e80](../structs.md#s2c-struct-140080e80) | 50 |
| 2 | [Struct_1400807f0](../structs.md#s2c-struct-1400807f0) | 1 |

Cases of `Variant2` (selected by `VictimType`):

| Value(s) | Structure | Bits |
|---|---|---|
| 0 | [Struct_1400993d0](../structs.md#s2c-struct-1400993d0) | 83 |
| 1 | [Struct_140080e80](../structs.md#s2c-struct-140080e80) | 50 |
| 2 | [Struct_1400807f0](../structs.md#s2c-struct-1400807f0) | 1 |

<details><summary>Structure (pseudocode)</summary>

```
KillerType = read_bits(2)
switch KillerType:  # Variant
    case 0: read_Struct_1400993d0()
    case 1: read_Struct_140080e80()
    case 2: read_Struct_1400807f0()
VictimType = read_bits(2)
switch VictimType:  # Variant2
    case 0: read_Struct_1400993d0()
    case 1: read_Struct_140080e80()
    case 2: read_Struct_1400807f0()
VictimTeam = read_bits(2)
DeathReason = read_bits(3)
```

</details>

<a id="0x05e8"></a>
### 0x05e8 ServerMatchingMatchPvpStateInitial

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Team | uint | 2 |  |
| 1 | StateInfo | [StateInfo](../structs.md#s2c-stateinfo) | 35 |  |

Fixed size: 37 bits (5 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Team = read_bits(2)
StateInfo = read_StateInfo()
```

</details>

<a id="0x05e9"></a>
### 0x05e9 ServerMatchingMatchPvpFinished

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerMatchingMatchPvpFinished` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x05e9-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Winner | uint | 2 |  |
| 1 | Reason | uint | 3 |  |
| 2 | Field2 | bytes | 64 | length = 8 bytes |

Fixed size: 69 bits (9 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Winner = read_bits(2)
Reason = read_bits(3)
Field2 = read_bytes(8)
```

</details>

<a id="0x05ea"></a>
### 0x05ea ServerMatchingMatchPvpStateUpdated

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 3 |  |
| 1 | Field1 | uint | 32 |  |

Fixed size: 35 bits (5 bytes after padding).

<a id="0x05ed"></a>
### 0x05ed ServerMatchingPvpRatingUpdated

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Rating | uint | 32 |  |
| 1 | Wins | uint | 32 |  |
| 2 | Losses | uint | 32 |  |
| 3 | Draws | uint | 32 |  |
| 4 | Type | uint | 3 |  |

Fixed size: 131 bits (17 bytes after padding).

<a id="0x05ee"></a>
### 0x05ee ServerMatchingPvpTeamInfoUpdate

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerMatchingPvpTeamInfoUpdate` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x05ee-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Entries | array | var | count = 2 |
| 0.0 | &emsp;↳ Field0_0 | wstring | 1+7/15+16·n |  |
| 1 | Field1 | bytes | 64 | length = 8 bytes |

<details><summary>Structure (pseudocode)</summary>

```
repeat 2 times:  # Entries[]
    Field0_0 = read_wstring()
Field1 = read_bytes(8)
```

</details>

<a id="0x05f1"></a>
### 0x05f1 ServerMatchingRoleCheckStarted

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RolesRequired | uint | 1 |  |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x0600"></a>
### 0x0600 ServerMatchingGroupMemberRoleSelection

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Role | uint | 32 |  |

Fixed size: 110 bits (14 bytes after padding).

<a id="0x0602"></a>
### 0x0602 ClientMatchingStopLookingForReplacements

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x060d"></a>
### 0x060d ServerMatchingMatchVoteKickCancelled

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0612"></a>
### 0x0612 ServerMatchingMatchVoteKickFailed

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0614"></a>
### 0x0614 ServerMatchingMatchVoteKickBegin

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InitiatorRealmId | uint | 14 |  |
| 1 | InitiatorId | uint | 64 |  |
| 2 | MemberToKickRealmId | uint | 14 |  |
| 3 | MemberToKickId | uint | 64 |  |

Fixed size: 156 bits (20 bytes after padding).

<a id="0x0616"></a>
### 0x0616 ServerMatchingMatchKickCooldownUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Result | uint | 6 |  |
| 1 | WaitTimeBeforeVoteMS | uint | 32 |  |

Fixed size: 38 bits (5 bytes after padding).

<a id="0x0617"></a>
### 0x0617 ClientMatchingMatchCastVoteKick

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Vote | bool | 1 | client writes (value != 0) |

Fixed size: 79 bits (10 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Vote = read_bits(1)
```

</details>

<a id="0x061a"></a>
### 0x061a ServerMatchingMatchVoteKickSucceeded

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x061f"></a>
### 0x061f ServerMatchingMatchVoteSurrenderFailed

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0621"></a>
### 0x0621 ServerMatchingMatchVoteSurrenderBegin

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0623"></a>
### 0x0623 ServerMatchingMatchOperationResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Result | uint | 6 |  |
| 1 | WaitTimeBeforeVoteMS | uint | 32 |  |

Fixed size: 38 bits (5 bytes after padding).

<a id="0x0624"></a>
### 0x0624 ClientMatchingMatchCastVoteSurrender

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Vote | bool | 1 | client writes (value != 0) |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x0628"></a>
### 0x0628 ServerMatchingAverageWaitTimeUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 5 |  |
| 1 | AverageWaitTime | uint | 32 |  |

Fixed size: 37 bits (5 bytes after padding).

<a id="0x0893"></a>
### 0x0893 ServerDuelCountdown

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ChallengerUnitId | uint | 32 |  |
| 1 | OpponentUnitId | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0894"></a>
### 0x0894 ServerDuelResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | WinnerUnitId | uint | 32 |  |
| 1 | LoserUnitId | uint | 32 |  |
| 2 | Reason | uint | 3 |  |

Fixed size: 67 bits (9 bytes after padding).

<a id="0x0895"></a>
### 0x0895 ServerDuelStart

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ChallengerUnitId | uint | 32 |  |
| 1 | OpponentUnitId | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0896"></a>
### 0x0896 ServerDuelChallenge

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ChallengerUnitId | uint | 32 |  |
| 1 | OpponentUnitId | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x08bd"></a>
### 0x08bd ServerUnitPvpStateChange

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | State | uint | 3 |  |

Fixed size: 35 bits (5 bytes after padding).

<a id="0x0954"></a>
### 0x0954 ServerWarPartyMatchResults

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerWarPartyMatchResults` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0954-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Entries | array | var | count = 2 |
| 0.0 | &emsp;↳ Field0_0 | uint | 32 |  |
| 0.1 | &emsp;↳ Field0_1 | uint | 32 |  |
| 0.2 | &emsp;↳ Field0_2 | uint | 32 |  |
| 0.3 | &emsp;↳ Field0_3 | uint | 32 |  |

Fixed size: 256 bits (32 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
repeat 2 times:  # Entries[]
    Field0_0 = read_bits(32)
    Field0_1 = read_bits(32)
    Field0_2 = read_bits(32)
    Field0_3 = read_bits(32)
```

</details>

