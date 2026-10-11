# Layout notes: where the client's layouts differ from NexusForever's current models

[README](README.md) · [Index](index.md)

This reference stands on the work of the [NexusForever](https://github.com/NexusForever/NexusForever) project. Their message models, names and semantics are what made it possible to map the protocol, and nearly every layout in these pages lines up with theirs exactly. These notes record the places where the retail client's own (de)serializer reads or writes something different from NexusForever's current model of the same message (field order and declared widths). They are offered back in case they are useful: to NexusForever's maintainers, and to anyone else working from those models.

The client side of each comparison is the one we could check mechanically: its layouts are verified by replaying them through the client's own code under emulation. That is a statement about our method, not about the models: NexusForever's authors worked without access to such a tool, and got remarkably far. A difference can also come from a different client build, from a construct the generator does not follow, or from something we have misread, so please treat each entry as a pointer to check against a capture or the client, not as a verdict.

How this list is produced: the client layout and the NexusForever `Write`/`Read` method are both flattened to a wire sequence and aligned automatically. Where the two sequences have the same shape and only widths differ, the difference is certain and listed in the first table. Where the shapes differ (fields missing, extra or of a different kind), the alignment is a heuristic, so those messages are listed with both sequences side by side for a human to read.

"Implicit default" means NexusForever's model passes no width, so its default applies: 8/16/32/64 for byte/ushort/uint/ulong, and **64 bits for any enum** (`Write<T>(T value, uint bits = 64)` / `ReadEnum<T>(uint bits = 64)`). That default accounts for 33 of the 59 width differences below.

Summary: 59 width differences and 2 order differences in messages that otherwise line up; 69 message directions whose structure differs; 19 where the NexusForever model could not be fully read by the generator (no comparison is made for those).

## Contributing back

These findings are offered to the NexusForever community. Anyone is welcome to take them upstream: each entry names the message, the field and both widths (or both wire sequences), and the [family pages](README.md#families) give the client's full layout. We have not opened any issues or pull requests ourselves.

## Width differences

| Message | Dir | Field | Client bits | NF bits | NF width source |
|---|---|---|---|---|---|
| [0x00c2 ClientCastServiceToken](families/abilities-spells.md#0x00c2) | C→S | Spell4Id | 18 | 32 | implicit default (uint) |
| [0x00c6 ServerChallengeResult](families/quests-story.md#0x00c6) | S→C | Result | 5 | 64 | implicit default (ChallengeResult) |
| [0x00dc ServerCharacterCreate](families/login-realm.md#0x00dc) | S→C | Result | 6 | 3 | explicit (CharacterModifyResult) |
| [0x0100 ServerResurrectionState](families/combat.md#0x0100) | S→C | RezType | 8 | 64 | implicit default (ResurrectionType) |
| [0x0103 ClientGalacticArchiveUnlock](families/quests-story.md#0x0103) | C→S | ArchiveArticleId | 14 | 32 | implicit default (uint) |
| [0x0104 ServerGalacticArchiveUpdate](families/quests-story.md#0x0104) | S→C | ArchiveArticleId | 14 | 32 | implicit default (uint) |
| [0x0105 ClientGalacticArchiveViewed](families/quests-story.md#0x0105) | C→S | ArchiveArticleId | 14 | 32 | implicit default (uint) |
| [0x0131 ServerPublicEventLocationUpdate](families/public-events.md#0x0131) | S→C | ObjectId | 32 | 14 | explicit (uint) |
| [0x0133 ServerPublicEventObjectiveNotificationMode](families/public-events.md#0x0133) | S→C | ObjectiveId | 15 | 14 | explicit (uint) |
| [0x0138 ServerPublicEventMapRegionUpdate](families/public-events.md#0x0138) | S→C | WorldSocketId | 14 | 15 | explicit (uint) |
| [0x013c ServerPveRatingUpdate](families/matching-pvp.md#0x013c) | S→C | PveRatings[] › Type | 32 | 3 | explicit (MatchingGameRatingType) |
| [0x014b ServerCharacterRenameResult](families/login-realm.md#0x014b) | S→C | Result | 6 | 3 | explicit (CharacterModifyResult) |
| [0x016a ClientNonSpellActionSetChanges](families/abilities-spells.md#0x016a) | C→S | SpecIndex | 3 | 4 | explicit (byte) |
| [0x0172 ServerPlaneVisibilitySpellSlingerVoid](families/abilities-spells.md#0x0172) | S→C | PlanesCanBeSeen | 8 | 32 | implicit default (uint) |
| [0x0172 ServerPlaneVisibilitySpellSlingerVoid](families/abilities-spells.md#0x0172) | S→C | PlanesCanSee | 8 | 32 | implicit default (uint) |
| [0x0194 ClientP2PTradingRemoveItem](families/trading.md#0x0194) | C→S | ItemGuid | 64 | 32 | implicit default (uint) |
| [0x0197 ClientP2PTradingSetMoney](families/trading.md#0x0197) | C→S | Credits | 64 | 32 | implicit default (uint) |
| [0x0231 ServerCinematicActorMode](families/cinematics.md#0x0231) | S→C | Mode | 32 | 64 | implicit default (ModeType) |
| [0x023d ClientStatisticsWindowOpen](families/entities.md#0x023d) | C→S | WindowId | 10 | 32 | implicit default (uint) |
| [0x0261 ServerSpellVisualListAdd](families/abilities-spells.md#0x0261) | S→C | SpellVisualList[] › VisualEffectId | 17 | 11 | explicit (uint) |
| [0x0261 ServerSpellVisualListAdd](families/abilities-spells.md#0x0261) | S→C | SpellVisualList[] › VisualEffectIdSound | 17 | 11 | explicit (uint) |
| [0x0261 ServerSpellVisualListAdd](families/abilities-spells.md#0x0261) | S→C | SpellVisualList[] › Spell4VisualId | 17 | 11 | explicit (uint) |
| [0x0263 ServerSpellVisualAdd](families/abilities-spells.md#0x0263) | S→C | VisualEffectId | 17 | 11 | explicit (uint) |
| [0x0263 ServerSpellVisualAdd](families/abilities-spells.md#0x0263) | S→C | VisualEffectIdSound | 17 | 11 | explicit (uint) |
| [0x0263 ServerSpellVisualAdd](families/abilities-spells.md#0x0263) | S→C | Spell4VisualId | 17 | 11 | explicit (uint) |
| [0x0366 ServerDisabledGameplaySystems](families/social-info.md#0x0366) | S→C | SystemType | 3 | 8 | explicit (GameplaySystem) |
| [0x03a4 ServerFriendshipAccountCharacterZoneChanged](families/friendship.md#0x03a4) | S→C | ZoneInfosCount | 16 | 32 | implicit default (int) |
| [0x03ae ServerFriendshipAccountPrivateNote](families/friendship.md#0x03ae) | S→C | AccountId | 64 | 32 | implicit default (uint) |
| [0x03bd ClientFriendshipInviteMarkSeen](families/friendship.md#0x03bd) | C→S | count | 8 | 16 | explicit (uint) |
| [0x0443 ServerGroupActionResult](families/groups.md#0x0443) | S→C | Result | 6 | 32 | explicit (GroupActionResult) |
| [0x0473 ClientGuildBankTransaction2](families/guilds.md#0x0473) | C→S | SourceItem2Id | 18 | 32 | implicit default (uint) |
| [0x0480 ServerGuildClassification](families/guilds.md#0x0480) | S→C | Classification | 3 | 14 | explicit (GuildClassification) |
| [0x04d4 ServerUnitMemberOfGuildChange](families/guilds.md#0x04d4) | S→C | GuildIdsCount | 8 | 32 | implicit default (int) |
| [0x0506 ServerHousingNeighbourhoods](families/housing.md#0x0506) | S→C | Neighbourhoods[] › HousingNeighbourhoodInfoId | 14 | 64 | implicit default (ulong) |
| [0x0519 ServerHousingNeighbourUpdate](families/housing.md#0x0519) | S→C | Result | 3 | 7 | explicit (NeighbourResult) |
| [0x053a ServerHousingAttachUnitToDecorItem](families/housing.md#0x053a) | S→C | AttachedUnitId | 32 | 64 | implicit default (ulong) |
| [0x056a ServerItemError](families/items.md#0x056a) | S→C | ErrorCode | 32 | 64 | implicit default (GenericError) |
| [0x059d ServerRealmInfoResponse](families/social-info.md#0x059d) | S→C | RealmId | 14 | 32 | implicit default (uint) |
| [0x05b2 ClientMatchingRoleCheckResponse](families/matching-pvp.md#0x05b2) | C→S | Roles | 32 | 64 | implicit default (Role) |
| [0x05c6 ServerMatchingMatchJoined](families/matching-pvp.md#0x05c6) | S→C | MatchingGameMapId | 14 | 32 | implicit default (uint) |
| [0x060a ServerMatchingListPlayersQueuedForMap](families/login-realm.md#0x060a) | S→C | QueuedPlayers[] › Gender | 2 | 14 | explicit (uint) |
| [0x0642 ServerPrerequisiteFailure](families/social-info.md#0x0642) | S→C | LocalizedStringId | 21 | 15 | explicit (uint) |
| [0x068e ClientPetSetStance](families/pets.md#0x068e) | C→S | Stance | 5 | 8 | explicit (PetStance) |
| [0x06be ServerPathUnlockResult](families/paths.md#0x06be) | S→C | UnlockedPathMask | 4 | 64 | implicit default (PathUnlockedMask) |
| [0x0700 ServerPublicEventTriggerUiUpdates](families/public-events.md#0x0700) | S→C | EventId | 32 | 14 | explicit (uint) |
| [0x0784 ServerSpellVisualEffectRemove](families/abilities-spells.md#0x0784) | S→C | SpellVisualEffectUniqueId | 32 | 18 | explicit (uint) |
| [0x0785 ServerSpellVisualEffectRemoveFromUnit](families/abilities-spells.md#0x0785) | S→C | TargetUnitId | 32 | 18 | explicit (uint) |
| [0x07c7 ServerRewardRotationLockedRemove](families/rewards.md#0x07c7) | S→C | RewardedFlags | 32 | 64 | implicit default (GrantedRewardFlags) |
| [0x07c8 ServerRewardRotationLockedList](families/rewards.md#0x07c8) | S→C | Rewards[] › RewardedFlags | 32 | 64 | implicit default (GrantedRewardFlags) |
| [0x07c9 ServerRewardRotationLockedUpdate](families/rewards.md#0x07c9) | S→C | RewardedFlags | 32 | 64 | implicit default (GrantedRewardFlags) |
| [0x07cb ServerRewardRotationLockedAdd](families/rewards.md#0x07cb) | S→C | RewardedFlags | 32 | 64 | implicit default (GrantedRewardFlags) |
| [0x07dc ClientAuctionsByFilterRequest](families/marketplace.md#0x07dc) | C→S | [] › case 4 (RuneSlotAuctionFilter) › Minimum | 32 | 8 | implicit default (byte) |
| [0x0849 ServerMapTrackedUnitUpdate](families/public-events.md#0x0849) | S→C | PublicEventObjectiveId | 15 | 14 | explicit (uint) |
| [0x084c ServerProfessionModifiers](families/tradeskills.md#0x084c) | S→C | Modifiers[] › TradeskillId | 32 | 64 | implicit default (TradeskillType) |
| [0x085d ServerTradeskillSigilResult](families/tradeskills.md#0x085d) | S→C | TradeskillSigilResult | 4 | 32 | explicit (TradeskillResult) |
| [0x094f ClientCastGuildBossToken](families/abilities-spells.md#0x094f) | C→S | Item2Id | 18 | 32 | implicit default (uint) |
| [0x0970 ServerAccountOperationResult](families/account.md#0x0970) | S→C | Operation | 32 | 64 | implicit default (AccountOperation) |
| [0x0970 ServerAccountOperationResult](families/account.md#0x0970) | S→C | Result | 32 | 64 | implicit default (AccountOperationResult) |
| [0x0978 ServerCreddOperationHistory](families/account.md#0x0978) | S→C | HistoryEntries[] › Operation | 32 | 64 | implicit default (AccountOperation) |

## Order differences

Adjacent fields that NexusForever's model reads or writes in the opposite order from the client (the widths only line up when swapped).

| Message | Dir | Client order | NF order |
|---|---|---|---|
| [0x0094 ClientAuctionCancel](families/marketplace.md#0x0094) | C→S | Item2Id (18), then AuctionId (64) | AuctionId (64), then Item2Id (18) |
| [0x0198 ServerP2PTradeUpdateMoney](families/trading.md#0x0198) | S→C | UnitId (32), then Credits (64) | Credits (64), then UnitId (32) |

## Structural differences

Wire sequences in compact form: numbers are field widths in bits, `[..]*` is a counted array, `if(..)` an optional block, `union(n cases)` a selector-dependent block. NexusForever fields are prefixed with their property name.

<a id="0x0092-s2c"></a>
### 0x0092 ServerLogoutUpdate (S→C)

Client layout: [Login & Realm](families/login-realm.md#0x0092) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ServerLogoutUpdate.cs`

Differences found by the alignment: 2 NF items without a client counterpart, 2 client items without an NF counterpart.

```
client: 32 1 32 32 bytes bytes
NF:     TimeTillLogout:32 CancelCamp:1 Xp:32 ElderPoints:32 Currencies:15 AccountCurrencies:19
```

- top level: NF has `Currencies: 15 bits` with no client counterpart
- top level: NF has `AccountCurrencies: 19 bits` with no client counterpart
- top level: client has a bytes with no NF counterpart
- top level: client has a bytes with no NF counterpart

<a id="0x00ba-s2c"></a>
### 0x00ba ServerBuybackItemUpdated (S→C)

Client layout: [Items](families/items.md#0x00ba) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ServerBuybackItemUpdated.cs`

Differences found by the alignment: 1 width differences, 1 NF items without a client counterpart, 3 client items without an NF counterpart.

```
client: 32 18 32 64 32 64 64 18 bytes bytes 64 64 4 4 32
NF:     UniqueId:32 ItemId:18 Quantity:32 Unk3:64 Unk4:32 Unk5:64 Unk6:64 Unk7:18 Unk8:bytes Unk9:bytes CurrencyAmount:2 [Type:4]* UnkE:32
```

- top level: `CurrencyAmount` client 64 bits, NF 2
- top level: NF has `array CurrencyTypeId` with no client counterpart
- top level: client has a 64-bit field with no NF counterpart
- top level: client has a 4-bit field with no NF counterpart
- top level: client has a 4-bit field with no NF counterpart

<a id="0x00bc-s2c"></a>
### 0x00bc ServerBuybackItems (S→C)

Client layout: [Items](families/items.md#0x00bc) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ServerBuybackItems.cs`

Differences found by the alignment: 1 width differences, 1 NF items without a client counterpart, 3 client items without an NF counterpart.

```
client: 32 [32 18 32 64 32 64 64 18 bytes bytes 64 64 4 4 32]*
NF:     BuybackItemsCount:32 [UniqueId:32 ItemId:18 Quantity:32 Unk3:64 Unk4:32 Unk5:64 Unk6:64 Unk7:18 Unk8:bytes Unk9:bytes CurrencyAmount:2 [Type:4]* UnkE:32]*
```

- BuybackItems[]: `CurrencyAmount` client 64 bits, NF 2
- BuybackItems[]: NF has `array CurrencyTypeId` with no client counterpart
- BuybackItems[]: client has a 64-bit field with no NF counterpart
- BuybackItems[]: client has a 4-bit field with no NF counterpart
- BuybackItems[]: client has a 4-bit field with no NF counterpart

<a id="0x00d3-s2c"></a>
### 0x00d3 ServerHideInstanceGameModeDialog (S→C)

Client layout: [Instances](families/instances.md#0x00d3) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Instance/ServerHideInstanceGameModeDialog.cs`

Differences found by the alignment: 1 client items without an NF counterpart.

```
client: 32
NF:     
```

- top level: client has a 32-bit field with no NF counterpart

<a id="0x00d6-s2c"></a>
### 0x00d6 ServerPublicEventEnd (S→C)

Client layout: [Public Events](families/public-events.md#0x00d6) · NexusForever: `Source/NexusForever.Network.World/Message/Model/PublicEvent/ServerPublicEventEnd.cs`

Differences found by the alignment: 3 NF items without a client counterpart, 3 client items without an NF counterpart.

```
client: 14 32 32 32 5 bytes 32 [14 32 5 bytes]* 32 [14 32 14 64 32 32 32 5 bytes]* 32 [15 32]* 32 32 bytes
NF:     PublicEventId:14 Reason:32 ElapsedTimeMs:32 GetBuffer:bytes ValuesCount:5 [Value:32]* TeamStatsCount:32 [TeamId:14 GetBuffer:bytes ValuesCount:5 [Value:32]*]* ParticipantStatsCount:32 [TeamId:14 UnitId:32 RealmId:14 Id:64 Class:32 Path:32 GetBuffer:bytes ValuesCount:5 [Value:32]*]* ObjectiveStatusCount:32 [ObjectiveId:15 Status:32]* RewardTier:32 RewardType:32 [Threshold:32]*
```

- top level: NF has `bytes Mask.GetBuffer()` with no client counterpart
- top level: client has a 32-bit field with no NF counterpart
- TeamStats[]: NF has `bytes Mask.GetBuffer()` with no client counterpart
- TeamStats[]: client has a 32-bit field with no NF counterpart
- ParticipantStats[]: NF has `bytes Mask.GetBuffer()` with no client counterpart
- ParticipantStats[]: client has a 32-bit field with no NF counterpart

<a id="0x010c-c2s"></a>
### 0x010c ClientGuildHolomarkUpdate (C→S)

Client layout: [Guilds](families/guilds.md#0x010c) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Guild/ClientGuildHolomarkUpdate.cs`

Differences found by the alignment: 3 NF items without a client counterpart, 1 client items without an NF counterpart.

```
client: [1]* 1
NF:     LeftHidden:1 RightHidden:1 BackHidden:1 DistanceNear:1
```

- top level: NF has `LeftHidden: 1 bits` with no client counterpart
- top level: NF has `RightHidden: 1 bits` with no client counterpart
- top level: NF has `BackHidden: 1 bits` with no client counterpart
- top level: client has an array with no NF counterpart

<a id="0x0111-s2c"></a>
### 0x0111 ServerItemAdd (S→C)

Client layout: [Items](families/items.md#0x0111) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ServerItemAdd.cs`

Differences found by the alignment: 8 client items without an NF counterpart, 7 width differences.

```
client: 64 64 18 9 32 32 32 64 32 64 32 32 8 32 32 32 [3 32 32]* 18 3 bytes 4 bytes 6 [14 64]* 32 6
NF:     Index:32 Unknown1:4 ItemId:32 Unknown3:32 Unknown4:32 Unknown5:17 Unknown6:32 CategoryIndex:32 Unknown8:32 Unknown9:64 UnknownA:32 ExtraCostType:3 Quantity:32 ItemOrCurrencyId:32 ExtraCostType:3 Quantity:32 ItemOrCurrencyId:32 Reason:6
```

- top level: client has a 64-bit field with no NF counterpart
- top level: client has a 64-bit field with no NF counterpart
- top level: `Index` client 18 bits, NF 32
- top level: `Unknown1` client 9 bits, NF 4
- top level: `Unknown5` client 64 bits, NF 17
- top level: client has a 64-bit field with no NF counterpart
- top level: `Unknown9` client 8 bits, NF 64
- top level: `ExtraCostType` client 32 bits, NF 3
- top level: client has an array with no NF counterpart
- top level: `ItemOrCurrencyId` client 18 bits, NF 32
- top level: client has a bytes with no NF counterpart
- top level: client has a 4-bit field with no NF counterpart
- ... 3 more

<a id="0x0112-s2c"></a>
### 0x0112 ServerPublicEventStart (S→C)

Client layout: [Public Events](families/public-events.md#0x0112) · NexusForever: `Source/NexusForever.Network.World/Message/Model/PublicEvent/ServerPublicEventStart.cs`

Differences found by the alignment: 5 client items without an NF counterpart, 3 width differences.

```
client: 14 14 32 1 32 [15 32 32 32 32 32 3 union(4 cases) 1 32 32 32 bytes 32 [14 17]*]* 32 bytes 32 bytes 14
NF:     PublicEventId:14 PublicEventTeamId:14 ElapsedTimeMs:32 Busy:1 ObjectivesCount:32 [ObjectiveId:15 ObjectiveId:15 Status:32 Busy:1 ElapsedTimeMs:32 NotificationMode:32 LocationsCount:32 [Location:32]* MapRegionsCount:32 [WorldSocketId:15 WorldLocation2Id:17]*]* LocationsCount:32 [Location:32]* RewardType:64 [Threshold:32]* WorldSocketId:14
```

- Objectives[]: client has a 32-bit field with no NF counterpart
- Objectives[]: client has a 32-bit field with no NF counterpart
- Objectives[]: client has a 32-bit field with no NF counterpart
- Objectives[]: `ObjectiveId` client 32 bits, NF 15
- Objectives[]: client has a 3-bit field with no NF counterpart
- Objectives[]: client has an union with no NF counterpart
- Objectives[] › MapRegions[]: `WorldSocketId` client 14 bits, NF 15
- top level: `RewardType` client 32 bits, NF 64

<a id="0x0130-s2c"></a>
### 0x0130 ServerPublicEventStatsUpdate (S→C)

Client layout: [Public Events](families/public-events.md#0x0130) · NexusForever: `Source/NexusForever.Network.World/Message/Model/PublicEvent/ServerPublicEventStatsUpdate.cs`

Differences found by the alignment: 2 NF items without a client counterpart, 2 client items without an NF counterpart.

```
client: 14 32 [14 32 5 bytes]* 32 [14 32 14 64 32 32 32 5 bytes]*
NF:     PublicEventId:14 TeamStatsCount:32 [TeamId:14 GetBuffer:bytes ValuesCount:5 [Value:32]*]* ParticipantStatsCount:32 [TeamId:14 UnitId:32 RealmId:14 Id:64 Class:32 Path:32 GetBuffer:bytes ValuesCount:5 [Value:32]*]*
```

- TeamStats[]: NF has `bytes Mask.GetBuffer()` with no client counterpart
- TeamStats[]: client has a 32-bit field with no NF counterpart
- ParticipantStats[]: NF has `bytes Mask.GetBuffer()` with no client counterpart
- ParticipantStats[]: client has a 32-bit field with no NF counterpart

<a id="0x0132-s2c"></a>
### 0x0132 ServerPublicEventObjectiveUpdate (S→C)

Client layout: [Public Events](families/public-events.md#0x0132) · NexusForever: `Source/NexusForever.Network.World/Message/Model/PublicEvent/ServerPublicEventObjectiveUpdate.cs`

Differences found by the alignment: 5 client items without an NF counterpart, 2 width differences.

```
client: 15 32 32 32 32 32 3 union(4 cases) 1 32 32 32 bytes 32 [14 17]*
NF:     ObjectiveId:15 ObjectiveId:15 Status:32 Busy:1 ElapsedTimeMs:32 NotificationMode:32 LocationsCount:32 [Location:32]* MapRegionsCount:32 [WorldSocketId:15 WorldLocation2Id:17]*
```

- top level: client has a 32-bit field with no NF counterpart
- top level: client has a 32-bit field with no NF counterpart
- top level: client has a 32-bit field with no NF counterpart
- top level: `ObjectiveId` client 32 bits, NF 15
- top level: client has a 3-bit field with no NF counterpart
- top level: client has an union with no NF counterpart
- MapRegions[]: `WorldSocketId` client 14 bits, NF 15

<a id="0x0134-s2c"></a>
### 0x0134 ServerPublicEventObjectiveStatusUpdate (S→C)

Client layout: [Public Events](families/public-events.md#0x0134) · NexusForever: `Source/NexusForever.Network.World/Message/Model/PublicEvent/ServerPublicEventObjectiveStatusUpdate.cs`

Differences found by the alignment: 5 client items without an NF counterpart, 1 width differences.

```
client: 15 32 32 32 32 32 3 union(4 cases)
NF:     ObjectiveId:15 ObjectiveId:15 Status:32
```

- top level: client has a 32-bit field with no NF counterpart
- top level: client has a 32-bit field with no NF counterpart
- top level: client has a 32-bit field with no NF counterpart
- top level: `ObjectiveId` client 32 bits, NF 15
- top level: client has a 3-bit field with no NF counterpart
- top level: client has an union with no NF counterpart

<a id="0x0154-s2c"></a>
### 0x0154 ServerInstanceResetFailed (S→C)

Client layout: [Instances](families/instances.md#0x0154) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Instance/ServerInstanceResetFailed.cs`

Differences found by the alignment: 1 client items without an NF counterpart.

```
client: 32
NF:     
```

- top level: client has a 32-bit field with no NF counterpart

<a id="0x0158-s2c"></a>
### 0x0158 ServerShowInstanceRestrictedDialog (S→C)

Client layout: [Instances](families/instances.md#0x0158) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Instance/ServerShowInstanceRestrictedDialog.cs`

Differences found by the alignment: 1 client items without an NF counterpart.

```
client: 32
NF:     
```

- top level: client has a 32-bit field with no NF counterpart

<a id="0x015a-c2s"></a>
### 0x015a ClientResurrectAccept (C→S)

Client layout: [Combat](families/combat.md#0x015a) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ClientResurrectAccept.cs`

Differences found by the alignment: 1 client items without an NF counterpart.

```
client: 32 7 32
NF:     UnitId:32 RezType:32
```

- top level: client has a 7-bit field with no NF counterpart

<a id="0x01b7-s2c"></a>
### 0x01b7 ServerChatFlag (S→C)

Client layout: [Chat](families/chat.md#0x01b7) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Chat/ServerChatFlag.cs`

Differences found by the alignment: 1 NF items without a client counterpart.

```
client: 14 64 32
NF:     ChatChannelId:14 ChatId:64 ChannelGuid:64 Flags:32
```

- top level: NF has `ChatId: 64 bits (implicit default)` with no client counterpart

<a id="0x01c0-s2c"></a>
### 0x01c0 ServerChatList (S→C)

Client layout: [Chat](families/chat.md#0x01c0) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Chat/ServerChatList.cs`

Differences found by the alignment: 1 client items without an NF counterpart.

```
client: 14 64 32 [wstring]* bytes 1
NF:     Type:14 ChannelId:64 NamesCount:32 [Name:wstring]* [Flag:32]*
```

- top level: client has a 1-bit field with no NF counterpart

<a id="0x01c3-c2s"></a>
### 0x01c3 ClientChat (C→S)

Client layout: [Chat](families/chat.md#0x01c3) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Chat/ClientChat.cs`

Differences found by the alignment: 3 client items without an NF counterpart.

```
client: 14 64 wstring 5 [4 16 16 union(12 cases)]* 16
NF:     ChatChannelId:14 ChatId:64 Message:wstring FormatCount:5 [<?>]* ChatMessageId:16
```

- format[]: client has a 4-bit field with no NF counterpart
- format[]: client has a 16-bit field with no NF counterpart
- format[]: client has a 16-bit field with no NF counterpart

<a id="0x01d4-c2s"></a>
### 0x01d4 ClientChatWhisper (C→S)

Client layout: [Chat](families/chat.md#0x01d4) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Chat/ClientChatWhisper.cs`

Differences found by the alignment: 3 client items without an NF counterpart.

```
client: wstring wstring wstring 5 [4 16 16 union(12 cases)]* 16 1
NF:     ToName:wstring ToRealmName:wstring Message:wstring FormatCount:5 [<?>]* ChatMessageId:16 IsAccountWhisper:1
```

- format[]: client has a 4-bit field with no NF counterpart
- format[]: client has a 16-bit field with no NF counterpart
- format[]: client has a 16-bit field with no NF counterpart

<a id="0x0247-s2c"></a>
### 0x0247 ServerCombatLog (S→C)

Client layout: [Combat](families/combat.md#0x0247) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ServerCombatLog.cs`

Differences found by the alignment: 1 width differences, 12 client items without an NF counterpart.

```
client: 6 union(36 cases)
NF:     Type:6 <ICombatLog?>
```

- case 5 (CombatLogReflect): `BTargetVulnerable` client 32 bits, NF 1
- case 11 (CombatLogDispel): client has a 32-bit field with no NF counterpart
- case 11 (CombatLogDispel): client has a 18-bit field with no NF counterpart
- case 11 (CombatLogDispel): client has a 32-bit field with no NF counterpart
- case 11 (CombatLogDispel): client has a 4-bit field with no NF counterpart
- case 15 (CombatLogTransference): client has a 32-bit field with no NF counterpart
- case 15 (CombatLogTransference): client has a 32-bit field with no NF counterpart
- case 15 (CombatLogTransference): client has a 18-bit field with no NF counterpart
- case 15 (CombatLogTransference): client has a 4-bit field with no NF counterpart
- case 35 (CombatLogHealingAbsorption): client has a 32-bit field with no NF counterpart
- case 35 (CombatLogHealingAbsorption): client has a 32-bit field with no NF counterpart
- case 35 (CombatLogHealingAbsorption): client has a 18-bit field with no NF counterpart
- ... 1 more

<a id="0x025e-s2c"></a>
### 0x025e ServerPlayerCreate (S→C)

Client layout: [Entities](families/entities.md#0x025e) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ServerPlayerCreate.cs`

Differences found by the alignment: 9 client items without an NF counterpart, 7 width differences.

```
client: 32 [64 64 18 9 32 32 32 64 32 64 32 32 8 32 32 32 [3 32 32]* 18 3 bytes 4 bytes 6 [14 64]* 32 6]* bytes 64 32 32 32 32 32 3 16 32 14 16 [14 32]* 32 [32 18 5 5]* 32 16 32 32 32 6 bytes bytes 32 1 32 32 [14 32]*
NF:     InventoryCount:32 [Index:32 Unknown1:4 ItemId:32 Unknown3:32 Unknown4:32 Unknown5:17 Unknown6:32 CategoryIndex:32 Unknown8:32 Unknown9:64 UnknownA:32 ExtraCostType:3 Quantity:32 ItemOrCurrencyId:32 ExtraCostType:3 Quantity:32 ItemOrCurrencyId:32 Reason:6]* [Money:bytes]* Xp:32 RestBonusXp:32 ItemProficiencies:32 ElderPoints:32 DailyElderPoints:32 SpecIndex:3 BonusPower:16 UnknownA0:32 FactionId:14 FactionReputationsCount:16 [FactionId:14 Value:32]* PetsCount:32 [Guid:32 SummoningSpell:18 ValidStances:5 Stance:5]* InputKeySet:32 UnknownBC:16 ActiveCostumeIndex:32 UnknownC4:32 UnknownC8:32 Known ...
```

- Inventory[]: client has a 64-bit field with no NF counterpart
- Inventory[]: client has a 64-bit field with no NF counterpart
- Inventory[]: `Index` client 18 bits, NF 32
- Inventory[]: `Unknown1` client 9 bits, NF 4
- Inventory[]: `Unknown5` client 64 bits, NF 17
- Inventory[]: client has a 64-bit field with no NF counterpart
- Inventory[]: `Unknown9` client 8 bits, NF 64
- Inventory[]: `ExtraCostType` client 32 bits, NF 3
- Inventory[]: client has an array with no NF counterpart
- Inventory[]: `ItemOrCurrencyId` client 18 bits, NF 32
- Inventory[]: client has a bytes with no NF counterpart
- Inventory[]: client has a 4-bit field with no NF counterpart
- ... 4 more

<a id="0x0262-s2c"></a>
### 0x0262 ServerEntityCreate (S→C)

Client layout: [Entities](families/entities.md#0x0262) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ServerEntityCreate.cs`

Differences found by the alignment: 4 kind differences, 3 width differences, 1 NF items without a client counterpart.

```
client: 32 6 union(37 cases) 8 5 [5 2 union(3 cases)]* 32 5 [5 union(30 cases)]* 8 [8 32 32]* 7 [7 15 14 32]* 9 [32 32 32 18 1 32 [32 8 8 16 4 8 [19 32 32 32 2 union(2 cases)]*]* 8 [32 8 32 32 32 32 32]* 8 [16 32 8 32 32 32 32 32]*]* 32 14 14 32 64 2 union(2 cases) 2 union(2 cases) 2 union(2 cases) 14 17 15
NF:     Guid:32 Type:6 <IEntityModel?> CreateFlags:8 StatsCount:5 [Stat:5 Type:2 switch(3 cases)]* Time:32 CommandsCount:5 [Command:5 <IEntityCommandModel?>]* PropertiesCount:8 [Property:8 BaseValue:32 Value:32]* VisibleItemsCount:7 [Slot:7 DisplayId:15 ColourSetId:14 DyeData:32]* SpellInitDataCount:9 [CasterUnitId:32 TargetUnitId:32 ServerSpellCastUniqueId:32 Spell4Id:18 BIgnoreCooldown:1 TargetInfoDataCount:32 [UnitId:32 Ndx:8 TargetFlags:8 InstanceCount:16 CombatResult:4 EffectInfoDataCount:8 [Spell4EffectId:19 EffectUniqueId:32 DelayTime:32 TimeRemaining:32 InfoType:2 if(RawDamage:32 RawScaledDama ...
```

- [] › case 3 (SetPositionKeysCommand): client array vs NF `unknown Positions.ForEach(writer.WriteVector3)`
- [] › case 4 (SetPositionPathCommand): client array vs NF `unknown Positions.ForEach(writer.WriteVector3)`
- [] › case 6 (SetPositionMultiSplineCommand): `Speed` client 16 bits, NF 32
- [] › case 12 (SetMoveKeysCommand): client bytes vs NF `unknown Moves.ForEach(writer.WritePackedVector3)`
- [] › case 15 (SetRotationKeysCommand): client array vs NF `unknown Rotations.ForEach(writer.WriteVector3)`
- case 9 (TaxiEntityModel): NF has `OwnerId: 32 bits (implicit default)` with no client counterpart
- case 34 (HousingHarvestPlugEntityModel): `PlugId` client 18 bits, NF 15
- case 35 (HousingPlantEntityModel): `PlugId` client 18 bits, NF 15

<a id="0x0358-s2c"></a>
### 0x0358 ServerDialogEnd (S→C)

Client layout: [Quests & Story](families/quests-story.md#0x0358) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ServerDialogEnd.cs`

Differences found by the alignment: 1 client items without an NF counterpart.

```
client: 32
NF:     
```

- top level: client has a 32-bit field with no NF counterpart

<a id="0x0359-s2c"></a>
### 0x0359 ServerQuestLuaEvent (S→C)

Client layout: [Quests & Story](families/quests-story.md#0x0359) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ServerQuestLuaEvent.cs`

Differences found by the alignment: 1 width differences, 1 kind differences.

```
client: 14 32 [32 union(6 cases)]*
NF:     LuaEventId:16 LuaEventsCount:32 [Type:32 <ILuaEventData?>]*
```

- top level: `LuaEventId` client 14 bits, NF 16
- [] › case 1 (LuaEventDataString): client string vs NF `wstring Text`

<a id="0x03d1-s2c"></a>
### 0x03d1 ServerFortuneCards (S→C)

Client layout: [Rewards](families/rewards.md#0x03d1) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Fortune/ServerFortuneCards.cs`

Differences found by the alignment: 1 NF items without a client counterpart, 3 client items without an NF counterpart.

```
client: 3 2 2 2 bytes [1]*
NF:     Operation:3 [Rarity:2]* [AccountItemId:?]* [CardFlipped:?]*
```

- top level: NF has `array Rarity` with no client counterpart
- top level: client has a 2-bit field with no NF counterpart
- top level: client has a 2-bit field with no NF counterpart
- top level: client has a 2-bit field with no NF counterpart

<a id="0x03db-s2c"></a>
### 0x03db ServerRealmInfo (S→C)

Client layout: [Login & Realm](families/login-realm.md#0x03db) · NexusForever: `Source/NexusForever.Network.Auth/Message/Model/ServerRealmInfo.cs`

Differences found by the alignment: 3 client items without an NF counterpart.

```
client: 32 16 32 16 16 bytes 32 wstring 32 2 21
NF:     Address:32 Port:16 SessionKey:bytes AccountId:32 RealmName:wstring Flags:32 Type:2 NoteTextId:21
```

- top level: client has a 32-bit field with no NF counterpart
- top level: client has a 16-bit field with no NF counterpart
- top level: client has a 16-bit field with no NF counterpart

<a id="0x03ee-c2s"></a>
### 0x03ee ClientGetRealmTransferDestinations (C→S)

Client layout: [Login & Realm](families/login-realm.md#0x03ee) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Pregame/ClientGetRealmTransferDestinations.cs`

Differences found by the alignment: 1 client items without an NF counterpart.

```
client: 1
NF:     
```

- top level: client has a 1-bit field with no NF counterpart

<a id="0x0453-c2s"></a>
### 0x0453 ClientGroupRequestJoinResponse (C→S)

Client layout: [Groups](families/groups.md#0x0453) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ClientGroupRequestJoinResponse.cs`

Differences found by the alignment: 1 client items without an NF counterpart.

```
client: 64 1 wstring 1
NF:     GroupId:64 AcceptedRequest:1 InviteeName:wstring
```

- top level: client has a 1-bit field with no NF counterpart

<a id="0x046f-s2c"></a>
### 0x046f ServerGuildBankInventoryAdd (S→C)

Client layout: [Guilds](families/guilds.md#0x046f) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Guild/ServerGuildBankInventoryAdd.cs`

Differences found by the alignment: 7 client items without an NF counterpart, 9 width differences.

```
client: 14 64 64 64 18 9 32 32 32 64 32 64 32 32 8 32 32 32 [3 32 32]* 18 3 bytes 4 bytes 6 [14 64]* 32
NF:     RealmId:14 Id:64 Index:32 Unknown1:4 ItemId:32 Unknown3:32 Unknown4:32 Unknown5:17 Unknown6:32 CategoryIndex:32 Unknown8:32 Unknown9:64 UnknownA:32 ExtraCostType:3 Quantity:32 ItemOrCurrencyId:32 ExtraCostType:3 Quantity:32 ItemOrCurrencyId:32 Reason:6
```

- top level: client has a 64-bit field with no NF counterpart
- top level: client has a 64-bit field with no NF counterpart
- top level: `Index` client 18 bits, NF 32
- top level: `Unknown1` client 9 bits, NF 4
- top level: `Unknown5` client 64 bits, NF 17
- top level: client has a 64-bit field with no NF counterpart
- top level: `Unknown9` client 8 bits, NF 64
- top level: `ExtraCostType` client 32 bits, NF 3
- top level: client has an array with no NF counterpart
- top level: `ItemOrCurrencyId` client 18 bits, NF 32
- top level: client has a bytes with no NF counterpart
- top level: `Quantity` client 4 bits, NF 32
- ... 4 more

<a id="0x047a-s2c"></a>
### 0x047a ServerGuildBankTabInventory (S→C)

Client layout: [Guilds](families/guilds.md#0x047a) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Guild/ServerGuildBankTabInventory.cs`

Differences found by the alignment: 8 client items without an NF counterpart, 9 width differences.

```
client: 14 64 9 32 [64 64 18 9 32 32 32 64 32 64 32 32 8 32 32 32 [3 32 32]* 18 3 bytes 4 bytes 6 [14 64]* 32]*
NF:     RealmId:14 Id:64 BankTabIndex:9 [Index:32 Unknown1:4 ItemId:32 Unknown3:32 Unknown4:32 Unknown5:17 Unknown6:32 CategoryIndex:32 Unknown8:32 Unknown9:64 UnknownA:32 ExtraCostType:3 Quantity:32 ItemOrCurrencyId:32 ExtraCostType:3 Quantity:32 ItemOrCurrencyId:32 Reason:6]*
```

- top level: client has a 32-bit field with no NF counterpart
- InventoryItems[]: client has a 64-bit field with no NF counterpart
- InventoryItems[]: client has a 64-bit field with no NF counterpart
- InventoryItems[]: `Index` client 18 bits, NF 32
- InventoryItems[]: `Unknown1` client 9 bits, NF 4
- InventoryItems[]: `Unknown5` client 64 bits, NF 17
- InventoryItems[]: client has a 64-bit field with no NF counterpart
- InventoryItems[]: `Unknown9` client 8 bits, NF 64
- InventoryItems[]: `ExtraCostType` client 32 bits, NF 3
- InventoryItems[]: client has an array with no NF counterpart
- InventoryItems[]: `ItemOrCurrencyId` client 18 bits, NF 32
- InventoryItems[]: client has a bytes with no NF counterpart
- ... 5 more

<a id="0x0487-s2c"></a>
### 0x0487 ServerGuildEventLogChange (S→C)

Client layout: [Guilds](families/guilds.md#0x0487) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Guild/ServerGuildEventLogChange.cs`

Differences found by the alignment: 6 NF items without a client counterpart, 1 client items without an NF counterpart.

```
client: 14 64 64 17 bytes 32
NF:     RealmId:14 Id:64 RealmId:14 Id:64 EventLogId:64 EventType:17 CharacterId:64 Item2Id:64 Amount:64 Unknown:64 DaysAgoOccured:32
```

- top level: NF has `RealmId: 14 bits` with no client counterpart
- top level: NF has `Id: 64 bits (implicit default)` with no client counterpart
- top level: NF has `CharacterId: 64 bits (implicit default)` with no client counterpart
- top level: NF has `Item2Id: 64 bits (implicit default)` with no client counterpart
- top level: NF has `Amount: 64 bits (implicit default)` with no client counterpart
- top level: NF has `Unknown: 64 bits (implicit default)` with no client counterpart
- top level: client has a bytes with no NF counterpart

<a id="0x0489-s2c"></a>
### 0x0489 ServerGuildEventLog (S→C)

Client layout: [Guilds](families/guilds.md#0x0489) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Guild/ServerGuildEventLog.cs`

Differences found by the alignment: 6 NF items without a client counterpart, 1 client items without an NF counterpart.

```
client: 14 64 1 32 [64 17 bytes 32]*
NF:     RealmId:14 Id:64 IsBankLog:1 LogEntryCount:32 [RealmId:14 Id:64 EventLogId:64 EventType:17 CharacterId:64 Item2Id:64 Amount:64 Unknown:64 DaysAgoOccured:32]*
```

- LogEntry[]: NF has `RealmId: 14 bits` with no client counterpart
- LogEntry[]: NF has `Id: 64 bits (implicit default)` with no client counterpart
- LogEntry[]: NF has `CharacterId: 64 bits (implicit default)` with no client counterpart
- LogEntry[]: NF has `Item2Id: 64 bits (implicit default)` with no client counterpart
- LogEntry[]: NF has `Amount: 64 bits (implicit default)` with no client counterpart
- LogEntry[]: NF has `Unknown: 64 bits (implicit default)` with no client counterpart
- LogEntry[]: client has a bytes with no NF counterpart

<a id="0x04e6-c2s"></a>
### 0x04e6 ClientHousingPlaceDecor (C→S)

Client layout: [Housing](families/housing.md#0x04e6) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Housing/ClientHousingPlaceDecor.cs`

Differences found by the alignment: 4 client items without an NF counterpart.

```
client: 14 64 64 32 3 32 32 32 32 32 32 32
NF:     RealmId:14 Id:64 DecorId:64 HousingDecorInfoId:32 Operation:3 PositionX:32 PositionY:32 PositionZ:32
```

- top level: client has a 32-bit field with no NF counterpart
- top level: client has a 32-bit field with no NF counterpart
- top level: client has a 32-bit field with no NF counterpart
- top level: client has a 32-bit field with no NF counterpart

<a id="0x04f5-c2s"></a>
### 0x04f5 ClientHousingCommunityDonate (C→S)

Client layout: [Housing](families/housing.md#0x04f5) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Housing/ClientHousingCommunityDonate.cs`

Differences found by the alignment: 7 client items without an NF counterpart.

```
client: 32 [14 64 64 32 32 32 32 32 32 32 32 32 32 32 32 32 32 32 64 14]*
NF:     Count:32 [RealmId:14 Id:64 DecorId:64 DecorType:32 Temp:32 RecordFlags:32 HookIndex:32 PlotIndex:32 Scale:32 DecorInfoId:32 ActivePropUnitId:32 ParentDecorId:64 ColourShiftId:14]*
```

- decor[]: client has a 32-bit field with no NF counterpart
- decor[]: client has a 32-bit field with no NF counterpart
- decor[]: client has a 32-bit field with no NF counterpart
- decor[]: client has a 32-bit field with no NF counterpart
- decor[]: client has a 32-bit field with no NF counterpart
- decor[]: client has a 32-bit field with no NF counterpart
- decor[]: client has a 32-bit field with no NF counterpart

<a id="0x050b-c2s"></a>
### 0x050b ClientHousingDecorUpdate (C→S)

Client layout: [Housing](families/housing.md#0x050b) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Housing/ClientHousingDecorUpdate.cs`

Differences found by the alignment: 7 client items without an NF counterpart.

```
client: 3 32 [14 64 64 32 32 32 32 32 32 32 32 32 32 32 32 32 32 32 64 14]* [1]*
NF:     Operation:3 Count:32 [RealmId:14 Id:64 DecorId:64 DecorType:32 Temp:32 RecordFlags:32 HookIndex:32 PlotIndex:32 Scale:32 DecorInfoId:32 ActivePropUnitId:32 ParentDecorId:64 ColourShiftId:14]* [UseServiceToken:1]*
```

- decorUpdate[]: client has a 32-bit field with no NF counterpart
- decorUpdate[]: client has a 32-bit field with no NF counterpart
- decorUpdate[]: client has a 32-bit field with no NF counterpart
- decorUpdate[]: client has a 32-bit field with no NF counterpart
- decorUpdate[]: client has a 32-bit field with no NF counterpart
- decorUpdate[]: client has a 32-bit field with no NF counterpart
- decorUpdate[]: client has a 32-bit field with no NF counterpart

<a id="0x0553-s2c"></a>
### 0x0553 ServerInspectPlayerResponse (S→C)

Client layout: [Options & UI](families/options-ui.md#0x0553) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Utility/ServerInspectPlayerResponse.cs`

Differences found by the alignment: 8 client items without an NF counterpart, 7 width differences.

```
client: 32 5 [64 64 18 9 32 32 32 64 32 64 32 32 8 32 32 32 [3 32 32]* 18 3 bytes 4 bytes 6 [14 64]* 32]*
NF:     UnitId:32 ItemsCount:5 [Index:32 Unknown1:4 ItemId:32 Unknown3:32 Unknown4:32 Unknown5:17 Unknown6:32 CategoryIndex:32 Unknown8:32 Unknown9:64 UnknownA:32 ExtraCostType:3 Quantity:32 ItemOrCurrencyId:32 ExtraCostType:3 Quantity:32 ItemOrCurrencyId:32]*
```

- Items[]: client has a 64-bit field with no NF counterpart
- Items[]: client has a 64-bit field with no NF counterpart
- Items[]: `Index` client 18 bits, NF 32
- Items[]: `Unknown1` client 9 bits, NF 4
- Items[]: `Unknown5` client 64 bits, NF 17
- Items[]: client has a 64-bit field with no NF counterpart
- Items[]: `Unknown9` client 8 bits, NF 64
- Items[]: `ExtraCostType` client 32 bits, NF 3
- Items[]: client has an array with no NF counterpart
- Items[]: `ItemOrCurrencyId` client 18 bits, NF 32
- Items[]: client has a bytes with no NF counterpart
- Items[]: client has a 4-bit field with no NF counterpart
- ... 3 more

<a id="0x0568-s2c"></a>
### 0x0568 ServerItemSwap (S→C)

Client layout: [Items](families/items.md#0x0568) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ServerItemSwap.cs`

Differences found by the alignment: 4 NF items without a client counterpart, 1 client items without an NF counterpart.

```
client: [64 64]*
NF:     Guid:64 DragDrop:64 Guid:64 DragDrop:64
```

- top level: NF has `Guid: 64 bits (implicit default)` with no client counterpart
- top level: NF has `DragDrop: 64 bits (implicit default)` with no client counterpart
- top level: NF has `Guid: 64 bits (implicit default)` with no client counterpart
- top level: NF has `DragDrop: 64 bits (implicit default)` with no client counterpart
- top level: client has an array with no NF counterpart

<a id="0x058f-c2s"></a>
### 0x058f ClientHelloRealm (C→S)

Client layout: [Login & Realm](families/login-realm.md#0x058f) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Pregame/ClientHelloRealm.cs`

Differences found by the alignment: 3 client items without an NF counterpart.

```
client: 32 32 16 16 bytes 64 wstring 32
NF:     AccountId:32 SessionKey:bytes Unused:64 AccountString:wstring Always3:32
```

- top level: client has a 32-bit field with no NF counterpart
- top level: client has a 16-bit field with no NF counterpart
- top level: client has a 16-bit field with no NF counterpart

<a id="0x0598-s2c"></a>
### 0x0598 ServerPlayerInfoBasicResponse (S→C)

Client layout: [Social & Info](families/social-info.md#0x0598) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Info/ServerPlayerInfoBasicResponse.cs`

Differences found by the alignment: 1 NF items without a client counterpart, 2 client items without an NF counterpart.

```
client: 3 14 64 16 bytes 14
NF:     ResultCode:3 RealmId:14 Id:64 Name:wstring_z Faction:14
```

- top level: NF has `wstring_z Name` with no client counterpart
- top level: client has a 16-bit field with no NF counterpart
- top level: client has a bytes with no NF counterpart

<a id="0x0599-s2c"></a>
### 0x0599 ServerPlayerInfoFullResponse (S→C)

Client layout: [Social & Info](families/social-info.md#0x0599) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Info/ServerPlayerInfoFullResponse.cs`

Differences found by the alignment: 1 NF items without a client counterpart, 2 client items without an NF counterpart.

```
client: 3 14 64 16 bytes 14 1 3 14 32 1 32
NF:     ResultCode:3 RealmId:14 Id:64 Name:wstring_z Faction:14 IsClassPathSet:1 Path:3 Class:14 Level:32 IsLastLoggedOnInDaysSet:1 LastLoggedInDays:32
```

- top level: NF has `wstring_z Name` with no client counterpart
- top level: client has a 16-bit field with no NF counterpart
- top level: client has a bytes with no NF counterpart

<a id="0x05e3-s2c"></a>
### 0x05e3 ServerMatchingQueueStatus (S→C)

Client layout: [Login & Realm](families/login-realm.md#0x05e3) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ServerMatchingStatus.cs`

Differences found by the alignment: 1 NF items without a client counterpart, 1 client items without an NF counterpart.

```
client: 4 5 5 [1]*
NF:     Status:4 JoinedMatchType:5 ReadyMatchType:5 GetBuffer:bytes
```

- top level: NF has `bytes QueuesJoined.GetBuffer()` with no client counterpart
- top level: client has an array with no NF counterpart

<a id="0x05e5-s2c"></a>
### 0x05e5 ServerMatchingMatchPvpPoolUpdated (S→C)

Client layout: [Matching & PvP](families/matching-pvp.md#0x05e5) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ServerMatchingMatchPvpPoolUpdated.cs`

Differences found by the alignment: 2 NF items without a client counterpart, 1 client items without an NF counterpart.

```
client: bytes
NF:     LivesRemainingTeam1:32 LivesRemainingTeam2:32
```

- top level: NF has `LivesRemainingTeam1: 32 bits (implicit default)` with no client counterpart
- top level: NF has `LivesRemainingTeam2: 32 bits (implicit default)` with no client counterpart
- top level: client has a bytes with no NF counterpart

<a id="0x05e9-s2c"></a>
### 0x05e9 ServerMatchingMatchPvpFinished (S→C)

Client layout: [Matching & PvP](families/matching-pvp.md#0x05e9) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ServerMatchingMatchPvpFinished.cs`

Differences found by the alignment: 2 NF items without a client counterpart, 1 client items without an NF counterpart.

```
client: 2 3 bytes
NF:     Winner:2 Reason:3 RatingChangeTeam1:32 RatingChangeTeam2:32
```

- top level: NF has `RatingChangeTeam1: 32 bits (implicit default)` with no client counterpart
- top level: NF has `RatingChangeTeam2: 32 bits (implicit default)` with no client counterpart
- top level: client has a bytes with no NF counterpart

<a id="0x05ee-s2c"></a>
### 0x05ee ServerMatchingPvpTeamInfoUpdate (S→C)

Client layout: [Matching & PvP](families/matching-pvp.md#0x05ee) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ServerMatchingPvpTeamInfoUpdate.cs`

Differences found by the alignment: 4 NF items without a client counterpart, 2 client items without an NF counterpart.

```
client: [wstring]* bytes
NF:     Team1Name:wstring Team2Name:wstring Team1Rating:32 Team2Rating:32
```

- top level: NF has `wstring Team1Name` with no client counterpart
- top level: NF has `wstring Team2Name` with no client counterpart
- top level: NF has `Team1Rating: 32 bits (implicit default)` with no client counterpart
- top level: NF has `Team2Rating: 32 bits (implicit default)` with no client counterpart
- top level: client has an array with no NF counterpart
- top level: client has a bytes with no NF counterpart

<a id="0x0638-s2c"></a>
### 0x0638 ServerEntityCommand (S→C)

Client layout: [Entities](families/entities.md#0x0638) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ServerEntityCommand.cs`

Differences found by the alignment: 4 kind differences, 1 width differences.

```
client: 32 32 1 1 5 [5 union(30 cases)]*
NF:     Guid:32 Time:32 TimeReset:1 ServerControlled:1 CommandsCount:5 [Command:5 <IEntityCommandModel?>]*
```

- [] › case 3 (SetPositionKeysCommand): client array vs NF `unknown Positions.ForEach(writer.WriteVector3)`
- [] › case 4 (SetPositionPathCommand): client array vs NF `unknown Positions.ForEach(writer.WriteVector3)`
- [] › case 6 (SetPositionMultiSplineCommand): `Speed` client 16 bits, NF 32
- [] › case 12 (SetMoveKeysCommand): client bytes vs NF `unknown Moves.ForEach(writer.WritePackedVector3)`
- [] › case 15 (SetRotationKeysCommand): client array vs NF `unknown Rotations.ForEach(writer.WriteVector3)`

<a id="0x06b9-s2c"></a>
### 0x06b9 ServerPathExplorerScavengerHuntClueAddUnitList (S→C)

Client layout: [Paths](families/paths.md#0x06b9) · NexusForever: `Source/NexusForever.Network.World/Message/Model/PlayerPath/ServerPathExplorerScavengerHuntClueAddUnitList.cs`

Differences found by the alignment: 1 client items without an NF counterpart.

```
client: 14 32 bytes
NF:     PathExplorerScavengerClueId:14 [UnitIdList:?]*
```

- top level: client has a 32-bit field with no NF counterpart

<a id="0x06f6-s2c"></a>
### 0x06f6 ServerPublicEventBombStatus (S→C)

Client layout: [Public Events](families/public-events.md#0x06f6) · NexusForever: `Source/NexusForever.Network.World/Message/Model/PublicEvent/ServerPublicEventBombStatus.cs`

Differences found by the alignment: 1 client items without an NF counterpart.

```
client: 14 32 32
NF:     CarrierUnitId:32 TimeInMs:32
```

- top level: client has a 14-bit field with no NF counterpart

<a id="0x0738-s2c"></a>
### 0x0738 ServerGenericFloaterComplex (S→C)

Client layout: [Quests & Story](families/quests-story.md#0x0738) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Story/ServerGenericFloaterComplex.cs`

Differences found by the alignment: 1 width differences, 2 client items without an NF counterpart, 2 NF items without a client counterpart.

```
client: 32 32 8 [3 union(6 cases) 32 string]*
NF:     LocalisedTextId:32 RandomTextLineId:32 MessagesCount:8 [MsgId:32 RandomTextLineId:32 ActorsCount:8 [Type:3 TokenReplacementValue:32 TokenName:string]*]*
```

- Messages[]: `MsgId` client 3 bits, NF 32
- Messages[]: client has an union with no NF counterpart
- Messages[]: NF has `ActorsCount: 8 bits` with no client counterpart
- Messages[]: NF has `array Actors` with no client counterpart
- Messages[]: client has a string with no NF counterpart

<a id="0x073a-s2c"></a>
### 0x073a ServerStoryTextCommunicator (S→C)

Client layout: [Quests & Story](families/quests-story.md#0x073a) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Story/ServerStoryTextCommunicator.cs`

Differences found by the alignment: 1 client items without an NF counterpart.

```
client: 32 32 8 [3 union(6 cases) 32 string]* 18 32 2 2 3
NF:     MsgId:32 RandomTextLineId:32 ActorsCount:8 [Type:3 TokenReplacementValue:32 TokenName:string]* Creature2Id:18 DurationMs:32 PortraitPlacement:2 Overlay:2 Background:3
```

- Actors[]: client has an union with no NF counterpart

<a id="0x0753-s2c"></a>
### 0x0753 ServerStoryTextUnit (S→C)

Client layout: [Quests & Story](families/quests-story.md#0x0753) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Story/ServerStoryTextUnit.cs`

Differences found by the alignment: 1 client items without an NF counterpart.

```
client: 32 32 8 [3 union(6 cases) 32 string]* 32 1 1 32
NF:     MsgId:32 RandomTextLineId:32 ActorsCount:8 [Type:3 TokenReplacementValue:32 TokenName:string]* UnitId:32 IsEmote:1 IsTextBubble:1 TextBubbleRange:32
```

- Actors[]: client has an union with no NF counterpart

<a id="0x075a-s2c"></a>
### 0x075a ServerStoryPanelShow (S→C)

Client layout: [Quests & Story](families/quests-story.md#0x075a) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Story/ServerStoryPanelShow.cs`

Differences found by the alignment: 1 client items without an NF counterpart.

```
client: 32 32 8 [3 union(6 cases) 32 string]*
NF:     MsgId:32 RandomTextLineId:32 ActorsCount:8 [Type:3 TokenReplacementValue:32 TokenName:string]*
```

- Actors[]: client has an union with no NF counterpart

<a id="0x075b-s2c"></a>
### 0x075b ServerStoryPanelCustomShow (S→C)

Client layout: [Quests & Story](families/quests-story.md#0x075b) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Story/ServerStoryPanelCustomShow.cs`

Differences found by the alignment: 1 client items without an NF counterpart.

```
client: 32 32 8 [3 union(6 cases) 32 string]* 32 32 32 32
NF:     MsgId:32 RandomTextLineId:32 ActorsCount:8 [Type:3 TokenReplacementValue:32 TokenName:string]* SoundContextEventId:32 StoryPanelType:32 DurationMS:32 StoryPanelStyle:32
```

- Actors[]: client has an union with no NF counterpart

<a id="0x075c-s2c"></a>
### 0x075c ServerStoryTextUnitYell (S→C)

Client layout: [Quests & Story](families/quests-story.md#0x075c) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Story/ServerStoryTextUnitYell.cs`

Differences found by the alignment: 1 client items without an NF counterpart.

```
client: 32 32 8 [3 union(6 cases) 32 string]* 32 18 32
NF:     MsgId:32 RandomTextLineId:32 ActorsCount:8 [Type:3 TokenReplacementValue:32 TokenName:string]* UnitId:32 Creature2Id:18 TextBubbleRange:32
```

- Actors[]: client has an union with no NF counterpart

<a id="0x0768-s2c"></a>
### 0x0768 ServerRecruitmentGuildDemands (S→C)

Client layout: [Guilds](families/guilds.md#0x0768) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Guild/ServerRecruitmentGuildDemands.cs`

Differences found by the alignment: 12 NF items without a client counterpart, 1 client items without an NF counterpart.

```
client: 14 64 bytes
NF:     RealmId:14 Id:64 WarriorAssault:8 WarriorSupport:8 EngineerAssault:8 EngineerSupport:8 EsperAssault:8 EsperSupport:8 MedicAssault:8 MedicSupport:8 StalkedAssault:8 StalkerSupport:8 SpellslingerAssault:8 SpellslingerSupport:8
```

- top level: NF has `WarriorAssault: 8 bits` with no client counterpart
- top level: NF has `WarriorSupport: 8 bits` with no client counterpart
- top level: NF has `EngineerAssault: 8 bits` with no client counterpart
- top level: NF has `EngineerSupport: 8 bits` with no client counterpart
- top level: NF has `EsperAssault: 8 bits` with no client counterpart
- top level: NF has `EsperSupport: 8 bits` with no client counterpart
- top level: NF has `MedicAssault: 8 bits` with no client counterpart
- top level: NF has `MedicSupport: 8 bits` with no client counterpart
- top level: NF has `StalkedAssault: 8 bits` with no client counterpart
- top level: NF has `StalkerSupport: 8 bits` with no client counterpart
- top level: NF has `SpellslingerAssault: 8 bits` with no client counterpart
- top level: NF has `SpellslingerSupport: 8 bits` with no client counterpart
- ... 1 more

<a id="0x076a-s2c"></a>
### 0x076a ServerRecruitmentGuildDetails (S→C)

Client layout: [Guilds](families/guilds.md#0x076a) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Guild/ServerRecruitmentGuildDetails.cs`

Differences found by the alignment: 12 NF items without a client counterpart, 1 client items without an NF counterpart.

```
client: 14 64 wstring 32 1 32 bytes
NF:     RealmId:14 Id:64 Description:wstring GuildCreationDaysAgo:32 HasTax:1 RecruitmentMinimumLevel:32 WarriorAssault:8 WarriorSupport:8 EngineerAssault:8 EngineerSupport:8 EsperAssault:8 EsperSupport:8 MedicAssault:8 MedicSupport:8 StalkedAssault:8 StalkerSupport:8 SpellslingerAssault:8 SpellslingerSupport:8
```

- top level: NF has `WarriorAssault: 8 bits` with no client counterpart
- top level: NF has `WarriorSupport: 8 bits` with no client counterpart
- top level: NF has `EngineerAssault: 8 bits` with no client counterpart
- top level: NF has `EngineerSupport: 8 bits` with no client counterpart
- top level: NF has `EsperAssault: 8 bits` with no client counterpart
- top level: NF has `EsperSupport: 8 bits` with no client counterpart
- top level: NF has `MedicAssault: 8 bits` with no client counterpart
- top level: NF has `MedicSupport: 8 bits` with no client counterpart
- top level: NF has `StalkedAssault: 8 bits` with no client counterpart
- top level: NF has `StalkerSupport: 8 bits` with no client counterpart
- top level: NF has `SpellslingerAssault: 8 bits` with no client counterpart
- top level: NF has `SpellslingerSupport: 8 bits` with no client counterpart
- ... 1 more

<a id="0x07a1-s2c"></a>
### 0x07a1 ServerNewRealm (S→C)

Client layout: [Login & Realm](families/login-realm.md#0x07a1) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Pregame/ServerNewRealm.cs`

Differences found by the alignment: 3 client items without an NF counterpart.

```
client: 32 32 16 16 bytes 32 16 1 wstring 32 2 21
NF:     Unused:32 SessionKey:bytes Address:32 Port:16 Unused2:1 RealmName:wstring Flags:32 Type:2 NoteTextId:21
```

- top level: client has a 32-bit field with no NF counterpart
- top level: client has a 16-bit field with no NF counterpart
- top level: client has a 16-bit field with no NF counterpart

<a id="0x07cd-s2c"></a>
### 0x07cd ServerRewardTrackAdd (S→C)

Client layout: [Rewards](families/rewards.md#0x07cd) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Reward/ServerRewardTrackAdd.cs`

Differences found by the alignment: 1 NF items without a client counterpart, 1 client items without an NF counterpart.

```
client: 14 32 32 32 32 bytes 1
NF:     RewardTrackId:14 RewardPointsEarned:32 GetBuffer:bytes RewardTrackRewardsIdsCount:32 Unlocked:32 [RewardId:32]* IsActive:1
```

- top level: NF has `bytes ClaimedRewards.GetBuffer()` with no client counterpart
- top level: client has a 32-bit field with no NF counterpart

<a id="0x07d3-s2c"></a>
### 0x07d3 ServerRewardTracksReload (S→C)

Client layout: [Rewards](families/rewards.md#0x07d3) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Reward/ServerRewardTracksReload.cs`

Differences found by the alignment: 1 NF items without a client counterpart, 1 client items without an NF counterpart.

```
client: 32 [14 32 32 32 32 bytes 1]*
NF:     RewardsTracksCount:32 [RewardTrackId:14 RewardPointsEarned:32 GetBuffer:bytes RewardTrackRewardsIdsCount:32 Unlocked:32 [RewardId:32]* IsActive:1]*
```

- RewardsTracks[]: NF has `bytes ClaimedRewards.GetBuffer()` with no client counterpart
- RewardsTracks[]: client has a 32-bit field with no NF counterpart

<a id="0x07d5-s2c"></a>
### 0x07d5 ServerRewardTrackUpdate (S→C)

Client layout: [Rewards](families/rewards.md#0x07d5) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Reward/ServerRewardTrackUpdate.cs`

Differences found by the alignment: 1 NF items without a client counterpart, 1 client items without an NF counterpart.

```
client: 14 32 32 32 1
NF:     RewardTrackId:14 RewardPointsEarned:32 GetBuffer:bytes Unlocked:32 IsActive:1
```

- top level: NF has `bytes ClaimedRewards.GetBuffer()` with no client counterpart
- top level: client has a 32-bit field with no NF counterpart

<a id="0x082a-c2s"></a>
### 0x082a ClientStorefrontPurchaseCharacter (C→S)

Client layout: [Storefront](families/storefront.md#0x082a) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ClientStorefrontPurchaseCharacter.cs`

Differences found by the alignment: 3 width differences, 1 client items without an NF counterpart.

```
client: 32 5 32 14 32 14 64 32
NF:     OfferId:20 Unknown1:5 CurrencyId:14 Unknown3:20 RealmId:14 Id:64 Unknown6:20
```

- top level: `OfferId` client 32 bits, NF 20
- top level: client has a 32-bit field with no NF counterpart
- top level: `Unknown3` client 32 bits, NF 20
- top level: `Unknown6` client 32 bits, NF 20

<a id="0x0851-c2s"></a>
### 0x0851 ClientCraftingCraftItem (C→S)

Client layout: [Tradeskills](families/tradeskills.md#0x0851) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Crafting/ClientCraftingCraftItem.cs`

Differences found by the alignment: 1 client items without an NF counterpart.

```
client: 32 32 32 32 18
NF:     ClientSpellcastUniqueId:32 CraftingStationUnitId:32 TradeskillSchematic2Id:32 SchematicCount:18
```

- top level: client has a 32-bit field with no NF counterpart

<a id="0x0852-c2s"></a>
### 0x0852 ClientCraftingCraftItemAutoCraft (C→S)

Client layout: [Tradeskills](families/tradeskills.md#0x0852) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Crafting/ClientCraftingCraftItemAutoCraft.cs`

Differences found by the alignment: 1 NF items without a client counterpart.

```
client: 32 32 32 32
NF:     ClientSpellcastUniqueId:32 CraftingStationUnitId:32 TradeskillSchematic2Id:32 SchematicCount:32 CatalystItem2Id:18
```

- top level: NF has `CatalystItem2Id: 18 bits` with no client counterpart

<a id="0x08b7-s2c"></a>
### 0x08b7 ServerPathSettlerHubUpdate (S→C)

Client layout: [Paths](families/paths.md#0x08b7) · NexusForever: `Source/NexusForever.Network.World/Message/Model/PlayerPath/ServerPathSettlerHubUpdate.cs`

Differences found by the alignment: 3 NF items without a client counterpart, 1 client items without an NF counterpart.

```
client: 14 bytes
NF:     PathSettlerHubId:14 AvenueEconomyValue:32 AvenueSecurityValue:32 AvenueQualityOfLifeValue:32
```

- top level: NF has `AvenueEconomyValue: 32 bits (implicit default)` with no client counterpart
- top level: NF has `AvenueSecurityValue: 32 bits (implicit default)` with no client counterpart
- top level: NF has `AvenueQualityOfLifeValue: 32 bits (implicit default)` with no client counterpart
- top level: client has a bytes with no NF counterpart

<a id="0x08bb-s2c"></a>
### 0x08bb ServerPublicEventUnitAdd (S→C)

Client layout: [Public Events](families/public-events.md#0x08bb) · NexusForever: `Source/NexusForever.Network.World/Message/Model/PublicEvent/ServerPublicEventUnitAdd.cs`

Differences found by the alignment: 1 client items without an NF counterpart.

```
client: 32 32 [32 3]*
NF:     UnitId:32 [ObjectId:32 Operation:3]*
```

- top level: client has a 32-bit field with no NF counterpart

<a id="0x090b-s2c"></a>
### 0x090b ServerVendorItemsUpdated (S→C)

Client layout: [Items](families/items.md#0x090b) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ServerVendorItemsUpdated.cs`

Differences found by the alignment: 6 NF items without a client counterpart, 1 client items without an NF counterpart.

```
client: 32 32 [32 32]* 32 [32 4 32 32 32 17 32 32 32 64 32 [3 32 32]*]* 32 32 1 1 1
NF:     Guid:32 CategoriesCount:32 [Index:32 LocalisedTextId:32]* ItemsCount:32 [Index:32 Unknown1:4 ItemId:32 Unknown3:32 Unknown4:32 Unknown5:17 Unknown6:32 CategoryIndex:32 Unknown8:32 Unknown9:64 UnknownA:32 ExtraCostType:3 Quantity:32 ItemOrCurrencyId:32 ExtraCostType:3 Quantity:32 ItemOrCurrencyId:32]* SellPriceMultiplier:32 BuyPriceMultiplier:32 Unknown2:1 Unknown3:1 Unknown4:1
```

- Items[]: NF has `UnknownA: 32 bits (implicit default)` with no client counterpart
- Items[]: NF has `ExtraCostType: 3 bits` with no client counterpart
- Items[]: NF has `Quantity: 32 bits (implicit default)` with no client counterpart
- Items[]: NF has `ItemOrCurrencyId: 32 bits (implicit default)` with no client counterpart
- Items[]: NF has `ExtraCostType: 3 bits` with no client counterpart
- Items[]: NF has `Quantity: 32 bits (implicit default)` with no client counterpart
- Items[]: client has an array with no NF counterpart

<a id="0x092c-s2c"></a>
### 0x092c ServerPremiumRewards (S→C)

Client layout: [Rewards](families/rewards.md#0x092c) · NexusForever: `Source/NexusForever.Network.World/Message/Model/Reward/ServerPremiumRewards.cs`

Differences found by the alignment: 2 client items without an NF counterpart.

```
client: 8 [6 32 2 union(3 cases) 8 [4 32 2 union(3 cases)]*]*
NF:     PropertiesCount:8 [RewardPropertyId:6 Data:32 ModifierType:2 switch(3 cases) OwnerMultipliersCount:8 [OwnerType:4 OwnerId:32 ModifierType:2 switch(3 cases)]*]*
```

- Properties[] › case 0: client has a 32-bit field with no NF counterpart
- Properties[] › OwnerMultipliers[] › case 0: client has a 32-bit field with no NF counterpart

<a id="0x0935-s2c"></a>
### 0x0935 ServerEntityStatUpdateFloat (S→C)

Client layout: [Entities](families/entities.md#0x0935) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ServerEntityStatUpdateFloat.cs`

Differences found by the alignment: 1 NF items without a client counterpart, 1 client items without an NF counterpart.

```
client: 32 5 32
NF:     UnitId:32 Stat:5 switch(2 cases)
```

- top level: NF has `switch Type` with no client counterpart
- top level: client has a 32-bit field with no NF counterpart

<a id="0x0954-s2c"></a>
### 0x0954 ServerWarPartyMatchResults (S→C)

Client layout: [Matching & PvP](families/matching-pvp.md#0x0954) · NexusForever: `Source/NexusForever.Network.World/Message/Model/MatchingGame/ServerWarPartyMatchResults.cs`

Differences found by the alignment: 4 NF items without a client counterpart, 1 client items without an NF counterpart.

```
client: [32 32 32 32]*
NF:     Rating:32 RepairCost:32 DestroyedPlugs:32 WarCoinsEarned:32
```

- top level: NF has `Rating: 32 bits (implicit default)` with no client counterpart
- top level: NF has `RepairCost: 32 bits (implicit default)` with no client counterpart
- top level: NF has `DestroyedPlugs: 32 bits (implicit default)` with no client counterpart
- top level: NF has `WarCoinsEarned: 32 bits (implicit default)` with no client counterpart
- top level: client has an array with no NF counterpart

<a id="0x0967-s2c"></a>
### 0x0967 ServerAccountCurrencyGrant (S→C)

Client layout: [Account](families/account.md#0x0967) · NexusForever: `Source/NexusForever.Network.World/Message/Model/AccountInventory/ServerAccountCurrencyGrant.cs`

Differences found by the alignment: 1 NF items without a client counterpart.

```
client: 5 64 64 64
NF:     Type:5 Amount:64 NewAmount:64 SignatureBonusAmount:64 EssenceBonusAmount:64
```

- top level: NF has `Amount: 64 bits (implicit default)` with no client counterpart

<a id="0x098b-s2c"></a>
### 0x098b ServerStoreOffers (S→C)

Client layout: [Storefront](families/storefront.md#0x098b) · NexusForever: `Source/NexusForever.Network.World/Message/Model/ServerStoreOffers.cs`

Differences found by the alignment: 3 NF items without a client counterpart, 2 client items without an NF counterpart.

```
client: 32 [32 32 wstring wstring 14 32 [32 wstring wstring bytes 32 64 8 32 [5 32 2 32 64 64]* 32 [32 union(3 cases) 32]*]* 32 bytes bytes]*
NF:     OfferGroupsCount:32 [Id:32 DisplayFlags:32 Name:wstring Description:wstring DisplayInfoOverride:14 OffersCount:32 [Id:32 Name:wstring Description:wstring PricePremium:32 PriceAlternative:32 DisplayFlags:32 Unknown6:64 Unknown7:8 CurrencyDataCount:32 [CurrencyId:5 Price:32 DiscountType:2 DiscountValue:32 DiscountTimeRemaining:64 TimeSinceExpiry:64]* ItemDataCount:32 [Type:32 switch(3 cases)]*]* CategoriesCount:32 [Id:32]* [Index:32]*]*
```

- OfferGroups[] › Offers[]: NF has `PricePremium: 32 bits (implicit default)` with no client counterpart
- OfferGroups[] › Offers[]: NF has `PriceAlternative: 32 bits (implicit default)` with no client counterpart
- OfferGroups[] › Offers[]: client has a bytes with no NF counterpart
- OfferGroups[] › Offers[] › ItemData[] › case 0: NF has `Amount: 32 bits (implicit default)` with no client counterpart
- OfferGroups[] › Offers[] › ItemData[]: client has a 32-bit field with no NF counterpart

## NexusForever models the generator could not fully read

These NexusForever models use constructs the generator does not interpret (custom writers, interface dispatch it could not resolve, computed values). No comparison is made; compare by hand against the client layout.

- [0x0096 ClientGameCommand](families/abilities-spells.md#0x0096) (C→S), `Source/NexusForever.Network.World/Message/Model/Spell/ClientGameCommand.cs`
- [0x009b ClientMoveToCast](families/abilities-spells.md#0x009b) (C→S), `Source/NexusForever.Network.World/Message/Model/Spell/ClientMoveToCast.cs`
- [0x009d ClientCastObjectiveAbility](families/abilities-spells.md#0x009d) (C→S), `Source/NexusForever.Network.World/Message/Model/Spell/ClientCastObjectiveAbility.cs`
- [0x0240 ClientStatisticsFramerate](families/entities.md#0x0240) (C→S), `Source/NexusForever.Network.World/Message/Model/ClientStatisticsFramerate.cs`
- [0x033f ClientCustomerSurveySubmit](families/support.md#0x033f) (C→S), `Source/NexusForever.Network.World/Message/Model/Support/ClientCustomerSurvey.cs`
- [0x0405 ServerGroupMemberAdd](families/groups.md#0x0405) (S→C), `Source/NexusForever.Network.World/Message/Model/ServerGroupMemberAdd.cs`
- [0x041f ServerGroupInviteReceived](families/groups.md#0x041f) (S→C), `Source/NexusForever.Network.World/Message/Model/ServerGroupInviteReceived.cs`
- [0x0424 ServerGroupRequestJoinResponse](families/groups.md#0x0424) (S→C), `Source/NexusForever.Network.World/Message/Model/ServerGroupRequestJoinResponse.cs`
- [0x0427 ServerGroupJoin](families/groups.md#0x0427) (S→C), `Source/NexusForever.Network.World/Message/Model/ServerGroupJoin.cs`
- [0x0466 ServerGroupMemberStatUpdate](families/groups.md#0x0466) (S→C), `Source/NexusForever.Network.World/Message/Model/ServerGroupMemberStatUpdate.cs`
- [0x04b1 ClientGuildOperation](families/guilds.md#0x04b1) (C→S), `Source/NexusForever.Network.World/Message/Model/Guild/ClientGuildOperation.cs`
- [0x050d ClientHousingChangeInteriorWallpaper](families/housing.md#0x050d) (C→S), `Source/NexusForever.Network.World/Message/Model/Housing/ClientHousingChangeInteriorWallpaper.cs`
- [0x0510 ClientHousingPlugUpdate](families/housing.md#0x0510) (C→S), `Source/NexusForever.Network.World/Message/Model/Housing/ClientHousingPlugUpdate.cs`
- [0x071d ClientCinematicCameraSubjectPosVel](families/cinematics.md#0x071d) (C→S), `Source/NexusForever.Network.World/Message/Model/Cinematic/ClientCinematicCameraSubjectPosVel.cs`
- [0x0761 ServerRealmList](families/login-realm.md#0x0761) (S→C), `Source/NexusForever.Network.World/Message/Model/Pregame/ServerRealmList.cs`
- [0x0763 ServerRealmMessages](families/login-realm.md#0x0763) (S→C), `Source/NexusForever.Network.Auth/Message/Model/ServerRealmMessages.cs`
- [0x076b ServerRecruitmentGuildsUpdate](families/guilds.md#0x076b) (S→C), `Source/NexusForever.Network.World/Message/Model/Guild/ServerRecruitmentGuildsUpdate.cs`
- [0x0862 ServerTransferDestinationRealmList](families/login-realm.md#0x0862) (S→C), `Source/NexusForever.Network.World/Message/Model/Pregame/ServerTransferDestinationRealmList.cs`
- [0x0943 ClientItemUse](families/items.md#0x0943) (C→S), `Source/NexusForever.Network.World/Message/Model/ClientItemUse.cs`

## Named by NexusForever, with no model to compare

NexusForever names these opcodes, but there is no message class (or none with a matching Read/Write) to compare against. The client layouts are in the family pages.

- [0x0076 ServerAuthEncrypted](families/login-realm.md#0x0076)
- [0x0137 ServerPublicEventPersonalStatsUpdate](families/public-events.md#0x0137)
- [0x0145 ServerCharacterAppearanceResult](families/entities.md#0x0145)
- [0x0150 ClientResetAttributePoints](families/entities.md#0x0150)
- [0x015e ClientItemUseLootBag](families/loot.md#0x015e)
- [0x017c ClientSpendAttributePoints](families/entities.md#0x017c)
- [0x017e ClientSetSprintState](families/entities.md#0x017e)
- [0x0188 ServerFlightPathUpdate](families/paths.md#0x0188)
- [0x019e ServerAttributePoints](families/entities.md#0x019e)
- [0x0244 ClientEncrypted](families/login-realm.md#0x0244)
- [0x025c ClientPacked](families/login-realm.md#0x025c)
- [0x038c ClientPackedWorld](families/login-realm.md#0x038c)
- [0x03dc ServerRealmEncrypted](families/login-realm.md#0x03dc)
- [0x04b2 ClientGuildPerkActivate](families/guilds.md#0x04b2)
- [0x04b3 ClientGuildBankTabRename](families/guilds.md#0x04b3)
- [0x04ca ServerGuildResult2](families/guilds.md#0x04ca)
- [0x0501 ServerHousingDefaultResidenceNameUpdate](families/housing.md#0x0501)
- [0x05ea ServerMatchingMatchPvpStateUpdated](families/matching-pvp.md#0x05ea)
- [0x063b ClientPlayerMovementSpeedUpdate](families/entities.md#0x063b)
- [0x081a Server081A](families/miscellaneous.md#0x081a)
- [0x081b Server081B](families/miscellaneous.md#0x081b)
- [0x081c Server081C](families/miscellaneous.md#0x081c)
- [0x0828 ClientStorefrontPurchaseAccount](families/storefront.md#0x0828)
- [0x0938 ServerEntityStatUpdateInteger](families/entities.md#0x0938)
- [0x0980 ServerWalletUpdate](families/account.md#0x0980)

