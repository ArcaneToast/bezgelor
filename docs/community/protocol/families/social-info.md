# Social & Info

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

16 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0106 | [ServerGenericError](#0x0106) | S→C | 1 | oracle-verified |
| 0x0366 | [ServerDisabledGameplaySystems](#0x0366) | S→C | 3 | emulator-verified |
| 0x04da | [ServerHealthyGamingUpdate](#0x04da) | S→C | 5 | emulator-verified |
| 0x0579 | [ServerLeaderboardPve](#0x0579) | S→C | 6 | emulator-verified |
| 0x057a | [ServerLeaderboardPvp](#0x057a) | S→C | 4 | emulator-verified |
| 0x0597 | [ClientPlayerInfoRequest](#0x0597) | C→S | 2 | emulator-verified |
| 0x0598 | [ServerPlayerInfoBasicResponse](#0x0598) | S→C | 6 | emulator-verified |
| 0x0599 | [ServerPlayerInfoFullResponse](#0x0599) | S→C | 7 | emulator-verified |
| 0x059c | [ClientRealmInfoRequest](#0x059c) | C→S | 1 | emulator-verified |
| 0x059d | [ServerRealmInfoResponse](#0x059d) | S→C | 2 | emulator-verified |
| 0x0642 | [ServerPrerequisiteFailure](#0x0642) | S→C | 3 | emulator-verified |
| 0x0799 | [ClientLeaderboardPvpRequest](#0x0799) | C→S | 1 | emulator-verified |
| 0x079a | [ClientLeaderboardPveRequest](#0x079a) | C→S | 3 | emulator-verified |
| 0x0845 | [ServerTimeOfDay](#0x0845) | S→C | 3 | emulator-verified |
| 0x0959 | [ClientWhoRequest](#0x0959) | C→S | 4 | emulator-verified |
| 0x095a | [ServerWhoResponse](#0x095a) | S→C | 3 | emulator-verified |

<a id="0x0106"></a>
### 0x0106 ServerGenericError

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Error | uint | 8 |  |

Fixed size: 8 bits (1 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/travel_packets_test.exs`).

<a id="0x0366"></a>
### 0x0366 ServerDisabledGameplaySystems

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SystemType | uint | 3 | **NF model: 8 bits** (explicit) |
| 1 | Unused | uint | 32 |  |
| 2 | Disabled | uint | 1 |  |

Fixed size: 36 bits (5 bytes after padding).

<a id="0x04da"></a>
### 0x04da ServerHealthyGamingUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Enabled | uint | 1 |  |
| 1 | Status | uint | 2 |  |
| 2 | GamingStartTime | uint | 64 |  |
| 3 | AccumulatedOnlineTime | uint | 32 |  |
| 4 | Unknown | uint | 32 |  |

Fixed size: 131 bits (17 bytes after padding).

<a id="0x0579"></a>
### 0x0579 ServerLeaderboardPve

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 4 |  |
| 1 | MatchingGameMapId | uint | 32 |  |
| 2 | PrimeLevel | uint | 32 |  |
| 3 | NextUpdateTime | uint | 64 |  |
| 4 | PlayersCount | uint | 32 |  |
| 5 | Players | array | var | count = `PlayersCount` |
| 5.0 | &emsp;↳ LeaderboardPlayerPve | [LeaderboardPlayerPve](../structs.md#s2c-leaderboardplayerpve) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Type = read_bits(4)
MatchingGameMapId = read_bits(32)
PrimeLevel = read_bits(32)
NextUpdateTime = read_bits(64)
PlayersCount = read_bits(32)
repeat PlayersCount times:  # Players[]
    LeaderboardPlayerPve = read_LeaderboardPlayerPve()
```

</details>

<a id="0x057a"></a>
### 0x057a ServerLeaderboardPvp

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 4 |  |
| 1 | NextUpdateTime | uint | 64 |  |
| 2 | PlayersCount | uint | 32 |  |
| 3 | Players | array | var | count = `PlayersCount` |
| 3.0 | &emsp;↳ LeaderboardTeamPvp | [LeaderboardTeamPvp](../structs.md#s2c-leaderboardteampvp) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Type = read_bits(4)
NextUpdateTime = read_bits(64)
PlayersCount = read_bits(32)
repeat PlayersCount times:  # Players[]
    LeaderboardTeamPvp = read_LeaderboardTeamPvp()
```

</details>

<a id="0x0597"></a>
### 0x0597 ClientPlayerInfoRequest

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 4 |  |
| 1 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |

Fixed size: 82 bits (11 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Type = read_bits(4)
Identity = read_Identity()
```

</details>

<a id="0x0598"></a>
### 0x0598 ServerPlayerInfoBasicResponse

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerPlayerInfoBasicResponse` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0598-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ResultCode | uint | 3 |  |
| 1 | RealmId | uint | 14 |  |
| 2 | Id | uint | 64 |  |
| 3 | Field3 | uint | 16 |  |
| 4 | Field4 | bytes | 8·n | length = `Field3` × 2 bytes; UTF-16 text: 16-bit length, then that many 16-bit units (as NexusForever WriteStringFixed) |
| 5 | Field5 | uint | 14 |  |

<details><summary>Structure (pseudocode)</summary>

```
ResultCode = read_bits(3)
RealmId = read_bits(14)
Id = read_bits(64)
Field3 = read_bits(16)
Field4 = read_bytes(Field3 * 2)
Field5 = read_bits(14)
```

</details>

<a id="0x0599"></a>
### 0x0599 ServerPlayerInfoFullResponse

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerPlayerInfoFullResponse` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0599-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_1400a2eb0 | [Struct_1400a2eb0](../structs.md#s2c-struct-1400a2eb0) | var |  |
| 1 | IsClassPathSet | uint | 1 |  |
| 2 | Path | uint | 3 |  |
| 3 | Class | uint | 14 |  |
| 4 | Level | uint | 32 |  |
| 5 | IsLastLoggedOnInDaysSet | uint | 1 |  |
| 6 | LastLoggedInDays | float | 32 |  |

<details><summary>Structure (pseudocode)</summary>

```
Struct_1400a2eb0 = read_Struct_1400a2eb0()
IsClassPathSet = read_bits(1)
Path = read_bits(3)
Class = read_bits(14)
Level = read_bits(32)
IsLastLoggedOnInDaysSet = read_bits(1)
LastLoggedInDays = read_float32()
```

</details>

<a id="0x059c"></a>
### 0x059c ClientRealmInfoRequest

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |

Fixed size: 14 bits (2 bytes after padding).

<a id="0x059d"></a>
### 0x059d ServerRealmInfoResponse

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 | **NF model: 32 bits** (implicit default) |
| 1 | RealmName | wstring | 1+7/15+16·n |  |

<a id="0x0642"></a>
### 0x0642 ServerPrerequisiteFailure

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PrerequisiteId | uint | 17 |  |
| 1 | PrerequisiteTypeId | uint | 9 |  |
| 2 | LocalizedStringId | uint | 21 | **NF model: 15 bits** (explicit) |

Fixed size: 47 bits (6 bytes after padding).

<a id="0x0799"></a>
### 0x0799 ClientLeaderboardPvpRequest

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 4 |  |

Fixed size: 4 bits (1 bytes after padding).

<a id="0x079a"></a>
### 0x079a ClientLeaderboardPveRequest

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 4 |  |
| 1 | MatchingGameMapdId | uint | 32 |  |
| 2 | PrimeLevel | uint | 32 |  |

Fixed size: 68 bits (9 bytes after padding).

<a id="0x0845"></a>
### 0x0845 ServerTimeOfDay

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TimeOfDay | uint | 32 |  |
| 1 | Season | uint | 32 |  |
| 2 | LengthOfDay | uint | 32 |  |

Fixed size: 96 bits (12 bytes after padding).

<a id="0x0959"></a>
### 0x0959 ClientWhoRequest

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Count | uint | 32 |  |
| 1 | Parameter | array | var | count = `Count` |
| 1.0 | &emsp;↳ WhoParameter | [WhoParameter](../structs.md#c2s-whoparameter) | var |  |
| 2 | Count2 | uint | 32 |  |
| 3 | ParameterGroupCounts | bytes | 8·n | length = `Count2` × 4 bytes |

<details><summary>Structure (pseudocode)</summary>

```
Count = read_bits(32)
repeat Count times:  # Parameter[]
    WhoParameter = read_WhoParameter()
Count2 = read_bits(32)
ParameterGroupCounts = read_bytes(Count2 * 4)
```

</details>

<a id="0x095a"></a>
### 0x095a ServerWhoResponse

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PlayersCount | uint | 32 |  |
| 1 | Players | array | var | count = `PlayersCount` |
| 1.0 | &emsp;↳ WhoPlayer | [WhoPlayer](../structs.md#s2c-whoplayer) | var |  |
| 2 | Result | uint | 2 |  |

<details><summary>Structure (pseudocode)</summary>

```
PlayersCount = read_bits(32)
repeat PlayersCount times:  # Players[]
    WhoPlayer = read_WhoPlayer()
Result = read_bits(2)
```

</details>

