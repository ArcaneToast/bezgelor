# Login & Realm

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

60 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0003 | [ServerHello](#0x0003) | S→C C→S | 11 / 11 | emulator-verified |
| 0x0036 | [ServerMaxCharacterLevelAchieved](#0x0036) | S→C | 1 | oracle-verified |
| 0x0076 | [ServerAuthEncrypted](#0x0076) | S→C | 2 | hand-documented |
| 0x0092 | [ServerLogoutUpdate](#0x0092) | S→C | 3 | emulator-verified |
| 0x00bf | [ClientLogoutRequest](#0x00bf) | C→S | 1 | emulator-verified |
| 0x00c0 | [ClientLogoutConfirm](#0x00c0) | C→S | 0 | emulator-verified |
| 0x00dc | [ServerCharacterCreate](#0x00dc) | S→C | 3 | emulator-verified |
| 0x00e6 | [ServerCharacterDeleteResult](#0x00e6) | S→C | 2 | emulator-verified |
| 0x00e7 | [ServerCharacterDisabled](#0x00e7) | S→C | 2 | emulator-verified |
| 0x0116 | [ServerCharacterDeletedInfo](#0x0116) | S→C | 2 | emulator-verified |
| 0x0117 | [ServerCharacterList](#0x0117) | S→C | 15 | emulator-verified |
| 0x0141 | [ClientRapidTransport](#0x0141) | C→S | 2 | emulator-verified |
| 0x014b | [ServerCharacterRenameResult](#0x014b) | S→C | 3 | emulator-verified |
| 0x0162 | [ServerCharacterSelectFail](#0x0162) | S→C | 1 | emulator-verified |
| 0x0241 | [ClientPregameKeepAlive](#0x0241) | C→S | 0 | emulator-verified |
| 0x0244 | [ClientEncrypted](#0x0244) | C→S | 2 | hand-documented |
| 0x025b | [ClientCharacterCreate](#0x025b) | C→S | 8 | emulator-verified |
| 0x025c | [ClientPacked](#0x025c) | C→S | 2 | hand-documented |
| 0x033d | [ServerSubscriptionInfo](#0x033d) | S→C | 3 | emulator-verified |
| 0x0352 | [ClientCharacterDelete](#0x0352) | C→S | 1 | emulator-verified |
| 0x036a | [ServerForceKick](#0x036a) | S→C | 1 | emulator-verified |
| 0x038c | [ClientPackedWorld](#0x038c) | C→S | 3 | hand-documented |
| 0x03db | [ServerRealmInfo](#0x03db) | S→C | 8 | emulator-verified |
| 0x03dc | [ServerRealmEncrypted](#0x03dc) | S→C | 2 | hand-documented |
| 0x03e1 | [ServerRealmBroadcast](#0x03e1) | S→C | 2 | emulator-verified |
| 0x03ee | [ClientGetRealmTransferDestinations](#0x03ee) | C→S | 1 | emulator-verified |
| 0x0467 | [ServerGroupUpdatePlayerRealm](#0x0467) | S→C | 5 | oracle-verified |
| 0x058f | [ClientHelloRealm](#0x058f) | C→S | 5 | emulator-verified |
| 0x0591 | [ServerAuthAccepted](#0x0591) | S→C | 1 | emulator-verified |
| 0x0592 | [ClientHelloAuth](#0x0592) | C→S | 11 | emulator-verified |
| 0x0594 | [ServerLogout](#0x0594) | S→C | 2 | emulator-verified |
| 0x05b4 | [ClientMatchingQueueLeaveAll](#0x05b4) | C→S | 0 | emulator-verified |
| 0x05b5 | [ClientMatchingQueueLeave](#0x05b5) | C→S | 1 | emulator-verified |
| 0x05b6 | [ClientMatchingQueueLeaveAsGroup](#0x05b6) | C→S | 1 | emulator-verified |
| 0x05df | [ServerMatchingQueueJoin](#0x05df) | S→C | 3 | emulator-verified |
| 0x05e1 | [ServerMatchingQueueResultAnnounce](#0x05e1) | S→C | 2 | emulator-verified |
| 0x05e3 | [ServerMatchingQueueStatus](#0x05e3) | S→C | 4 | emulator-verified |
| 0x05ef | [ClientMatchingQueue](#0x05ef) | C→S | 3 | emulator-verified |
| 0x05f2 | [ServerMatchingGroupIsQueued](#0x05f2) | S→C | 0 | emulator-verified |
| 0x05f3 | [ClientMatchingQueueParty](#0x05f3) | C→S | 3 | emulator-verified |
| 0x05f8 | [ClientMatchingQueueRandom](#0x05f8) | C→S | 3 | emulator-verified |
| 0x05f9 | [ClientMatchingQueueRandomParty](#0x05f9) | C→S | 3 | emulator-verified |
| 0x0604 | [ServerMatchingLeftQueue](#0x0604) | S→C | 0 | emulator-verified |
| 0x0606 | [ClientMatchingTransferIntoMatch](#0x0606) | C→S | 0 | emulator-verified |
| 0x060a | [ServerMatchingListPlayersQueuedForMap](#0x060a) | S→C | 3 | emulator-verified |
| 0x063d | [ServerAuthDenied](#0x063d) | S→C | 3 | emulator-verified |
| 0x06e8 | [ClientPtrCopy](#0x06e8) | C→S | 0 | emulator-verified |
| 0x06ea | [ServerPtrCharacterCopyQueued](#0x06ea) | S→C | 0 | emulator-verified |
| 0x0715 | [ServerQueueFinish](#0x0715) | S→C | 0 | emulator-verified |
| 0x0717 | [ServerQueueStatus](#0x0717) | S→C | 3 | emulator-verified |
| 0x0761 | [ServerRealmList](#0x0761) | S→C C→S | 5 / 5 | emulator-verified |
| 0x0763 | [ServerRealmMessages](#0x0763) | S→C | 2 | emulator-verified |
| 0x0765 | [ServerRealmTransferResult](#0x0765) | S→C | 1 | emulator-verified |
| 0x0786 | [ClientCharacterRename](#0x0786) | C→S | 2 | emulator-verified |
| 0x07a1 | [ServerNewRealm](#0x07a1) | S→C | 8 | emulator-verified |
| 0x07a4 | [ClientRealmList](#0x07a4) | C→S | 0 | emulator-verified |
| 0x07dd | [ClientCharacterSelect](#0x07dd) | C→S | 1 | emulator-verified |
| 0x07df | [ClientSelectRealm](#0x07df) | C→S | 1 | emulator-verified |
| 0x07e0 | [ClientCharacterList](#0x07e0) | C→S | 0 | emulator-verified |
| 0x0862 | [ServerTransferDestinationRealmList](#0x0862) | S→C C→S | 2 / 2 | emulator-verified |

<a id="0x0003"></a>
### 0x0003 ServerHello

**Direction:** server → client, client → server · **Confidence:** emulator-verified (S→C), emulator-verified (C→S)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AuthVersion | uint | 32 |  |
| 1 | RealmId | uint | 32 |  |
| 2 | RealmGroupId | uint | 32 |  |
| 3 | RealmGroupEnum | uint | 32 |  |
| 4 | StartupTime | uint | 64 |  |
| 5 | ListenPort | uint | 16 |  |
| 6 | ConnectionType | uint | 5 |  |
| 7 | AuthMessage | uint | 32 |  |
| 8 | ProcessId | uint | 32 |  |
| 9 | ProcessCreationTime | uint | 64 |  |
| 10 | Unused | uint | 32 |  |

Fixed size: 373 bits (47 bytes after padding).

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AuthVersion | uint | 32 |  |
| 1 | RealmId | uint | 32 |  |
| 2 | RealmGroupId | uint | 32 |  |
| 3 | RealmGroupEnum | uint | 32 |  |
| 4 | StartupTime | uint | 64 |  |
| 5 | ListenPort | uint | 16 |  |
| 6 | ConnectionType | uint | 5 |  |
| 7 | AuthMessage | uint | 32 |  |
| 8 | ProcessId | uint | 32 |  |
| 9 | ProcessCreationTime | uint | 64 |  |
| 10 | Unused | uint | 32 |  |

Fixed size: 373 bits (47 bytes after padding).

<a id="0x0036"></a>
### 0x0036 ServerMaxCharacterLevelAchieved

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Level | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/pregame_packets_test.exs`).

<a id="0x0076"></a>
### 0x0076 ServerAuthEncrypted

**Direction:** server → client · **Confidence:** hand-documented

> Encrypted/opaque wrapper. Byte-aligned: the reader skips to the next byte boundary, peeks a byte-aligned u32 length L without consuming it, then copies L raw bytes (the 4 length bytes included) as the inner buffer. So on the wire: u32 Length (= payload + 4), then Length - 4 payload bytes. If L == 0 the 4 bytes are skipped. Same shape as the client-side ClientEncrypted/ClientPacked wrappers.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| | *(align to byte)* | | 0-7 | skip to the next byte boundary |
| 0 | Length | uint | 32 |  |
| 1 | Data | bytes (aligned) | 8·n | length = `Length` − 4 bytes; byte-aligned copy |

<details><summary>Structure (pseudocode)</summary>

```
align_to_byte()
Length = read_bits(32)
align_to_byte(); Data = read_bytes(Length - 4)
```

</details>

<a id="0x0092"></a>
### 0x0092 ServerLogoutUpdate

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerLogoutUpdate` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0092-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TimeTillLogout | uint | 32 |  |
| 1 | CancelCamp | uint | 1 |  |
| 2 | Struct_1400ad1b0 | [Struct_1400ad1b0](../structs.md#s2c-struct-1400ad1b0) | 2240 |  |

Fixed size: 2273 bits (285 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
TimeTillLogout = read_bits(32)
CancelCamp = read_bits(1)
Struct_1400ad1b0 = read_Struct_1400ad1b0()
```

</details>

<a id="0x00bf"></a>
### 0x00bf ClientLogoutRequest

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Initiated | bool | 1 | client writes (value != 0) |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x00c0"></a>
### 0x00c0 ClientLogoutConfirm

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x00dc"></a>
### 0x00dc ServerCharacterCreate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CharacterId | uint | 64 |  |
| 1 | WorldId | uint | 32 |  |
| 2 | Result | uint | 6 | **NF model: 3 bits** (explicit) |

Fixed size: 102 bits (13 bytes after padding).

<a id="0x00e6"></a>
### 0x00e6 ServerCharacterDeleteResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Result | uint | 6 |  |
| 1 | Data | uint | 32 |  |

Fixed size: 38 bits (5 bytes after padding).

<a id="0x00e7"></a>
### 0x00e7 ServerCharacterDisabled

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CharacterId | uint | 64 |  |
| 1 | Disabled | uint | 1 |  |

Fixed size: 65 bits (9 bytes after padding).

<a id="0x0116"></a>
### 0x0116 ServerCharacterDeletedInfo

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | DelectedCharactersCount | uint | 32 |  |
| 1 | DelectedCharacters | array | var | count = `DelectedCharactersCount` |
| 1.0 | &emsp;↳ DeletedCharacterInfo | [DeletedCharacterInfo](../structs.md#s2c-deletedcharacterinfo) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
DelectedCharactersCount = read_bits(32)
repeat DelectedCharactersCount times:  # DelectedCharacters[]
    DeletedCharacterInfo = read_DeletedCharacterInfo()
```

</details>

<a id="0x0117"></a>
### 0x0117 ServerCharacterList

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ServerTime | uint | 64 |  |
| 1 | CharactersCount | uint | 32 |  |
| 2 | Characters | array | var | count = `CharactersCount` |
| 2.0 | &emsp;↳ Struct_14007f720 | [Struct_14007f720](../structs.md#s2c-struct-14007f720) | var |  |
| 3 | EnabledCharacterCreationIdsCount | uint | 32 |  |
| 4 | EnabledCharacterCreationIds | bytes | 8·n | length = `EnabledCharacterCreationIdsCount` × 4 bytes |
| 5 | DisabledCharacterCreationIdsCount | uint | 32 |  |
| 6 | DisabledCharacterCreationIds | bytes | 8·n | length = `DisabledCharacterCreationIdsCount` × 4 bytes |
| 7 | RealmId | uint | 14 |  |
| 8 | Identity | [Identity](../structs.md#s2c-identity) | 78 |  |
| 9 | CharacterRemoveTime | uint | 32 |  |
| 10 | CharacterReservationCount | uint | 32 |  |
| 11 | MaxNumberCharacters | uint | 32 |  |
| 12 | AdditionalCount | uint | 32 |  |
| 13 | FactionRestriction | uint | 14 |  |
| 14 | FreeLevel50 | uint | 1 |  |

<details><summary>Structure (pseudocode)</summary>

```
ServerTime = read_bits(64)
CharactersCount = read_bits(32)
repeat CharactersCount times:  # Characters[]
    Struct_14007f720 = read_Struct_14007f720()
EnabledCharacterCreationIdsCount = read_bits(32)
EnabledCharacterCreationIds = read_bytes(EnabledCharacterCreationIdsCount * 4)
DisabledCharacterCreationIdsCount = read_bits(32)
DisabledCharacterCreationIds = read_bytes(DisabledCharacterCreationIdsCount * 4)
RealmId = read_bits(14)
Identity = read_Identity()
CharacterRemoveTime = read_bits(32)
CharacterReservationCount = read_bits(32)
MaxNumberCharacters = read_bits(32)
AdditionalCount = read_bits(32)
FactionRestriction = read_bits(14)
FreeLevel50 = read_bits(1)
```

</details>

<a id="0x0141"></a>
### 0x0141 ClientRapidTransport

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TaxiNode | uint | 14 |  |
| 1 | Time | uint | 32 |  |

Fixed size: 46 bits (6 bytes after padding).

<a id="0x014b"></a>
### 0x014b ServerCharacterRenameResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Result | uint | 6 | **NF model: 3 bits** (explicit) |
| 1 | CharacterId | uint | 64 |  |
| 2 | Name | wstring | 1+7/15+16·n |  |

<a id="0x0162"></a>
### 0x0162 ServerCharacterSelectFail

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Result | uint | 3 |  |

Fixed size: 3 bits (1 bytes after padding).

<a id="0x0241"></a>
### 0x0241 ClientPregameKeepAlive

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0244"></a>
### 0x0244 ClientEncrypted

**Direction:** client → server · **Confidence:** hand-documented

> Encrypted/packed wrapper. Byte-aligned: the writer pads to the next byte boundary and copies the inner buffer verbatim. The buffer starts with its own u32 length, which counts the 4 length bytes, so the payload is Length - 4 bytes. An absent buffer is sent as a u32 0.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| | *(align to byte)* | | 0-7 | skip to the next byte boundary |
| 0 | Length | uint | 32 |  |
| 1 | Data | bytes (aligned) | 8·n | length = `Length` − 4 bytes; byte-aligned copy |

<details><summary>Structure (pseudocode)</summary>

```
align_to_byte()
Length = read_bits(32)
align_to_byte(); Data = read_bytes(Length - 4)
```

</details>

<a id="0x025b"></a>
### 0x025b ClientCharacterCreate

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CharacterCreationId | uint | 32 |  |
| 1 | Name | wstring | 1+7/15+16·n |  |
| 2 | Path | uint | 3 |  |
| 3 | CustomisationCount | uint | 32 |  |
| 4 | Labels | bytes | 8·n | length = `CustomisationCount` × 4 bytes |
| 5 | Values | bytes | 8·n | length = `CustomisationCount` × 4 bytes |
| 6 | BoneCount | uint | 32 |  |
| 7 | Bones | bytes | 8·n | length = `BoneCount` × 4 bytes |

<details><summary>Structure (pseudocode)</summary>

```
CharacterCreationId = read_bits(32)
Name = read_wstring()
Path = read_bits(3)
CustomisationCount = read_bits(32)
Labels = read_bytes(CustomisationCount * 4)
Values = read_bytes(CustomisationCount * 4)
BoneCount = read_bits(32)
Bones = read_bytes(BoneCount * 4)
```

</details>

<a id="0x025c"></a>
### 0x025c ClientPacked

**Direction:** client → server · **Confidence:** hand-documented

> Encrypted/packed wrapper. Byte-aligned: the writer pads to the next byte boundary and copies the inner buffer verbatim. The buffer starts with its own u32 length, which counts the 4 length bytes, so the payload is Length - 4 bytes. An absent buffer is sent as a u32 0.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| | *(align to byte)* | | 0-7 | skip to the next byte boundary |
| 0 | Length | uint | 32 |  |
| 1 | Data | bytes (aligned) | 8·n | length = `Length` − 4 bytes; byte-aligned copy |

<details><summary>Structure (pseudocode)</summary>

```
align_to_byte()
Length = read_bits(32)
align_to_byte(); Data = read_bytes(Length - 4)
```

</details>

<a id="0x033d"></a>
### 0x033d ServerSubscriptionInfo

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Flags | uint | 32 |  |
| 1 | SubscriptionExpired | uint | 1 |  |
| 2 | GameTimeHoursRemaining | float | 32 |  |

Fixed size: 65 bits (9 bytes after padding).

<a id="0x0352"></a>
### 0x0352 ClientCharacterDelete

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CharacterId | uint | 64 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x036a"></a>
### 0x036a ServerForceKick

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Reason | uint | 5 |  |

Fixed size: 5 bits (1 bytes after padding).

<a id="0x038c"></a>
### 0x038c ClientPackedWorld

**Direction:** client → server · **Confidence:** hand-documented

> A 5-bit value, then the same byte-aligned self-length-prefixed blob as ClientPacked. (NexusForever: Unknown0, the client sends 11 or 19 depending on the caller.)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| u | Unknown0 | uint | 5 |  |
| | *(align to byte)* | | 0-7 | skip to the next byte boundary |
| 0 | Length | uint | 32 |  |
| 1 | Data | bytes (aligned) | 8·n | length = `Length` − 4 bytes; byte-aligned copy |

<details><summary>Structure (pseudocode)</summary>

```
Unknown0 = read_bits(5)
align_to_byte()
Length = read_bits(32)
align_to_byte(); Data = read_bytes(Length - 4)
```

</details>

<a id="0x03db"></a>
### 0x03db ServerRealmInfo

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerRealmInfo` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x03db-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 16 |  |
| 2 | Struct_1400a8900 | [Struct_1400a8900](../structs.md#s2c-struct-1400a8900) | 128 |  |
| 3 | AccountId | uint | 32 |  |
| 4 | RealmName | wstring | 1+7/15+16·n |  |
| 5 | Flags | uint | 32 |  |
| 6 | Type | uint | 2 |  |
| 7 | NoteTextId | uint | 21 |  |

<details><summary>Structure (pseudocode)</summary>

```
Field0 = read_bits(32)
Field1 = read_bits(16)
Struct_1400a8900 = read_Struct_1400a8900()
AccountId = read_bits(32)
RealmName = read_wstring()
Flags = read_bits(32)
Type = read_bits(2)
NoteTextId = read_bits(21)
```

</details>

<a id="0x03dc"></a>
### 0x03dc ServerRealmEncrypted

**Direction:** server → client · **Confidence:** hand-documented

> Encrypted/opaque wrapper. Byte-aligned: the reader skips to the next byte boundary, peeks a byte-aligned u32 length L without consuming it, then copies L raw bytes (the 4 length bytes included) as the inner buffer. So on the wire: u32 Length (= payload + 4), then Length - 4 payload bytes. If L == 0 the 4 bytes are skipped. Same shape as the client-side ClientEncrypted/ClientPacked wrappers.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| | *(align to byte)* | | 0-7 | skip to the next byte boundary |
| 0 | Length | uint | 32 |  |
| 1 | Data | bytes (aligned) | 8·n | length = `Length` − 4 bytes; byte-aligned copy |

<details><summary>Structure (pseudocode)</summary>

```
align_to_byte()
Length = read_bits(32)
align_to_byte(); Data = read_bytes(Length - 4)
```

</details>

<a id="0x03e1"></a>
### 0x03e1 ServerRealmBroadcast

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Tier | uint | 2 |  |
| 1 | Message | wstring | 1+7/15+16·n |  |

<a id="0x03ee"></a>
### 0x03ee ClientGetRealmTransferDestinations

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientGetRealmTransferDestinations` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x03ee-c2s)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | bool | 1 | client writes (value != 0) |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x0467"></a>
### 0x0467 ServerGroupUpdatePlayerRealm

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | RealmId | uint | 14 |  |
| 2 | Id | uint | 64 |  |
| 3 | Struct_1400a8bf0 | [Struct_1400a8bf0](../structs.md#s2c-struct-1400a8bf0) | 93 |  |
| 4 | IsSyncdToGroup | uint | 1 |  |

Fixed size: 236 bits (30 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/group_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
GroupId = read_bits(64)
RealmId = read_bits(14)
Id = read_bits(64)
Struct_1400a8bf0 = read_Struct_1400a8bf0()
IsSyncdToGroup = read_bits(1)
```

</details>

<a id="0x058f"></a>
### 0x058f ClientHelloRealm

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientHelloRealm` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x058f-c2s)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | NetworkGuid | [NetworkGuid](../structs.md#c2s-networkguid) | 128 |  |
| 2 | Unused | uint | 64 |  |
| 3 | AccountString | wstring | 1+7/15+16·n |  |
| 4 | Always3 | uint | 32 |  |

<details><summary>Structure (pseudocode)</summary>

```
Field0 = read_bits(32)
NetworkGuid = read_NetworkGuid()
Unused = read_bits(64)
AccountString = read_wstring()
Always3 = read_bits(32)
```

</details>

<a id="0x0591"></a>
### 0x0591 ServerAuthAccepted

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | DisconnectedForLag | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0592"></a>
### 0x0592 ClientHelloAuth

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Build | uint | 32 |  |
| 1 | CryptKeyInteger | uint | 64 |  |
| 2 | AccountString | wstring_z | 16+16·(n+1) | NUL-terminated, count includes the NUL; max 251 chars |
| 3 | NetworkGuid | [NetworkGuid](../structs.md#c2s-networkguid) | 128 |  |
| 4 | NetworkGuid2 | [NetworkGuid](../structs.md#c2s-networkguid) | 128 |  |
| 5 | InetAddress | uint | 32 |  |
| 6 | Language | uint | 32 |  |
| 7 | GameMode | uint | 32 |  |
| 8 | Unused | uint | 32 |  |
| 9 | HardwareInformation | [HardwareInformation](../structs.md#c2s-hardwareinformation) | var |  |
| 10 | RealmDataCenterId | uint | 32 |  |

<details><summary>Structure (pseudocode)</summary>

```
Build = read_bits(32)
CryptKeyInteger = read_bits(64)
AccountString = read_wstring_z()
NetworkGuid = read_NetworkGuid()
NetworkGuid2 = read_NetworkGuid()
InetAddress = read_bits(32)
Language = read_bits(32)
GameMode = read_bits(32)
Unused = read_bits(32)
HardwareInformation = read_HardwareInformation()
RealmDataCenterId = read_bits(32)
```

</details>

<a id="0x0594"></a>
### 0x0594 ServerLogout

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Requested | uint | 1 |  |
| 1 | Reason | uint | 5 |  |

Fixed size: 6 bits (1 bytes after padding).

<a id="0x05b4"></a>
### 0x05b4 ClientMatchingQueueLeaveAll

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x05b5"></a>
### 0x05b5 ClientMatchingQueueLeave

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MatchType | uint | 5 |  |

Fixed size: 5 bits (1 bytes after padding).

<a id="0x05b6"></a>
### 0x05b6 ClientMatchingQueueLeaveAsGroup

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MatchType | uint | 5 |  |

Fixed size: 5 bits (1 bytes after padding).

<a id="0x05df"></a>
### 0x05df ServerMatchingQueueJoin

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_1400988f0 | [Struct_1400988f0](../structs.md#s2c-struct-1400988f0) | var |  |
| 1 | Queue | [Queue](../structs.md#s2c-queue) | 70 |  |
| 2 | QueuedRoles | uint | 32 |  |

<details><summary>Structure (pseudocode)</summary>

```
Struct_1400988f0 = read_Struct_1400988f0()
Queue = read_Queue()
QueuedRoles = read_bits(32)
```

</details>

<a id="0x05e1"></a>
### 0x05e1 ServerMatchingQueueResultAnnounce

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Result | uint | 6 |  |
| 1 | Status | uint | 4 |  |

Fixed size: 10 bits (2 bytes after padding).

<a id="0x05e3"></a>
### 0x05e3 ServerMatchingQueueStatus

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerMatchingQueueStatus` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x05e3-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Status | uint | 4 |  |
| 1 | JoinedMatchType | uint | 5 |  |
| 2 | ReadyMatchType | uint | 5 |  |
| 3 | Entries | array | var | count = 16 |
| 3.0 | &emsp;↳ Field3_0 | uint | 1 |  |

Fixed size: 30 bits (4 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Status = read_bits(4)
JoinedMatchType = read_bits(5)
ReadyMatchType = read_bits(5)
repeat 16 times:  # Entries[]
    Field3_0 = read_bits(1)
```

</details>

<a id="0x05ef"></a>
### 0x05ef ClientMatchingQueue

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_140098740 | [Struct_140098740](../structs.md#c2s-struct-140098740) | var |  |
| 1 | Roles | uint | 32 |  |
| 2 | PrimeLevel | uint | 32 |  |

<details><summary>Structure (pseudocode)</summary>

```
Struct_140098740 = read_Struct_140098740()
Roles = read_bits(32)
PrimeLevel = read_bits(32)
```

</details>

<a id="0x05f2"></a>
### 0x05f2 ServerMatchingGroupIsQueued

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x05f3"></a>
### 0x05f3 ClientMatchingQueueParty

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_140098740 | [Struct_140098740](../structs.md#c2s-struct-140098740) | var |  |
| 1 | Roles | uint | 32 |  |
| 2 | PrimeLevel | uint | 32 |  |

<details><summary>Structure (pseudocode)</summary>

```
Struct_140098740 = read_Struct_140098740()
Roles = read_bits(32)
PrimeLevel = read_bits(32)
```

</details>

<a id="0x05f8"></a>
### 0x05f8 ClientMatchingQueueRandom

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MatchType | uint | 5 |  |
| 1 | Flags | uint | 32 |  |
| 2 | Roles | uint | 32 |  |

Fixed size: 69 bits (9 bytes after padding).

<a id="0x05f9"></a>
### 0x05f9 ClientMatchingQueueRandomParty

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MatchType | uint | 5 |  |
| 1 | Flags | uint | 32 |  |
| 2 | Roles | uint | 32 |  |

Fixed size: 69 bits (9 bytes after padding).

<a id="0x0604"></a>
### 0x0604 ServerMatchingLeftQueue

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0606"></a>
### 0x0606 ClientMatchingTransferIntoMatch

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x060a"></a>
### 0x060a ServerMatchingListPlayersQueuedForMap

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MapId | uint | 32 |  |
| 1 | QueuedPlayersCount | uint | 32 |  |
| 2 | QueuedPlayers | array | var | count = `QueuedPlayersCount` |
| 2.0 | &emsp;↳ QueuedPlayerInfo | [QueuedPlayerInfo](../structs.md#s2c-queuedplayerinfo) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
MapId = read_bits(32)
QueuedPlayersCount = read_bits(32)
repeat QueuedPlayersCount times:  # QueuedPlayers[]
    QueuedPlayerInfo = read_QueuedPlayerInfo()
```

</details>

<a id="0x063d"></a>
### 0x063d ServerAuthDenied

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | LoginResult | uint | 32 |  |
| 1 | ErrorValue | uint | 32 |  |
| 2 | SuspendedDays | float | 32 |  |

Fixed size: 96 bits (12 bytes after padding).

<a id="0x06e8"></a>
### 0x06e8 ClientPtrCopy

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x06ea"></a>
### 0x06ea ServerPtrCharacterCopyQueued

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0715"></a>
### 0x0715 ServerQueueFinish

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0717"></a>
### 0x0717 ServerQueueStatus

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | QueuePosition | uint | 32 |  |
| 1 | WaitTimeSeconds | uint | 32 |  |
| 2 | IsGuest | uint | 1 |  |

Fixed size: 65 bits (9 bytes after padding).

<a id="0x0761"></a>
### 0x0761 ServerRealmList

**Direction:** server → client, client → server · **Confidence:** emulator-verified (S→C), emulator-verified (C→S)

**server → client**

> NexusForever's `ServerRealmList` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Unused | uint | 64 |  |
| 1 | RealmsCount | uint | 32 |  |
| 2 | Realms | array | var | count = `RealmsCount` |
| 2.0 | &emsp;↳ RealmInfo | [RealmInfo](../structs.md#s2c-realminfo) | var |  |
| 3 | MessagesCount | uint | 32 |  |
| 4 | Messages | array | var | count = `MessagesCount` |
| 4.0 | &emsp;↳ Struct_1400ac590 | [Struct_1400ac590](../structs.md#s2c-struct-1400ac590) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Unused = read_bits(64)
RealmsCount = read_bits(32)
repeat RealmsCount times:  # Realms[]
    RealmInfo = read_RealmInfo()
MessagesCount = read_bits(32)
repeat MessagesCount times:  # Messages[]
    Struct_1400ac590 = read_Struct_1400ac590()
```

</details>

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Unused | uint | 64 |  |
| 1 | RealmsCount | uint | 32 |  |
| 2 | Realms | array | var | count = `RealmsCount` |
| 2.0 | &emsp;↳ Struct_1400abd30 | [Struct_1400abd30](../structs.md#c2s-struct-1400abd30) | var |  |
| 3 | MessagesCount | uint | 32 |  |
| 4 | Messages | array | var | count = `MessagesCount` |
| 4.0 | &emsp;↳ Struct_1400ac410 | [Struct_1400ac410](../structs.md#c2s-struct-1400ac410) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Unused = read_bits(64)
RealmsCount = read_bits(32)
repeat RealmsCount times:  # Realms[]
    Struct_1400abd30 = read_Struct_1400abd30()
MessagesCount = read_bits(32)
repeat MessagesCount times:  # Messages[]
    Struct_1400ac410 = read_Struct_1400ac410()
```

</details>

<a id="0x0763"></a>
### 0x0763 ServerRealmMessages

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerRealmMessages` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MessagesCount | uint | 32 |  |
| 1 | Messages | array | var | count = `MessagesCount` |
| 1.0 | &emsp;↳ Struct_1400ac590 | [Struct_1400ac590](../structs.md#s2c-struct-1400ac590) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
MessagesCount = read_bits(32)
repeat MessagesCount times:  # Messages[]
    Struct_1400ac590 = read_Struct_1400ac590()
```

</details>

<a id="0x0765"></a>
### 0x0765 ServerRealmTransferResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Result | uint | 6 |  |

Fixed size: 6 bits (1 bytes after padding).

<a id="0x0786"></a>
### 0x0786 ClientCharacterRename

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CharacterId | uint | 64 |  |
| 1 | Name | wstring | 1+7/15+16·n |  |

<a id="0x07a1"></a>
### 0x07a1 ServerNewRealm

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerNewRealm` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x07a1-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Struct_1400a8900 | [Struct_1400a8900](../structs.md#s2c-struct-1400a8900) | 128 |  |
| 2 | Gateway | [Gateway](../structs.md#s2c-gateway) | 48 |  |
| 3 | Unused2 | uint | 1 |  |
| 4 | RealmName | wstring | 1+7/15+16·n |  |
| 5 | Flags | uint | 32 |  |
| 6 | Type | uint | 2 |  |
| 7 | NoteTextId | uint | 21 |  |

<details><summary>Structure (pseudocode)</summary>

```
Field0 = read_bits(32)
Struct_1400a8900 = read_Struct_1400a8900()
Gateway = read_Gateway()
Unused2 = read_bits(1)
RealmName = read_wstring()
Flags = read_bits(32)
Type = read_bits(2)
NoteTextId = read_bits(21)
```

</details>

<a id="0x07a4"></a>
### 0x07a4 ClientRealmList

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x07dd"></a>
### 0x07dd ClientCharacterSelect

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CharacterId | uint | 64 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x07df"></a>
### 0x07df ClientSelectRealm

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x07e0"></a>
### 0x07e0 ClientCharacterList

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0862"></a>
### 0x0862 ServerTransferDestinationRealmList

**Direction:** server → client, client → server · **Confidence:** emulator-verified (S→C), emulator-verified (C→S)

**server → client**

> NexusForever's `ServerTransferDestinationRealmList` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmsCount | uint | 32 |  |
| 1 | Realms | array | var | count = `RealmsCount` |
| 1.0 | &emsp;↳ RealmInfo | [RealmInfo](../structs.md#s2c-realminfo) | var |  |
| 1.1 | &emsp;↳ Field1_1 | uint | 1 |  |

<details><summary>Structure (pseudocode)</summary>

```
RealmsCount = read_bits(32)
repeat RealmsCount times:  # Realms[]
    RealmInfo = read_RealmInfo()
    Field1_1 = read_bits(1)
```

</details>

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmsCount | uint | 32 |  |
| 1 | Realms | array | var | count = `RealmsCount` |
| 1.0 | &emsp;↳ Struct_1400ac2c0 | [Struct_1400ac2c0](../structs.md#c2s-struct-1400ac2c0) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
RealmsCount = read_bits(32)
repeat RealmsCount times:  # Realms[]
    Struct_1400ac2c0 = read_Struct_1400ac2c0()
```

</details>

