# Guilds

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

58 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x010c | [ClientGuildHolomarkUpdate](#0x010c) | C→S | 2 | emulator-verified |
| 0x046f | [ServerGuildBankInventoryAdd](#0x046f) | S→C | 3 | emulator-verified |
| 0x0470 | [ServerGuildBankInventoryRemove](#0x0470) | S→C | 3 | emulator-verified |
| 0x0471 | [ClientGuildBankTransaction](#0x0471) | C→S | 2 | emulator-verified |
| 0x0473 | [ClientGuildBankTransaction2](#0x0473) | C→S | 8 | emulator-verified |
| 0x0476 | [ServerGuildBankInventoryCount](#0x0476) | S→C | 4 | emulator-verified |
| 0x0477 | [ClientGuildBankTabOpen](#0x0477) | C→S | 2 | emulator-verified |
| 0x0478 | [ServerGuildBankTabCount](#0x0478) | S→C | 3 | emulator-verified |
| 0x0479 | [ServerGuildBankTabRename](#0x0479) | S→C | 3 | emulator-verified |
| 0x047a | [ServerGuildBankTabInventory](#0x047a) | S→C | 5 | emulator-verified |
| 0x0480 | [ServerGuildClassification](#0x0480) | S→C | 3 | emulator-verified |
| 0x0481 | [ClientGuildRegister](#0x0481) | C→S | 2 | emulator-verified |
| 0x0487 | [ServerGuildEventLogChange](#0x0487) | S→C | 3 | emulator-verified |
| 0x0489 | [ServerGuildEventLog](#0x0489) | S→C | 5 | emulator-verified |
| 0x048a | [ServerGuildEventLogDeleteEntry](#0x048a) | S→C | 3 | emulator-verified |
| 0x048b | [ServerGuildFlagsUpdate](#0x048b) | S→C | 3 | emulator-verified |
| 0x048d | [ServerGuildInfluenceAndMoney](#0x048d) | S→C | 6 | emulator-verified |
| 0x048f | [ServerGuildInfoMessageUpdate](#0x048f) | S→C | 3 | emulator-verified |
| 0x0490 | [ClientGuildInviteResponse](#0x0490) | C→S | 1 | emulator-verified |
| 0x0491 | [ServerGuildInvite](#0x0491) | S→C | 5 | emulator-verified |
| 0x0493 | [ServerGuildJoin](#0x0493) | S→C | 4 | emulator-verified |
| 0x0495 | [ServerGuildRemove](#0x0495) | S→C | 2 | emulator-verified |
| 0x0497 | [ServerGuildInit](#0x0497) | S→C | 5 | emulator-verified |
| 0x049f | [ServerGuildRecruitmentAvailability](#0x049f) | S→C | 5 | emulator-verified |
| 0x04a0 | [ServerGuildRoster](#0x04a0) | S→C | 5 | emulator-verified |
| 0x04a1 | [ServerGuildBankWithdraw](#0x04a1) | S→C | 3 | emulator-verified |
| 0x04a2 | [ServerGuildMemberRemove](#0x04a2) | S→C | 6 | emulator-verified |
| 0x04a3 | [ServerGuildMemberChange](#0x04a3) | S→C | 5 | emulator-verified |
| 0x04a5 | [ServerGuildMotdUpdate](#0x04a5) | S→C | 3 | emulator-verified |
| 0x04a6 | [ClientGuildStandardModify](#0x04a6) | C→S | 4 | emulator-verified |
| 0x04a8 | [ClientGuildBankMoneyTransaction](#0x04a8) | C→S | 2 | emulator-verified |
| 0x04ac | [ServerGuildNameplateChange](#0x04ac) | S→C | 2 | emulator-verified |
| 0x04ae | [ServerUnitGuildNameplateChanged](#0x04ae) | S→C | 3 | emulator-verified |
| 0x04af | [ServerGuildRename](#0x04af) | S→C | 3 | emulator-verified |
| 0x04b1 | [ClientGuildOperation](#0x04b1) | C→S | 2 | emulator-verified |
| 0x04b2 | [ClientGuildPerkActivate](#0x04b2) | C→S | 2 | emulator-verified |
| 0x04b3 | [ClientGuildBankTabRename](#0x04b3) | C→S | 2 | emulator-verified |
| 0x04b6 | [ServerGuildPerkActivated](#0x04b6) | S→C | 4 | emulator-verified |
| 0x04ba | [ServerGuildPerkDeactivated](#0x04ba) | S→C | 3 | emulator-verified |
| 0x04bd | [ServerGuildPerkUnlocked](#0x04bd) | S→C | 3 | emulator-verified |
| 0x04c1 | [ServerGuildPvpStatsUpdate](#0x04c1) | S→C | 6 | emulator-verified |
| 0x04c3 | [ServerGuildQueueStateChanged](#0x04c3) | S→C | 3 | emulator-verified |
| 0x04c5 | [ServerGuildRankChange](#0x04c5) | S→C | 3 | emulator-verified |
| 0x04c9 | [ServerGuildResult](#0x04c9) | S→C | 5 | emulator-verified |
| 0x04ca | [ServerGuildResult2](#0x04ca) | S→C | 5 | emulator-verified |
| 0x04cf | [ClientGuildSetStandard](#0x04cf) | C→S | 4 | emulator-verified |
| 0x04d0 | [ServerGuildStandard](#0x04d0) | S→C | 3 | emulator-verified |
| 0x04d4 | [ServerUnitMemberOfGuildChange](#0x04d4) | S→C | 3 | emulator-verified |
| 0x0767 | [ServerRecruitmentGuildsList](#0x0767) | S→C | 2 | emulator-verified |
| 0x0768 | [ServerRecruitmentGuildDemands](#0x0768) | S→C | 3 | emulator-verified |
| 0x0769 | [ServerRecruitmentGuildDescription](#0x0769) | S→C | 3 | emulator-verified |
| 0x076a | [ServerRecruitmentGuildDetails](#0x076a) | S→C | 7 | emulator-verified |
| 0x076b | [ServerRecruitmentGuildsUpdate](#0x076b) | S→C | 2 | emulator-verified |
| 0x076c | [ServerRecruitmentGuildMinLevel](#0x076c) | S→C | 3 | emulator-verified |
| 0x076d | [ServerRecruitmentGuildsRecruiters](#0x076d) | S→C | 2 | emulator-verified |
| 0x076f | [ClientRecruitmentGuildSubscribe](#0x076f) | C→S | 1 | emulator-verified |
| 0x0951 | [ServerWarPartyBossTokens](#0x0951) | S→C | 4 | emulator-verified |
| 0x0956 | [ClientWarPartyBossTokensRequest](#0x0956) | C→S | 1 | emulator-verified |

<a id="0x010c"></a>
### 0x010c ClientGuildHolomarkUpdate

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientGuildHolomarkUpdate` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x010c-c2s)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Entries | array | var | count = 3 |
| 0.0 | &emsp;↳ Field0_0 | bool | 1 | client writes (value != 0) |
| 1 | Field1 | bool | 1 | client writes (value != 0) |

Fixed size: 4 bits (1 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
repeat 3 times:  # Entries[]
    Field0_0 = read_bits(1)
Field1 = read_bits(1)
```

</details>

<a id="0x046f"></a>
### 0x046f ServerGuildBankInventoryAdd

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerGuildBankInventoryAdd` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x046f-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | Field1 | uint | 64 |  |
| 2 | Item | [Item](../structs.md#s2c-item) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Field0 = read_bits(14)
Field1 = read_bits(64)
Item = read_Item()
```

</details>

<a id="0x0470"></a>
### 0x0470 ServerGuildBankInventoryRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | ItemGuid | uint | 64 |  |

Fixed size: 142 bits (18 bytes after padding).

<a id="0x0471"></a>
### 0x0471 ClientGuildBankTransaction

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Struct_140090fb0 | [Struct_140090fb0](../structs.md#c2s-struct-140090fb0) | 242 |  |

Fixed size: 320 bits (40 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Struct_140090fb0 = read_Struct_140090fb0()
```

</details>

<a id="0x0473"></a>
### 0x0473 ClientGuildBankTransaction2

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | SourceItemGuid | uint | 64 |  |
| 2 | DestinationItemGuid | uint | 64 |  |
| 3 | SourceItem2Id | uint | 18 | **NF model: 32 bits** (implicit default) |
| 4 | ItemLocation | [ItemLocation](../structs.md#c2s-itemlocation) | 41 |  |
| 5 | ItemLocation2 | [ItemLocation](../structs.md#c2s-itemlocation) | 41 |  |
| 6 | UseFirstFreeSlot | bool | 1 | client writes (value != 0) |
| 7 | Count | uint | 32 |  |

Fixed size: 339 bits (43 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
SourceItemGuid = read_bits(64)
DestinationItemGuid = read_bits(64)
SourceItem2Id = read_bits(18)
ItemLocation = read_ItemLocation()
ItemLocation2 = read_ItemLocation()
UseFirstFreeSlot = read_bits(1)
Count = read_bits(32)
```

</details>

<a id="0x0476"></a>
### 0x0476 ServerGuildBankInventoryCount

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | ItemGuid | uint | 64 |  |
| 3 | Count | uint | 32 |  |

Fixed size: 174 bits (22 bytes after padding).

<a id="0x0477"></a>
### 0x0477 ClientGuildBankTabOpen

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | BankTabIndex | uint | 9 |  |

Fixed size: 87 bits (11 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
BankTabIndex = read_bits(9)
```

</details>

<a id="0x0478"></a>
### 0x0478 ServerGuildBankTabCount

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Count | uint | 32 |  |

Fixed size: 110 bits (14 bytes after padding).

<a id="0x0479"></a>
### 0x0479 ServerGuildBankTabRename

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | BankTabNames | array | var | count = 10 |
| 2.0 | &emsp;↳ TabName | wstring | 1+7/15+16·n |  |

<details><summary>Structure (pseudocode)</summary>

```
RealmId = read_bits(14)
Id = read_bits(64)
repeat 10 times:  # BankTabNames[]
    TabName = read_wstring()
```

</details>

<a id="0x047a"></a>
### 0x047a ServerGuildBankTabInventory

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerGuildBankTabInventory` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x047a-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | BankTabIndex | uint | 9 |  |
| 3 | Field3 | uint | 32 |  |
| 4 | InventoryItems | array | var | count = `Field3` |
| 4.0 | &emsp;↳ Item | [Item](../structs.md#s2c-item) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
RealmId = read_bits(14)
Id = read_bits(64)
BankTabIndex = read_bits(9)
Field3 = read_bits(32)
repeat Field3 times:  # InventoryItems[]
    Item = read_Item()
```

</details>

<a id="0x0480"></a>
### 0x0480 ServerGuildClassification

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Classification | uint | 3 | **NF model: 14 bits** (explicit) |

Fixed size: 81 bits (11 bytes after padding).

<a id="0x0481"></a>
### 0x0481 ClientGuildRegister

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InteractionUnitId | uint | 32 |  |
| 1 | Struct_140090e80 | [Struct_140090e80](../structs.md#c2s-struct-140090e80) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
InteractionUnitId = read_bits(32)
Struct_140090e80 = read_Struct_140090e80()
```

</details>

<a id="0x0487"></a>
### 0x0487 ServerGuildEventLogChange

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerGuildEventLogChange` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0487-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Struct_140091140 | [Struct_140091140](../structs.md#s2c-struct-140091140) | 369 |  |

Fixed size: 447 bits (56 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
RealmId = read_bits(14)
Id = read_bits(64)
Struct_140091140 = read_Struct_140091140()
```

</details>

<a id="0x0489"></a>
### 0x0489 ServerGuildEventLog

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerGuildEventLog` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0489-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | IsBankLog | uint | 1 |  |
| 3 | LogEntryCount | uint | 32 |  |
| 4 | LogEntry | array | var | count = `LogEntryCount` |
| 4.0 | &emsp;↳ Struct_140091140 | [Struct_140091140](../structs.md#s2c-struct-140091140) | 369 |  |

<details><summary>Structure (pseudocode)</summary>

```
RealmId = read_bits(14)
Id = read_bits(64)
IsBankLog = read_bits(1)
LogEntryCount = read_bits(32)
repeat LogEntryCount times:  # LogEntry[]
    Struct_140091140 = read_Struct_140091140()
```

</details>

<a id="0x048a"></a>
### 0x048a ServerGuildEventLogDeleteEntry

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | EventLogId | uint | 64 |  |

Fixed size: 142 bits (18 bytes after padding).

<a id="0x048b"></a>
### 0x048b ServerGuildFlagsUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Flags | uint | 32 |  |

Fixed size: 110 bits (14 bytes after padding).

<a id="0x048d"></a>
### 0x048d ServerGuildInfluenceAndMoney

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Influence | uint | 32 |  |
| 3 | BonusInfluenceRemaining | uint | 32 |  |
| 4 | CashAmount | uint | 64 |  |
| 5 | WarCoins | uint | 32 |  |

Fixed size: 238 bits (30 bytes after padding).

<a id="0x048f"></a>
### 0x048f ServerGuildInfoMessageUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | InfoMessage | wstring | 1+7/15+16·n |  |

<a id="0x0490"></a>
### 0x0490 ClientGuildInviteResponse

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Accepted | bool | 1 | client writes (value != 0) |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x0491"></a>
### 0x0491 ServerGuildInvite

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InviterName | wstring | 1+7/15+16·n |  |
| 1 | GuildName | wstring | 1+7/15+16·n |  |
| 2 | Flags | uint | 32 |  |
| 3 | GuildType | uint | 4 |  |
| 4 | Unused | uint | 64 |  |

<a id="0x0493"></a>
### 0x0493 ServerGuildJoin

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_140090840 | [Struct_140090840](../structs.md#s2c-struct-140090840) | var |  |
| 1 | GuildMember | [GuildMember](../structs.md#s2c-guildmember) | var |  |
| 2 | Struct_140090730 | [Struct_140090730](../structs.md#s2c-struct-140090730) | 448 |  |
| 3 | DisplayThisGuildNameplate | uint | 1 |  |

<details><summary>Structure (pseudocode)</summary>

```
Struct_140090840 = read_Struct_140090840()
GuildMember = read_GuildMember()
Struct_140090730 = read_Struct_140090730()
DisplayThisGuildNameplate = read_bits(1)
```

</details>

<a id="0x0495"></a>
### 0x0495 ServerGuildRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |

Fixed size: 78 bits (10 bytes after padding).

<a id="0x0497"></a>
### 0x0497 ServerGuildInit

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GuildsCount | uint | 32 |  |
| 1 | ShowNameplateIndex | uint | 32 |  |
| 2 | Guilds | array | var | count = `GuildsCount` |
| 2.0 | &emsp;↳ Struct_140090840 | [Struct_140090840](../structs.md#s2c-struct-140090840) | var |  |
| 3 | Self | array | var | count = `GuildsCount` |
| 3.0 | &emsp;↳ GuildMember | [GuildMember](../structs.md#s2c-guildmember) | var |  |
| 4 | BankWithdrawlInfo | array | var | count = `GuildsCount` |
| 4.0 | &emsp;↳ BankMoneyWithdrawnToday | uint | 64 |  |
| 4.1 | &emsp;↳ BankTabWithdrawCount | bytes | 320 | length = 40 bytes |
| 4.2 | &emsp;↳ BankRepairMoneyToday | uint | 64 |  |

<details><summary>Structure (pseudocode)</summary>

```
GuildsCount = read_bits(32)
ShowNameplateIndex = read_bits(32)
repeat GuildsCount times:  # Guilds[]
    Struct_140090840 = read_Struct_140090840()
repeat GuildsCount times:  # Self[]
    GuildMember = read_GuildMember()
repeat GuildsCount times:  # BankWithdrawlInfo[]
    BankMoneyWithdrawnToday = read_bits(64)
    BankTabWithdrawCount = read_bytes(40)
    BankRepairMoneyToday = read_bits(64)
```

</details>

<a id="0x049f"></a>
### 0x049f ServerGuildRecruitmentAvailability

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GuildIdentity1RealmId | uint | 14 |  |
| 1 | GuildIdentity1Id | uint | 64 |  |
| 2 | GuildIdentity2RealmId | uint | 14 |  |
| 3 | GuildIdentity2Id | uint | 64 |  |
| 4 | RecruitmentAvailability | uint | 32 |  |

Fixed size: 188 bits (24 bytes after padding).

<a id="0x04a0"></a>
### 0x04a0 ServerGuildRoster

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | GuildMembersCount | uint | 32 |  |
| 3 | GuildMembers | array | var | count = `GuildMembersCount` |
| 3.0 | &emsp;↳ GuildMember | [GuildMember](../structs.md#s2c-guildmember) | var |  |
| 4 | Done | uint | 1 |  |

<details><summary>Structure (pseudocode)</summary>

```
RealmId = read_bits(14)
Id = read_bits(64)
GuildMembersCount = read_bits(32)
repeat GuildMembersCount times:  # GuildMembers[]
    GuildMember = read_GuildMember()
Done = read_bits(1)
```

</details>

<a id="0x04a1"></a>
### 0x04a1 ServerGuildBankWithdraw

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Struct_140090730 | [Struct_140090730](../structs.md#s2c-struct-140090730) | 448 |  |

Fixed size: 526 bits (66 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
RealmId = read_bits(14)
Id = read_bits(64)
Struct_140090730 = read_Struct_140090730()
```

</details>

<a id="0x04a2"></a>
### 0x04a2 ServerGuildMemberRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GuildIdentityRealmId | uint | 14 |  |
| 1 | GuildIdentityId | uint | 64 |  |
| 2 | MemberToRemoveRealmId | uint | 14 |  |
| 3 | MemberToRemoveId | uint | 64 |  |
| 4 | MemberCount | uint | 16 |  |
| 5 | OnlineMemberCount | uint | 16 |  |

Fixed size: 188 bits (24 bytes after padding).

<a id="0x04a3"></a>
### 0x04a3 ServerGuildMemberChange

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | GuildMember | [GuildMember](../structs.md#s2c-guildmember) | var |  |
| 3 | MemberCount | uint | 16 |  |
| 4 | OnlineMemberCount | uint | 16 |  |

<details><summary>Structure (pseudocode)</summary>

```
RealmId = read_bits(14)
Id = read_bits(64)
GuildMember = read_GuildMember()
MemberCount = read_bits(16)
OnlineMemberCount = read_bits(16)
```

</details>

<a id="0x04a5"></a>
### 0x04a5 ServerGuildMotdUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | MessageOfTheDay | wstring | 1+7/15+16·n |  |

<a id="0x04a6"></a>
### 0x04a6 ClientGuildStandardModify

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | GuildStandardPart | [GuildStandardPart](../structs.md#c2s-guildstandardpart) | 56 |  |
| 2 | GuildStandardPart2 | [GuildStandardPart](../structs.md#c2s-guildstandardpart) | 56 |  |
| 3 | GuildStandardPart3 | [GuildStandardPart](../structs.md#c2s-guildstandardpart) | 56 |  |

Fixed size: 246 bits (31 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
GuildStandardPart = read_GuildStandardPart()
GuildStandardPart2 = read_GuildStandardPart()
GuildStandardPart3 = read_GuildStandardPart()
```

</details>

<a id="0x04a8"></a>
### 0x04a8 ClientGuildBankMoneyTransaction

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Amount | uint | 64 |  |

Fixed size: 142 bits (18 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Amount = read_bits(64)
```

</details>

<a id="0x04ac"></a>
### 0x04ac ServerGuildNameplateChange

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |

Fixed size: 78 bits (10 bytes after padding).

<a id="0x04ae"></a>
### 0x04ae ServerUnitGuildNameplateChanged

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | GuildName | wstring | 1+7/15+16·n |  |
| 2 | GuildType | uint | 4 |  |

<a id="0x04af"></a>
### 0x04af ServerGuildRename

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Name | wstring | 1+7/15+16·n |  |

<a id="0x04b1"></a>
### 0x04b1 ClientGuildOperation

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientGuildOperation` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Struct_140090b40 | [Struct_140090b40](../structs.md#c2s-struct-140090b40) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Struct_140090b40 = read_Struct_140090b40()
```

</details>

<a id="0x04b2"></a>
### 0x04b2 ClientGuildPerkActivate

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Struct_140090b40 | [Struct_140090b40](../structs.md#c2s-struct-140090b40) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Struct_140090b40 = read_Struct_140090b40()
```

</details>

<a id="0x04b3"></a>
### 0x04b3 ClientGuildBankTabRename

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Struct_140090b40 | [Struct_140090b40](../structs.md#c2s-struct-140090b40) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Struct_140090b40 = read_Struct_140090b40()
```

</details>

<a id="0x04b6"></a>
### 0x04b6 ServerGuildPerkActivated

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | GuildPerkId | uint | 14 |  |
| 3 | DaysAgoActivated | float | 32 |  |

Fixed size: 124 bits (16 bytes after padding).

<a id="0x04ba"></a>
### 0x04ba ServerGuildPerkDeactivated

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | GuildPerkId | uint | 14 |  |

Fixed size: 92 bits (12 bytes after padding).

<a id="0x04bd"></a>
### 0x04bd ServerGuildPerkUnlocked

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | GuildPerkId | uint | 14 |  |

Fixed size: 92 bits (12 bytes after padding).

<a id="0x04c1"></a>
### 0x04c1 ServerGuildPvpStatsUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Wins | uint | 32 |  |
| 3 | Losses | uint | 32 |  |
| 4 | Draws | uint | 32 |  |
| 5 | Rating | uint | 32 |  |

Fixed size: 206 bits (26 bytes after padding).

<a id="0x04c3"></a>
### 0x04c3 ServerGuildQueueStateChanged

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | State | uint | 3 |  |

Fixed size: 81 bits (11 bytes after padding).

<a id="0x04c5"></a>
### 0x04c5 ServerGuildRankChange

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Ranks | array | var | count = 10 |
| 2.0 | &emsp;↳ GuildRank | [GuildRank](../structs.md#s2c-guildrank) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
RealmId = read_bits(14)
Id = read_bits(64)
repeat 10 times:  # Ranks[]
    GuildRank = read_GuildRank()
```

</details>

<a id="0x04c9"></a>
### 0x04c9 ServerGuildResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | ReferenceId | uint | 32 |  |
| 3 | TargetName | wstring | 1+7/15+16·n |  |
| 4 | Result | uint | 8 |  |

<a id="0x04ca"></a>
### 0x04ca ServerGuildResult2

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | Field1 | uint | 64 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | wstring | 1+7/15+16·n |  |
| 4 | Field4 | uint | 8 |  |

<a id="0x04cf"></a>
### 0x04cf ClientGuildSetStandard

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | GuildStandardPart | [GuildStandardPart](../structs.md#c2s-guildstandardpart) | 56 |  |
| 2 | GuildStandardPart2 | [GuildStandardPart](../structs.md#c2s-guildstandardpart) | 56 |  |
| 3 | GuildStandardPart3 | [GuildStandardPart](../structs.md#c2s-guildstandardpart) | 56 |  |

Fixed size: 246 bits (31 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
GuildStandardPart = read_GuildStandardPart()
GuildStandardPart2 = read_GuildStandardPart()
GuildStandardPart3 = read_GuildStandardPart()
```

</details>

<a id="0x04d0"></a>
### 0x04d0 ServerGuildStandard

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | GuildStandard | [GuildStandard](../structs.md#s2c-guildstandard) | 168 |  |

Fixed size: 246 bits (31 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
RealmId = read_bits(14)
Id = read_bits(64)
GuildStandard = read_GuildStandard()
```

</details>

<a id="0x04d4"></a>
### 0x04d4 ServerUnitMemberOfGuildChange

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | GuildIdsCount | uint | 8 | **NF model: 32 bits** (implicit default) |
| 2 | GuildIds | bytes | 8·n | length = `GuildIdsCount` × 8 bytes |

<details><summary>Structure (pseudocode)</summary>

```
UnitId = read_bits(32)
GuildIdsCount = read_bits(8)
GuildIds = read_bytes(GuildIdsCount * 8)
```

</details>

<a id="0x0767"></a>
### 0x0767 ServerRecruitmentGuildsList

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GuildsCount | uint | 32 |  |
| 1 | Guilds | array | var | count = `GuildsCount` |
| 1.0 | &emsp;↳ RecruitmentGuildInfo | [RecruitmentGuildInfo](../structs.md#s2c-recruitmentguildinfo) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
GuildsCount = read_bits(32)
repeat GuildsCount times:  # Guilds[]
    RecruitmentGuildInfo = read_RecruitmentGuildInfo()
```

</details>

<a id="0x0768"></a>
### 0x0768 ServerRecruitmentGuildDemands

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerRecruitmentGuildDemands` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0768-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Field2 | bytes | 96 | length = 12 bytes |

Fixed size: 174 bits (22 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
RealmId = read_bits(14)
Id = read_bits(64)
Field2 = read_bytes(12)
```

</details>

<a id="0x0769"></a>
### 0x0769 ServerRecruitmentGuildDescription

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Description | wstring | 1+7/15+16·n |  |

<a id="0x076a"></a>
### 0x076a ServerRecruitmentGuildDetails

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerRecruitmentGuildDetails` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x076a-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Description | wstring | 1+7/15+16·n |  |
| 3 | GuildCreationDaysAgo | float | 32 |  |
| 4 | HasTax | uint | 1 |  |
| 5 | RecruitmentMinimumLevel | uint | 32 |  |
| 6 | Field6 | bytes | 96 | length = 12 bytes |

<details><summary>Structure (pseudocode)</summary>

```
RealmId = read_bits(14)
Id = read_bits(64)
Description = read_wstring()
GuildCreationDaysAgo = read_float32()
HasTax = read_bits(1)
RecruitmentMinimumLevel = read_bits(32)
Field6 = read_bytes(12)
```

</details>

<a id="0x076b"></a>
### 0x076b ServerRecruitmentGuildsUpdate

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerRecruitmentGuildsUpdate` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GuildsCount | uint | 32 |  |
| 1 | Entries | array | var | count = `GuildsCount` |
| 1.0 | &emsp;↳ Struct_140091390 | [Struct_140091390](../structs.md#s2c-struct-140091390) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
GuildsCount = read_bits(32)
repeat GuildsCount times:  # Entries[]
    Struct_140091390 = read_Struct_140091390()
```

</details>

<a id="0x076c"></a>
### 0x076c ServerRecruitmentGuildMinLevel

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | MinimumLevel | uint | 32 |  |

Fixed size: 110 bits (14 bytes after padding).

<a id="0x076d"></a>
### 0x076d ServerRecruitmentGuildsRecruiters

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RecruitingGuildsCount | uint | 32 |  |
| 1 | RecruitingGuilds | array | var | count = `RecruitingGuildsCount` |
| 1.0 | &emsp;↳ GuildRecruiters | [GuildRecruiters](../structs.md#s2c-guildrecruiters) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
RecruitingGuildsCount = read_bits(32)
repeat RecruitingGuildsCount times:  # RecruitingGuilds[]
    GuildRecruiters = read_GuildRecruiters()
```

</details>

<a id="0x076f"></a>
### 0x076f ClientRecruitmentGuildSubscribe

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Subscribe | bool | 1 | client writes (value != 0) |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x0951"></a>
### 0x0951 ServerWarPartyBossTokens

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | TokensCount | uint | 32 |  |
| 3 | Tokens | array | var | count = `TokensCount` |
| 3.0 | &emsp;↳ TokenItem2Id | uint | 18 |  |
| 3.1 | &emsp;↳ Count | uint | 32 |  |

<details><summary>Structure (pseudocode)</summary>

```
RealmId = read_bits(14)
Id = read_bits(64)
TokensCount = read_bits(32)
repeat TokensCount times:  # Tokens[]
    TokenItem2Id = read_bits(18)
    Count = read_bits(32)
```

</details>

<a id="0x0956"></a>
### 0x0956 ClientWarPartyBossTokensRequest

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

