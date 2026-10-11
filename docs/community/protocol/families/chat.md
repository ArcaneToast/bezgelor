# Chat

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

34 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x01b5 | [ServerChatAction](#0x01b5) | S→C | 5 | emulator-verified |
| 0x01b7 | [ServerChatFlag](#0x01b7) | S→C | 3 | emulator-verified |
| 0x01ba | [ClientChatJoin](#0x01ba) | C→S | 4 | emulator-verified |
| 0x01bb | [ServerChatJoinResult](#0x01bb) | S→C | 3 | emulator-verified |
| 0x01bc | [ServerChatJoin](#0x01bc) | S→C | 6 | emulator-verified |
| 0x01bd | [ClientChatKick](#0x01bd) | C→S | 2 | emulator-verified |
| 0x01be | [ClientChatLeave](#0x01be) | C→S | 1 | emulator-verified |
| 0x01bf | [ServerChatLeave](#0x01bf) | S→C | 3 | emulator-verified |
| 0x01c0 | [ServerChatList](#0x01c0) | S→C | 6 | emulator-verified |
| 0x01c2 | [ServerChatAccept](#0x01c2) | S→C | 8 | oracle-verified |
| 0x01c3 | [ClientChat](#0x01c3) | C→S | 2 | emulator-verified |
| 0x01c6 | [ServerChatNPC](#0x01c6) | S→C | 4 | emulator-verified |
| 0x01c8 | [ServerChat](#0x01c8) | S→C | 12 | oracle-verified |
| 0x01ca | [ServerChatNPCCustom](#0x01ca) | S→C | 4 | emulator-verified |
| 0x01cd | [ClientChatModerator](#0x01cd) | C→S | 3 | emulator-verified |
| 0x01ce | [ClientChatMute](#0x01ce) | C→S | 3 | emulator-verified |
| 0x01cf | [ClientChatOwner](#0x01cf) | C→S | 2 | emulator-verified |
| 0x01d0 | [ClientChatPassword](#0x01d0) | C→S | 2 | emulator-verified |
| 0x01d2 | [ClientChatList](#0x01d2) | C→S | 1 | emulator-verified |
| 0x01d3 | [ServerChatResult](#0x01d3) | S→C | 4 | emulator-verified |
| 0x01d4 | [ClientChatWhisper](#0x01d4) | C→S | 4 | emulator-verified |
| 0x01d9 | [ServerChatWhisperFail](#0x01d9) | S→C | 3 | emulator-verified |
| 0x01da | [ServerChatZoneChange](#0x01da) | S→C | 1 | emulator-verified |
| 0x037e | [ClientEmote](#0x037e) | C→S | 5 | emulator-verified |
| 0x037f | [ServerEmote](#0x037f) | S→C | 6 | oracle-verified |
| 0x0546 | [ClientICCommChannelJoin](#0x0546) | C→S | 3 | emulator-verified |
| 0x0547 | [ServerICCommChannelJoinResult](#0x0547) | S→C | 3 | emulator-verified |
| 0x0548 | [ServerICCommChannelJoin](#0x0548) | S→C | 3 | emulator-verified |
| 0x0549 | [ClientICCommChannelNotJoined](#0x0549) | C→S | 1 | emulator-verified |
| 0x054a | [ServerICCommChannelLeft](#0x054a) | S→C | 1 | emulator-verified |
| 0x054b | [ClientICCommMessage](#0x054b) | C→S | 4 | emulator-verified |
| 0x054c | [ServerICCommMessageResult](#0x054c) | S→C | 3 | emulator-verified |
| 0x054d | [ServerICCommOrderedMessage](#0x054d) | S→C | 3 | emulator-verified |
| 0x054e | [ServerICCommDirectedMessage](#0x054e) | S→C | 3 | emulator-verified |

<a id="0x01b5"></a>
### 0x01b5 ServerChatAction

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ChatChannelId | uint | 14 |  |
| 1 | ChatId | uint | 64 |  |
| 2 | NameActor | wstring | 1+7/15+16·n |  |
| 3 | NameActedOn | wstring | 1+7/15+16·n |  |
| 4 | Action | uint | 4 |  |

<a id="0x01b7"></a>
### 0x01b7 ServerChatFlag

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerChatFlag` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x01b7-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | ChannelGuid | uint | 64 |  |
| 2 | Flags | uint | 32 |  |

Fixed size: 110 bits (14 bytes after padding).

<a id="0x01ba"></a>
### 0x01ba ClientChatJoin

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 14 |  |
| 1 | Name | wstring | 1+7/15+16·n |  |
| 2 | Password | wstring | 1+7/15+16·n |  |
| 3 | Order | uint | 32 |  |

<a id="0x01bb"></a>
### 0x01bb ServerChatJoinResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ChatChannelId | uint | 14 |  |
| 1 | Name | wstring | 1+7/15+16·n |  |
| 2 | Result | uint | 5 |  |

<a id="0x01bc"></a>
### 0x01bc ServerChatJoin

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ChatChannelId | uint | 14 |  |
| 1 | ChatId | uint | 64 |  |
| 2 | Name | wstring | 1+7/15+16·n |  |
| 3 | MemberCount | uint | 32 |  |
| 4 | Flags | uint | 32 |  |
| 5 | Order | uint | 32 |  |

<a id="0x01bd"></a>
### 0x01bd ClientChatKick

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | CharacterName | wstring | 1+7/15+16·n |  |

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
CharacterName = read_wstring()
```

</details>

<a id="0x01be"></a>
### 0x01be ClientChatLeave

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

<a id="0x01bf"></a>
### 0x01bf ServerChatLeave

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ChatChannelId | uint | 14 |  |
| 1 | ChatId | uint | 64 |  |
| 2 | Leave | uint | 2 |  |

Fixed size: 80 bits (10 bytes after padding).

<a id="0x01c0"></a>
### 0x01c0 ServerChatList

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerChatList` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x01c0-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 14 |  |
| 1 | ChannelId | uint | 64 |  |
| 2 | NamesCount | uint | 32 |  |
| 3 | Names | array | var | count = `NamesCount` |
| 3.0 | &emsp;↳ Name | wstring | 1+7/15+16·n |  |
| 4 | Flags | bytes | 8·n | length = `NamesCount` × 4 bytes |
| 5 | Field5 | uint | 1 |  |

<details><summary>Structure (pseudocode)</summary>

```
Type = read_bits(14)
ChannelId = read_bits(64)
NamesCount = read_bits(32)
repeat NamesCount times:  # Names[]
    Name = read_wstring()
Flags = read_bytes(NamesCount * 4)
Field5 = read_bits(1)
```

</details>

<a id="0x01c2"></a>
### 0x01c2 ServerChatAccept

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ChatMessageId | uint | 16 |  |
| 1 | GM | uint | 1 |  |
| 2 | FormatsCount | uint | 5 |  |
| 3 | Formats | array | var | count = `FormatsCount` |
| 3.0 | &emsp;↳ Struct_140085790 | [Struct_140085790](../structs.md#s2c-struct-140085790) | var |  |
| 4 | SenderName | wstring | 1+7/15+16·n |  |
| 5 | RealmName | wstring | 1+7/15+16·n |  |
| 6 | UnitId | uint | 32 |  |
| 7 | PremiumTier | uint | 8 |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/travel_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
ChatMessageId = read_bits(16)
GM = read_bits(1)
FormatsCount = read_bits(5)
repeat FormatsCount times:  # Formats[]
    Struct_140085790 = read_Struct_140085790()
SenderName = read_wstring()
RealmName = read_wstring()
UnitId = read_bits(32)
PremiumTier = read_bits(8)
```

</details>

<a id="0x01c3"></a>
### 0x01c3 ClientChat

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientChat` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x01c3-c2s)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Struct_140085e30 | [Struct_140085e30](../structs.md#c2s-struct-140085e30) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Struct_140085e30 = read_Struct_140085e30()
```

</details>

<a id="0x01c6"></a>
### 0x01c6 ServerChatNPC

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ChatChannelId | uint | 14 |  |
| 1 | ChatId | uint | 64 |  |
| 2 | UnitNameLocalizedTextId | uint | 21 |  |
| 3 | MessageLocalizedTextId | uint | 21 |  |

Fixed size: 120 bits (15 bytes after padding).

<a id="0x01c8"></a>
### 0x01c8 ServerChat

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ChatChannelId | uint | 14 |  |
| 1 | ChatId | uint | 64 |  |
| 2 | GM | uint | 1 |  |
| 3 | Self | uint | 1 |  |
| 4 | AutoResponse | uint | 1 |  |
| 5 | Identity | [Identity](../structs.md#s2c-identity) | 78 |  |
| 6 | FromName | wstring | 1+7/15+16·n |  |
| 7 | FromRealm | wstring | 1+7/15+16·n |  |
| 8 | PresenceState | uint | 3 |  |
| 9 | Struct_140086410 | [Struct_140086410](../structs.md#s2c-struct-140086410) | var |  |
| 10 | UnitId | uint | 32 |  |
| 11 | PremiumTier | uint | 8 |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/travel_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
ChatChannelId = read_bits(14)
ChatId = read_bits(64)
GM = read_bits(1)
Self = read_bits(1)
AutoResponse = read_bits(1)
Identity = read_Identity()
FromName = read_wstring()
FromRealm = read_wstring()
PresenceState = read_bits(3)
Struct_140086410 = read_Struct_140086410()
UnitId = read_bits(32)
PremiumTier = read_bits(8)
```

</details>

<a id="0x01ca"></a>
### 0x01ca ServerChatNPCCustom

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ChatChannelId | uint | 14 |  |
| 1 | ChatId | uint | 64 |  |
| 2 | UnitNameLocalizedTextId | uint | 21 |  |
| 3 | CustomChatText | wstring | 1+7/15+16·n |  |

<a id="0x01cd"></a>
### 0x01cd ClientChatModerator

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | CharacterName | wstring | 1+7/15+16·n |  |
| 2 | MakeModerator | bool | 1 | client writes (value != 0) |

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
CharacterName = read_wstring()
MakeModerator = read_bits(1)
```

</details>

<a id="0x01ce"></a>
### 0x01ce ClientChatMute

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | CharacterName | wstring | 1+7/15+16·n |  |
| 2 | Muted | bool | 1 | client writes (value != 0) |

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
CharacterName = read_wstring()
Muted = read_bits(1)
```

</details>

<a id="0x01cf"></a>
### 0x01cf ClientChatOwner

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | CharacterName | wstring | 1+7/15+16·n |  |

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
CharacterName = read_wstring()
```

</details>

<a id="0x01d0"></a>
### 0x01d0 ClientChatPassword

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Password | wstring | 1+7/15+16·n |  |

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Password = read_wstring()
```

</details>

<a id="0x01d2"></a>
### 0x01d2 ClientChatList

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

<a id="0x01d3"></a>
### 0x01d3 ServerChatResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ChatChannelId | uint | 14 |  |
| 1 | ChatId | uint | 64 |  |
| 2 | ChatResult | uint | 5 |  |
| 3 | ChatMessageId | uint | 16 |  |

Fixed size: 99 bits (13 bytes after padding).

<a id="0x01d4"></a>
### 0x01d4 ClientChatWhisper

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientChatWhisper` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x01d4-c2s)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ToName | wstring | 1+7/15+16·n |  |
| 1 | ToRealmName | wstring | 1+7/15+16·n |  |
| 2 | Struct_140085e30 | [Struct_140085e30](../structs.md#c2s-struct-140085e30) | var |  |
| 3 | IsAccountWhisper | bool | 1 | client writes (value != 0) |

<details><summary>Structure (pseudocode)</summary>

```
ToName = read_wstring()
ToRealmName = read_wstring()
Struct_140085e30 = read_Struct_140085e30()
IsAccountWhisper = read_bits(1)
```

</details>

<a id="0x01d9"></a>
### 0x01d9 ServerChatWhisperFail

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CharacterTo | wstring | 1+7/15+16·n |  |
| 1 | IsAccountWhisper | uint | 1 |  |
| 2 | ChatMessageId | uint | 16 |  |

<a id="0x01da"></a>
### 0x01da ServerChatZoneChange

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | WorldZoneId | uint | 15 |  |

Fixed size: 15 bits (2 bytes after padding).

<a id="0x037e"></a>
### 0x037e ClientEmote

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | EmoteId | uint | 14 |  |
| 1 | Seed | uint | 32 |  |
| 2 | TargetUnitId | uint | 32 |  |
| 3 | Targeted | bool | 1 | client writes (value != 0) |
| 4 | Silent | bool | 1 | client writes (value != 0) |

Fixed size: 80 bits (10 bytes after padding).

<a id="0x037f"></a>
### 0x037f ServerEmote

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | EmotesId | uint | 14 |  |
| 1 | Seed | uint | 32 |  |
| 2 | SourceUnitId | uint | 32 |  |
| 3 | TargetUnitId | uint | 32 |  |
| 4 | Targeted | uint | 1 |  |
| 5 | Silent | uint | 1 |  |

Fixed size: 112 bits (14 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/emote_packets_test.exs`).

<a id="0x0546"></a>
### 0x0546 ClientICCommChannelJoin

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 3 |  |
| 1 | GuildId | uint | 64 |  |
| 2 | Name | wstring | 1+7/15+16·n |  |

<a id="0x0547"></a>
### 0x0547 ServerICCommChannelJoinResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 3 |  |
| 1 | Result | uint | 4 |  |
| 2 | ChannelName | wstring | 1+7/15+16·n |  |

<a id="0x0548"></a>
### 0x0548 ServerICCommChannelJoin

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 3 |  |
| 1 | IccomId | uint | 64 |  |
| 2 | ChannelName | wstring | 1+7/15+16·n |  |

<a id="0x0549"></a>
### 0x0549 ClientICCommChannelNotJoined

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | IccomId | uint | 64 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x054a"></a>
### 0x054a ServerICCommChannelLeft

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | IccomId | uint | 64 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x054b"></a>
### 0x054b ClientICCommMessage

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | IccommId | uint | 64 |  |
| 1 | MessageId | uint | 32 |  |
| 2 | Message | string | 1+7/15+8·n |  |
| 3 | RecipientName | wstring | 1+7/15+16·n |  |

<a id="0x054c"></a>
### 0x054c ServerICCommMessageResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | IccomId | uint | 64 |  |
| 1 | MessageId | uint | 32 |  |
| 2 | Result | uint | 4 |  |

Fixed size: 100 bits (13 bytes after padding).

<a id="0x054d"></a>
### 0x054d ServerICCommOrderedMessage

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | IccomId | uint | 64 |  |
| 1 | MessageId | uint | 32 |  |
| 2 | Message | wstring | 1+7/15+16·n |  |

<a id="0x054e"></a>
### 0x054e ServerICCommDirectedMessage

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | IccomId | uint | 64 |  |
| 1 | Message | string | 1+7/15+8·n |  |
| 2 | SenderName | wstring | 1+7/15+16·n |  |

