# Groups

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

32 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0405 | [ServerGroupMemberAdd](#0x0405) | S→C | 3 | oracle-verified |
| 0x0406 | [ClientGroupFlagsChanged](#0x0406) | C→S | 2 | emulator-verified |
| 0x0408 | [ClientGroupSetRole](#0x0408) | C→S | 4 | emulator-verified |
| 0x0410 | [ServerGroupFlagsChanged](#0x0410) | S→C | 3 | oracle-verified |
| 0x0416 | [ClientGroupInvite](#0x0416) | C→S | 2 | emulator-verified |
| 0x041a | [ClientGroupInviteResponse](#0x041a) | C→S | 3 | emulator-verified |
| 0x041d | [ServerGroupInviteResult](#0x041d) | S→C | 3 | oracle-verified |
| 0x041f | [ServerGroupInviteReceived](#0x041f) | S→C | 2 | oracle-verified |
| 0x0422 | [ClientGroupRequestJoin](#0x0422) | C→S | 2 | emulator-verified |
| 0x0424 | [ServerGroupRequestJoinResponse](#0x0424) | S→C | 2 | oracle-verified |
| 0x0427 | [ServerGroupJoin](#0x0427) | S→C | 3 | oracle-verified |
| 0x0428 | [ClientGroupKick](#0x0428) | C→S | 2 | emulator-verified |
| 0x042b | [ClientGroupLeave](#0x042b) | C→S | 2 | emulator-verified |
| 0x042d | [ServerGroupLeave](#0x042d) | S→C | 2 | oracle-verified |
| 0x042e | [ClientGroupLootRulesChange](#0x042e) | C→S | 5 | emulator-verified |
| 0x042f | [ServerGroupLootRulesChange](#0x042f) | S→C | 6 | oracle-verified |
| 0x0432 | [ClientGroupMarkUnit](#0x0432) | C→S | 2 | emulator-verified |
| 0x0437 | [ServerGroupMemberFlagsChanged](#0x0437) | S→C | 6 | oracle-verified |
| 0x0443 | [ServerGroupActionResult](#0x0443) | S→C | 4 | oracle-verified |
| 0x0446 | [ClientGroupPromote](#0x0446) | C→S | 2 | emulator-verified |
| 0x0447 | [ServerGroupPromote](#0x0447) | S→C | 4 | oracle-verified |
| 0x044a | [ClientGroupSendReadyCheck](#0x044a) | C→S | 2 | emulator-verified |
| 0x044c | [ServerGroupSendReadyCheck](#0x044c) | S→C | 4 | oracle-verified |
| 0x044f | [ServerGroupReferral](#0x044f) | S→C | 4 | oracle-verified |
| 0x0450 | [ServerGroupRemove](#0x0450) | S→C | 5 | oracle-verified |
| 0x0453 | [ClientGroupRequestJoinResponse](#0x0453) | C→S | 4 | emulator-verified |
| 0x0456 | [ServerGroupRequestJoinResult](#0x0456) | S→C | 4 | oracle-verified |
| 0x045b | [ServerGroupMarkUnit](#0x045b) | S→C | 3 | oracle-verified |
| 0x0462 | [ServerGroupMaxSizeChange](#0x0462) | S→C | 3 | oracle-verified |
| 0x0466 | [ServerGroupMemberStatUpdate](#0x0466) | S→C | 23 | oracle-verified |
| 0x0469 | [ServerGroupPositionUpdate](#0x0469) | S→C | 7 | oracle-verified |
| 0x0936 | [ServerEntityGroupAssociation](#0x0936) | S→C | 2 | oracle-verified |

<a id="0x0405"></a>
### 0x0405 ServerGroupMemberAdd

**Direction:** server → client · **Confidence:** oracle-verified

> NexusForever's `ServerGroupMemberAdd` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | Unknown0 | uint | 32 |  |
| 2 | Struct_1400828a0 | [Struct_1400828a0](../structs.md#s2c-struct-1400828a0) | var |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
GroupId = read_bits(64)
Unknown0 = read_bits(32)
Struct_1400828a0 = read_Struct_1400828a0()
```

</details>

<a id="0x0406"></a>
### 0x0406 ClientGroupFlagsChanged

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | NewFlags | uint | 32 |  |

Fixed size: 96 bits (12 bytes after padding).

<a id="0x0408"></a>
### 0x0408 ClientGroupSetRole

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 2 | CurrentFlags | uint | 32 |  |
| 3 | ChangedFlag | uint | 32 |  |

Fixed size: 206 bits (26 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
GroupId = read_bits(64)
Identity = read_Identity()
CurrentFlags = read_bits(32)
ChangedFlag = read_bits(32)
```

</details>

<a id="0x0410"></a>
### 0x0410 ServerGroupFlagsChanged

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | Unk0 | uint | 32 |  |
| 2 | Flags | uint | 32 |  |

Fixed size: 128 bits (16 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<a id="0x0416"></a>
### 0x0416 ClientGroupInvite

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Name | wstring | 1+7/15+16·n |  |
| 1 | RealmName | wstring | 1+7/15+16·n |  |

<a id="0x041a"></a>
### 0x041a ClientGroupInviteResponse

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | Response | bool | 1 | client writes (value != 0) |
| 2 | Unk1 | uint | 32 |  |

Fixed size: 97 bits (13 bytes after padding).

<a id="0x041d"></a>
### 0x041d ServerGroupInviteResult

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | Name | wstring | 1+7/15+16·n |  |
| 2 | Result | uint | 5 |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<a id="0x041f"></a>
### 0x041f ServerGroupInviteReceived

**Direction:** server → client · **Confidence:** oracle-verified

> NexusForever's `ServerGroupInviteReceived` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | Struct_140082b00 | [Struct_140082b00](../structs.md#s2c-struct-140082b00) | var |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
GroupId = read_bits(64)
Struct_140082b00 = read_Struct_140082b00()
```

</details>

<a id="0x0422"></a>
### 0x0422 ClientGroupRequestJoin

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Name | wstring | 1+7/15+16·n |  |
| 1 | RealmName | wstring | 1+7/15+16·n |  |

<a id="0x0424"></a>
### 0x0424 ServerGroupRequestJoinResponse

**Direction:** server → client · **Confidence:** oracle-verified

> NexusForever's `ServerGroupRequestJoinResponse` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | Struct_1400828a0 | [Struct_1400828a0](../structs.md#s2c-struct-1400828a0) | var |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
GroupId = read_bits(64)
Struct_1400828a0 = read_Struct_1400828a0()
```

</details>

<a id="0x0427"></a>
### 0x0427 ServerGroupJoin

**Direction:** server → client · **Confidence:** oracle-verified

> NexusForever's `ServerGroupJoin` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Group | [Group](../structs.md#s2c-group) | var |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
RealmId = read_bits(14)
Id = read_bits(64)
Group = read_Group()
```

</details>

<a id="0x0428"></a>
### 0x0428 ClientGroupKick

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |

Fixed size: 142 bits (18 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
GroupId = read_bits(64)
Identity = read_Identity()
```

</details>

<a id="0x042b"></a>
### 0x042b ClientGroupLeave

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | ShouldDisband | bool | 1 | client writes (value != 0) |

Fixed size: 65 bits (9 bytes after padding).

<a id="0x042d"></a>
### 0x042d ServerGroupLeave

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | Reason | uint | 4 |  |

Fixed size: 68 bits (9 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<a id="0x042e"></a>
### 0x042e ClientGroupLootRulesChange

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | LootRulesUnderThreshold | uint | 3 |  |
| 2 | LootRulesThresholdAndOver | uint | 3 |  |
| 3 | Threshold | uint | 4 |  |
| 4 | HarvestingRule | uint | 2 |  |

Fixed size: 76 bits (10 bytes after padding).

<a id="0x042f"></a>
### 0x042f ServerGroupLootRulesChange

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | UnknownDWord | uint | 32 |  |
| 2 | LootRulesUnderThreshold | uint | 3 |  |
| 3 | LootRulesThresholdAndOver | uint | 3 |  |
| 4 | LootThreshold | uint | 4 |  |
| 5 | HarvestLootRule | uint | 2 |  |

Fixed size: 108 bits (14 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<a id="0x0432"></a>
### 0x0432 ClientGroupMarkUnit

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Marker | uint | 32 |  |
| 1 | UnitId | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0437"></a>
### 0x0437 ServerGroupMemberFlagsChanged

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | MemberIndex | uint | 32 |  |
| 2 | RealmId | uint | 14 |  |
| 3 | Id | uint | 64 |  |
| 4 | ChangedFlags | uint | 32 |  |
| 5 | IsFromPromotion | uint | 1 |  |

Fixed size: 207 bits (26 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<a id="0x0443"></a>
### 0x0443 ServerGroupActionResult

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | RealmId | uint | 14 |  |
| 2 | Id | uint | 64 |  |
| 3 | Result | uint | 6 | **NF model: 32 bits** (explicit) |

Fixed size: 148 bits (19 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<a id="0x0446"></a>
### 0x0446 ClientGroupPromote

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |

Fixed size: 142 bits (18 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
GroupId = read_bits(64)
Identity = read_Identity()
```

</details>

<a id="0x0447"></a>
### 0x0447 ServerGroupPromote

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | LeaderIndex | uint | 32 |  |
| 2 | RealmId | uint | 14 |  |
| 3 | Id | uint | 64 |  |

Fixed size: 174 bits (22 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<a id="0x044a"></a>
### 0x044a ClientGroupSendReadyCheck

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | Message | wstring | 1+7/15+16·n |  |

<a id="0x044c"></a>
### 0x044c ServerGroupSendReadyCheck

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | RealmId | uint | 14 |  |
| 2 | Id | uint | 64 |  |
| 3 | Message | wstring | 1+7/15+16·n |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<a id="0x044f"></a>
### 0x044f ServerGroupReferral

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | RealmId | uint | 14 |  |
| 2 | Id | uint | 64 |  |
| 3 | InviteeName | wstring | 1+7/15+16·n |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<a id="0x0450"></a>
### 0x0450 ServerGroupRemove

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | Unk0 | uint | 32 |  |
| 2 | RealmId | uint | 14 |  |
| 3 | Id | uint | 64 |  |
| 4 | Reason | uint | 4 |  |

Fixed size: 178 bits (23 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<a id="0x0453"></a>
### 0x0453 ClientGroupRequestJoinResponse

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientGroupRequestJoinResponse` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0453-c2s)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | AcceptedRequest | bool | 1 | client writes (value != 0) |
| 2 | InviteeName | wstring | 1+7/15+16·n |  |
| 3 | Field3 | bool | 1 | client writes (value != 0) |

<a id="0x0456"></a>
### 0x0456 ServerGroupRequestJoinResult

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | Name | wstring | 1+7/15+16·n |  |
| 2 | Result | uint | 5 |  |
| 3 | IsJoin | uint | 1 |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<a id="0x045b"></a>
### 0x045b ServerGroupMarkUnit

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | Marker | uint | 32 |  |
| 2 | UnitId | uint | 32 |  |

Fixed size: 128 bits (16 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<a id="0x0462"></a>
### 0x0462 ServerGroupMaxSizeChange

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | NewFlags | uint | 32 |  |
| 2 | NewMaxSize | uint | 32 |  |

Fixed size: 128 bits (16 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<a id="0x0466"></a>
### 0x0466 ServerGroupMemberStatUpdate

**Direction:** server → client · **Confidence:** oracle-verified

> NexusForever's `ServerGroupMemberStatUpdate` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | RealmId | uint | 14 |  |
| 2 | Id | uint | 64 |  |
| 3 | Level | uint | 7 |  |
| 4 | EffectiveLevel | uint | 7 |  |
| 5 | Unk1 | uint | 17 |  |
| 6 | GroupMemberId | uint | 16 |  |
| 7 | SomeStatList | array | var | count = 5 |
| 7.0 | &emsp;↳ Struct_1400823c0 | [Struct_1400823c0](../structs.md#s2c-struct-1400823c0) | 24 |  |
| 8 | Health | uint | 16 |  |
| 9 | HealthMax | uint | 16 |  |
| 10 | Shield | uint | 16 |  |
| 11 | ShieldMax | uint | 16 |  |
| 12 | InterruptArmor | uint | 16 |  |
| 13 | InterruptArmorMax | uint | 16 |  |
| 14 | Absorption | uint | 16 |  |
| 15 | AbsorptionMax | uint | 16 |  |
| 16 | Mana | uint | 16 |  |
| 17 | ManaMax | uint | 16 |  |
| 18 | HealingAbsorb | uint | 16 |  |
| 19 | HealingAbsorbMax | uint | 16 |  |
| 20 | PhaseFlags1 | uint | 32 |  |
| 21 | PhaseFlags2 | uint | 32 |  |
| 22 | Path | uint | 3 |  |

Fixed size: 568 bits (71 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
GroupId = read_bits(64)
RealmId = read_bits(14)
Id = read_bits(64)
Level = read_bits(7)
EffectiveLevel = read_bits(7)
Unk1 = read_bits(17)
GroupMemberId = read_bits(16)
repeat 5 times:  # SomeStatList[]
    Struct_1400823c0 = read_Struct_1400823c0()
Health = read_bits(16)
HealthMax = read_bits(16)
Shield = read_bits(16)
ShieldMax = read_bits(16)
InterruptArmor = read_bits(16)
InterruptArmorMax = read_bits(16)
Absorption = read_bits(16)
AbsorptionMax = read_bits(16)
Mana = read_bits(16)
ManaMax = read_bits(16)
HealingAbsorb = read_bits(16)
HealingAbsorbMax = read_bits(16)
PhaseFlags1 = read_bits(32)
PhaseFlags2 = read_bits(32)
Path = read_bits(3)
```

</details>

<a id="0x0469"></a>
### 0x0469 ServerGroupPositionUpdate

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | WorldId | uint | 15 |  |
| 2 | UpdatesCount | uint | 32 |  |
| 3 | Updates | array | var | count = `UpdatesCount` |
| 3.0 | &emsp;↳ Identity | [Identity](../structs.md#s2c-identity) | 78 |  |
| 4 | Updates2 | array | var | count = `UpdatesCount` |
| 4.0 | &emsp;↳ Vector3 | [Vector3](../structs.md#s2c-vector3) | 96 |  |
| 5 | Updates3 | bytes | 8·n | length = `UpdatesCount` × 4 bytes |
| 6 | Updates4 | bytes | 8·n | length = `UpdatesCount` × 4 bytes |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
GroupId = read_bits(64)
WorldId = read_bits(15)
UpdatesCount = read_bits(32)
repeat UpdatesCount times:  # Updates[]
    Identity = read_Identity()
repeat UpdatesCount times:  # Updates2[]
    Vector3 = read_Vector3()
Updates3 = read_bytes(UpdatesCount * 4)
Updates4 = read_bytes(UpdatesCount * 4)
```

</details>

<a id="0x0936"></a>
### 0x0936 ServerEntityGroupAssociation

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | GroupId | uint | 64 |  |

Fixed size: 96 bits (12 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

