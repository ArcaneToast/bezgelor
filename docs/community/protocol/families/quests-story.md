# Quests & Story

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

43 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00a9 | [ServerChallengeShared](#0x00a9) | S→C | 2 | emulator-verified |
| 0x00aa | [ServerChallengeShareTimeout](#0x00aa) | S→C | 1 | emulator-verified |
| 0x00c5 | [ClientChallengeChoice](#0x00c5) | C→S | 3 | emulator-verified |
| 0x00c6 | [ServerChallengeResult](#0x00c6) | S→C | 3 | emulator-verified |
| 0x00c7 | [ServerChallengeUpdate](#0x00c7) | S→C C→S | 2 / 2 | emulator-verified |
| 0x00e0 | [ServerDatacubeUpdateList](#0x00e0) | S→C | 4 | emulator-verified |
| 0x00e1 | [ServerDatacubeUpdate](#0x00e1) | S→C | 2 | emulator-verified |
| 0x00e2 | [ServerDatacubeVolumeUpdate](#0x00e2) | S→C | 2 | emulator-verified |
| 0x0102 | [ServerGalacticArchiveRefresh](#0x0102) | S→C | 0 | emulator-verified |
| 0x0103 | [ClientGalacticArchiveUnlock](#0x0103) | C→S | 1 | emulator-verified |
| 0x0104 | [ServerGalacticArchiveUpdate](#0x0104) | S→C | 3 | emulator-verified |
| 0x0105 | [ClientGalacticArchiveViewed](#0x0105) | C→S | 1 | emulator-verified |
| 0x012c | [ServerQuestObjectiveWorldLocation](#0x012c) | S→C | 3 | emulator-verified |
| 0x0176 | [ServerQuestSpellShortcut](#0x0176) | S→C | 4 | emulator-verified |
| 0x0179 | [ServerTutorial](#0x0179) | S→C | 1 | emulator-verified |
| 0x0252 | [ServerQuestContractGoodQualityChanged](#0x0252) | S→C | 1 | emulator-verified |
| 0x0356 | [ClientDialogOpened](#0x0356) | C→S | 0 | emulator-verified |
| 0x0357 | [ServerDialogStart](#0x0357) | S→C | 2 | oracle-verified |
| 0x0358 | [ServerDialogEnd](#0x0358) | S→C | 1 | emulator-verified |
| 0x0359 | [ServerQuestLuaEvent](#0x0359) | S→C | 3 | emulator-verified |
| 0x035a | [ClientQuestAbandon](#0x035a) | C→S | 1 | emulator-verified |
| 0x035b | [ClientQuestAccept](#0x035b) | C→S | 2 | emulator-verified |
| 0x035c | [ServerQuestStateChange](#0x035c) | S→C | 3 | oracle-verified |
| 0x035d | [ClientQuestComplete](#0x035d) | C→S | 3 | emulator-verified |
| 0x035f | [ServerQuestInit](#0x035f) | S→C | 7 | oracle-verified |
| 0x0360 | [ClientCommunicatorAction](#0x0360) | C→S | 2 | emulator-verified |
| 0x0361 | [ServerQuestObjectiveUpdate](#0x0361) | S→C | 3 | oracle-verified |
| 0x0362 | [ServerQuestPeriodicReset](#0x0362) | S→C | 2 | emulator-verified |
| 0x0363 | [ServerQuestShared](#0x0363) | S→C | 2 | oracle-verified |
| 0x0364 | [ClientQuestSetTracked](#0x0364) | C→S | 2 | emulator-verified |
| 0x0365 | [ClientQuestRetry](#0x0365) | C→S | 1 | emulator-verified |
| 0x045e | [ClientQuestShareResult](#0x045e) | C→S | 2 | emulator-verified |
| 0x045f | [ClientQuestShare](#0x045f) | C→S | 1 | emulator-verified |
| 0x0723 | [ServerGenericFloaterLocalised](#0x0723) | S→C | 1 | emulator-verified |
| 0x0724 | [ServerGenericFloaterString](#0x0724) | S→C | 1 | emulator-verified |
| 0x0738 | [ServerGenericFloaterComplex](#0x0738) | S→C | 1 | emulator-verified |
| 0x073a | [ServerStoryTextCommunicator](#0x073a) | S→C | 6 | emulator-verified |
| 0x0753 | [ServerStoryTextUnit](#0x0753) | S→C | 5 | emulator-verified |
| 0x0757 | [ServerCommunicatorMessage](#0x0757) | S→C | 2 | oracle-verified |
| 0x0759 | [ServerStoryPanelHide](#0x0759) | S→C | 0 | emulator-verified |
| 0x075a | [ServerStoryPanelShow](#0x075a) | S→C | 1 | emulator-verified |
| 0x075b | [ServerStoryPanelCustomShow](#0x075b) | S→C | 5 | emulator-verified |
| 0x075c | [ServerStoryTextUnitYell](#0x075c) | S→C | 4 | emulator-verified |

<a id="0x00a9"></a>
### 0x00a9 ServerChallengeShared

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ChallengeId | uint | 14 |  |
| 1 | SharerUnitId | uint | 32 |  |

Fixed size: 46 bits (6 bytes after padding).

<a id="0x00aa"></a>
### 0x00aa ServerChallengeShareTimeout

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ChallengeId | uint | 14 |  |

Fixed size: 14 bits (2 bytes after padding).

<a id="0x00c5"></a>
### 0x00c5 ClientChallengeChoice

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ChallengeId | uint | 14 |  |
| 1 | Choice | uint | 5 |  |
| 2 | Unused | uint | 32 |  |

Fixed size: 51 bits (7 bytes after padding).

<a id="0x00c6"></a>
### 0x00c6 ServerChallengeResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ChallengeId | uint | 14 |  |
| 1 | Result | uint | 5 | **NF model: 64 bits** (implicit default) |
| 2 | Data | uint | 32 |  |

Fixed size: 51 bits (7 bytes after padding).

<a id="0x00c7"></a>
### 0x00c7 ServerChallengeUpdate

**Direction:** server → client, client → server · **Confidence:** emulator-verified (S→C), emulator-verified (C→S)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ActiveChallengesCount | uint | 32 |  |
| 1 | ActiveChallenges | array | var | count = `ActiveChallengesCount` |
| 1.0 | &emsp;↳ Struct_1400aa930 | [Struct_1400aa930](../structs.md#s2c-struct-1400aa930) | 598 |  |

<details><summary>Structure (pseudocode)</summary>

```
ActiveChallengesCount = read_bits(32)
repeat ActiveChallengesCount times:  # ActiveChallenges[]
    Struct_1400aa930 = read_Struct_1400aa930()
```

</details>

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ActiveChallengesCount | uint | 32 |  |
| 1 | ActiveChallenges | array | var | count = `ActiveChallengesCount` |
| 1.0 | &emsp;↳ Struct_1400aa550 | [Struct_1400aa550](../structs.md#c2s-struct-1400aa550) | 598 |  |

<details><summary>Structure (pseudocode)</summary>

```
ActiveChallengesCount = read_bits(32)
repeat ActiveChallengesCount times:  # ActiveChallenges[]
    Struct_1400aa550 = read_Struct_1400aa550()
```

</details>

<a id="0x00e0"></a>
### 0x00e0 ServerDatacubeUpdateList

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | DatacubeDataCount | uint | 32 |  |
| 1 | DatacubeData | array | var | count = `DatacubeDataCount` |
| 1.0 | &emsp;↳ DatacubeId | uint | 14 |  |
| 1.1 | &emsp;↳ Progress | uint | 32 |  |
| 2 | DatacubeVolumeDataCount | uint | 32 |  |
| 3 | DatacubeVolumeData | array | var | count = `DatacubeVolumeDataCount` |
| 3.0 | &emsp;↳ DatacubeId | uint | 14 |  |
| 3.1 | &emsp;↳ Progress | uint | 32 |  |

<details><summary>Structure (pseudocode)</summary>

```
DatacubeDataCount = read_bits(32)
repeat DatacubeDataCount times:  # DatacubeData[]
    DatacubeId = read_bits(14)
    Progress = read_bits(32)
DatacubeVolumeDataCount = read_bits(32)
repeat DatacubeVolumeDataCount times:  # DatacubeVolumeData[]
    DatacubeId = read_bits(14)
    Progress = read_bits(32)
```

</details>

<a id="0x00e1"></a>
### 0x00e1 ServerDatacubeUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | DatacubeId | uint | 14 |  |
| 1 | Progress | uint | 32 |  |

Fixed size: 46 bits (6 bytes after padding).

<a id="0x00e2"></a>
### 0x00e2 ServerDatacubeVolumeUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | DatacubeId | uint | 14 |  |
| 1 | Progress | uint | 32 |  |

Fixed size: 46 bits (6 bytes after padding).

<a id="0x0102"></a>
### 0x0102 ServerGalacticArchiveRefresh

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0103"></a>
### 0x0103 ClientGalacticArchiveUnlock

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ArchiveArticleId | uint | 14 | **NF model: 32 bits** (implicit default) |

Fixed size: 14 bits (2 bytes after padding).

<a id="0x0104"></a>
### 0x0104 ServerGalacticArchiveUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ArchiveArticleId | uint | 14 | **NF model: 32 bits** (implicit default) |
| 1 | UnlockedFlags | uint | 32 |  |
| 2 | ViewedFlags | uint | 32 |  |

Fixed size: 78 bits (10 bytes after padding).

<a id="0x0105"></a>
### 0x0105 ClientGalacticArchiveViewed

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ArchiveArticleId | uint | 14 | **NF model: 32 bits** (implicit default) |

Fixed size: 14 bits (2 bytes after padding).

<a id="0x012c"></a>
### 0x012c ServerQuestObjectiveWorldLocation

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | QuestId | uint | 15 |  |
| 1 | QuestObjectiveIndex | uint | 32 |  |
| 2 | WorldLocation2Id | uint | 17 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0176"></a>
### 0x0176 ServerQuestSpellShortcut

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SpellId | uint | 18 |  |
| 1 | Reason | uint | 3 |  |
| 2 | SourceId | uint | 32 |  |
| 3 | AddRemove | uint | 1 |  |

Fixed size: 54 bits (7 bytes after padding).

<a id="0x0179"></a>
### 0x0179 ServerTutorial

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TutorialId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0252"></a>
### 0x0252 ServerQuestContractGoodQualityChanged

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | QuestIds | bytes | 96 | length = 12 bytes |

Fixed size: 96 bits (12 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
QuestIds = read_bytes(12)
```

</details>

<a id="0x0356"></a>
### 0x0356 ClientDialogOpened

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0357"></a>
### 0x0357 ServerDialogStart

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | DialogUnitId | uint | 32 |  |
| 1 | Unused | uint | 1 |  |

Fixed size: 33 bits (5 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/quest_packets_test.exs`).

<a id="0x0358"></a>
### 0x0358 ServerDialogEnd

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerDialogEnd` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0358-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0359"></a>
### 0x0359 ServerQuestLuaEvent

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerQuestLuaEvent` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0359-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 | **NF model: 16 bits** (implicit default) |
| 1 | Field1 | uint | 32 |  |
| 2 | LuaEvents | array | var | count = `Field1` |
| 2.0 | &emsp;↳ Type | uint | 32 |  |
| 2.1 | &emsp;↳ LuaEvent | union | var | selected by `Type` |

Cases of `LuaEvent` (selected by `Type`):

| Value(s) | Structure | Bits | NexusForever model(s) |
|---|---|---|---|
| 0, 2 | [Struct_14007ab50](../structs.md#s2c-struct-14007ab50) | 32 | LuaEventDataInt (0) |
| 1 | [LuaEventDataString](../structs.md#s2c-luaeventdatastring) | var | LuaEventDataString |
| 3 | [Struct_1400807f0](../structs.md#s2c-struct-1400807f0) | 1 | LuaEventDataBool |
| 4 | [Struct_140080d30](../structs.md#s2c-struct-140080d30) | 18 | LuaEventDataItem |
| 5 | [Struct_14007c3a0](../structs.md#s2c-struct-14007c3a0) | 15 | LuaEventDataQuest |

<details><summary>Structure (pseudocode)</summary>

```
Field0 = read_bits(14)
Field1 = read_bits(32)
repeat Field1 times:  # LuaEvents[]
    Type = read_bits(32)
    switch Type:  # LuaEvent
        case 0, 2: read_Struct_14007ab50()
        case 1: read_LuaEventDataString()
        case 3: read_Struct_1400807f0()
        case 4: read_Struct_140080d30()
        case 5: read_Struct_14007c3a0()
```

</details>

<a id="0x035a"></a>
### 0x035a ClientQuestAbandon

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | QuestId | uint | 15 |  |

Fixed size: 15 bits (2 bytes after padding).

<a id="0x035b"></a>
### 0x035b ClientQuestAccept

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ItemLocation | [ItemLocation](../structs.md#c2s-itemlocation) | 41 |  |
| 1 | QuestId | uint | 15 |  |

Fixed size: 56 bits (7 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
ItemLocation = read_ItemLocation()
QuestId = read_bits(15)
```

</details>

<a id="0x035c"></a>
### 0x035c ServerQuestStateChange

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | QuestId | uint | 15 |  |
| 1 | QuestState | uint | 32 |  |
| 2 | QuestObjectiveId | uint | 32 |  |

Fixed size: 79 bits (10 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/quest_packets_test.exs`).

<a id="0x035d"></a>
### 0x035d ClientQuestComplete

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | QuestId | uint | 15 |  |
| 1 | RewardSelection | uint | 15 |  |
| 2 | IsCommunicatorMsg | bool | 1 | client writes (value != 0) |

Fixed size: 31 bits (4 bytes after padding).

<a id="0x035f"></a>
### 0x035f ServerQuestInit

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CompletedCount | uint | 32 |  |
| 1 | Completed | array | var | count = `CompletedCount` |
| 1.0 | &emsp;↳ QuestId | uint | 15 |  |
| 1.1 | &emsp;↳ CompletedToday | uint | 1 |  |
| 2 | InactiveCount | uint | 32 |  |
| 3 | Inactive | array | var | count = `InactiveCount` |
| 3.0 | &emsp;↳ QuestId | uint | 15 |  |
| 3.1 | &emsp;↳ State | uint | 4 |  |
| 4 | ActiveCount | uint | 32 |  |
| 5 | Active | array | var | count = `ActiveCount` |
| 5.0 | &emsp;↳ Struct_14008f170 | [Struct_14008f170](../structs.md#s2c-struct-14008f170) | var |  |
| 6 | DailyRandomSeed | uint | 64 |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/quest_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
CompletedCount = read_bits(32)
repeat CompletedCount times:  # Completed[]
    QuestId = read_bits(15)
    CompletedToday = read_bits(1)
InactiveCount = read_bits(32)
repeat InactiveCount times:  # Inactive[]
    QuestId = read_bits(15)
    State = read_bits(4)
ActiveCount = read_bits(32)
repeat ActiveCount times:  # Active[]
    Struct_14008f170 = read_Struct_14008f170()
DailyRandomSeed = read_bits(64)
```

</details>

<a id="0x0360"></a>
### 0x0360 ClientCommunicatorAction

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | QuestId | uint | 15 |  |
| 1 | Engaged | bool | 1 | client writes (value != 0) |

Fixed size: 16 bits (2 bytes after padding).

<a id="0x0361"></a>
### 0x0361 ServerQuestObjectiveUpdate

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | QuestId | uint | 15 |  |
| 1 | QuestObjectiveIndex | uint | 32 |  |
| 2 | Completed | uint | 32 |  |

Fixed size: 79 bits (10 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/quest_packets_test.exs`).

<a id="0x0362"></a>
### 0x0362 ServerQuestPeriodicReset

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | DailyRandomSeed | uint | 64 |  |
| 1 | ResetFlags | uint | 4 |  |

Fixed size: 68 bits (9 bytes after padding).

<a id="0x0363"></a>
### 0x0363 ServerQuestShared

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SharerUnitId | uint | 32 |  |
| 1 | QuestId | uint | 15 |  |

Fixed size: 47 bits (6 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<a id="0x0364"></a>
### 0x0364 ClientQuestSetTracked

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | QuestId | uint | 15 |  |
| 1 | Tracked | bool | 1 | client writes (value != 0) |

Fixed size: 16 bits (2 bytes after padding).

<a id="0x0365"></a>
### 0x0365 ClientQuestRetry

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | QuestId | uint | 15 |  |

Fixed size: 15 bits (2 bytes after padding).

<a id="0x045e"></a>
### 0x045e ClientQuestShareResult

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | QuestId | uint | 15 |  |
| 1 | Result | bool | 1 | client writes (value != 0) |

Fixed size: 16 bits (2 bytes after padding).

<a id="0x045f"></a>
### 0x045f ClientQuestShare

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | QuestId | uint | 15 |  |

Fixed size: 15 bits (2 bytes after padding).

<a id="0x0723"></a>
### 0x0723 ServerGenericFloaterLocalised

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | LocalisedTextId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0724"></a>
### 0x0724 ServerGenericFloaterString

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Text | wstring | 1+7/15+16·n |  |

<a id="0x0738"></a>
### 0x0738 ServerGenericFloaterComplex

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerGenericFloaterComplex` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0738-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | StoryMessage_2 | [StoryMessage_2](../structs.md#s2c-storymessage-2) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
StoryMessage_2 = read_StoryMessage_2()
```

</details>

<a id="0x073a"></a>
### 0x073a ServerStoryTextCommunicator

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerStoryTextCommunicator` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x073a-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | StoryMessage_2 | [StoryMessage_2](../structs.md#s2c-storymessage-2) | var |  |
| 1 | Creature2Id | uint | 18 |  |
| 2 | DurationMs | uint | 32 |  |
| 3 | PortraitPlacement | uint | 2 |  |
| 4 | Overlay | uint | 2 |  |
| 5 | Background | uint | 3 |  |

<details><summary>Structure (pseudocode)</summary>

```
StoryMessage_2 = read_StoryMessage_2()
Creature2Id = read_bits(18)
DurationMs = read_bits(32)
PortraitPlacement = read_bits(2)
Overlay = read_bits(2)
Background = read_bits(3)
```

</details>

<a id="0x0753"></a>
### 0x0753 ServerStoryTextUnit

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerStoryTextUnit` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0753-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | StoryMessage_2 | [StoryMessage_2](../structs.md#s2c-storymessage-2) | var |  |
| 1 | UnitId | uint | 32 |  |
| 2 | IsEmote | uint | 1 |  |
| 3 | IsTextBubble | uint | 1 |  |
| 4 | TextBubbleRange | float | 32 |  |

<details><summary>Structure (pseudocode)</summary>

```
StoryMessage_2 = read_StoryMessage_2()
UnitId = read_bits(32)
IsEmote = read_bits(1)
IsTextBubble = read_bits(1)
TextBubbleRange = read_float32()
```

</details>

<a id="0x0757"></a>
### 0x0757 ServerCommunicatorMessage

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CommunicatorMessagesId | uint | 15 |  |
| 1 | CheckConditions | uint | 1 |  |

Fixed size: 16 bits (2 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/quest_packets_test.exs`).

<a id="0x0759"></a>
### 0x0759 ServerStoryPanelHide

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x075a"></a>
### 0x075a ServerStoryPanelShow

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerStoryPanelShow` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x075a-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | StoryMessage_2 | [StoryMessage_2](../structs.md#s2c-storymessage-2) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
StoryMessage_2 = read_StoryMessage_2()
```

</details>

<a id="0x075b"></a>
### 0x075b ServerStoryPanelCustomShow

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerStoryPanelCustomShow` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x075b-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | StoryMessage_2 | [StoryMessage_2](../structs.md#s2c-storymessage-2) | var |  |
| 1 | SoundContextEventId | uint | 32 |  |
| 2 | StoryPanelType | uint | 32 |  |
| 3 | DurationMS | uint | 32 |  |
| 4 | StoryPanelStyle | uint | 32 |  |

<details><summary>Structure (pseudocode)</summary>

```
StoryMessage_2 = read_StoryMessage_2()
SoundContextEventId = read_bits(32)
StoryPanelType = read_bits(32)
DurationMS = read_bits(32)
StoryPanelStyle = read_bits(32)
```

</details>

<a id="0x075c"></a>
### 0x075c ServerStoryTextUnitYell

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerStoryTextUnitYell` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x075c-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | StoryMessage_2 | [StoryMessage_2](../structs.md#s2c-storymessage-2) | var |  |
| 1 | UnitId | uint | 32 |  |
| 2 | Creature2Id | uint | 18 |  |
| 3 | TextBubbleRange | float | 32 |  |

<details><summary>Structure (pseudocode)</summary>

```
StoryMessage_2 = read_StoryMessage_2()
UnitId = read_bits(32)
Creature2Id = read_bits(18)
TextBubbleRange = read_float32()
```

</details>

