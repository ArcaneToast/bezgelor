# Friendship

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

48 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00b8 | [ClientFriendshipBlock](#0x00b8) | C→S | 1 | emulator-verified |
| 0x035e | [ClientQuestSetIgnore](#0x035e) | C→S | 2 | emulator-verified |
| 0x0397 | [ClientFriendshipAccountAddByEmail](#0x0397) | C→S | 2 | emulator-verified |
| 0x0398 | [ClientFriendshipAccountUpgradeFromFriend](#0x0398) | C→S | 2 | emulator-verified |
| 0x0399 | [ServerFriendshipAccountUpdate](#0x0399) | S→C | 4 | emulator-verified |
| 0x039a | [ServerFriendshipAccountRemovedCharacter](#0x039a) | S→C | 3 | emulator-verified |
| 0x039b | [ClientFriendshipAccountSetPublicDisplayName](#0x039b) | C→S | 1 | emulator-verified |
| 0x039c | [ServerFriendshipAccountDisplayNameUpdate](#0x039c) | S→C | 2 | emulator-verified |
| 0x039d | [ClientFriendshipAccountSetPrivateData](#0x039d) | C→S | 3 | emulator-verified |
| 0x039e | [ClientFriendshipIgnoreStrangersState](#0x039e) | C→S | 1 | emulator-verified |
| 0x039f | [ServerFriendshipAccountInviteList](#0x039f) | S→C | 3 | emulator-verified |
| 0x03a0 | [ServerFriendshipAccountInviteRemove](#0x03a0) | S→C | 2 | emulator-verified |
| 0x03a1 | [ClientFriendshipAccountInviteResponse](#0x03a1) | C→S | 2 | emulator-verified |
| 0x03a2 | [ClientFriendshipAccountInviteMarkSeen](#0x03a2) | C→S | 1 | emulator-verified |
| 0x03a3 | [ServerFriendshipAccountList](#0x03a3) | S→C | 2 | emulator-verified |
| 0x03a4 | [ServerFriendshipAccountCharacterZoneChanged](#0x03a4) | S→C | 2 | emulator-verified |
| 0x03a5 | [ServerFriendshipIgnoreStrangersState](#0x03a5) | S→C | 1 | emulator-verified |
| 0x03a6 | [ServerFriendshipAccountPersonalStatus](#0x03a6) | S→C | 4 | emulator-verified |
| 0x03a7 | [ClientFriendshipAccountPersonalPresenceChange](#0x03a7) | C→S | 1 | emulator-verified |
| 0x03aa | [ServerFriendshipAccountPresenceUpdate](#0x03aa) | S→C | 2 | emulator-verified |
| 0x03ac | [ClientFriendshipAccountSetPublicNote](#0x03ac) | C→S | 1 | emulator-verified |
| 0x03ad | [ServerFriendshipAccountPublicNote](#0x03ad) | S→C | 2 | emulator-verified |
| 0x03ae | [ServerFriendshipAccountPrivateNote](#0x03ae) | S→C | 2 | emulator-verified |
| 0x03af | [ClientFriendshipAccountRemove](#0x03af) | C→S | 1 | emulator-verified |
| 0x03b0 | [ServerFriendshipAccountRemoved](#0x03b0) | S→C | 1 | emulator-verified |
| 0x03b1 | [ServerFriendshipAccountLastOnlineUpdate](#0x03b1) | S→C | 2 | emulator-verified |
| 0x03b2 | [ServerFriendshipAccountCharacterLevelUpdate](#0x03b2) | S→C | 4 | emulator-verified |
| 0x03b3 | [ClientFriendshipAccountAddByIdentity](#0x03b3) | C→S | 3 | emulator-verified |
| 0x03b4 | [ClientFriendshipAddByName](#0x03b4) | C→S | 4 | emulator-verified |
| 0x03b5 | [ServerFriendshipAdd](#0x03b5) | S→C | 1 | emulator-verified |
| 0x03b7 | [ClientFriendshipSetAutoResponseMessage](#0x03b7) | C→S | 2 | emulator-verified |
| 0x03ba | [ServerFriendshipInviteList](#0x03ba) | S→C | 2 | emulator-verified |
| 0x03bb | [ServerFriendshipInviteRemove](#0x03bb) | S→C | 1 | emulator-verified |
| 0x03bc | [ClientFriendshipInviteResponse](#0x03bc) | C→S | 2 | emulator-verified |
| 0x03bd | [ClientFriendshipInviteMarkSeen](#0x03bd) | C→S | 2 | emulator-verified |
| 0x03be | [ServerFriendshipList](#0x03be) | S→C | 2 | emulator-verified |
| 0x03bf | [ClientFriendshipGetLocations](#0x03bf) | C→S | 4 | emulator-verified |
| 0x03c0 | [ServerFriendshipLocationUpdate](#0x03c0) | S→C | 3 | emulator-verified |
| 0x03c1 | [ClientFriendshipRemoveByIdentity](#0x03c1) | C→S | 2 | emulator-verified |
| 0x03c2 | [ClientFriendshipRemoveByName](#0x03c2) | C→S | 3 | emulator-verified |
| 0x03c3 | [ServerFriendshipRemove](#0x03c3) | S→C | 1 | emulator-verified |
| 0x03c4 | [ServerFriendshipResult](#0x03c4) | S→C | 2 | emulator-verified |
| 0x03c6 | [ServerFriendshipLevelUpdate](#0x03c6) | S→C | 3 | emulator-verified |
| 0x03c7 | [ClientFriendshipSetNoteByIdentity](#0x03c7) | C→S | 2 | emulator-verified |
| 0x03c8 | [ClientFriendshipSetNoteByName](#0x03c8) | C→S | 3 | emulator-verified |
| 0x03c9 | [ServerFriendshipSetNote](#0x03c9) | S→C | 2 | emulator-verified |
| 0x03ca | [ServerFriendshipLastOnlineUpdate](#0x03ca) | S→C | 3 | emulator-verified |
| 0x03cb | [ServerFriendshipTypeUpdate](#0x03cb) | S→C | 2 | emulator-verified |

<a id="0x00b8"></a>
### 0x00b8 ClientFriendshipBlock

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | BlockFriendRequests | bool | 1 | client writes (value != 0) |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x035e"></a>
### 0x035e ClientQuestSetIgnore

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | QuestId | uint | 15 |  |
| 1 | Ignore | bool | 1 | client writes (value != 0) |

Fixed size: 16 bits (2 bytes after padding).

<a id="0x0397"></a>
### 0x0397 ClientFriendshipAccountAddByEmail

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Email | wstring | 1+7/15+16·n |  |
| 1 | Note | wstring | 1+7/15+16·n |  |

<a id="0x0398"></a>
### 0x0398 ClientFriendshipAccountUpgradeFromFriend

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Note | wstring | 1+7/15+16·n |  |

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Note = read_wstring()
```

</details>

<a id="0x0399"></a>
### 0x0399 ServerFriendshipAccountUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountId | uint | 32 |  |
| 1 | State | uint | 3 |  |
| 2 | CharactersCount | uint | 32 |  |
| 3 | Characters | array | var | count = `CharactersCount` |
| 3.0 | &emsp;↳ CharacterData | [CharacterData](../structs.md#s2c-characterdata) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
AccountId = read_bits(32)
State = read_bits(3)
CharactersCount = read_bits(32)
repeat CharactersCount times:  # Characters[]
    CharacterData = read_CharacterData()
```

</details>

<a id="0x039a"></a>
### 0x039a ServerFriendshipAccountRemovedCharacter

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountId | uint | 32 |  |
| 1 | RealmId | uint | 14 |  |
| 2 | Id | uint | 64 |  |

Fixed size: 110 bits (14 bytes after padding).

<a id="0x039b"></a>
### 0x039b ClientFriendshipAccountSetPublicDisplayName

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PublicDisplayName | wstring | 1+7/15+16·n |  |

<a id="0x039c"></a>
### 0x039c ServerFriendshipAccountDisplayNameUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountId | uint | 32 |  |
| 1 | DisplayName | wstring | 1+7/15+16·n |  |

<a id="0x039d"></a>
### 0x039d ClientFriendshipAccountSetPrivateData

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountFriendId | uint | 64 |  |
| 1 | Unused | uint | 32 |  |
| 2 | PrivateDataText | wstring | 1+7/15+16·n |  |

<a id="0x039e"></a>
### 0x039e ClientFriendshipIgnoreStrangersState

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | IgnoreStrangerInvites | bool | 1 | client writes (value != 0) |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x039f"></a>
### 0x039f ServerFriendshipAccountInviteList

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountId | uint | 32 |  |
| 1 | FriendAccountInvitesCount | uint | 32 |  |
| 2 | FriendAccountInvites | array | var | count = `FriendAccountInvitesCount` |
| 2.0 | &emsp;↳ FriendAccountInviteInfo | [FriendAccountInviteInfo](../structs.md#s2c-friendaccountinviteinfo) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
AccountId = read_bits(32)
FriendAccountInvitesCount = read_bits(32)
repeat FriendAccountInvitesCount times:  # FriendAccountInvites[]
    FriendAccountInviteInfo = read_FriendAccountInviteInfo()
```

</details>

<a id="0x03a0"></a>
### 0x03a0 ServerFriendshipAccountInviteRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountId | uint | 32 |  |
| 1 | AccountFriendInviteId | uint | 64 |  |

Fixed size: 96 bits (12 bytes after padding).

<a id="0x03a1"></a>
### 0x03a1 ClientFriendshipAccountInviteResponse

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountFriendInviteId | uint | 64 |  |
| 1 | Response | bool | 1 | client writes (value != 0) |

Fixed size: 65 bits (9 bytes after padding).

<a id="0x03a2"></a>
### 0x03a2 ClientFriendshipAccountInviteMarkSeen

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountFriendInviteId | uint | 64 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x03a3"></a>
### 0x03a3 ServerFriendshipAccountList

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | FriendListDataCount | uint | 32 |  |
| 1 | FriendListData | array | var | count = `FriendListDataCount` |
| 1.0 | &emsp;↳ AccountFriend | [AccountFriend](../structs.md#s2c-accountfriend) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
FriendListDataCount = read_bits(32)
repeat FriendListDataCount times:  # FriendListData[]
    AccountFriend = read_AccountFriend()
```

</details>

<a id="0x03a4"></a>
### 0x03a4 ServerFriendshipAccountCharacterZoneChanged

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ZoneInfosCount | uint | 16 | **NF model: 32 bits** (implicit default) |
| 1 | ZoneInfos | array | var | count = `ZoneInfosCount` |
| 1.0 | &emsp;↳ FriendCharacterZoneInfo | [FriendCharacterZoneInfo](../structs.md#s2c-friendcharacterzoneinfo) | 157 |  |

<details><summary>Structure (pseudocode)</summary>

```
ZoneInfosCount = read_bits(16)
repeat ZoneInfosCount times:  # ZoneInfos[]
    FriendCharacterZoneInfo = read_FriendCharacterZoneInfo()
```

</details>

<a id="0x03a5"></a>
### 0x03a5 ServerFriendshipIgnoreStrangersState

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Flags | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x03a6"></a>
### 0x03a6 ServerFriendshipAccountPersonalStatus

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountPublicStatus | wstring | 1+7/15+16·n |  |
| 1 | AccountNickname | wstring | 1+7/15+16·n |  |
| 2 | Presence | uint | 3 |  |
| 3 | BlockStrangerRequests | uint | 1 |  |

<a id="0x03a7"></a>
### 0x03a7 ClientFriendshipAccountPersonalPresenceChange

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Presence | uint | 3 |  |

Fixed size: 3 bits (1 bytes after padding).

<a id="0x03aa"></a>
### 0x03aa ServerFriendshipAccountPresenceUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountId | uint | 32 |  |
| 1 | Presence | uint | 3 |  |

Fixed size: 35 bits (5 bytes after padding).

<a id="0x03ac"></a>
### 0x03ac ClientFriendshipAccountSetPublicNote

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PublicNote | wstring | 1+7/15+16·n |  |

<a id="0x03ad"></a>
### 0x03ad ServerFriendshipAccountPublicNote

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountId | uint | 32 |  |
| 1 | PublicNote | wstring | 1+7/15+16·n |  |

<a id="0x03ae"></a>
### 0x03ae ServerFriendshipAccountPrivateNote

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountId | uint | 64 | **NF model: 32 bits** (implicit default) |
| 1 | PrivateNote | wstring | 1+7/15+16·n |  |

<a id="0x03af"></a>
### 0x03af ClientFriendshipAccountRemove

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountFriendId | uint | 64 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x03b0"></a>
### 0x03b0 ServerFriendshipAccountRemoved

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountFriendId | uint | 64 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x03b1"></a>
### 0x03b1 ServerFriendshipAccountLastOnlineUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountId | uint | 32 |  |
| 1 | DaysSinceLastOnline | float | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x03b2"></a>
### 0x03b2 ServerFriendshipAccountCharacterLevelUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountId | uint | 32 |  |
| 1 | RealmId | uint | 14 |  |
| 2 | Id | uint | 64 |  |
| 3 | Level | uint | 8 |  |

Fixed size: 118 bits (15 bytes after padding).

<a id="0x03b3"></a>
### 0x03b3 ClientFriendshipAccountAddByIdentity

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Type | uint | 4 |  |
| 2 | Note | wstring | 1+7/15+16·n |  |

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Type = read_bits(4)
Note = read_wstring()
```

</details>

<a id="0x03b4"></a>
### 0x03b4 ClientFriendshipAddByName

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Name | wstring | 1+7/15+16·n |  |
| 1 | RealmName | wstring | 1+7/15+16·n |  |
| 2 | Type | uint | 4 |  |
| 3 | Note | wstring | 1+7/15+16·n |  |

<a id="0x03b5"></a>
### 0x03b5 ServerFriendshipAdd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | FriendData | [FriendData](../structs.md#s2c-frienddata) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
FriendData = read_FriendData()
```

</details>

<a id="0x03b7"></a>
### 0x03b7 ClientFriendshipSetAutoResponseMessage

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AwayMessage | wstring | 1+7/15+16·n |  |
| 1 | BusyMessage | wstring | 1+7/15+16·n |  |

<a id="0x03ba"></a>
### 0x03ba ServerFriendshipInviteList

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InvitesCount | uint | 16 |  |
| 1 | Invites | array | var | count = `InvitesCount` |
| 1.0 | &emsp;↳ InviteData | [InviteData](../structs.md#s2c-invitedata) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
InvitesCount = read_bits(16)
repeat InvitesCount times:  # Invites[]
    InviteData = read_InviteData()
```

</details>

<a id="0x03bb"></a>
### 0x03bb ServerFriendshipInviteRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InviteId | uint | 64 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x03bc"></a>
### 0x03bc ClientFriendshipInviteResponse

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InviteId | uint | 64 |  |
| 1 | Response | uint | 3 |  |

Fixed size: 67 bits (9 bytes after padding).

<a id="0x03bd"></a>
### 0x03bd ClientFriendshipInviteMarkSeen

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Count | uint | 8 | **NF model: 16 bits** (explicit) |
| 1 | FriendInviteIds | bytes | 8·n | length = `Count` × 8 bytes |

<details><summary>Structure (pseudocode)</summary>

```
Count = read_bits(8)
FriendInviteIds = read_bytes(Count * 8)
```

</details>

<a id="0x03be"></a>
### 0x03be ServerFriendshipList

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | FriendsCount | uint | 16 |  |
| 1 | Friends | array | var | count = `FriendsCount` |
| 1.0 | &emsp;↳ FriendData | [FriendData](../structs.md#s2c-frienddata) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
FriendsCount = read_bits(16)
repeat FriendsCount times:  # Friends[]
    FriendData = read_FriendData()
```

</details>

<a id="0x03bf"></a>
### 0x03bf ClientFriendshipGetLocations

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | FriendCount | uint | 8 |  |
| 1 | Identity | array | var | count = `FriendCount` |
| 1.0 | &emsp;↳ Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 2 | AccountFriendsCount | uint | 8 |  |
| 3 | AccountFriendIds | bytes | 8·n | length = `AccountFriendsCount` × 8 bytes |

<details><summary>Structure (pseudocode)</summary>

```
FriendCount = read_bits(8)
repeat FriendCount times:  # Identity[]
    Identity = read_Identity()
AccountFriendsCount = read_bits(8)
AccountFriendIds = read_bytes(AccountFriendsCount * 8)
```

</details>

<a id="0x03c0"></a>
### 0x03c0 ServerFriendshipLocationUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | FriendLocationsCount | uint | 8 |  |
| 1 | FriendLocations | bytes | 8·n | length = `FriendLocationsCount` × 8 bytes |
| 2 | FriendLocations2 | bytes | 8·n | length = `FriendLocationsCount` × 4 bytes |

<details><summary>Structure (pseudocode)</summary>

```
FriendLocationsCount = read_bits(8)
FriendLocations = read_bytes(FriendLocationsCount * 8)
FriendLocations2 = read_bytes(FriendLocationsCount * 4)
```

</details>

<a id="0x03c1"></a>
### 0x03c1 ClientFriendshipRemoveByIdentity

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Type | uint | 4 |  |

Fixed size: 82 bits (11 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Type = read_bits(4)
```

</details>

<a id="0x03c2"></a>
### 0x03c2 ClientFriendshipRemoveByName

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Name | wstring | 1+7/15+16·n |  |
| 1 | RealmName | wstring | 1+7/15+16·n |  |
| 2 | Type | uint | 4 |  |

<a id="0x03c3"></a>
### 0x03c3 ServerFriendshipRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | FriendshipId | uint | 64 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x03c4"></a>
### 0x03c4 ServerFriendshipResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Message | wstring | 1+7/15+16·n |  |
| 1 | Result | uint | 6 |  |

<a id="0x03c6"></a>
### 0x03c6 ServerFriendshipLevelUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Level | uint | 32 |  |

Fixed size: 110 bits (14 bytes after padding).

<a id="0x03c7"></a>
### 0x03c7 ClientFriendshipSetNoteByIdentity

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Note | wstring | 1+7/15+16·n |  |

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Note = read_wstring()
```

</details>

<a id="0x03c8"></a>
### 0x03c8 ClientFriendshipSetNoteByName

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Name | wstring | 1+7/15+16·n |  |
| 1 | RealmName | wstring | 1+7/15+16·n |  |
| 2 | Note | wstring | 1+7/15+16·n |  |

<a id="0x03c9"></a>
### 0x03c9 ServerFriendshipSetNote

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | FriendshipId | uint | 64 |  |
| 1 | Note | wstring | 1+7/15+16·n |  |

<a id="0x03ca"></a>
### 0x03ca ServerFriendshipLastOnlineUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | LastOnlineInDays | float | 32 |  |

Fixed size: 110 bits (14 bytes after padding).

<a id="0x03cb"></a>
### 0x03cb ServerFriendshipTypeUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | FriendshipId | uint | 64 |  |
| 1 | Type | uint | 4 |  |

Fixed size: 68 bits (9 bytes after padding).

