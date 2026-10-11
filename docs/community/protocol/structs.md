# Shared structures

[README](README.md) · [Index](index.md)

Nested structures used by more than one field or message. A structure is named after the NexusForever class whose fields line up with it exactly; otherwise it is called `Struct_<address>` after the client function that (de)serializes it (the address is only an identifier for cross-referencing builds). Server→client and client→server structures are listed separately because the client has separate reader and writer code for them.

## Server → client structures

<a id="s2c-accountfriend"></a>
### AccountFriend (S→C)

Used by: ServerFriendshipAccountList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountId | uint | 32 |  |
| 1 | AccountFriendId | uint | 64 |  |
| 2 | PublicNote | wstring | 1+7/15+16·n |  |
| 3 | DaysSinceLastLogin | float | 32 |  |
| 4 | PrivateNote | wstring | 1+7/15+16·n |  |
| 5 | DisplayName | wstring | 1+7/15+16·n |  |
| 6 | Presence | uint | 3 |  |
| 7 | CharacterListCount | uint | 32 |  |
| 8 | CharacterList | array | var | count = `CharacterListCount` |
| 8.0 | &emsp;↳ CharacterData | [CharacterData](structs.md#s2c-characterdata) | var |  |

<a id="s2c-accountinventoryitem"></a>
### AccountInventoryItem (S→C)

Fixed size: 180 bits. Used by: ServerAccountItemAdd, ServerAccountItemInProgressUpdate, ServerAccountItems, ServerAccountItemsInProgress.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UserInventoryId | uint | 64 |  |
| 1 | AccountItemId | uint | 32 |  |
| 2 | Unused1 | uint | 5 |  |
| 3 | Unused2 | uint | 1 |  |
| 4 | Identity | [Identity](structs.md#s2c-identity) | 78 |  |

<a id="s2c-accountrealmdata"></a>
### AccountRealmData (S→C)

Used by: ServerRealmList, ServerTransferDestinationRealmList, Unknown_0x0760.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | CharacterCount | uint | 32 |  |
| 2 | LastPlayedCharacter | wstring | 1+7/15+16·n |  |
| 3 | LastPlayedTime | uint | 64 |  |

<a id="s2c-achievement"></a>
### Achievement (S→C)

Fixed size: 143 bits. Used by: ServerAchievementInit, ServerAchievementUpdate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AchievementId | uint | 15 |  |
| 1 | Data0 | uint | 32 |  |
| 2 | Data1 | uint | 32 |  |
| 3 | DateCompleted | uint | 64 |  |

<a id="s2c-activeperk"></a>
### ActivePerk (S→C)

Fixed size: 46 bits. Used by: ServerGuildInit, ServerGuildJoin.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Perk | uint | 14 |  |
| 1 | EndTime | float | 32 |  |

<a id="s2c-additionaleffectresult"></a>
### AdditionalEffectResult (S→C)

Fixed size: 227 bits. Used by: ServerEntityCreate, ServerSpellEffectResultAnnounce, ServerSpellExecute, ServerSpellGo, ServerSpellList, ServerSpellReflect.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RawDamage | uint | 32 |  |
| 1 | Amount | uint | 32 |  |
| 2 | Overheal | uint | 32 |  |
| 3 | Absorption | uint | 32 |  |
| 4 | Shield | uint | 32 |  |
| 5 | GlanceOrAbsorb | uint | 32 |  |
| 6 | Overkill | uint | 32 |  |
| 7 | CombatResult | uint | 3 |  |

<a id="s2c-binding"></a>
### Binding (S→C)

Fixed size: 398 bits. Used by: BiInputKeySet.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InputActionId | uint | 14 |  |
| 1 | DeviceEnum00 | uint | 32 |  |
| 2 | DeviceEnum01 | uint | 32 |  |
| 3 | DeviceEnum02 | uint | 32 |  |
| 4 | Code00 | uint | 32 |  |
| 5 | Code01 | uint | 32 |  |
| 6 | Code02 | uint | 32 |  |
| 7 | MetaKeys00 | uint | 32 |  |
| 8 | MetaKeys01 | uint | 32 |  |
| 9 | MetaKeys02 | uint | 32 |  |
| 10 | EventTypeEnum00 | uint | 32 |  |
| 11 | EventTypeEnum01 | uint | 32 |  |
| 12 | EventTypeEnum02 | uint | 32 |  |

<a id="s2c-characterdata"></a>
### CharacterData (S→C)

Used by: ServerFriendshipAccountList, ServerFriendshipAccountUpdate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Name | wstring | 1+7/15+16·n |  |
| 1 | RealmId | uint | 14 |  |
| 2 | Id | uint | 64 |  |
| 3 | Class | uint | 14 |  |
| 4 | Race | uint | 14 |  |
| 5 | Path | uint | 32 |  |
| 6 | Level | uint | 32 |  |
| 7 | WorldZoneId | uint | 15 |  |
| 8 | Faction | uint | 14 |  |

<a id="s2c-chatformat"></a>
### ChatFormat (S→C)

Used by: ServerChat, Unknown_0x01c1, Unknown_0x01c4.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 4 |  |
| 1 | StartIndex | uint | 16 |  |
| 2 | StopIndex | uint | 16 |  |
| 3 | Model | union | var | selected by `Type` |

Cases of `Model` (selected by `Type`):

| Value(s) | Structure | Bits | NexusForever model(s) |
|---|---|---|---|
| 0, 2, 3 | [Struct_1400853f0](structs.md#s2c-struct-1400853f0) | 1 | ChatFormat0 (0), ChatFormatRoleplay (2), ChatFormat3 (3) |
| 1, 7, 11 | [Struct_14007ab50](structs.md#s2c-struct-14007ab50) | 32 | ChatFormatAlien (1), ChatFormatProfanity (7), ChatFormatLoot (11) |
| 4 | [Struct_140080d30](structs.md#s2c-struct-140080d30) | 18 | ChatFormatItemId |
| 5 | [Struct_14007c3a0](structs.md#s2c-struct-14007c3a0) | 15 | ChatFormatQuestId |
| 6 | [ChatFormatArchiveArticle](structs.md#s2c-chatformatarchivearticle) | 14 | ChatFormatArchiveArticle |
| 8 | [Struct_140085790](structs.md#s2c-struct-140085790) | var | ChatFormatItemFull |
| 9 | [ChatFormatItemGuid](structs.md#s2c-chatformatitemguid) | 64 | ChatFormatItemGuid |
| 10 | [ChatFormatNavPoint](structs.md#s2c-chatformatnavpoint) | 78 | ChatFormatNavPoint |

<a id="s2c-chatformatarchivearticle"></a>
### ChatFormatArchiveArticle (S→C)

Fixed size: 14 bits. Used by: ServerChat, Unknown_0x01b8, Unknown_0x01c1, Unknown_0x01c4.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ArchiveArticleId | uint | 14 |  |

<a id="s2c-chatformatitemguid"></a>
### ChatFormatItemGuid (S→C)

Fixed size: 64 bits. Used by: ServerChat, Unknown_0x01b8, Unknown_0x01c1, Unknown_0x01c4.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ItemGuid | uint | 64 |  |

<a id="s2c-chatformatnavpoint"></a>
### ChatFormatNavPoint (S→C)

Fixed size: 78 bits. Used by: ServerChat, Unknown_0x01b8, Unknown_0x01c1, Unknown_0x01c4.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MapZoneId | uint | 14 |  |
| 1 | X | float | 32 |  |
| 2 | Y | float | 32 |  |

<a id="s2c-combatlogbuildswitch"></a>
### CombatLogBuildSwitch (S→C)

Fixed size: 35 bits. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | NewSpecIndex | uint | 3 |  |

<a id="s2c-combatlogccstate"></a>
### CombatLogCCState (S→C)

Fixed size: 142 bits. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | State | uint | 5 |  |
| 1 | BRemoved | uint | 1 |  |
| 2 | InterruptArmorTaken | uint | 32 |  |
| 3 | Result | uint | 4 |  |
| 4 | CcStateDiminishingReturnsId | uint | 14 |  |
| 5 | Struct_14009f0a0 | [Struct_14009f0a0](structs.md#s2c-struct-14009f0a0) | 86 |  |

<a id="s2c-combatlogccstatebreak"></a>
### CombatLogCCStateBreak (S→C)

Fixed size: 37 bits. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CasterId | uint | 32 |  |
| 1 | State | uint | 5 |  |

<a id="s2c-combatlogdatacube"></a>
### CombatLogDatacube (S→C)

Fixed size: 36 bits. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | DatacubeType | uint | 3 |  |
| 2 | HasPieces | uint | 1 |  |

<a id="s2c-combatlogdurabilityloss"></a>
### CombatLogDurabilityLoss (S→C)

Fixed size: 64 bits. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | Amount | float | 32 |  |

<a id="s2c-combatlogexperience"></a>
### CombatLogExperience (S→C)

Fixed size: 160 bits. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | Xp | uint | 32 |  |
| 2 | RestXp | uint | 32 |  |
| 3 | ElderPoints | uint | 32 |  |
| 4 | RestElderPoints | uint | 32 |  |

<a id="s2c-combatloginterrupted"></a>
### CombatLogInterrupted (S→C)

Fixed size: 113 bits. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InterruptingSpellId | uint | 18 |  |
| 1 | CastResult | uint | 9 |  |
| 2 | Struct_14009f0a0 | [Struct_14009f0a0](structs.md#s2c-struct-14009f0a0) | 86 |  |

<a id="s2c-combatlogkillstreak"></a>
### CombatLogKillStreak (S→C)

Fixed size: 69 bits. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | StatType | uint | 5 |  |
| 2 | StreakAmount | uint | 32 |  |

<a id="s2c-combatlogmodifying"></a>
### CombatLogModifying (S→C)

Fixed size: 114 bits. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CasterId | uint | 32 |  |
| 1 | HostItem2Id | uint | 18 |  |
| 2 | ItemRemovedItem2Id | uint | 32 |  |
| 3 | ItemAddedItem2Id | uint | 32 |  |

<a id="s2c-combatlogpet"></a>
### CombatLogPet (S→C)

Fixed size: 88 bits. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | BDismissed | uint | 1 |  |
| 1 | BKilled | uint | 1 |  |
| 2 | Struct_14009f0a0 | [Struct_14009f0a0](structs.md#s2c-struct-14009f0a0) | 86 |  |

<a id="s2c-combatlogreflect"></a>
### CombatLogReflect (S→C)

Fixed size: 291 bits. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | DamageAmount | uint | 32 |  |
| 1 | RawDamage | uint | 32 |  |
| 2 | Shield | uint | 32 |  |
| 3 | Overkill | uint | 32 |  |
| 4 | Glance | uint | 32 |  |
| 5 | Field5 | uint | 32 |  |
| 6 | BKilled | uint | 1 |  |
| 7 | BPeriodic | uint | 1 |  |
| 8 | DamageType | uint | 3 |  |
| 9 | EffectType | uint | 8 |  |
| 10 | Struct_14009f0a0 | [Struct_14009f0a0](structs.md#s2c-struct-14009f0a0) | 86 |  |

<a id="s2c-combatlogvitalmodifier"></a>
### CombatLogVitalModifier (S→C)

Fixed size: 124 bits. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Amount | float | 32 |  |
| 1 | VitalModified | uint | 5 |  |
| 2 | BShowCombatLog | uint | 1 |  |
| 3 | Struct_14009f0a0 | [Struct_14009f0a0](structs.md#s2c-struct-14009f0a0) | 86 |  |

<a id="s2c-commodityorder"></a>
### CommodityOrder (S→C)

Fixed size: 372 bits. Used by: ServerCommodityAuctionFilledPartial, ServerCommodityAuctionRemoved, ServerCommodityInfoResults, ServerCommodityOrderResult, ServerOwnedCommodityOrders.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CommodityOrderId | uint | 64 |  |
| 1 | Item2Id | uint | 18 |  |
| 2 | Quantity | uint | 32 |  |
| 3 | PricePerUnit | uint | 64 |  |
| 4 | Price | uint | 64 |  |
| 5 | IsBuyOrder | uint | 1 |  |
| 6 | ForceImmediate | uint | 1 |  |
| 7 | ListTime | uint | 64 |  |
| 8 | ExpirationTime | uint | 64 |  |

<a id="s2c-cooldown"></a>
### Cooldown (S→C)

Fixed size: 85 bits. Used by: ServerCooldownList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 3 |  |
| 1 | SpellId | uint | 18 |  |
| 2 | TypeId | uint | 32 |  |
| 3 | TimeRemaining | uint | 32 |  |

<a id="s2c-craftingmodifier"></a>
### CraftingModifier (S→C)

Fixed size: 192 bits. Used by: ServerProfessionModifiers.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 32 |  |
| 1 | TradeskillId | uint | 32 |  |
| 2 | Item2TypeId | uint | 32 |  |
| 3 | Item2MaterialId | uint | 32 |  |
| 4 | Coefficient | float | 32 |  |
| 5 | FixedValue | uint | 32 |  |

<a id="s2c-creddlisting"></a>
### CreddListing (S→C)

Fixed size: 257 bits. Used by: ServerCreddExchangeInfo.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ListingId | uint | 64 |  |
| 1 | Price | uint | 64 |  |
| 2 | IsBuyOrder | uint | 1 |  |
| 3 | ListTime | uint | 64 |  |
| 4 | ExpirationTime | uint | 64 |  |

<a id="s2c-creddoperationhistoryentry"></a>
### CreddOperationHistoryEntry (S→C)

Fixed size: 349 bits. Used by: ServerCreddOperationHistory.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Operation | uint | 32 |  |
| 1 | IsInitiator | uint | 1 |  |
| 2 | LogAge | uint | 32 |  |
| 3 | Identity | [Identity](structs.md#s2c-identity) | 78 |  |
| 4 | Identity2 | [Identity](structs.md#s2c-identity) | 78 |  |
| 5 | AccountFriendId | uint | 64 |  |
| 6 | MoneyAmount | uint | 64 |  |

<a id="s2c-currencypackage"></a>
### CurrencyPackage (S→C)

Used by: ServerStoreCategories.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Id | uint | 32 |  |
| 1 | Name | wstring | 1+7/15+16·n |  |
| 2 | Count | uint | 32 |  |
| 3 | Price | float | 32 |  |
| 4 | Unknown9 | uint | 32 |  |

<a id="s2c-decor"></a>
### Decor (S→C)

Fixed size: 700 bits. Used by: ServerHousingResidenceDecor.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | DecorId | uint | 64 |  |
| 3 | DecorType | uint | 32 |  |
| 4 | MannequinDecorId | uint | 32 |  |
| 5 | Flags | uint | 32 |  |
| 6 | HookIndex | uint | 32 |  |
| 7 | PlotIndex | uint | 32 |  |
| 8 | Scale | float | 32 |  |
| 9 | PositionX | float | 32 |  |
| 10 | PositionY | float | 32 |  |
| 11 | PositionZ | float | 32 |  |
| 12 | RotationX | float | 32 |  |
| 13 | RotationY | float | 32 |  |
| 14 | RotationZ | float | 32 |  |
| 15 | RotationW | float | 32 |  |
| 16 | HousingDecorInfoId | uint | 32 |  |
| 17 | ActivePropUnitId | uint | 32 |  |
| 18 | ParentDecorId | uint | 64 |  |
| 19 | ColourShift | uint | 14 |  |

<a id="s2c-deletedcharacterinfo"></a>
### DeletedCharacterInfo (S→C)

Used by: ServerCharacterDeletedInfo.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CharacterId | uint | 64 |  |
| 1 | Unused | uint | 32 |  |
| 2 | Name | wstring | 1+7/15+16·n |  |
| 3 | Level | uint | 32 |  |
| 4 | Class | uint | 14 |  |
| 5 | Race | uint | 14 |  |
| 6 | Gender | uint | 2 |  |
| 7 | Faction | uint | 14 |  |
| 8 | Path | uint | 3 |  |
| 9 | WorldId | uint | 15 |  |
| 10 | WorldZoneId | uint | 15 |  |
| 11 | PurgeDate | float | 32 |  |

<a id="s2c-discoveredschematic"></a>
### DiscoveredSchematic (S→C)

Fixed size: 96 bits. Used by: ServerProfessionsLoad.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TradeskillSchematic2Id | uint | 32 |  |
| 1 | CoordinatesX | float | 32 |  |
| 2 | CoordinatesY | float | 32 |  |

<a id="s2c-effectinfo"></a>
### EffectInfo (S→C)

Used by: ServerEntityCreate, ServerSpellExecute, ServerSpellGo, ServerSpellList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Spell4EffectId | uint | 19 |  |
| 1 | EffectUniqueId | uint | 32 |  |
| 2 | DelayTime | uint | 32 |  |
| 3 | TimeRemaining | uint | 32 |  |
| 4 | InfoType | uint | 2 |  |
| 5 | Variant | union | var | selected by `InfoType` |

Cases of `Variant` (selected by `InfoType`):

| Value(s) | Structure | Bits |
|---|---|---|
| 0 | [Struct_1400853f0](structs.md#s2c-struct-1400853f0) | 1 |
| 1 | [SpellEffectResult](structs.md#s2c-spelleffectresult) | var |

<a id="s2c-esperpetentitymodel"></a>
### EsperPetEntityModel (S→C)

Fixed size: 65 bits. Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CreatureId | uint | 18 |  |
| 1 | OwnerId | uint | 32 |  |
| 2 | OwnerDisplayItemId | uint | 15 |  |

<a id="s2c-faction"></a>
### Faction (S→C)

Used by: ServerPlayerCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | FactionId | uint | 14 |  |
| 1 | FactionReputationsCount | uint | 16 |  |
| 2 | FactionReputations | array | var | count = `FactionReputationsCount` |
| 2.0 | &emsp;↳ FactionId | uint | 14 |  |
| 2.1 | &emsp;↳ Value | float | 32 |  |

<a id="s2c-friendaccountinviteinfo"></a>
### FriendAccountInviteInfo (S→C)

Used by: ServerFriendshipAccountInviteList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountFriendInviteId | uint | 64 |  |
| 1 | Type | uint | 2 |  |
| 2 | DisplayName | wstring | 1+7/15+16·n |  |
| 3 | Note | wstring | 1+7/15+16·n |  |
| 4 | DaysUntilExpired | float | 32 |  |
| 5 | Seen | uint | 32 |  |

<a id="s2c-friendcharacterzoneinfo"></a>
### FriendCharacterZoneInfo (S→C)

Fixed size: 157 bits. Used by: ServerFriendshipAccountCharacterZoneChanged.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountFriendId | uint | 64 |  |
| 1 | RealmId | uint | 14 |  |
| 2 | Id | uint | 64 |  |
| 3 | WorldZoneId | uint | 15 |  |

<a id="s2c-frienddata"></a>
### FriendData (S→C)

Used by: ServerFriendshipAdd, ServerFriendshipList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | FriendshipId | uint | 64 |  |
| 1 | RealmId | uint | 14 |  |
| 2 | Id | uint | 64 |  |
| 3 | Note | wstring | 1+7/15+16·n |  |
| 4 | Type | uint | 4 |  |

<a id="s2c-gateway"></a>
### Gateway (S→C)

Fixed size: 48 bits. Used by: ServerNewRealm.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Address | uint | 32 |  |
| 1 | Port | uint | 16 |  |

<a id="s2c-genericmapnode"></a>
### GenericMapNode (S→C)

Fixed size: 15 bits. Used by: ServerGenericMapShow.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GenericMapModeId | uint | 14 |  |
| 1 | Enabled | uint | 1 |  |

<a id="s2c-group"></a>
### Group (S→C)

Used by: ServerGroupJoin.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GroupId | uint | 64 |  |
| 1 | Flags | uint | 32 |  |
| 2 | MemberInfosCount | uint | 32 |  |
| 3 | MaxGroupSize | uint | 32 |  |
| 4 | LootRule | uint | 3 |  |
| 5 | LootRuleThreshold | uint | 3 |  |
| 6 | LootThreshold | uint | 4 |  |
| 7 | LootRuleHarvest | uint | 2 |  |
| 8 | MemberInfos | array | var | count = `MemberInfosCount` |
| 8.0 | &emsp;↳ Struct_1400828a0 | [Struct_1400828a0](structs.md#s2c-struct-1400828a0) | var |  |
| 9 | Identity | [Identity](structs.md#s2c-identity) | 78 |  |
| 10 | RealmId | uint | 14 |  |
| 11 | GroupMarkerInfo | [GroupMarkerInfo](structs.md#s2c-groupmarkerinfo) | var |  |

<a id="s2c-groupmarkerinfo"></a>
### GroupMarkerInfo (S→C)

Used by: ServerGroupJoin, Unknown_0x0431.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MarkersCount | uint | 32 |  |
| 1 | Markers | array | var | count = `MarkersCount` |
| 1.0 | &emsp;↳ Marker | uint | 32 |  |
| 1.1 | &emsp;↳ UnitId | uint | 32 |  |

<a id="s2c-guildmember"></a>
### GuildMember (S→C)

Used by: ServerGuildInit, ServerGuildJoin, ServerGuildMemberChange, ServerGuildRoster.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Rank | uint | 32 |  |
| 3 | Name | wstring | 1+7/15+16·n |  |
| 4 | Sex | uint | 2 |  |
| 5 | Class | uint | 32 |  |
| 6 | Path | uint | 32 |  |
| 7 | Level | uint | 32 |  |
| 8 | LastLogoutTimeDays | float | 32 |  |
| 9 | PvpWins | uint | 32 |  |
| 10 | PvpLosses | uint | 32 |  |
| 11 | PvpDraws | uint | 32 |  |
| 12 | Note | wstring | 1+7/15+16·n |  |
| 13 | RecruitmentAvailability | uint | 32 |  |
| 14 | CommunityReservedPlotIndex | uint | 32 |  |

<a id="s2c-guildrank"></a>
### GuildRank (S→C)

Used by: ServerGuildInit, ServerGuildJoin, ServerGuildRankChange.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RankName | wstring | 1+7/15+16·n |  |
| 1 | PermissionMask | uint | 32 |  |
| 2 | BankWithdrawalPermissions | uint | 64 |  |
| 3 | MoneyWithdrawalLimit | uint | 64 |  |
| 4 | RepairLimit | uint | 64 |  |

<a id="s2c-guildrecruiters"></a>
### GuildRecruiters (S→C)

Used by: ServerRecruitmentGuildsRecruiters.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GuildId | uint | 64 |  |
| 1 | IsRecruiting | uint | 1 |  |
| 2 | RecruiterNamesCount | uint | 32 |  |
| 3 | RecruiterNames | array | var | count = `RecruiterNamesCount` |
| 3.0 | &emsp;↳ S | wstring | 1+7/15+16·n |  |
| 4 | IsOnline | array | var | count = `RecruiterNamesCount` |
| 4.0 | &emsp;↳ B | uint | 1 |  |

<a id="s2c-guildstandard"></a>
### GuildStandard (S→C)

Fixed size: 168 bits. Used by: ServerGuildInit, ServerGuildJoin, ServerGuildStandard.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GuildStandardPart | [GuildStandardPart](structs.md#s2c-guildstandardpart) | 56 |  |
| 1 | GuildStandardPart2 | [GuildStandardPart](structs.md#s2c-guildstandardpart) | 56 |  |
| 2 | GuildStandardPart3 | [GuildStandardPart](structs.md#s2c-guildstandardpart) | 56 |  |

<a id="s2c-guildstandardpart"></a>
### GuildStandardPart (S→C)

Fixed size: 56 bits. Used by: ServerGuildInit, ServerGuildJoin, ServerGuildStandard.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GuildStandardPartId | uint | 14 |  |
| 1 | DyeColorRampId1 | uint | 14 |  |
| 2 | DyeColorRampId2 | uint | 14 |  |
| 3 | DyeColorRampId3 | uint | 14 |  |

<a id="s2c-hazard"></a>
### Hazard (S→C)

Fixed size: 200 bits. Used by: ServerHazardList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | HazardId | uint | 14 |  |
| 1 | Type | uint | 3 |  |
| 2 | MeterValue | float | 32 |  |
| 3 | MaxValue | float | 32 |  |
| 4 | CurrentThreshold | uint | 32 |  |
| 5 | ProcSpell4Id | uint | 18 |  |
| 6 | HazardUnitId | uint | 32 |  |
| 7 | PulseTimeLeft | uint | 32 |  |
| 8 | UnitBased | uint | 1 |  |
| 9 | StartsFull | uint | 1 |  |
| 10 | Enabled | uint | 1 |  |
| 11 | Suspended | uint | 1 |  |
| 12 | DoNotRefill | uint | 1 |  |

<a id="s2c-identity"></a>
### Identity (S→C)

Fixed size: 78 bits. Used by: ServerAccountItemAdd, ServerAccountItemInProgressUpdate, ServerAccountItems, ServerAccountItemsInProgress, ServerCharacterList, ServerChat, ServerCreddOperationHistory, ServerGroupInviteReceived, ServerGroupJoin, ServerGroupMemberAdd, ServerGroupPositionUpdate, ServerGroupRequestJoinResponse and 17 more.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |

<a id="s2c-initialposition"></a>
### InitialPosition (S→C)

Fixed size: 200 bits. Used by: ServerEntityCreate, ServerSpellConfirmCast, ServerSpellGo, ServerSpellList, ServerSpellStart.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | TargetFlags | uint | 8 |  |
| 2 | Vector3 | [Vector3](structs.md#s2c-vector3) | 96 |  |
| 3 | Yaw | float | 32 |  |
| 4 | Pitch | uint | 32 |  |

<a id="s2c-invitedata"></a>
### InviteData (S→C)

Used by: ServerFriendshipInviteList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InviteId | uint | 64 |  |
| 1 | RealmId | uint | 14 |  |
| 2 | Id | uint | 64 |  |
| 3 | Seen | uint | 3 |  |
| 4 | ExpiryInDays | float | 32 |  |
| 5 | Note | wstring | 1+7/15+16·n |  |
| 6 | Name | wstring | 1+7/15+16·n |  |
| 7 | Class | uint | 14 |  |
| 8 | Path | uint | 3 |  |
| 9 | Level | uint | 8 |  |

<a id="s2c-item"></a>
### Item (S→C)

Names from Bezgelor NetworkItem.write_item (oracle-verified against the client). Used by: ServerGuildBankInventoryAdd, ServerGuildBankTabInventory, ServerInspectPlayerResponse, ServerItemAdd, ServerPlayerCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Guid | uint | 64 |  |
| 1 | Unknown1 | uint | 64 |  |
| 2 | ItemId | uint | 18 |  |
| 3 | Location | [ItemLocation](structs.md#s2c-itemlocation) | 41 |  |
| 4 | StackCount | uint | 32 |  |
| 5 | Charges | uint | 32 |  |
| 6 | RandomCircuitData | uint | 64 |  |
| 7 | RandomGlyphData | uint | 32 |  |
| 8 | ThresholdData | uint | 64 |  |
| 9 | Durability | float | 32 |  |
| 10 | Unknown10 | uint | 32 |  |
| 11 | Unknown11 | uint | 8 |  |
| 12 | DyeData | uint | 32 |  |
| 13 | DynamicFlags | uint | 32 |  |
| 14 | ExpirationTimeLeft | uint | 32 |  |
| 15 | Unknown15 | array | var | count = 2 |
| 15.0 | &emsp;↳ Field15_0 | uint | 3 |  |
| 15.1 | &emsp;↳ Field15_1 | uint | 32 |  |
| 15.2 | &emsp;↳ Field15_2 | uint | 32 |  |
| 16 | Unknown16 | uint | 18 |  |
| 17 | MicrochipCount | uint | 3 |  |
| 18 | Microchips | bytes | 8·n | length = `MicrochipCount` × 4 bytes |
| 19 | GlyphCount | uint | 4 |  |
| 20 | Glyphs | bytes | 8·n | length = `GlyphCount` × 4 bytes |
| 21 | Unknown21Count | uint | 6 |  |
| 22 | Unknown21 | array | var | count = `Unknown21Count` |
| 22.0 | &emsp;↳ Identity | [Identity](structs.md#s2c-identity) | 78 |  |
| 23 | EffectiveItemLevel | uint | 32 |  |

<a id="s2c-itemlocation"></a>
### ItemLocation (S→C)

Fixed size: 41 bits. Names from Bezgelor NetworkItem.write_location. Used by: ServerActionSet, ServerGuildBankInventoryAdd, ServerGuildBankTabInventory, ServerInspectPlayerResponse, ServerItemAdd, ServerPlayerCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Location | uint | 9 |  |
| 1 | BagIndex | uint | 32 |  |

<a id="s2c-itemvisual"></a>
### ItemVisual (S→C)

Fixed size: 68 bits. Used by: ServerCharacterList, ServerEntityCreate, ServerEntityVisualUpdate, ServerItemVisualUpdate, Unknown_0x010f.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Slot | uint | 7 |  |
| 1 | DisplayId | uint | 15 |  |
| 2 | ColourSetId | uint | 14 |  |
| 3 | DyeData | uint | 32 |  |

<a id="s2c-leaderboardplayerpve"></a>
### LeaderboardPlayerPve (S→C)

Used by: ServerLeaderboardPve.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GuildId | uint | 64 |  |
| 1 | Class | uint | 5 |  |
| 2 | MatchingGameMapId | uint | 32 |  |
| 3 | PrimeLevel | uint | 32 |  |
| 4 | RewardedTier | uint | 32 |  |
| 5 | CompletionTime | uint | 32 |  |
| 6 | Rank | uint | 32 |  |
| 7 | LastRank | uint | 32 |  |
| 8 | Name | wstring | 1+7/15+16·n |  |
| 9 | TeamMembersCount | uint | 32 |  |
| 10 | TeamMembers | array | var | count = `TeamMembersCount` |
| 10.0 | &emsp;↳ TeamMember | [TeamMember](structs.md#s2c-teammember) | var |  |

<a id="s2c-leaderboardteampvp"></a>
### LeaderboardTeamPvp (S→C)

Used by: ServerLeaderboardPvp.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GuildId | uint | 64 |  |
| 1 | Class | uint | 5 |  |
| 2 | Rating | uint | 32 |  |
| 3 | Rank | uint | 32 |  |
| 4 | LastRank | uint | 32 |  |
| 5 | Name | wstring | 1+7/15+16·n |  |
| 6 | TeamMembersCount | uint | 32 |  |
| 7 | TeamMembers | array | var | count = `TeamMembersCount` |
| 7.0 | &emsp;↳ TeamMember | [TeamMember](structs.md#s2c-teammember) | var |  |

<a id="s2c-lockedreward"></a>
### LockedReward (S→C)

Fixed size: 107 bits. Used by: ServerRewardRotationLockedAdd, ServerRewardRotationLockedList, ServerRewardRotationLockedRemove, ServerRewardRotationLockedUpdate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ContentType | uint | 3 |  |
| 1 | RewardRotationContentId | uint | 32 |  |
| 2 | RewardId | uint | 32 |  |
| 3 | RewardType | uint | 8 |  |
| 4 | RewardedFlags | uint | 32 |  |

<a id="s2c-lootitem"></a>
### LootItem (S→C)

Used by: ServerLootGrant, ServerLootNotify.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | LootUnitId | uint | 32 |  |
| 1 | Type | uint | 32 |  |
| 2 | ItemId | uint | 32 |  |
| 3 | Amount | uint | 32 |  |
| 4 | CanLoot | uint | 1 |  |
| 5 | RequiresRoll | uint | 1 |  |
| 6 | OnlyMasterLootable | uint | 1 |  |
| 7 | Explosion | uint | 1 |  |
| 8 | RollTime | uint | 32 |  |
| 9 | RandomCircuitData | uint | 64 |  |
| 10 | RandomGlyphData | uint | 32 |  |
| 11 | ItemQuality2Id | uint | 32 |  |
| 12 | MasterListCount | uint | 32 |  |
| 13 | MasterList | array | var | count = `MasterListCount` |
| 13.0 | &emsp;↳ Identity | [Identity](structs.md#s2c-identity) | 78 |  |

<a id="s2c-lootroll"></a>
### LootRoll (S→C)

Fixed size: 110 bits. Used by: ServerLootWinner.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Value | uint | 32 |  |

<a id="s2c-luaeventdatastring"></a>
### LuaEventDataString (S→C)

Used by: ServerQuestLuaEvent.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | string | 1+7/15+8·n |  |

<a id="s2c-mail"></a>
### Mail (S→C)

Used by: ServerMailAvailable.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MailId | uint | 64 |  |
| 1 | SenderType | uint | 32 |  |
| 2 | ContentType | uint | 14 |  |
| 3 | Subject | wstring | 1+7/15+16·n |  |
| 4 | Message | wstring | 1+7/15+16·n |  |
| 5 | SubjectStringId | uint | 21 |  |
| 6 | BodyStringId | uint | 21 |  |
| 7 | FromCreatureId | uint | 18 |  |
| 8 | CurrencySentType | uint | 4 |  |
| 9 | CurrencySentAmount | uint | 64 |  |
| 10 | CostOnDeliveryAmount | uint | 64 |  |
| 11 | ExpiryTimeInDays | float | 32 |  |
| 12 | Flags | uint | 32 |  |
| 13 | Identity | [Identity](structs.md#s2c-identity) | 78 |  |
| 14 | AttachmentsCount | uint | 32 |  |
| 15 | Attachments | array | var | count = `AttachmentsCount` |
| 15.0 | &emsp;↳ Struct_1400a9450 | [Struct_1400a9450](structs.md#s2c-struct-1400a9450) | 676 |  |

<a id="s2c-mapregion"></a>
### MapRegion (S→C)

Fixed size: 31 bits. Used by: ServerPublicEventMapRegionUpdate, ServerPublicEventObjectiveUpdate, ServerPublicEventStart.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | WorldSocketId | uint | 14 |  |
| 1 | WorldLocation2Id | uint | 17 |  |

<a id="s2c-missileinfo"></a>
### MissileInfo (S→C)

Fixed size: 257 bits. Used by: ServerSpellGo.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | VectorX | float | 32 |  |
| 1 | VectorY | float | 32 |  |
| 2 | VectorZ | float | 32 |  |
| 3 | MissileTravelTime | uint | 32 |  |
| 4 | TargetId | uint | 32 |  |
| 5 | Vector3 | [Vector3](structs.md#s2c-vector3) | 96 |  |
| 6 | HitPosition | uint | 1 |  |

<a id="s2c-mission"></a>
### Mission (S→C)

Fixed size: 115 bits. Used by: ServerPathMissionActivate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PathMissionId | uint | 15 |  |
| 1 | Completed | uint | 1 |  |
| 2 | ObjectiveCompletionFlags | uint | 32 |  |
| 3 | StateFlags | uint | 32 |  |
| 4 | State | uint | 3 |  |
| 5 | GiverUnitId | uint | 32 |  |

<a id="s2c-moneyreward"></a>
### MoneyReward (S→C)

Fixed size: 37 bits. Used by: ServerFortuneRewards.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SecondaryCurrencyAmount | uint | 5 |  |
| 1 | MoneyAmount | uint | 32 |  |

<a id="s2c-neighbour"></a>
### Neighbour (S→C)

Fixed size: 238 bits. Used by: ServerHousingNeighbourUpdate, ServerHousingNeighbours, Unknown_0x0516.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | NeighbourId | uint | 64 |  |
| 1 | Unused | uint | 64 |  |
| 2 | Identity | [Identity](structs.md#s2c-identity) | 78 |  |
| 3 | Permissions | uint | 32 |  |

<a id="s2c-neighbourhood"></a>
### Neighbourhood (S→C)

Used by: ServerHousingDefaultResidenceNameUpdate, ServerHousingNeighbourhoods.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | NeighbourhoodId | uint | 64 |  |
| 1 | HousingNeighbourhoodInfoId | uint | 14 |  |
| 2 | ParentRealmId | uint | 14 |  |
| 3 | GuildIdOwner | uint | 64 |  |
| 4 | Name | wstring | 1+7/15+16·n |  |
| 5 | Population | uint | 32 |  |
| 6 | MaxPopulation | uint | 32 |  |
| 7 | Cost | uint | 32 |  |

<a id="s2c-offercurrencydata"></a>
### OfferCurrencyData (S→C)

Fixed size: 199 bits. Used by: ServerStoreOffers.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CurrencyId | uint | 5 |  |
| 1 | Price | float | 32 |  |
| 2 | DiscountType | uint | 2 |  |
| 3 | DiscountValue | float | 32 |  |
| 4 | DiscountTimeRemaining | uint | 64 |  |
| 5 | TimeSinceExpiry | uint | 64 |  |

<a id="s2c-pendingaccountitem"></a>
### PendingAccountItem (S→C)

Used by: ServerPendingAccountItemAdd, ServerPendingAccountItemsAdd.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PendingItemGroupId | uint | 64 |  |
| 1 | AccountItemId | uint | 32 |  |
| 2 | Unused2 | uint | 64 |  |
| 3 | TransactionId | wstring | 1+7/15+16·n |  |
| 4 | Unused3 | uint | 32 |  |
| 5 | Identity | [Identity](structs.md#s2c-identity) | 78 |  |
| 6 | Unused5 | uint | 64 |  |
| 7 | Unknown | uint | 5 |  |
| 8 | Unused6 | uint | 64 |  |
| 9 | Identity2 | [Identity](structs.md#s2c-identity) | 78 |  |

<a id="s2c-pet"></a>
### Pet (S→C)

Fixed size: 60 bits. Used by: ServerPetSpawned, ServerPlayerCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PetUnitId | uint | 32 |  |
| 1 | SummoningSpell4Id | uint | 18 |  |
| 2 | ValidStances | uint | 5 |  |
| 3 | Stance | uint | 5 |  |

<a id="s2c-petentitymodel"></a>
### PetEntityModel (S→C)

Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CreatureId | uint | 18 |  |
| 1 | OwnerId | uint | 32 |  |
| 2 | Unknown1 | uint | 15 |  |
| 3 | Name | wstring | 1+7/15+16·n |  |

<a id="s2c-pickupentitymodel"></a>
### PickupEntityModel (S→C)

Fixed size: 82 bits. Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CreatureId | uint | 18 |  |
| 1 | OwnerId | uint | 32 |  |
| 2 | Unknown0 | uint | 32 |  |

<a id="s2c-pinatalootentitymodel"></a>
### PinataLootEntityModel (S→C)

Fixed size: 86 bits. Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CreatureId | uint | 18 |  |
| 1 | ItemId | uint | 32 |  |
| 2 | ItemCount | uint | 32 |  |
| 3 | LootType | uint | 4 |  |

<a id="s2c-plugitem"></a>
### PlugItem (S→C)

Fixed size: 160 bits. Used by: ServerHousingVendorList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SourceId | uint | 64 |  |
| 1 | PlugItemId | uint | 32 |  |
| 2 | Cost | uint | 32 |  |
| 3 | PlugItemFlags | uint | 32 |  |

<a id="s2c-plugmodel"></a>
### PlugModel (S→C)

Fixed size: 35 bits. Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SocketId | uint | 14 |  |
| 1 | PlugId | uint | 15 |  |
| 2 | PlugFlags | uint | 6 |  |

<a id="s2c-propertyvalue"></a>
### PropertyValue (S→C)

Fixed size: 72 bits. Used by: ServerEntityCreate, ServerEntityPropertiesUpdate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Property | uint | 8 |  |
| 1 | BaseValue | float | 32 |  |
| 2 | Value | float | 32 |  |

<a id="s2c-pverating"></a>
### PveRating (S→C)

Fixed size: 168 bits. Used by: ServerPveRatingUpdate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Category | uint | 8 |  |
| 1 | Type | uint | 32 |  |
| 2 | Unknown1 | uint | 32 |  |
| 3 | Unknown2 | uint | 32 |  |
| 4 | Unknown3 | uint | 32 |  |
| 5 | Unknown4 | uint | 32 |  |

<a id="s2c-pvprating"></a>
### PvpRating (S→C)

Fixed size: 139 bits. Used by: ServerPvpRatingUpdate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Category | uint | 8 |  |
| 1 | Type | uint | 3 |  |
| 2 | Rating | uint | 32 |  |
| 3 | Wins | uint | 32 |  |
| 4 | Losses | uint | 32 |  |
| 5 | Draws | uint | 32 |  |

<a id="s2c-pvprating"></a>
### PvPRating (S→C)

Fixed size: 192 bits. Used by: ServerGuildInit, ServerGuildJoin.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Wins | uint | 32 |  |
| 1 | Losses | uint | 32 |  |
| 2 | Draws | uint | 32 |  |
| 3 | Rating | uint | 32 |  |
| 4 | PvpSeason | uint | 32 |  |
| 5 | KFactor | uint | 32 |  |

<a id="s2c-queue"></a>
### Queue (S→C)

Fixed size: 70 bits. Used by: ServerMatchingQueueJoin.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MatchType | uint | 5 |  |
| 1 | IsParty | uint | 1 |  |
| 2 | QueueTime | uint | 32 |  |
| 3 | AverageWaitTime | uint | 32 |  |

<a id="s2c-queuedplayerinfo"></a>
### QueuedPlayerInfo (S→C)

Used by: ServerMatchingListPlayersQueuedForMap.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Name | wstring | 1+7/15+16·n |  |
| 3 | Faction | uint | 14 |  |
| 4 | Race | uint | 14 |  |
| 5 | Class | uint | 14 |  |
| 6 | Gender | uint | 2 |  |
| 7 | Level | uint | 32 |  |
| 8 | Path | uint | 3 |  |
| 9 | Field_30_32bit | uint | 32 |  |
| 10 | Field_34_1bit | uint | 1 |  |
| 11 | Field_38_32bit | uint | 32 |  |
| 12 | Field_3C_32bit | float | 32 |  |
| 13 | SomeStatList | array | var | count = 5 |
| 13.0 | &emsp;↳ Struct_1400823c0 | [Struct_1400823c0](structs.md#s2c-struct-1400823c0) | 24 |  |
| 14 | PrimeLevelsCount | uint | 32 |  |
| 15 | PrimeLevels | array | var | count = `PrimeLevelsCount` |
| 15.0 | &emsp;↳ UnknownStruct1 | [UnknownStruct1](structs.md#s2c-unknownstruct1) | 31 |  |

<a id="s2c-raidinfo"></a>
### RaidInfo (S→C)

Fixed size: 207 bits. Used by: ServerRaidInfoResponse.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SavedInstanceId | uint | 64 |  |
| 1 | WorldId | uint | 15 |  |
| 2 | DateExpireUTC | uint | 64 |  |
| 3 | DaysUntilExpire | float | 32 |  |
| 4 | PrimeLevel | uint | 32 |  |

<a id="s2c-realminfo"></a>
### RealmInfo (S→C)

Used by: ServerRealmList, ServerTransferDestinationRealmList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 32 |  |
| 1 | RealmName | wstring | 1+7/15+16·n |  |
| 2 | RealmNoteStringId | uint | 32 |  |
| 3 | Flags | uint | 32 |  |
| 4 | Type | uint | 2 |  |
| 5 | Status | uint | 3 |  |
| 6 | Population | uint | 3 |  |
| 7 | Unused1 | uint | 32 |  |
| 8 | Unused2 | bytes | 128 | length = 16 bytes |
| 9 | AccountRealmData | [AccountRealmData](structs.md#s2c-accountrealmdata) | var |  |
| 10 | Unused3 | uint | 16 |  |
| 11 | Unused4 | uint | 16 |  |
| 12 | Unused5 | uint | 16 |  |
| 13 | Unused6 | uint | 16 |  |

<a id="s2c-recruitmentguildinfo"></a>
### RecruitmentGuildInfo (S→C)

Used by: ServerRecruitmentGuildsList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GuildId | uint | 64 |  |
| 1 | GuildName | wstring | 1+7/15+16·n |  |
| 2 | GuildMasterName | wstring | 1+7/15+16·n |  |
| 3 | MemberCount | uint | 16 |  |
| 4 | PerkCount | uint | 16 |  |
| 5 | Classification | uint | 3 |  |
| 6 | RecruitersCount | uint | 32 |  |
| 7 | Recruiters | array | var | count = `RecruitersCount` |
| 7.0 | &emsp;↳ S | wstring | 1+7/15+16·n |  |

<a id="s2c-residence-1"></a>
### Residence_1 (S→C)

Used by: ServerHousingResidences.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | NeighbourhoodId | uint | 64 |  |
| 3 | GetValueOrDefault0ul | uint | 64 |  |
| 4 | GetValueOrDefault0ul2 | uint | 64 |  |
| 5 | Type | uint | 14 |  |
| 6 | TileId | uint | 32 |  |
| 7 | Name | wstring | 1+7/15+16·n |  |
| 8 | PropertyInfoId | uint | 32 |  |
| 9 | ResidenceInfoId | uint | 32 |  |
| 10 | WallpaperExterior | uint | 32 |  |
| 11 | Entryway | uint | 32 |  |
| 12 | Roof | uint | 32 |  |
| 13 | Door | uint | 32 |  |
| 14 | Sky | uint | 32 |  |
| 15 | Music | uint | 32 |  |
| 16 | Ground | uint | 32 |  |
| 17 | Flags | uint | 32 |  |
| 18 | NeighbourHarvestSplit | uint | 32 |  |
| 19 | NeighbourGardenSplit | uint | 32 |  |
| 20 | Newbyte | bytes | 512 | length = 64 bytes |
| 21 | ResidenceDeleted | uint | 1 |  |

<a id="s2c-residence-2"></a>
### Residence_2 (S→C)

Used by: ServerHousingPlacedResidencesList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | PlayerName | wstring | 1+7/15+16·n |  |
| 3 | PropertyIndex | uint | 32 |  |

<a id="s2c-rewardownermultiplier"></a>
### RewardOwnerMultiplier (S→C)

Used by: ServerPremiumRewards.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | OwnerType | uint | 4 |  |
| 1 | OwnerId | uint | 32 |  |
| 2 | ModifierType | uint | 2 |  |
| 3 | U | union | var | selected by `ModifierType` |

Cases of `U` (selected by `ModifierType`):

| Value(s) | Structure | Bits |
|---|---|---|
| 0, 2 | [Struct_140080c60](structs.md#s2c-struct-140080c60) | 32 |
| 1 | [Struct_14007ab50](structs.md#s2c-struct-14007ab50) | 32 |

<a id="s2c-rewardproperty"></a>
### RewardProperty (S→C)

Used by: ServerPremiumRewards.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_1400ace10 | [Struct_1400ace10](structs.md#s2c-struct-1400ace10) | var |  |
| 1 | OwnerMultipliersCount | uint | 8 |  |
| 2 | OwnerMultipliers | array | var | count = `OwnerMultipliersCount` |
| 2.0 | &emsp;↳ RewardOwnerMultiplier | [RewardOwnerMultiplier](structs.md#s2c-rewardownermultiplier) | var |  |

<a id="s2c-rewardrotation"></a>
### RewardRotation (S→C)

Fixed size: 118 bits. Used by: ServerRewardRotations.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RotationId | uint | 32 |  |
| 1 | RewardRotationContentId | uint | 14 |  |
| 2 | ExpirationTime | float | 32 |  |
| 3 | RewardType | uint | 8 |  |
| 4 | RewardId | uint | 32 |  |

<a id="s2c-scannerunitentitymodel"></a>
### ScannerUnitEntityModel (S→C)

Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CreatureId | uint | 18 |  |
| 1 | OwnerId | uint | 32 |  |
| 2 | Name | wstring | 1+7/15+16·n |  |

<a id="s2c-servermissileactoradd"></a>
### ServerMissileActorAdd (S→C)

Fixed size: 336 bits. Used by: ServerMissileActorListAdd.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Spell4ClientMissileId | uint | 16 |  |
| 1 | UnitId_1 | uint | 32 |  |
| 2 | Vector3 | [Vector3](structs.md#s2c-vector3) | 96 |  |
| 3 | UnitId_2 | uint | 32 |  |
| 4 | Vector32 | [Vector3](structs.md#s2c-vector3) | 96 |  |
| 5 | MissileActorId | uint | 32 |  |
| 6 | TimeElapsed | uint | 32 |  |

<a id="s2c-serverspellvisualadd"></a>
### ServerSpellVisualAdd (S→C)

Fixed size: 243 bits. Used by: ServerSpellVisualListAdd.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SpellVisualEffectClientId | uint | 32 |  |
| 1 | UnitId | uint | 32 |  |
| 2 | VisualEffectId | uint | 17 |  |
| 3 | VisualEffectIdSound | uint | 17 |  |
| 4 | Spell4VisualId | uint | 17 |  |
| 5 | Unk14 | uint | 32 |  |
| 6 | Vector3 | [Vector3](structs.md#s2c-vector3) | 96 |  |

<a id="s2c-setpositionpathcommand"></a>
### SetPositionPathCommand (S→C)

Used by: ClientEntityCommand, ServerEntityCommand, ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PositionsCount | uint | 10 |  |
| 1 | Entries | array | var | count = `PositionsCount` |
| 1.0 | &emsp;↳ Field1_0 | float | 32 |  |
| 1.1 | &emsp;↳ Field1_1 | float | 32 |  |
| 1.2 | &emsp;↳ Field1_2 | float | 32 |  |
| 2 | Speed | uint | 16 |  |
| 3 | Type | uint | 2 |  |
| 4 | Mode | uint | 4 |  |
| 5 | Offset | uint | 32 |  |
| 6 | Blend | uint | 1 |  |

<a id="s2c-setpositionprojectilecommand"></a>
### SetPositionProjectileCommand (S→C)

Fixed size: 289 bits. Used by: ClientEntityCommand, ServerEntityCommand, ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PositionX | float | 32 |  |
| 1 | PositionY | float | 32 |  |
| 2 | PositionZ | float | 32 |  |
| 3 | Vector3 | [Vector3](structs.md#s2c-vector3) | 96 |  |
| 4 | FlightTime | uint | 32 |  |
| 5 | Gravity | float | 32 |  |
| 6 | Offset | uint | 32 |  |
| 7 | Blend | uint | 1 |  |

<a id="s2c-setpositionsplinecommand"></a>
### SetPositionSplineCommand (S→C)

Fixed size: 183 bits. Used by: ClientEntityCommand, ServerEntityCommand, ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SplineId | uint | 32 |  |
| 1 | Speed | float | 32 |  |
| 2 | Position | float | 32 |  |
| 3 | Struct_1400a8b70 | [Struct_1400a8b70](structs.md#s2c-struct-1400a8b70) | 48 |  |
| 4 | Mode | uint | 4 |  |
| 5 | Offset | uint | 32 |  |
| 6 | Blend | uint | 1 |  |
| 7 | IsContinuing | uint | 1 |  |
| 8 | AdjustSpeedToLength | uint | 1 |  |

<a id="s2c-setrotationspincommand"></a>
### SetRotationSpinCommand (S→C)

Fixed size: 177 bits. Used by: ClientEntityCommand, ServerEntityCommand, ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RotationX | float | 32 |  |
| 1 | RotationY | float | 32 |  |
| 2 | RotationZ | float | 32 |  |
| 3 | FlightTime | uint | 32 |  |
| 4 | Spin | uint | 16 |  |
| 5 | Offset | uint | 32 |  |
| 6 | Blend | uint | 1 |  |

<a id="s2c-setrotationsplinecommand"></a>
### SetRotationSplineCommand (S→C)

Fixed size: 118 bits. Used by: ClientEntityCommand, ServerEntityCommand, ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SplineId | uint | 32 |  |
| 1 | Speed | uint | 16 |  |
| 2 | Position | float | 32 |  |
| 3 | Mode | uint | 4 |  |
| 4 | Offset | uint | 32 |  |
| 5 | Blend | uint | 1 |  |
| 6 | AdjustSpeedToLength | uint | 1 |  |

<a id="s2c-setscalecommand"></a>
### SetScaleCommand (S→C)

Fixed size: 17 bits. Used by: ClientEntityCommand, ServerEntityCommand, ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Scale | uint | 16 |  |
| 1 | Blend | uint | 1 |  |

<a id="s2c-settlerimprovementgroupstatus"></a>
### SettlerImprovementGroupStatus (S→C)

Fixed size: 110 bits. Used by: ServerPathSettlerBuildStatus, ServerPathSettlerBuildStatusList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PathSettlerImprovementGroupId | uint | 14 |  |
| 1 | Tier | uint | 32 |  |
| 2 | RemainingTimeMS | uint | 32 |  |
| 3 | BundleCount | uint | 32 |  |

<a id="s2c-spelleffectresult"></a>
### SpellEffectResult (S→C)

Used by: ServerEntityCreate, ServerSpellEffectResultAnnounce, ServerSpellExecute, ServerSpellGo, ServerSpellList, ServerSpellReflect.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RawDamage | uint | 32 |  |
| 1 | RawScaledDamage | uint | 32 |  |
| 2 | AbsorbedAmount | uint | 32 |  |
| 3 | ShieldAbsorbAmount | uint | 32 |  |
| 4 | AdjustedDamage | uint | 32 |  |
| 5 | OverkillAmount | uint | 32 |  |
| 6 | Glance | uint | 32 |  |
| 7 | KilledTarget | uint | 1 |  |
| 8 | CombatResult | uint | 4 |  |
| 9 | DamageType | uint | 3 |  |
| 10 | AdditionaEffectResultsCount | uint | 8 |  |
| 11 | AdditionaEffectResults | array | var | count = `AdditionaEffectResultsCount` |
| 11.0 | &emsp;↳ AdditionalEffectResult | [AdditionalEffectResult](structs.md#s2c-additionaleffectresult) | 227 |  |

<a id="s2c-spellinit"></a>
### SpellInit (S→C)

Used by: ServerEntityCreate, ServerSpellList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CasterUnitId | uint | 32 |  |
| 1 | TargetUnitId | uint | 32 |  |
| 2 | ServerSpellCastUniqueId | uint | 32 |  |
| 3 | Spell4Id | uint | 18 |  |
| 4 | BIgnoreCooldown | uint | 1 |  |
| 5 | TargetInfoDataCount | uint | 32 |  |
| 6 | TargetInfoData | array | var | count = `TargetInfoDataCount` |
| 6.0 | &emsp;↳ TargetInfo | [TargetInfo](structs.md#s2c-targetinfo) | var |  |
| 7 | InitialPositionDataCount | uint | 8 |  |
| 8 | InitialPositionData | array | var | count = `InitialPositionDataCount` |
| 8.0 | &emsp;↳ InitialPosition | [InitialPosition](structs.md#s2c-initialposition) | 200 |  |
| 9 | TelegraphPositionDataCount | uint | 8 |  |
| 10 | TelegraphPositionData | array | var | count = `TelegraphPositionDataCount` |
| 10.0 | &emsp;↳ TelegraphPosition | [TelegraphPosition](structs.md#s2c-telegraphposition) | 216 |  |

<a id="s2c-stateinfo"></a>
### StateInfo (S→C)

Fixed size: 35 bits. Used by: ServerMatchingMatchPvpStateInitial.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | State | uint | 3 |  |
| 1 | TimeElapsed | uint | 32 |  |

<a id="s2c-statvalueinitial"></a>
### StatValueInitial (S→C)

Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Stat | uint | 5 |  |
| 1 | Type | uint | 2 |  |
| 2 | O | union | var | selected by `Type` |

Cases of `O` (selected by `Type`):

| Value(s) | Structure | Bits |
|---|---|---|
| 0 | [Struct_14007ab50](structs.md#s2c-struct-14007ab50) | 32 |
| 1 | [Struct_140080c60](structs.md#s2c-struct-140080c60) | 32 |
| 2 | [Struct_14007a040](structs.md#s2c-struct-14007a040) | 64 |

<a id="s2c-storecategory"></a>
### StoreCategory (S→C)

Used by: ServerStoreCategories.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Name | wstring | 1+7/15+16·n |  |
| 1 | Description | wstring | 1+7/15+16·n |  |
| 2 | CategoryId | uint | 32 |  |
| 3 | ParentCategoryId | uint | 32 |  |
| 4 | Index | uint | 32 |  |
| 5 | Visible | uint | 1 |  |

<a id="s2c-storymessage-1"></a>
### StoryMessage_1 (S→C)

Used by: ServerGenericFloaterComplex, ServerStoryPanelCustomShow, ServerStoryPanelShow, ServerStoryTextCommunicator, ServerStoryTextUnit, ServerStoryTextUnitYell.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 3 |  |
| 1 | Variant | union | var | selected by `Field0` |
| 2 | TokenReplacementValue | uint | 32 |  |
| 3 | TokenName | string | 1+7/15+8·n |  |

Cases of `Variant` (selected by `Field0`):

| Value(s) | Structure | Bits |
|---|---|---|
| 0 | [Struct_140080d30](structs.md#s2c-struct-140080d30) | 18 |
| 1 | [Struct_140080d20](structs.md#s2c-struct-140080d20) | var |
| 2 | [Struct_140080d50](structs.md#s2c-struct-140080d50) | 21 |
| 3 | [Struct_140080d70](structs.md#s2c-struct-140080d70) | var |
| 4 | [Struct_140080e80](structs.md#s2c-struct-140080e80) | 50 |
| 5 | [Struct_14007ab50](structs.md#s2c-struct-14007ab50) | 32 |

<a id="s2c-storymessage-2"></a>
### StoryMessage_2 (S→C)

Used by: ServerGenericFloaterComplex, ServerStoryPanelCustomShow, ServerStoryPanelShow, ServerStoryTextCommunicator, ServerStoryTextUnit, ServerStoryTextUnitYell.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MsgId | uint | 32 |  |
| 1 | RandomTextLineId | uint | 32 |  |
| 2 | ActorsCount | uint | 8 |  |
| 3 | Actors | array | var | count = `ActorsCount` |
| 3.0 | &emsp;↳ StoryMessage_1 | [StoryMessage_1](structs.md#s2c-storymessage-1) | var |  |

<a id="s2c-structuredplugentitymodel"></a>
### StructuredPlugEntityModel (S→C)

Fixed size: 34 bits. Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CreatureId | uint | 18 |  |
| 1 | CurrentTier | uint | 2 |  |
| 2 | SocketId | uint | 14 |  |

<a id="s2c-targetinfo"></a>
### TargetInfo (S→C)

Used by: ServerEntityCreate, ServerSpellExecute, ServerSpellGo, ServerSpellList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | Ndx | uint | 8 |  |
| 2 | TargetFlags | uint | 8 |  |
| 3 | InstanceCount | uint | 16 |  |
| 4 | CombatResult | uint | 4 |  |
| 5 | EffectInfoDataCount | uint | 8 |  |
| 6 | EffectInfoData | array | var | count = `EffectInfoDataCount` |
| 6.0 | &emsp;↳ EffectInfo | [EffectInfo](structs.md#s2c-effectinfo) | var |  |

<a id="s2c-teammember"></a>
### TeamMember (S→C)

Used by: ServerLeaderboardPve, ServerLeaderboardPvp.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Name | wstring | 1+7/15+16·n |  |
| 1 | Class | uint | 5 |  |

<a id="s2c-telegraphposition"></a>
### TelegraphPosition (S→C)

Fixed size: 216 bits. Used by: ServerEntityCreate, ServerSpellConfirmCast, ServerSpellGo, ServerSpellList, ServerSpellStart.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TelegraphId | uint | 16 |  |
| 1 | AttachedUnitId | uint | 32 |  |
| 2 | TargetFlags | uint | 8 |  |
| 3 | Vector3 | [Vector3](structs.md#s2c-vector3) | 96 |  |
| 4 | Yaw | float | 32 |  |
| 5 | Pitch | uint | 32 |  |

<a id="s2c-title"></a>
### Title (S→C)

Fixed size: 48 bits. Used by: ServerTitles.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TitleId | uint | 14 |  |
| 1 | Revoked | uint | 1 |  |
| 2 | InSchedule | uint | 1 |  |
| 3 | TimeRemaining | uint | 32 |  |

<a id="s2c-unknownstruct1"></a>
### UnknownStruct1 (S→C)

Fixed size: 31 bits. Matches NexusForever models: `PrimeLevelInfo`, `UnknownStruct1`. Used by: ServerGroupInviteReceived, ServerGroupJoin, ServerGroupMemberAdd, ServerGroupRequestJoinResponse, ServerMatchingListPlayersQueuedForMap, Unknown_0x0468.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Unknown30 | uint | 15 |  |
| 1 | Unknown31 | uint | 16 |  |

<a id="s2c-vector3"></a>
### Vector3 (S→C)

Fixed size: 96 bits. Used by: ClientEntityCommand, Server081A, Server081B, ServerEntityCommand, ServerEntityCreate, ServerGroupPositionUpdate, ServerMissileActorAdd, ServerMissileActorListAdd, ServerSpellConfirmCast, ServerSpellGo, ServerSpellList, ServerSpellStart and 6 more.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | VectorX | float | 32 |  |
| 1 | VectorY | float | 32 |  |
| 2 | VectorZ | float | 32 |  |

<a id="s2c-warplotplug"></a>
### WarPlotPlug (S→C)

Fixed size: 74 bits. Used by: ServerWarPlotPlugState.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Index | uint | 8 |  |
| 1 | Health | uint | 32 |  |
| 2 | HealthMax | uint | 32 |  |
| 3 | Tier | uint | 2 |  |

<a id="s2c-whoplayer"></a>
### WhoPlayer (S→C)

Used by: ServerWhoResponse.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Name | wstring | 1+7/15+16·n |  |
| 1 | Realm | wstring | 1+7/15+16·n |  |
| 2 | Level | uint | 32 |  |
| 3 | Race | uint | 5 |  |
| 4 | Class | uint | 5 |  |
| 5 | Sex | uint | 2 |  |
| 6 | Faction | uint | 14 |  |
| 7 | Path | uint | 3 |  |
| 8 | Zone | uint | 15 |  |

<a id="s2c-worldlocation"></a>
### WorldLocation (S→C)

Fixed size: 160 bits. Used by: ServerChangeWorld, ServerCharacterList, Unknown_0x010f.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | VectorX | float | 32 |  |
| 1 | VectorY | float | 32 |  |
| 2 | VectorZ | float | 32 |  |
| 3 | Yaw | float | 32 |  |
| 4 | Pitch | float | 32 |  |

<a id="s2c-struct-14007a040"></a>
### Struct_14007a040 (S→C)

Fixed size: 64 bits. Used by: ServerCombatLog, ServerEntityCreate, ServerPathSoldierHoldoutStatus, ServerPathSoldierTowerDefenseUnitRemove, ServerPathSoldierTowerDefenseUnitUpdate, ServerPublicEventDetailedVoteInitiate, ServerStoreOffers.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |

<a id="s2c-struct-14007ab50"></a>
### Struct_14007ab50 (S→C)

Fixed size: 32 bits. Used by: ClientEntityCommand, ServerChat, ServerCombatLog, ServerEntityCommand, ServerEntityCreate, ServerGenericFloaterComplex, ServerPremiumRewards, ServerPublicEventObjectiveStatusUpdate, ServerPublicEventObjectiveUpdate, ServerPublicEventStart, ServerQuestLuaEvent, ServerStoreOffers and 8 more.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

<a id="s2c-struct-14007b1d0"></a>
### Struct_14007b1d0 (S→C)

Fixed size: 8 bits. Used by: ServerPublicEventObjectiveStatusUpdate, ServerPublicEventObjectiveUpdate, ServerPublicEventStart.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 8 |  |

<a id="s2c-struct-14007b1f0"></a>
### Struct_14007b1f0 (S→C)

Used by: ServerPublicEventObjectiveStatusUpdate, ServerPublicEventObjectiveUpdate, ServerPublicEventStart.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Entries | array | var | count = `Field0` |
| 1.0 | &emsp;↳ Field1_0 | uint | 14 |  |
| 1.1 | &emsp;↳ Field1_1 | uint | 32 |  |

<a id="s2c-struct-14007b2d0"></a>
### Struct_14007b2d0 (S→C)

Used by: ServerPublicEventObjectiveStatusUpdate, ServerPublicEventObjectiveUpdate, ServerPublicEventStart.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | float | 32 |  |
| 4 | Field4 | uint | 32 |  |
| 5 | Field5 | uint | 3 |  |
| 6 | Variant | union | var | selected by `Field5` |

Cases of `Variant` (selected by `Field5`):

| Value(s) | Structure | Bits |
|---|---|---|
| 0 | [Struct_14007b1d0](structs.md#s2c-struct-14007b1d0) | 8 |
| 1, 2 | [Struct_14007ab50](structs.md#s2c-struct-14007ab50) | 32 |
| 3 | [Struct_14007b1f0](structs.md#s2c-struct-14007b1f0) | var |

<a id="s2c-struct-14007b490"></a>
### Struct_14007b490 (S→C)

Used by: ServerPublicEventStart.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 15 |  |
| 1 | Struct_14007b2d0 | [Struct_14007b2d0](structs.md#s2c-struct-14007b2d0) | var |  |
| 2 | Busy | uint | 1 |  |
| 3 | ElapsedTimeMs | uint | 32 |  |
| 4 | NotificationMode | uint | 32 |  |
| 5 | LocationsCount | uint | 32 |  |
| 6 | Locations | bytes | 8·n | length = `LocationsCount` × 4 bytes |
| 7 | MapRegionsCount | uint | 32 |  |
| 8 | MapRegions | array | var | count = `MapRegionsCount` |
| 8.0 | &emsp;↳ MapRegion | [MapRegion](structs.md#s2c-mapregion) | 31 |  |

<a id="s2c-struct-14007b930"></a>
### Struct_14007b930 (S→C)

Used by: ServerPublicEventEnd, ServerPublicEventPersonalStatsUpdate, ServerPublicEventStatsUpdate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | ValuesCount | uint | 5 |  |
| 2 | Values | bytes | 8·n | length = `ValuesCount` × 4 bytes |

<a id="s2c-struct-14007b9e0"></a>
### Struct_14007b9e0 (S→C)

Used by: ServerPublicEventEnd, ServerPublicEventStatsUpdate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | Struct_14007b930 | [Struct_14007b930](structs.md#s2c-struct-14007b930) | var |  |

<a id="s2c-struct-14007ba50"></a>
### Struct_14007ba50 (S→C)

Used by: ServerPublicEventEnd, ServerPublicEventStatsUpdate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TeamId | uint | 14 |  |
| 1 | UnitId | uint | 32 |  |
| 2 | Identity | [Identity](structs.md#s2c-identity) | 78 |  |
| 3 | Class | uint | 32 |  |
| 4 | Path | uint | 32 |  |
| 5 | Struct_14007b930 | [Struct_14007b930](structs.md#s2c-struct-14007b930) | var |  |

<a id="s2c-struct-14007c340"></a>
### Struct_14007c340 (S→C)

Fixed size: 33 bits. Used by: ClientEntityCommand, ServerCombatLog, ServerEntityCommand, ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 1 |  |

<a id="s2c-struct-14007c3a0"></a>
### Struct_14007c3a0 (S→C)

Fixed size: 15 bits. Used by: ServerChat, ServerQuestLuaEvent, ServerStoreOffers, Unknown_0x01b8, Unknown_0x01c1, Unknown_0x01c4.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 15 |  |

<a id="s2c-struct-14007f720"></a>
### Struct_14007f720 (S→C)

Used by: ServerCharacterList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Id | uint | 64 |  |
| 1 | Name | wstring | 1+7/15+16·n |  |
| 2 | Sex | uint | 2 |  |
| 3 | Race | uint | 5 |  |
| 4 | Class | uint | 5 |  |
| 5 | Faction | uint | 32 |  |
| 6 | Level | uint | 32 |  |
| 7 | AppearanceCount | uint | 32 |  |
| 8 | Appearance | array | var | count = `AppearanceCount` |
| 8.0 | &emsp;↳ ItemVisual | [ItemVisual](structs.md#s2c-itemvisual) | 68 |  |
| 9 | GearCount | uint | 32 |  |
| 10 | Gear | array | var | count = `GearCount` |
| 10.0 | &emsp;↳ ItemVisual | [ItemVisual](structs.md#s2c-itemvisual) | 68 |  |
| 11 | WorldId | uint | 15 |  |
| 12 | WorldZoneId | uint | 15 |  |
| 13 | RealmId | uint | 14 |  |
| 14 | WorldLocation | [WorldLocation](structs.md#s2c-worldlocation) | 160 |  |
| 15 | Path | uint | 3 |  |
| 16 | IsLocked | uint | 1 |  |
| 17 | RequiresRename | uint | 1 |  |
| 18 | GearMask | uint | 32 |  |
| 19 | LabelsCount | uint | 4 |  |
| 20 | Labels | bytes | 8·n | length = `LabelsCount` × 4 bytes |
| 21 | Values | bytes | 8·n | length = `LabelsCount` × 4 bytes |
| 22 | BonesCount | uint | 32 |  |
| 23 | Bones | bytes | 8·n | length = `BonesCount` × 4 bytes |
| 24 | LastLoggedOutDays | float | 32 |  |

<a id="s2c-struct-1400807f0"></a>
### Struct_1400807f0 (S→C)

Fixed size: 1 bits. Used by: ClientEntityCommand, ServerEntityCommand, ServerEntityCreate, ServerMatchingPvpKillNotification, ServerQuestLuaEvent.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 1 |  |

<a id="s2c-struct-140080bf0"></a>
### Struct_140080bf0 (S→C)

Fixed size: 96 bits. Matches NexusForever models: `BuffInfo`, `CombatLogLifesteal`. Used by: ServerCombatLog, ServerSpellBuffsAdd, ServerSpellBuffsUpdate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ServerUniqueId | uint | 32 |  |
| 1 | TargetUnitId | uint | 32 |  |
| 2 | Absorption | uint | 32 |  |

<a id="s2c-struct-140080c60"></a>
### Struct_140080c60 (S→C)

Fixed size: 32 bits. Used by: ServerEntityCreate, ServerPremiumRewards.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Value | float | 32 |  |

<a id="s2c-struct-140080d20"></a>
### Struct_140080d20 (S→C)

Used by: ServerGenericFloaterComplex, ServerStoryPanelCustomShow, ServerStoryPanelShow, ServerStoryTextCommunicator, ServerStoryTextUnit, ServerStoryTextUnitYell.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | wstring | 1+7/15+16·n |  |

<a id="s2c-struct-140080d30"></a>
### Struct_140080d30 (S→C)

Fixed size: 18 bits. Used by: ServerChat, ServerEntityCreate, ServerGenericFloaterComplex, ServerQuestLuaEvent, ServerStoryPanelCustomShow, ServerStoryPanelShow, ServerStoryTextCommunicator, ServerStoryTextUnit, ServerStoryTextUnitYell, Unknown_0x01b8, Unknown_0x01c1, Unknown_0x01c4.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 18 |  |

<a id="s2c-struct-140080d50"></a>
### Struct_140080d50 (S→C)

Fixed size: 21 bits. Used by: ServerGenericFloaterComplex, ServerStoryPanelCustomShow, ServerStoryPanelShow, ServerStoryTextCommunicator, ServerStoryTextUnit, ServerStoryTextUnitYell.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 21 |  |

<a id="s2c-struct-140080d70"></a>
### Struct_140080d70 (S→C)

Used by: ServerGenericFloaterComplex, ServerStoryPanelCustomShow, ServerStoryPanelShow, ServerStoryTextCommunicator, ServerStoryTextUnit, ServerStoryTextUnitYell.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | wstring | 1+7/15+16·n |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 2 |  |
| 4 | Field4 | uint | 5 |  |
| 5 | Field5 | uint | 5 |  |
| 6 | Field6 | uint | 14 |  |
| 7 | Field7 | uint | 3 |  |
| 8 | Field8 | uint | 14 |  |

<a id="s2c-struct-140080e80"></a>
### Struct_140080e80 (S→C)

Fixed size: 50 bits. Used by: ServerCombatLog, ServerEntityCreate, ServerGenericFloaterComplex, ServerMatchingPvpKillNotification, ServerStoryPanelCustomShow, ServerStoryPanelShow, ServerStoryTextCommunicator, ServerStoryTextUnit, ServerStoryTextUnitYell.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 18 |  |

<a id="s2c-struct-1400823c0"></a>
### Struct_1400823c0 (S→C)

Fixed size: 24 bits. Used by: ServerGroupInviteReceived, ServerGroupJoin, ServerGroupMemberAdd, ServerGroupMemberStatUpdate, ServerGroupRequestJoinResponse, ServerMatchingListPlayersQueuedForMap.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 16 |  |
| 1 | Field1 | uint | 8 |  |

<a id="s2c-struct-140082420"></a>
### Struct_140082420 (S→C)

Used by: ServerGroupInviteReceived, ServerGroupJoin, ServerGroupMemberAdd, ServerGroupRequestJoinResponse.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Name | wstring | 1+7/15+16·n |  |
| 1 | Faction | uint | 14 |  |
| 2 | Race | uint | 14 |  |
| 3 | Class | uint | 14 |  |
| 4 | Sex | uint | 2 |  |
| 5 | Level | uint | 7 |  |
| 6 | EffectiveLevel | uint | 7 |  |
| 7 | Path | uint | 3 |  |
| 8 | Unknown4 | uint | 17 |  |
| 9 | GroupMemberId | uint | 16 |  |
| 10 | SomeStatList | array | var | count = 5 |
| 10.0 | &emsp;↳ Struct_1400823c0 | [Struct_1400823c0](structs.md#s2c-struct-1400823c0) | 24 |  |
| 11 | Identity | [Identity](structs.md#s2c-identity) | 78 |  |
| 12 | Unknown10 | uint | 32 |  |
| 13 | Unknown11 | uint | 16 |  |
| 14 | Unknown12 | uint | 16 |  |
| 15 | Unknown13 | uint | 16 |  |
| 16 | Unknown14 | uint | 16 |  |
| 17 | Unknown15 | uint | 16 |  |
| 18 | Unknown16 | uint | 16 |  |
| 19 | Unknown17 | uint | 16 |  |
| 20 | Unknown18 | uint | 16 |  |
| 21 | Unknown19 | uint | 16 |  |
| 22 | Unknown20 | uint | 16 |  |
| 23 | Unknown21 | uint | 16 |  |
| 24 | Unknown22 | uint | 16 |  |
| 25 | Struct_1400a8bf0 | [Struct_1400a8bf0](structs.md#s2c-struct-1400a8bf0) | 93 |  |
| 26 | SyncedToGroup | uint | 1 |  |
| 27 | Unknown28 | uint | 32 |  |
| 28 | Unknown29 | uint | 32 |  |
| 29 | UnknownStruct1ListCount | uint | 32 |  |
| 30 | UnknownStruct1List | array | var | count = `UnknownStruct1ListCount` |
| 30.0 | &emsp;↳ UnknownStruct1 | [UnknownStruct1](structs.md#s2c-unknownstruct1) | 31 |  |

<a id="s2c-struct-1400828a0"></a>
### Struct_1400828a0 (S→C)

Used by: ServerGroupJoin, ServerGroupMemberAdd, ServerGroupRequestJoinResponse.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Flags | uint | 32 |  |
| 3 | Struct_140082420 | [Struct_140082420](structs.md#s2c-struct-140082420) | var |  |
| 4 | GroupIndex | uint | 32 |  |

<a id="s2c-struct-140082b00"></a>
### Struct_140082b00 (S→C)

Used by: ServerGroupInviteReceived.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | LeaderIndex | uint | 32 |  |
| 1 | InviterIndex | uint | 32 |  |
| 2 | MembersCount | uint | 32 |  |
| 3 | Members | array | var | count = `MembersCount` |
| 3.0 | &emsp;↳ Struct_140082420 | [Struct_140082420](structs.md#s2c-struct-140082420) | var |  |

<a id="s2c-struct-1400853f0"></a>
### Struct_1400853f0 (S→C)

Fixed size: 1 bits. Used by: ServerChat, ServerEntityCreate, ServerSpellExecute, ServerSpellGo, ServerSpellList, Unknown_0x01b8, Unknown_0x01c1, Unknown_0x01c4.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 1 |  |

<a id="s2c-struct-140085790"></a>
### Struct_140085790 (S→C)

Used by: ServerChat, ServerChatAccept, Unknown_0x01b8, Unknown_0x01c1, Unknown_0x01c4.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ItemGuid | uint | 64 |  |
| 1 | Item2Id | uint | 18 |  |
| 2 | MakerCharacterId | uint | 64 |  |
| 3 | CircuitData | uint | 64 |  |
| 4 | RuneData | uint | 32 |  |
| 5 | ThresholdData | uint | 64 |  |
| 6 | Unknown1 | uint | 32 |  |
| 7 | WorldRequirements | uint | 32 |  |
| 8 | Unknown2 | uint | 8 |  |
| 9 | WorldRequirementItem2Id | uint | 18 |  |
| 10 | ChargeAmountsCount | uint | 3 |  |
| 11 | ChargeAmounts | bytes | 8·n | length = `ChargeAmountsCount` × 4 bytes |
| 12 | RuneSlotItem2IdsCount | uint | 4 |  |
| 13 | RuneSlotItem2Ids | bytes | 8·n | length = `RuneSlotItem2IdsCount` × 4 bytes |

<a id="s2c-struct-140086410"></a>
### Struct_140086410 (S→C)

Used by: ServerChat.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Text | wstring | 1+7/15+16·n |  |
| 1 | FormatsCount | uint | 5 |  |
| 2 | Formats | array | var | count = `FormatsCount` |
| 2.0 | &emsp;↳ ChatFormat | [ChatFormat](structs.md#s2c-chatformat) | var |  |
| 3 | CrossFaction | uint | 1 |  |
| 4 | ChatMessageId | uint | 16 |  |

<a id="s2c-struct-14008d580"></a>
### Struct_14008d580 (S→C)

Fixed size: 80 bits. Used by: ServerPathEpisodeProgress.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PathMissionId | uint | 15 |  |
| 1 | Completed | uint | 1 |  |
| 2 | ObjectiveCompletionFlags | uint | 32 |  |
| 3 | StateFlags | uint | 32 |  |

<a id="s2c-struct-14008e3e0"></a>
### Struct_14008e3e0 (S→C)

Fixed size: 908 bits. Used by: ServerBuybackItems.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UniqueId | uint | 32 |  |
| 1 | ItemId | uint | 18 |  |
| 2 | Quantity | uint | 32 |  |
| 3 | Unk3 | uint | 64 |  |
| 4 | Unk4 | uint | 32 |  |
| 5 | Unk5 | uint | 64 |  |
| 6 | Unk6 | uint | 64 |  |
| 7 | Unk7 | uint | 18 |  |
| 8 | Unk8 | bytes | 160 | length = 20 bytes |
| 9 | Unk9 | bytes | 256 | length = 32 bytes |
| 10 | Field10 | uint | 64 |  |
| 11 | Field11 | uint | 64 |  |
| 12 | Field12 | uint | 4 |  |
| 13 | Field13 | uint | 4 |  |
| 14 | Field14 | uint | 32 |  |

<a id="s2c-struct-14008f170"></a>
### Struct_14008f170 (S→C)

Used by: ServerQuestInit.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | QuestId | uint | 15 |  |
| 1 | State | uint | 4 |  |
| 2 | QuestObjectiveId | uint | 32 |  |
| 3 | Flags | uint | 32 |  |
| 4 | ObjectivesCount | uint | 32 |  |
| 5 | Objectives | bytes | 8·n | length = `ObjectivesCount` × 4 bytes |
| 6 | QuestTimeElapsed | uint | 32 |  |
| 7 | Objectives2 | bytes | 8·n | length = `ObjectivesCount` × 4 bytes |

<a id="s2c-struct-14008f650"></a>
### Struct_14008f650 (S→C)

Fixed size: 128 bits. Used by: Server081A, Unknown_0x034c, Unknown_0x034d.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | float | 32 |  |
| 1 | Field1 | float | 32 |  |
| 2 | Field2 | float | 32 |  |
| 3 | Field3 | float | 32 |  |

<a id="s2c-struct-14008f6c0"></a>
### Struct_14008f6c0 (S→C)

Used by: ServerPetCustomisation, ServerPetCustomisationList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PetType | uint | 2 |  |
| 1 | PetObjectId | uint | 32 |  |
| 2 | PetName | wstring | 1+7/15+16·n |  |
| 3 | SlotFlairIds | bytes | 128 | length = 16 bytes |

<a id="s2c-struct-14008fcb0"></a>
### Struct_14008fcb0 (S→C)

Used by: ServerRewardTracksReload.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RewardTrackId | uint | 14 |  |
| 1 | RewardPointsEarned | uint | 32 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | RewardTrackRewardsIdsCount | uint | 32 |  |
| 4 | Unlocked | uint | 32 |  |
| 5 | RewardTrackRewardsIds | bytes | 8·n | length = `RewardTrackRewardsIdsCount` × 4 bytes |
| 6 | IsActive | uint | 1 |  |

<a id="s2c-struct-140090730"></a>
### Struct_140090730 (S→C)

Fixed size: 448 bits. Used by: ServerGuildBankWithdraw, ServerGuildJoin.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | BankMoneyWithdrawnToday | uint | 64 |  |
| 1 | BankTabWithdrawCount | bytes | 320 | length = 40 bytes |
| 2 | BankRepairMoneyToday | uint | 64 |  |

<a id="s2c-struct-140090840"></a>
### Struct_140090840 (S→C)

Used by: ServerGuildInit, ServerGuildJoin.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GuildId | uint | 64 |  |
| 1 | GuildName | wstring | 1+7/15+16·n |  |
| 2 | Flags | uint | 32 |  |
| 3 | Type | uint | 4 |  |
| 4 | Ranks | array | var | count = 10 |
| 4.0 | &emsp;↳ GuildRank | [GuildRank](structs.md#s2c-guildrank) | var |  |
| 5 | GuildStandard | [GuildStandard](structs.md#s2c-guildstandard) | 168 |  |
| 6 | MemberCount | uint | 32 |  |
| 7 | OnlineMemberCount | uint | 32 |  |
| 8 | Influence | uint | 32 |  |
| 9 | BonusInfluenceRemaining | uint | 32 |  |
| 10 | Money | uint | 64 |  |
| 11 | WarCoins | uint | 32 |  |
| 12 | BankTabCount | uint | 32 |  |
| 13 | BankTabNames | array | var | count = 10 |
| 13.0 | &emsp;↳ Str | wstring | 1+7/15+16·n |  |
| 14 | GetBuffer | bytes | 128 | length = 16 bytes |
| 15 | ActivePerksCount | uint | 32 |  |
| 16 | ActivePerks | array | var | count = `ActivePerksCount` |
| 16.0 | &emsp;↳ ActivePerk | [ActivePerk](structs.md#s2c-activeperk) | 46 |  |
| 17 | MessageOfTheDay | wstring | 1+7/15+16·n |  |
| 18 | GuildInfo | wstring | 1+7/15+16·n |  |
| 19 | QueueState | uint | 3 |  |
| 20 | PvPRating | [PvPRating](structs.md#s2c-pvprating) | 192 |  |
| 21 | GuildCreationDateInDays | float | 32 |  |

<a id="s2c-struct-140091140"></a>
### Struct_140091140 (S→C)

Fixed size: 369 bits. Used by: ServerGuildEventLog, ServerGuildEventLogChange.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | EventLogId | uint | 64 |  |
| 1 | EventType | uint | 17 |  |
| 2 | Field2 | bytes | 256 | length = 32 bytes |
| 3 | Field3 | float | 32 |  |

<a id="s2c-struct-140091390"></a>
### Struct_140091390 (S→C)

Used by: ServerRecruitmentGuildsUpdate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GuildId | uint | 64 |  |
| 1 | GuildName | wstring | 1+7/15+16·n |  |
| 2 | GuildMasterName | wstring | 1+7/15+16·n |  |
| 3 | Field3 | uint | 16 |  |
| 4 | Field4 | uint | 16 |  |
| 5 | Field5 | uint | 3 |  |

<a id="s2c-struct-140095ed0"></a>
### Struct_140095ed0 (S→C)

Fixed size: 50 bits. Matches NexusForever models: `InstancePortalEntityModel`, `TrapEntityModel`. Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CreatureId | uint | 18 |  |
| 1 | RemainingTimeMs | uint | 32 |  |

<a id="s2c-struct-140095fb0"></a>
### Struct_140095fb0 (S→C)

Fixed size: 26 bits. Matches NexusForever models: `AiTurretEntityModel`, `CollectableUnitEntityModel`, `NonPlayerEntityModel`, `PlatformEntityModel`, `SimpleCollidableEntityModel`, `SimpleEntityModel`. Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CreatureId | uint | 18 |  |
| 1 | QuestChecklistIdx | uint | 8 |  |

<a id="s2c-struct-1400962d0"></a>
### Struct_1400962d0 (S→C)

Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Id | uint | 64 |  |
| 1 | RealmId | uint | 14 |  |
| 2 | Name | wstring | 1+7/15+16·n |  |
| 3 | Race | uint | 5 |  |
| 4 | Class | uint | 5 |  |
| 5 | Sex | uint | 2 |  |
| 6 | GroupId | uint | 64 |  |
| 7 | PetIdListCount | uint | 8 |  |
| 8 | PetIdList | bytes | 8·n | length = `PetIdListCount` × 4 bytes |
| 9 | GuildName | wstring | 1+7/15+16·n |  |
| 10 | GuildType | uint | 4 |  |
| 11 | GuildIdsCount | uint | 5 |  |
| 12 | GuildIds | bytes | 8·n | length = `GuildIdsCount` × 8 bytes |
| 13 | BonesCount | uint | 6 |  |
| 14 | Bones | bytes | 8·n | length = `BonesCount` × 4 bytes |
| 15 | PvPFlag | uint | 3 |  |
| 16 | Unknown4C | uint | 8 |  |
| 17 | Title | uint | 14 |  |

<a id="s2c-struct-1400965c0"></a>
### Struct_1400965c0 (S→C)

Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Name | wstring | 1+7/15+16·n |  |
| 1 | BoundsCount | uint | 8 |  |
| 2 | Bounds | array | var | count = `BoundsCount` |
| 2.0 | &emsp;↳ Type | uint | 2 |  |
| 2.1 | &emsp;↳ Vector3 | [Vector3](structs.md#s2c-vector3) | 96 |  |
| 2.2 | &emsp;↳ Vector32 | [Vector3](structs.md#s2c-vector3) | 96 |  |
| 2.3 | &emsp;↳ Radius | float | 32 |  |

<a id="s2c-struct-1400966e0"></a>
### Struct_1400966e0 (S→C)

Fixed size: 37 bits. Used by: ServerEntityCreate, ServerVehiclePassengerAdd.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SeatType | uint | 2 |  |
| 1 | SeatPosition | uint | 3 |  |
| 2 | UnitId | uint | 32 |  |

<a id="s2c-struct-140096750"></a>
### Struct_140096750 (S→C)

Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CreatureId | uint | 18 |  |
| 1 | UnitVehicleId | uint | 14 |  |
| 2 | PassengersCount | uint | 3 |  |
| 3 | Passengers | array | var | count = `PassengersCount` |
| 3.0 | &emsp;↳ Struct_1400966e0 | [Struct_1400966e0](structs.md#s2c-struct-1400966e0) | 37 |  |

<a id="s2c-struct-140096850"></a>
### Struct_140096850 (S→C)

Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CreatureId | uint | 18 |  |
| 1 | UnitVehicleId | uint | 14 |  |
| 2 | OwnerId | uint | 32 |  |
| 3 | PassengersCount | uint | 3 |  |
| 4 | Passengers | array | var | count = `PassengersCount` |
| 4.0 | &emsp;↳ Struct_1400966e0 | [Struct_1400966e0](structs.md#s2c-struct-1400966e0) | 37 |  |

<a id="s2c-struct-140096970"></a>
### Struct_140096970 (S→C)

Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Id | uint | 64 |  |
| 1 | RealmId | uint | 14 |  |
| 2 | Name | wstring | 1+7/15+16·n |  |
| 3 | Race | uint | 5 |  |
| 4 | Class | uint | 5 |  |
| 5 | Sex | uint | 2 |  |
| 6 | GroupId | uint | 64 |  |
| 7 | GuildName | wstring | 1+7/15+16·n |  |
| 8 | GuildType | uint | 4 |  |
| 9 | GuildIdsCount | uint | 5 |  |
| 10 | GuildIds | bytes | 8·n | length = `GuildIdsCount` × 8 bytes |
| 11 | BonesCount | uint | 6 |  |
| 12 | Bones | bytes | 8·n | length = `BonesCount` × 4 bytes |
| 13 | Title | uint | 14 |  |

<a id="s2c-struct-140096e20"></a>
### Struct_140096e20 (S→C)

Fixed size: 32 bits. Matches NexusForever models: `HousingHarvestPlugEntityModel`, `HousingPlantEntityModel`. Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 18 |  |
| 1 | Field1 | uint | 14 |  |

<a id="s2c-struct-140096e80"></a>
### Struct_140096e80 (S→C)

Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CreatureId | uint | 18 |  |
| 1 | Unknown1Count | uint | 16 |  |
| 2 | Unknown1 | bytes | 8·n | length = `Unknown1Count` × 4 bytes |

<a id="s2c-struct-140096f30"></a>
### Struct_140096f30 (S→C)

Fixed size: 78 bits. Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ActivePropId | uint | 64 |  |
| 1 | SocketId | uint | 14 |  |

<a id="s2c-struct-140096f80"></a>
### Struct_140096f80 (S→C)

Fixed size: 17 bits. Used by: ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Unknown1 | uint | 17 |  |

<a id="s2c-struct-140097ae0"></a>
### Struct_140097ae0 (S→C)

Fixed size: 475 bits. Used by: ServerVendorItemsUpdated.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Index | uint | 32 |  |
| 1 | Unknown1 | uint | 4 |  |
| 2 | ItemId | uint | 32 |  |
| 3 | Unknown3 | uint | 32 |  |
| 4 | Unknown4 | uint | 32 |  |
| 5 | Unknown5 | uint | 17 |  |
| 6 | Unknown6 | uint | 32 |  |
| 7 | CategoryIndex | uint | 32 |  |
| 8 | Unknown8 | uint | 32 |  |
| 9 | Unknown9 | uint | 64 |  |
| 10 | Field10 | uint | 32 |  |
| 11 | Entries | array | var | count = 2 |
| 11.0 | &emsp;↳ Field11_0 | uint | 3 |  |
| 11.1 | &emsp;↳ Field11_1 | uint | 32 |  |
| 11.2 | &emsp;↳ Field11_2 | uint | 32 |  |

<a id="s2c-struct-1400988f0"></a>
### Struct_1400988f0 (S→C)

Used by: ServerMatchingQueueJoin.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MatchType | uint | 5 |  |
| 1 | MatchingGameMapIdsCount | uint | 32 |  |
| 2 | MatchingGameMapIds | bytes | 8·n | length = `MatchingGameMapIdsCount` × 4 bytes |
| 3 | MatchingGameType | uint | 14 |  |
| 4 | QueueFlags | uint | 32 |  |

<a id="s2c-struct-1400993d0"></a>
### Struct_1400993d0 (S→C)

Fixed size: 83 bits. Used by: ServerMatchingPvpKillNotification.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | Field1 | uint | 64 |  |
| 2 | Field2 | uint | 5 |  |

<a id="s2c-struct-140099c90"></a>
### Struct_140099c90 (S→C)

Used by: ServerAuctionBidPosted, ServerAuctionBidResult, ServerAuctionCancelResult, ServerAuctionExpired, ServerAuctionOutbid, ServerAuctionPostResult, ServerAuctionSearchResults, ServerAuctionWon, ServerOwnedItemAuctions.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AuctionId | uint | 64 |  |
| 1 | OwnerCharacterId | uint | 64 |  |
| 2 | MinimumBid | uint | 64 |  |
| 3 | BuyoutPrice | uint | 64 |  |
| 4 | CurrentBid | uint | 64 |  |
| 5 | TopBidderCharacterId | uint | 64 |  |
| 6 | ExpirationTime | uint | 64 |  |
| 7 | Item2Id | uint | 18 |  |
| 8 | Quantity | uint | 32 |  |
| 9 | WorldRequirement_Item2Id | uint | 18 |  |
| 10 | UnknownArrayCount | uint | 3 |  |
| 11 | UnknownArray | bytes | 8·n | length = `UnknownArrayCount` × 4 bytes |
| 12 | CircuitData | uint | 64 |  |
| 13 | GlyphData | uint | 32 |  |
| 14 | ThresholdData | uint | 64 |  |
| 15 | Unknown2 | uint | 32 |  |

<a id="s2c-struct-14009cf80"></a>
### Struct_14009cf80 (S→C)

Matches NexusForever models: `Community`, `Residence`. Used by: ServerHousingRandomCommunityList, ServerHousingRandomResidenceList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Name | wstring | 1+7/15+16·n |  |
| 3 | CommunityLeader | wstring | 1+7/15+16·n |  |

<a id="s2c-struct-14009e4a0"></a>
### Struct_14009e4a0 (S→C)

Fixed size: 611 bits. Used by: ServerHousingPlots.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PlotPropertyIndex | uint | 32 |  |
| 1 | PlugItemId | uint | 32 |  |
| 2 | PlugFacing | uint | 32 |  |
| 3 | PlotInfoId | uint | 32 |  |
| 4 | HousingContributionTotals | bytes | 160 | length = 20 bytes |
| 5 | HousingDecayTotals | bytes | 160 | length = 20 bytes |
| 6 | HousingUpkeepCharges | uint | 32 |  |
| 7 | HousingUpkeepTime | float | 32 |  |
| 8 | BuildState | uint | 3 |  |
| 9 | BuildStage | uint | 32 |  |
| 10 | BuildBonus | float | 32 |  |
| 11 | BuildStartTime | float | 32 |  |

<a id="s2c-struct-14009e5e0"></a>
### Struct_14009e5e0 (S→C)

Used by: ServerHousingPlots.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PlotsCount | uint | 32 |  |
| 1 | Plots | array | var | count = `PlotsCount` |
| 1.0 | &emsp;↳ Struct_14009e4a0 | [Struct_14009e4a0](structs.md#s2c-struct-14009e4a0) | 611 |  |

<a id="s2c-struct-14009f0a0"></a>
### Struct_14009f0a0 (S→C)

Fixed size: 86 bits. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CasterId | uint | 32 |  |
| 1 | TargetId | uint | 32 |  |
| 2 | SpellId | uint | 18 |  |
| 3 | CombatResult | uint | 4 |  |

<a id="s2c-struct-14009f120"></a>
### Struct_14009f120 (S→C)

Fixed size: 118 bits. Matches NexusForever models: `CombatLogAbsorption`, `CombatLogModifyInterruptArmor`. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AbsorptionAmount | uint | 32 |  |
| 1 | Struct_14009f0a0 | [Struct_14009f0a0](structs.md#s2c-struct-14009f0a0) | 86 |  |

<a id="s2c-struct-14009f280"></a>
### Struct_14009f280 (S→C)

Fixed size: 292 bits. Matches NexusForever models: `CombatLogDamage`, `CombatLogMultiHit`, `CombatLogMultiHitShields`. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | DamageAmount | uint | 32 |  |
| 1 | RawDamage | uint | 32 |  |
| 2 | Shield | uint | 32 |  |
| 3 | Absorption | uint | 32 |  |
| 4 | Overkill | uint | 32 |  |
| 5 | GlanceAmount | uint | 32 |  |
| 6 | BTargetVulnerable | uint | 1 |  |
| 7 | BKilled | uint | 1 |  |
| 8 | BPeriodic | uint | 1 |  |
| 9 | DamageType | uint | 3 |  |
| 10 | EffectType | uint | 8 |  |
| 11 | Struct_14009f0a0 | [Struct_14009f0a0](structs.md#s2c-struct-14009f0a0) | 86 |  |

<a id="s2c-struct-14009f4f0"></a>
### Struct_14009f4f0 (S→C)

Fixed size: 86 bits. Matches NexusForever models: `CombatLogDelayDeath`, `CombatLogImmune`, `CombatLogKillPvP`. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_14009f0a0 | [Struct_14009f0a0](structs.md#s2c-struct-14009f0a0) | 86 |  |

<a id="s2c-struct-14009f500"></a>
### Struct_14009f500 (S→C)

Fixed size: 137 bits. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 1 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 18 |  |
| 3 | Struct_14009f0a0 | [Struct_14009f0a0](structs.md#s2c-struct-14009f0a0) | 86 |  |

<a id="s2c-struct-14009f580"></a>
### Struct_14009f580 (S→C)

Fixed size: 190 bits. Matches NexusForever models: `CombatLogHeal`, `CombatLogMultiHeal`. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | HealAmount | uint | 32 |  |
| 1 | Overheal | uint | 32 |  |
| 2 | Absorption | uint | 32 |  |
| 3 | EffectType | uint | 8 |  |
| 4 | Struct_14009f0a0 | [Struct_14009f0a0](structs.md#s2c-struct-14009f0a0) | 86 |  |

<a id="s2c-struct-14009f610"></a>
### Struct_14009f610 (S→C)

Fixed size: 133 bits. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | HealedUnitId | uint | 32 |  |
| 1 | HealAmount | uint | 32 |  |
| 2 | Vital | uint | 5 |  |
| 3 | Overheal | uint | 32 |  |
| 4 | Absorption | uint | 32 |  |

<a id="s2c-struct-14009f6b0"></a>
### Struct_14009f6b0 (S→C)

Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | DamageAmount | uint | 32 |  |
| 1 | DamageType | uint | 3 |  |
| 2 | Shield | uint | 32 |  |
| 3 | Absorption | uint | 32 |  |
| 4 | Overkill | uint | 32 |  |
| 5 | GlanceAmount | uint | 32 |  |
| 6 | BTargetVulnerable | uint | 1 |  |
| 7 | HealedUnitsCount | uint | 32 |  |
| 8 | HealedUnits | array | var | count = `HealedUnitsCount` |
| 8.0 | &emsp;↳ Struct_14009f610 | [Struct_14009f610](structs.md#s2c-struct-14009f610) | 133 |  |
| 9 | Struct_14009f0a0 | [Struct_14009f0a0](structs.md#s2c-struct-14009f0a0) | 86 |  |

<a id="s2c-struct-14009f8a0"></a>
### Struct_14009f8a0 (S→C)

Fixed size: 87 bits. Matches NexusForever models: `CombatLogDeflect`, `CombatLogMount`. Used by: ServerCombatLog.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | BMultiHit | uint | 1 |  |
| 1 | Struct_14009f0a0 | [Struct_14009f0a0](structs.md#s2c-struct-14009f0a0) | 86 |  |

<a id="s2c-struct-1400a06d0"></a>
### Struct_1400a06d0 (S→C)

Used by: Unknown_0x01ef.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 14 |  |
| 2 | Field2 | uint | 64 |  |
| 3 | Field3 | uint | 32 |  |
| 4 | Field4 | uint | 32 |  |
| 5 | Field5 | uint | 8 |  |
| 6 | Field6 | uint | 8 |  |
| 7 | Entries | array | var | count = `Field6` |
| 7.0 | &emsp;↳ Field7_0 | uint | 5 |  |
| 7.1 | &emsp;↳ Field7_1 | uint | 32 |  |
| 7.2 | &emsp;↳ Field7_2 | uint | 32 |  |

<a id="s2c-struct-1400a0960"></a>
### Struct_1400a0960 (S→C)

Used by: Unknown_0x007e.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Entries | array | var | count = `Field1` |
| 2.0 | &emsp;↳ Field2_0 | uint | 14 |  |
| 2.1 | &emsp;↳ Field2_1 | uint | 64 |  |

<a id="s2c-struct-1400a0c90"></a>
### Struct_1400a0c90 (S→C)

Used by: ServerStoreOffers.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | E | union | var | selected by `Field0` |
| 2 | Field2 | uint | 32 |  |

Cases of `E` (selected by `Field0`):

| Value(s) | Structure | Bits |
|---|---|---|
| 0 | [Struct_14007c3a0](structs.md#s2c-struct-14007c3a0) | 15 |
| 1 | [Struct_14007a040](structs.md#s2c-struct-14007a040) | 64 |
| 2 | [Struct_14007ab50](structs.md#s2c-struct-14007ab50) | 32 |

<a id="s2c-struct-1400a0dc0"></a>
### Struct_1400a0dc0 (S→C)

Used by: ServerStoreOffers.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Id | uint | 32 |  |
| 1 | Name | wstring | 1+7/15+16·n |  |
| 2 | Description | wstring | 1+7/15+16·n |  |
| 3 | Field3 | bytes | 64 | length = 8 bytes |
| 4 | DisplayFlags | uint | 32 |  |
| 5 | Unknown6 | uint | 64 |  |
| 6 | Unknown7 | uint | 8 |  |
| 7 | CurrencyDataCount | uint | 32 |  |
| 8 | CurrencyData | array | var | count = `CurrencyDataCount` |
| 8.0 | &emsp;↳ OfferCurrencyData | [OfferCurrencyData](structs.md#s2c-offercurrencydata) | 199 |  |
| 9 | ItemDataCount | uint | 32 |  |
| 10 | ItemData | array | var | count = `ItemDataCount` |
| 10.0 | &emsp;↳ Struct_1400a0c90 | [Struct_1400a0c90](structs.md#s2c-struct-1400a0c90) | var |  |

<a id="s2c-struct-1400a0fa0"></a>
### Struct_1400a0fa0 (S→C)

Used by: ServerStoreOffers.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Id | uint | 32 |  |
| 1 | DisplayFlags | uint | 32 |  |
| 2 | Name | wstring | 1+7/15+16·n |  |
| 3 | Description | wstring | 1+7/15+16·n |  |
| 4 | DisplayInfoOverride | uint | 14 |  |
| 5 | OffersCount | uint | 32 |  |
| 6 | Offers | array | var | count = `OffersCount` |
| 6.0 | &emsp;↳ Struct_1400a0dc0 | [Struct_1400a0dc0](structs.md#s2c-struct-1400a0dc0) | var |  |
| 7 | CategoriesCount | uint | 32 |  |
| 8 | Categories | bytes | 8·n | length = `CategoriesCount` × 4 bytes |
| 9 | Categories2 | bytes | 8·n | length = `CategoriesCount` × 4 bytes |

<a id="s2c-struct-1400a14c0"></a>
### Struct_1400a14c0 (S→C)

Used by: Unknown_0x098e.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 64 |  |
| 2 | Field2 | uint | 5 |  |
| 3 | Field3 | uint | 3 |  |
| 4 | Field4 | float | 32 |  |
| 5 | Field5 | wstring | 1+7/15+16·n |  |
| 6 | Field6 | uint | 1 |  |
| 7 | Field7 | uint | 64 |  |
| 8 | Field8 | uint | 32 |  |

<a id="s2c-struct-1400a2eb0"></a>
### Struct_1400a2eb0 (S→C)

Used by: ServerPlayerInfoFullResponse.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ResultCode | uint | 3 |  |
| 1 | RealmId | uint | 14 |  |
| 2 | Id | uint | 64 |  |
| 3 | Field3 | uint | 16 |  |
| 4 | Field4 | bytes | 8·n | length = `Field3` × 2 bytes; UTF-16 text: 16-bit length, then that many 16-bit units (as NexusForever WriteStringFixed) |
| 5 | Faction | uint | 14 |  |

<a id="s2c-struct-1400a35a0"></a>
### Struct_1400a35a0 (S→C)

Fixed size: 174 bits. Used by: Unknown_0x038f.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | Field1 | uint | 64 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 32 |  |
| 4 | Field4 | uint | 32 |  |

<a id="s2c-struct-1400a3850"></a>
### Struct_1400a3850 (S→C)

Fixed size: 480 bits. Used by: ServerProfessionsLoad.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TradeskillId | uint | 32 |  |
| 1 | TradeskillXp | uint | 32 |  |
| 2 | IsActive | uint | 32 |  |
| 3 | PropertyProficiencyFlags | uint | 32 |  |
| 4 | TalentPoints | uint | 32 |  |
| 5 | TradeskillTalentTierIds | bytes | 320 | length = 40 bytes |

<a id="s2c-struct-1400a41d0"></a>
### Struct_1400a41d0 (S→C)

Used by: Unknown_0x034e.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | wstring | 1+7/15+16·n |  |
| 1 | Field1 | uint | 64 |  |
| 2 | Field2 | uint | 64 |  |
| 3 | Field3 | uint | 64 |  |
| 4 | Field4 | uint | 64 |  |
| 5 | Field5 | uint | 64 |  |

<a id="s2c-struct-1400a4390"></a>
### Struct_1400a4390 (S→C)

Fixed size: 514 bits. Used by: ServerCostumeList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Index | uint | 32 |  |
| 1 | VisibilityMask | uint | 32 |  |
| 2 | Type | uint | 2 |  |
| 3 | Item2Ids | bytes | 224 | length = 28 bytes |
| 4 | DyeData | bytes | 224 | length = 28 bytes |

<a id="s2c-struct-1400a8900"></a>
### Struct_1400a8900 (S→C)

Fixed size: 128 bits. Used by: ServerNewRealm, ServerRealmInfo.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 16 |  |
| 2 | Port | uint | 16 |  |
| 3 | SessionKey | bytes | 64 | length = 8 bytes |

<a id="s2c-struct-1400a8b70"></a>
### Struct_1400a8b70 (S→C)

Fixed size: 48 bits. Used by: ClientEntityCommand, ServerEntityCommand, ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | FormationDataX | uint | 16 |  |
| 1 | FormationDataY | uint | 16 |  |
| 2 | FormationDataZ | uint | 16 |  |

<a id="s2c-struct-1400a8bf0"></a>
### Struct_1400a8bf0 (S→C)

Fixed size: 93 bits. Used by: ServerGroupInviteReceived, ServerGroupJoin, ServerGroupMemberAdd, ServerGroupRequestJoinResponse, ServerGroupUpdatePlayerRealm.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Realm | uint | 14 |  |
| 1 | WorldZoneId | uint | 15 |  |
| 2 | MapId | uint | 32 |  |
| 3 | PhaseId | uint | 32 |  |

<a id="s2c-struct-1400a9450"></a>
### Struct_1400a9450 (S→C)

Fixed size: 676 bits. Used by: ServerMailAvailable.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Item2Id | uint | 18 |  |
| 1 | StackCount | uint | 32 |  |
| 2 | Charges | uint | 32 |  |
| 3 | ItemRandomCircuitData | uint | 64 |  |
| 4 | ItemRandomGlyphData | uint | 32 |  |
| 5 | ThresholdData | uint | 64 |  |
| 6 | Unknown7 | uint | 18 |  |
| 7 | Item2IdMicrochip | bytes | 160 | length = 20 bytes |
| 8 | Item2IdGlyph | bytes | 256 | length = 32 bytes |

<a id="s2c-struct-1400aa2b0"></a>
### Struct_1400aa2b0 (S→C)

Fixed size: 516 bits. Used by: ServerP2PTradeUpdateItem.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TradeIndex | uint | 32 |  |
| 1 | OwnerUnitId | uint | 32 |  |
| 2 | Item2Id | uint | 18 |  |
| 3 | ItemGuid | uint | 64 |  |
| 4 | Quantity | uint | 32 |  |
| 5 | Unknown1_64bit | uint | 64 |  |
| 6 | Unknown2_32bit | uint | 32 |  |
| 7 | Unknown3_64bit | uint | 64 |  |
| 8 | Unknown4_18bit | uint | 18 |  |
| 9 | UnknownArray | bytes | 160 | length = 20 bytes |

<a id="s2c-struct-1400aa930"></a>
### Struct_1400aa930 (S→C)

Fixed size: 598 bits. Used by: ServerChallengeUpdate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ChallengeId | uint | 14 |  |
| 1 | Type | uint | 4 |  |
| 2 | TargetGroupId | uint | 32 |  |
| 3 | QualifyCount | uint | 32 |  |
| 4 | QualityTotal | uint | 32 |  |
| 5 | CurrentCount | uint | 32 |  |
| 6 | GoalCount | uint | 32 |  |
| 7 | ObjectiveCompletion | uint | 32 |  |
| 8 | CurrentTier | uint | 32 |  |
| 9 | LastRewardTier | uint | 32 |  |
| 10 | CompletionCount | uint | 32 |  |
| 11 | Unlocked | uint | 1 |  |
| 12 | Activated | uint | 1 |  |
| 13 | OnCooldown | uint | 1 |  |
| 14 | LeftArea | uint | 1 |  |
| 15 | TimeActivatedDt | uint | 32 |  |
| 16 | TimeTotalActive | uint | 32 |  |
| 17 | TimeCooldownDt | uint | 32 |  |
| 18 | TimeTotalCooldown | uint | 32 |  |
| 19 | TimeAreaFailDt | uint | 32 |  |
| 20 | TimeTotalAreaFail | uint | 32 |  |
| 21 | TierGoalCount | bytes | 96 | length = 12 bytes |

<a id="s2c-struct-1400ab410"></a>
### Struct_1400ab410 (S→C)

Fixed size: 65 bits. Used by: ServerHazardModifiers.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Multiplier | float | 32 |  |
| 1 | Offset | float | 32 |  |
| 2 | Suspended | uint | 1 |  |

<a id="s2c-struct-1400ac590"></a>
### Struct_1400ac590 (S→C)

Used by: ServerRealmList, ServerRealmMessages.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 8 |  |
| 2 | Entries | array | var | count = `Field1` |
| 2.0 | &emsp;↳ Field2_0 | wstring | 1+7/15+16·n |  |

<a id="s2c-struct-1400ace10"></a>
### Struct_1400ace10 (S→C)

Used by: ServerPremiumRewards.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RewardPropertyId | uint | 6 |  |
| 1 | Data | uint | 32 |  |
| 2 | ModifierType | uint | 2 |  |
| 3 | U | union | var | selected by `ModifierType` |

Cases of `U` (selected by `ModifierType`):

| Value(s) | Structure | Bits |
|---|---|---|
| 0, 2 | [Struct_140080c60](structs.md#s2c-struct-140080c60) | 32 |
| 1 | [Struct_14007ab50](structs.md#s2c-struct-14007ab50) | 32 |

<a id="s2c-struct-1400ad1b0"></a>
### Struct_1400ad1b0 (S→C)

Fixed size: 2240 bits. Used by: ServerLogoutUpdate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Xp | uint | 32 |  |
| 1 | ElderPoints | uint | 32 |  |
| 2 | Field2 | bytes | 960 | length = 120 bytes |
| 3 | Field3 | bytes | 1216 | length = 152 bytes |

<a id="s2c-struct-1400ad350"></a>
### Struct_1400ad350 (S→C)

Fixed size: 97 bits. Matches NexusForever models: `SetPositionCommand`, `SetRotationCommand`, `SetRotationFacePositionCommand`. Used by: ClientEntityCommand, ServerEntityCommand, ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PositionX | float | 32 |  |
| 1 | PositionY | float | 32 |  |
| 2 | PositionZ | float | 32 |  |
| 3 | Blend | uint | 1 |  |

<a id="s2c-struct-1400ad750"></a>
### Struct_1400ad750 (S→C)

Used by: ClientEntityCommand, ServerEntityCommand, ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PositionsCount | uint | 10 |  |
| 1 | Times | bytes | 8·n | length = `PositionsCount` × 4 bytes |
| 2 | Entries | array | var | count = `PositionsCount` |
| 2.0 | &emsp;↳ Vector3 | [Vector3](structs.md#s2c-vector3) | 96 |  |
| 3 | Type | uint | 2 |  |
| 4 | Offset | uint | 32 |  |
| 5 | Blend | uint | 1 |  |

<a id="s2c-struct-1400ae180"></a>
### Struct_1400ae180 (S→C)

Used by: ClientEntityCommand, ServerEntityCommand, ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SplineIdsCount | uint | 10 |  |
| 1 | SplineIds | bytes | 8·n | length = `SplineIdsCount` × 4 bytes |
| 2 | Field2 | uint | 16 |  |
| 3 | Position | float | 32 |  |
| 4 | TakeoffLocationHeight | float | 32 |  |
| 5 | LandingLocationHeight | float | 32 |  |
| 6 | Struct_1400a8b70 | [Struct_1400a8b70](structs.md#s2c-struct-1400a8b70) | 48 |  |
| 7 | Mode | uint | 4 |  |
| 8 | Offset | uint | 32 |  |
| 9 | MultiSplineFlags | uint | 32 |  |
| 10 | Blend | uint | 1 |  |
| 11 | IsContinuing | uint | 1 |  |

<a id="s2c-struct-1400ae640"></a>
### Struct_1400ae640 (S→C)

Fixed size: 49 bits. Matches NexusForever models: `SetMoveCommand`, `SetVelocityCommand`. Used by: ClientEntityCommand, ServerEntityCommand, ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_1400a8b70 | [Struct_1400a8b70](structs.md#s2c-struct-1400a8b70) | 48 |  |
| 1 | Blend | uint | 1 |  |

<a id="s2c-struct-1400ae800"></a>
### Struct_1400ae800 (S→C)

Used by: ClientEntityCommand, ServerEntityCommand, ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TimesCount | uint | 10 |  |
| 1 | Times | bytes | 8·n | length = `TimesCount` × 4 bytes |
| 2 | Velocities | bytes | 8·n | length = `TimesCount` × 6 bytes |
| 3 | Type | uint | 2 |  |
| 4 | Offset | uint | 32 |  |
| 5 | Blend | uint | 1 |  |

<a id="s2c-struct-1400aecb0"></a>
### Struct_1400aecb0 (S→C)

Used by: ClientEntityCommand, ServerEntityCommand, ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SplineIdsCount | uint | 10 |  |
| 1 | SplineIds | bytes | 8·n | length = `SplineIdsCount` × 4 bytes |
| 2 | Speed | uint | 16 |  |
| 3 | Position | float | 32 |  |
| 4 | TakeoffLocationHeight | float | 32 |  |
| 5 | LandingLocationHeight | float | 32 |  |
| 6 | Mode | uint | 4 |  |
| 7 | Offset | uint | 32 |  |
| 8 | MultiSplineFlags | uint | 32 |  |
| 9 | Blend | uint | 1 |  |

<a id="s2c-struct-1400af480"></a>
### Struct_1400af480 (S→C)

Used by: ClientEntityCommand, ServerEntityCommand, ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TimesCount | uint | 8 |  |
| 1 | Times | bytes | 8·n | length = `TimesCount` × 4 bytes |
| 2 | Scales | array | var | count = `TimesCount` |
| 2.0 | &emsp;↳ Scale | uint | 16 |  |
| 3 | Type | uint | 2 |  |
| 4 | Offset | uint | 32 |  |
| 5 | Blend | uint | 1 |  |

<a id="s2c-struct-1400af6c0"></a>
### Struct_1400af6c0 (S→C)

Used by: ClientEntityCommand, ServerEntityCommand, ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TimesCount | uint | 8 |  |
| 1 | Times | bytes | 8·n | length = `TimesCount` × 4 bytes |
| 2 | States | bytes | 8·n | length = `TimesCount` × 4 bytes |
| 3 | Offset | uint | 32 |  |

<a id="s2c-struct-1400af930"></a>
### Struct_1400af930 (S→C)

Used by: ClientEntityCommand, ServerEntityCommand, ServerEntityCreate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Command | uint | 5 |  |
| 1 | Model | union | var | selected by `Command` |

Cases of `Model` (selected by `Command`):

| Value(s) | Structure | Bits | NexusForever model(s) |
|---|---|---|---|
| 0, 1, 24, 27 | [Struct_14007ab50](structs.md#s2c-struct-14007ab50) | 32 | SetTimeCommand (0), SetPlatformCommand (1), SetStateCommand (24), SetModeCommand (27) |
| 2, 14, 19 | [Struct_1400ad350](structs.md#s2c-struct-1400ad350) | 97 | SetPositionCommand (2), SetRotationCommand (14), SetRotationFacePositionCommand (19) |
| 3, 15 | [Struct_1400ad750](structs.md#s2c-struct-1400ad750) | var | SetPositionKeysCommand (3), SetRotationKeysCommand (15) |
| 4 | [SetPositionPathCommand](structs.md#s2c-setpositionpathcommand) | var | SetPositionPathCommand |
| 5 | [SetPositionSplineCommand](structs.md#s2c-setpositionsplinecommand) | 183 | SetPositionSplineCommand |
| 6 | [Struct_1400ae180](structs.md#s2c-struct-1400ae180) | var | SetPositionMultiSplineCommand |
| 7 | [SetPositionProjectileCommand](structs.md#s2c-setpositionprojectilecommand) | 289 | SetPositionProjectileCommand |
| 8, 11 | [Struct_1400ae640](structs.md#s2c-struct-1400ae640) | 49 | SetVelocityCommand (8), SetMoveCommand (11) |
| 9, 12 | [Struct_1400ae800](structs.md#s2c-struct-1400ae800) | var | SetVelocityKeysCommand (9), SetMoveKeysCommand (12) |
| 10, 13, 21, 26, 29 | [Struct_1400807f0](structs.md#s2c-struct-1400807f0) | 1 | SetVelocityDefaultsCommand (10), SetMoveDefaultsCommand (13), SetRotationDefaultsCommand (21), SetStateDefaultCommand (26), SetModeDefaultCommand (29) |
| 16 | [SetRotationSplineCommand](structs.md#s2c-setrotationsplinecommand) | 118 | SetRotationSplineCommand |
| 17 | [Struct_1400aecb0](structs.md#s2c-struct-1400aecb0) | var | SetRotationMultiSplineCommand |
| 18 | [Struct_14007c340](structs.md#s2c-struct-14007c340) | 33 | SetRotationFaceUnitCommand |
| 20 | [SetRotationSpinCommand](structs.md#s2c-setrotationspincommand) | 177 | SetRotationSpinCommand |
| 22 | [SetScaleCommand](structs.md#s2c-setscalecommand) | 17 | SetScaleCommand |
| 23 | [Struct_1400af480](structs.md#s2c-struct-1400af480) | var | SetScaleKeysCommand |
| 25, 28 | [Struct_1400af6c0](structs.md#s2c-struct-1400af6c0) | var | SetStateKeysCommand (25), SetModeKeysCommand (28) |

<a id="s2c-struct-1400afa80"></a>
### Struct_1400afa80 (S→C)

Fixed size: 320 bits. Used by: Server081A.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | float | 32 |  |
| 1 | Vector3 | [Vector3](structs.md#s2c-vector3) | 96 |  |
| 2 | Struct_14008f650 | [Struct_14008f650](structs.md#s2c-struct-14008f650) | 128 |  |
| 3 | Field3 | float | 32 |  |
| 4 | Field4 | uint | 32 |  |

## Client → server structures

<a id="c2s-actiontier"></a>
### ActionTier (C→S)

Fixed size: 26 bits. Used by: ClientRequestActionSetChanges.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Action | uint | 18 |  |
| 1 | Tier | uint | 8 |  |

<a id="c2s-auctionfilter"></a>
### AuctionFilter (C→S)

Used by: ClientAuctionsByFilterRequest.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 3 |  |
| 1 | Filter | union | var | selected by `Type` |

Cases of `Filter` (selected by `Type`):

| Value(s) | Structure | Bits | NexusForever model(s) |
|---|---|---|---|
| 0, 1 | [Struct_14009a250](structs.md#c2s-struct-14009a250) | 40 | PropertyMinAuctionFilter (0), PropertyMaxAuctionFilter (1) |
| 2 | [Struct_14007ec70](structs.md#c2s-struct-14007ec70) | 64 | LevelAuctionFilter |
| 3 | [QualityAuctionFilter](structs.md#c2s-qualityauctionfilter) | 8 | QualityAuctionFilter |
| 4 | [RuneSlotAuctionFilter](structs.md#c2s-runeslotauctionfilter) | 37 | RuneSlotAuctionFilter |
| 5 | [BuyoutMaxAuctionFilter](structs.md#c2s-buyoutmaxauctionfilter) | 64 | BuyoutMaxAuctionFilter |
| 6 | [EquippableByAuctionFilter](structs.md#c2s-equippablebyauctionfilter) | 74 | EquippableByAuctionFilter |

<a id="c2s-binding"></a>
### Binding (C→S)

Fixed size: 398 bits. Used by: BiInputKeySet.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InputActionId | uint | 14 |  |
| 1 | DeviceEnum00 | uint | 32 |  |
| 2 | DeviceEnum01 | uint | 32 |  |
| 3 | DeviceEnum02 | uint | 32 |  |
| 4 | Code00 | uint | 32 |  |
| 5 | Code01 | uint | 32 |  |
| 6 | Code02 | uint | 32 |  |
| 7 | MetaKeys00 | uint | 32 |  |
| 8 | MetaKeys01 | uint | 32 |  |
| 9 | MetaKeys02 | uint | 32 |  |
| 10 | EventTypeEnum00 | uint | 32 |  |
| 11 | EventTypeEnum01 | uint | 32 |  |
| 12 | EventTypeEnum02 | uint | 32 |  |

<a id="c2s-buyoutmaxauctionfilter"></a>
### BuyoutMaxAuctionFilter (C→S)

Fixed size: 64 bits. Used by: ClientAuctionsByFilterRequest, ClientChat, ClientChatWhisper, Unknown_0x01b8, Unknown_0x01c1, Unknown_0x01c4.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | BuyoutPrice | uint | 64 |  |

<a id="c2s-commodityorder"></a>
### CommodityOrder (C→S)

Fixed size: 372 bits. Used by: ClientCommoditySellOrderSubmit.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CommodityOrderId | uint | 64 |  |
| 1 | Item2Id | uint | 18 |  |
| 2 | Quantity | uint | 32 |  |
| 3 | PricePerUnit | uint | 64 |  |
| 4 | Price | uint | 64 |  |
| 5 | IsBuyOrder | bool | 1 | client writes (value != 0) |
| 6 | ForceImmediate | bool | 1 | client writes (value != 0) |
| 7 | ListTime | uint | 64 |  |
| 8 | ExpirationTime | uint | 64 |  |

<a id="c2s-cpuinformation"></a>
### CpuInformation (C→S)

Used by: ClientHelloAuth, Unknown_0x0795.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Manufacturer | wstring | 1+7/15+16·n |  |
| 1 | Name | wstring | 1+7/15+16·n |  |
| 2 | Description | wstring | 1+7/15+16·n |  |
| 3 | Family | uint | 32 |  |
| 4 | Level | uint | 32 |  |
| 5 | Revision | uint | 32 |  |
| 6 | MaxClockSpeed | uint | 32 |  |
| 7 | NumberOfCores | uint | 32 |  |

<a id="c2s-equippablebyauctionfilter"></a>
### EquippableByAuctionFilter (C→S)

Fixed size: 74 bits. Used by: ClientAuctionsByFilterRequest.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RaceId | uint | 14 |  |
| 1 | ClassId | uint | 14 |  |
| 2 | FactionId | uint | 14 |  |
| 3 | Level | uint | 32 |  |

<a id="c2s-gpuinformation"></a>
### GpuInformation (C→S)

Used by: ClientHelloAuth, Unknown_0x0795.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Name | wstring | 1+7/15+16·n |  |
| 1 | VendorId | uint | 32 |  |
| 2 | DeviceId | uint | 32 |  |
| 3 | SubSysId | uint | 32 |  |
| 4 | Revision | uint | 32 |  |
| 5 | AdapterRamMB | uint | 32 |  |

<a id="c2s-guildstandard"></a>
### GuildStandard (C→S)

Fixed size: 168 bits. Used by: ClientGuildRegister.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GuildStandardPart | [GuildStandardPart](structs.md#c2s-guildstandardpart) | 56 |  |
| 1 | GuildStandardPart2 | [GuildStandardPart](structs.md#c2s-guildstandardpart) | 56 |  |
| 2 | GuildStandardPart3 | [GuildStandardPart](structs.md#c2s-guildstandardpart) | 56 |  |

<a id="c2s-guildstandardpart"></a>
### GuildStandardPart (C→S)

Fixed size: 56 bits. Used by: ClientGuildRegister, ClientGuildSetStandard, ClientGuildStandardModify.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GuildStandardPartId | uint | 14 |  |
| 1 | DyeColorRampId1 | uint | 14 |  |
| 2 | DyeColorRampId2 | uint | 14 |  |
| 3 | DyeColorRampId3 | uint | 14 |  |

<a id="c2s-hardwareinformation"></a>
### HardwareInformation (C→S)

Used by: ClientHelloAuth, Unknown_0x0795.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CpuInformation | [CpuInformation](structs.md#c2s-cpuinformation) | var |  |
| 1 | Struct_14007d010 | [Struct_14007d010](structs.md#c2s-struct-14007d010) | 32 |  |
| 2 | GpuInformation | [GpuInformation](structs.md#c2s-gpuinformation) | var |  |
| 3 | Struct_14007d4a0 | [Struct_14007d4a0](structs.md#c2s-struct-14007d4a0) | 128 |  |

<a id="c2s-identity"></a>
### Identity (C→S)

Fixed size: 78 bits. Matches NexusForever models: `Channel`, `Identity`. Used by: ClientAccountItemGiftByIdentity, ClientAccountItemGiftToAccountFriend, ClientCastGuildBossToken, ClientChat, ClientChatKick, ClientChatLeave, ClientChatList, ClientChatModerator, ClientChatMute, ClientChatOwner, ClientChatPassword, ClientCreddExchangeOrderCancel and 58 more.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |

<a id="c2s-itemlocation"></a>
### ItemLocation (C→S)

Fixed size: 41 bits. Used by: ClientCostumeItemUnlock, ClientGuildBankTransaction, ClientGuildBankTransaction2, ClientItemDelete, ClientItemGenericUnlock, ClientItemMove, ClientItemMoveFromSupplySatchel, ClientItemSplit, ClientItemUse, ClientItemUseLootBag, ClientQuestAccept, ClientSellItemToVendor.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Location | uint | 9 |  |
| 1 | BagIndex | uint | 32 |  |

<a id="c2s-networkguid"></a>
### NetworkGuid (C→S)

Fixed size: 128 bits. Used by: ClientHelloAuth, ClientHelloRealm.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Data1 | uint | 32 |  |
| 1 | Data2 | uint | 16 |  |
| 2 | Data3 | uint | 16 |  |
| 3 | Data4 | bytes | 64 | length = 8 bytes |

<a id="c2s-qualityauctionfilter"></a>
### QualityAuctionFilter (C→S)

Fixed size: 8 bits. Used by: ClientAuctionsByFilterRequest.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Minimum | uint | 4 |  |
| 1 | Maximum | uint | 4 |  |

<a id="c2s-runeslotauctionfilter"></a>
### RuneSlotAuctionFilter (C→S)

Fixed size: 37 bits. Used by: ClientAuctionsByFilterRequest.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MichrochipType | uint | 5 |  |
| 1 | Minimum | uint | 32 |  |

<a id="c2s-whoparameter"></a>
### WhoParameter (C→S)

Used by: ClientWhoRequest.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 4 |  |
| 1 | Data | union | var | selected by `Type` |

Cases of `Data` (selected by `Type`):

| Value(s) | Structure | Bits | NexusForever model(s) |
|---|---|---|---|
| 0 | [Struct_14007ec70](structs.md#c2s-struct-14007ec70) | 64 | WhoParameterLevel |
| 1, 3, 8 | [Struct_14007a610](structs.md#c2s-struct-14007a610) | 14 | WhoParameterRace (1), WhoParameterClass (3), WhoParameterFaction (8) |
| 2 | [WhoParameterPath](structs.md#c2s-whoparameterpath) | 3 | WhoParameterPath |
| 4 | [WhoParameterZone](structs.md#c2s-whoparameterzone) | 15 | WhoParameterZone |
| 5, 6 | [Struct_14007ae80](structs.md#c2s-struct-14007ae80) | var | WhoParameterGuild (5), WhoParameterPlayer (6) |
| 7 | [WhoParameterCombo](structs.md#c2s-whoparametercombo) | var | WhoParameterCombo |

<a id="c2s-whoparametercombo"></a>
### WhoParameterCombo (C→S)

Used by: ClientWhoRequest.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SearchString | wstring | 1+7/15+16·n |  |
| 1 | RaceId | uint | 14 |  |
| 2 | PathId | uint | 3 |  |
| 3 | ClassId | uint | 14 |  |
| 4 | WorldZoneId | uint | 15 |  |
| 5 | WorldZoneId2 | uint | 14 |  |

<a id="c2s-whoparameterpath"></a>
### WhoParameterPath (C→S)

Fixed size: 3 bits. Used by: ClientWhoRequest.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PathId | uint | 3 |  |

<a id="c2s-whoparameterzone"></a>
### WhoParameterZone (C→S)

Fixed size: 15 bits. Used by: ClientChat, ClientChatWhisper, ClientWhoRequest, Unknown_0x01b8, Unknown_0x01c1, Unknown_0x01c4.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | WorldZoneId | uint | 15 |  |

<a id="c2s-struct-14007a610"></a>
### Struct_14007a610 (C→S)

Fixed size: 14 bits. Used by: ClientChat, ClientChatWhisper, ClientWhoRequest, Unknown_0x01b8, Unknown_0x01c1, Unknown_0x01c4.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |

<a id="c2s-struct-14007ae80"></a>
### Struct_14007ae80 (C→S)

Matches NexusForever models: `WhoParameterGuild`, `WhoParameterPlayer`. Used by: ClientWhoRequest.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GuildName | wstring | 1+7/15+16·n |  |

<a id="c2s-struct-14007aea0"></a>
### Struct_14007aea0 (C→S)

Fixed size: 33 bits. Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-14007d010"></a>
### Struct_14007d010 (C→S)

Fixed size: 32 bits. Used by: ClientChat, ClientChatWhisper, ClientEntityCommand, ClientHelloAuth, ServerEntityCommand, Unknown_0x01b8, Unknown_0x01c1, Unknown_0x01c4, Unknown_0x0795.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

<a id="c2s-struct-14007d4a0"></a>
### Struct_14007d4a0 (C→S)

Fixed size: 128 bits. Used by: ClientCraftingCraftItem, ClientHelloAuth, Unknown_0x0795.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Architecture | uint | 32 |  |
| 1 | OsVersion | uint | 32 |  |
| 2 | ServicePack | uint | 32 |  |
| 3 | ProductType | uint | 32 |  |

<a id="c2s-struct-14007e610"></a>
### Struct_14007e610 (C→S)

Fixed size: 1 bits. Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-14007ec70"></a>
### Struct_14007ec70 (C→S)

Fixed size: 64 bits. Matches NexusForever models: `LevelAuctionFilter`, `WhoParameterLevel`. Used by: ClientAuctionsByFilterRequest, ClientWhoRequest.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Minimum | uint | 32 |  |
| 1 | Maximum | uint | 32 |  |

<a id="c2s-struct-14007ff70"></a>
### Struct_14007ff70 (C→S)

Used by: Unknown_0x07b6.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 4 |  |
| 1 | Field1 | bool | 1 | client writes (value != 0) |
| 2 | Field2 | uint | 8 |  |
| 3 | Field3 | wstring | 1+7/15+16·n |  |

<a id="c2s-struct-140085340"></a>
### Struct_140085340 (C→S)

Fixed size: 1 bits. Used by: ClientChat, ClientChatWhisper, Unknown_0x01b8, Unknown_0x01c1, Unknown_0x01c4.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 1 |  |

<a id="c2s-struct-140085420"></a>
### Struct_140085420 (C→S)

Fixed size: 18 bits. Used by: ClientChat, ClientChatWhisper, Unknown_0x01b8, Unknown_0x01c1, Unknown_0x01c4.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 18 |  |

<a id="c2s-struct-140085510"></a>
### Struct_140085510 (C→S)

Used by: ClientChat, ClientChatWhisper, Unknown_0x01b8, Unknown_0x01c1, Unknown_0x01c4.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 18 |  |
| 2 | Field2 | uint | 64 |  |
| 3 | Field3 | uint | 64 |  |
| 4 | Field4 | uint | 32 |  |
| 5 | Field5 | uint | 64 |  |
| 6 | Field6 | uint | 32 |  |
| 7 | Field7 | uint | 32 |  |
| 8 | Field8 | uint | 8 |  |
| 9 | Field9 | uint | 18 |  |
| 10 | Field10 | uint | 3 |  |
| 11 | Field11 | bytes | 8·n | length = `Field10` × 4 bytes |
| 12 | Field12 | uint | 4 |  |
| 13 | Field13 | bytes | 8·n | length = `Field12` × 4 bytes |

<a id="c2s-struct-140085970"></a>
### Struct_140085970 (C→S)

Fixed size: 78 bits. Used by: ClientChat, ClientChatWhisper, Unknown_0x01b8, Unknown_0x01c1, Unknown_0x01c4.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | Field1 | float | 32 |  |
| 2 | Field2 | float | 32 |  |

<a id="c2s-struct-140085af0"></a>
### Struct_140085af0 (C→S)

Used by: ClientChat, ClientChatWhisper, Unknown_0x01c1, Unknown_0x01c4.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 4 |  |
| 1 | Field1 | uint | 16 |  |
| 2 | Field2 | uint | 16 |  |
| 3 | Format | union | var | selected by `Field0` |

Cases of `Format` (selected by `Field0`):

| Value(s) | Structure | Bits |
|---|---|---|
| 0, 2, 3 | [Struct_140085340](structs.md#c2s-struct-140085340) | 1 |
| 1, 7, 11 | [Struct_14007d010](structs.md#c2s-struct-14007d010) | 32 |
| 4 | [Struct_140085420](structs.md#c2s-struct-140085420) | 18 |
| 5 | [WhoParameterZone](structs.md#c2s-whoparameterzone) | 15 |
| 6 | [Struct_14007a610](structs.md#c2s-struct-14007a610) | 14 |
| 8 | [Struct_140085510](structs.md#c2s-struct-140085510) | var |
| 9 | [BuyoutMaxAuctionFilter](structs.md#c2s-buyoutmaxauctionfilter) | 64 |
| 10 | [Struct_140085970](structs.md#c2s-struct-140085970) | 78 |

<a id="c2s-struct-140085e30"></a>
### Struct_140085e30 (C→S)

Used by: ClientChat, ClientChatWhisper.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Message | wstring | 1+7/15+16·n |  |
| 1 | FormatCount | uint | 5 |  |
| 2 | Format | array | var | count = `FormatCount` |
| 2.0 | &emsp;↳ Struct_140085af0 | [Struct_140085af0](structs.md#c2s-struct-140085af0) | var |  |
| 3 | ChatMessageId | uint | 16 |  |

<a id="c2s-struct-140090b40"></a>
### Struct_140090b40 (C→S)

Used by: ClientGuildBankTabRename, ClientGuildOperation, ClientGuildPerkActivate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Rank | uint | 32 |  |
| 1 | Field1 | uint | 64 |  |
| 2 | TextValue | wstring | 1+7/15+16·n |  |
| 3 | Operation | uint | 6 |  |

<a id="c2s-struct-140090e80"></a>
### Struct_140090e80 (C→S)

Used by: ClientGuildRegister.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GuildType | uint | 4 |  |
| 1 | GuildName | wstring | 1+7/15+16·n |  |
| 2 | MasterTitle | wstring | 1+7/15+16·n |  |
| 3 | CouncilTitle | wstring | 1+7/15+16·n |  |
| 4 | MemberTitle | wstring | 1+7/15+16·n |  |
| 5 | GuildStandard | [GuildStandard](structs.md#c2s-guildstandard) | 168 |  |
| 6 | AlternateCost | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-140090fb0"></a>
### Struct_140090fb0 (C→S)

Fixed size: 242 bits. Used by: ClientGuildBankTransaction.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SourceItemGuid | uint | 64 |  |
| 1 | DestinationItemGuid | uint | 64 |  |
| 2 | ItemLocation | [ItemLocation](structs.md#c2s-itemlocation) | 41 |  |
| 3 | ItemLocation2 | [ItemLocation](structs.md#c2s-itemlocation) | 41 |  |
| 4 | Count | uint | 32 |  |

<a id="c2s-struct-140098740"></a>
### Struct_140098740 (C→S)

Used by: ClientMatchingQueue, ClientMatchingQueueParty.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MatchType | uint | 5 |  |
| 1 | MapCount | uint | 32 |  |
| 2 | Maps | bytes | 8·n | length = `MapCount` × 4 bytes |
| 3 | MatchingGameTypeId | uint | 14 |  |
| 4 | QueueFlags | uint | 32 |  |

<a id="c2s-struct-14009a250"></a>
### Struct_14009a250 (C→S)

Fixed size: 40 bits. Matches NexusForever models: `PropertyMaxAuctionFilter`, `PropertyMinAuctionFilter`. Used by: ClientAuctionsByFilterRequest.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitProperty2Id | uint | 8 |  |
| 1 | Minimum | float | 32 |  |

<a id="c2s-struct-14009d0a0"></a>
### Struct_14009d0a0 (C→S)

Fixed size: 700 bits. Used by: ClientHousingChangeInteriorWallpaper, ClientHousingCommunityDonate, ClientHousingDecorUpdate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](structs.md#c2s-identity) | 78 |  |
| 1 | DecorId | uint | 64 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 32 |  |
| 4 | Field4 | uint | 32 |  |
| 5 | Field5 | uint | 32 |  |
| 6 | Field6 | uint | 32 |  |
| 7 | Field7 | float | 32 |  |
| 8 | Field8 | float | 32 |  |
| 9 | DecorType | float | 32 |  |
| 10 | Temp | float | 32 |  |
| 11 | RecordFlags | float | 32 |  |
| 12 | HookIndex | float | 32 |  |
| 13 | PlotIndex | float | 32 |  |
| 14 | Scale | float | 32 |  |
| 15 | DecorInfoId | uint | 32 |  |
| 16 | ActivePropUnitId | uint | 32 |  |
| 17 | ParentDecorId | uint | 64 |  |
| 18 | ColourShiftId | uint | 14 |  |

<a id="c2s-struct-1400a2a60"></a>
### Struct_1400a2a60 (C→S)

Fixed size: 174 bits. Used by: Unknown_0x038f.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](structs.md#c2s-identity) | 78 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 32 |  |

<a id="c2s-struct-1400a5b50"></a>
### Struct_1400a5b50 (C→S)

Fixed size: 96 bits. Used by: ClientCraftingComplexCraft.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ClientSpellcastUniqueId | uint | 32 |  |
| 1 | CraftingStationUnitId | uint | 32 |  |
| 2 | TradeskillSchematic2Id | uint | 32 |  |

<a id="c2s-struct-1400a63a0"></a>
### Struct_1400a63a0 (C→S)

Fixed size: 114 bits. Used by: ClientCostumeSave.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Item2Id | uint | 18 |  |
| 1 | DyeColorRampIds | bytes | 96 | length = 12 bytes |

<a id="c2s-struct-1400a89e0"></a>
### Struct_1400a89e0 (C→S)

Fixed size: 96 bits. Used by: ClientCastObjectiveAbility, ClientGameCommand, ClientItemUse.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | float | 32 |  |
| 1 | Field1 | float | 32 |  |
| 2 | Field2 | float | 32 |  |

<a id="c2s-struct-1400a8a90"></a>
### Struct_1400a8a90 (C→S)

Fixed size: 16 bits. Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 16 |  |

<a id="c2s-struct-1400a8b30"></a>
### Struct_1400a8b30 (C→S)

Fixed size: 48 bits. Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_1400a8a90 | [Struct_1400a8a90](structs.md#c2s-struct-1400a8a90) | 16 |  |
| 1 | Struct_1400a8a902 | [Struct_1400a8a90](structs.md#c2s-struct-1400a8a90) | 16 |  |
| 2 | Struct_1400a8a903 | [Struct_1400a8a90](structs.md#c2s-struct-1400a8a90) | 16 |  |

<a id="c2s-struct-1400a9260"></a>
### Struct_1400a9260 (C→S)

Fixed size: 676 bits. Used by: ServerMailAvailable.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 18 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 64 |  |
| 4 | Field4 | uint | 32 |  |
| 5 | Field5 | uint | 64 |  |
| 6 | Field6 | uint | 18 |  |
| 7 | Field7 | bytes | 160 | length = 20 bytes |
| 8 | Field8 | bytes | 256 | length = 32 bytes |

<a id="c2s-struct-1400a9540"></a>
### Struct_1400a9540 (C→S)

Used by: ServerMailAvailable.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 14 |  |
| 3 | Field3 | wstring | 1+7/15+16·n |  |
| 4 | Field4 | wstring | 1+7/15+16·n |  |
| 5 | Field5 | uint | 21 |  |
| 6 | Field6 | uint | 21 |  |
| 7 | Field7 | uint | 18 |  |
| 8 | Field8 | uint | 4 |  |
| 9 | Field9 | uint | 64 |  |
| 10 | Field10 | uint | 64 |  |
| 11 | Field11 | float | 32 |  |
| 12 | Field12 | uint | 32 |  |
| 13 | Identity | [Identity](structs.md#c2s-identity) | 78 |  |
| 14 | Field14 | uint | 32 |  |
| 15 | Entries | array | var | count = `Field14` |
| 15.0 | &emsp;↳ Struct_1400a9260 | [Struct_1400a9260](structs.md#c2s-struct-1400a9260) | 676 |  |

<a id="c2s-struct-1400aa030"></a>
### Struct_1400aa030 (C→S)

Fixed size: 516 bits. Used by: ServerP2PTradeUpdateItem.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 18 |  |
| 3 | Field3 | uint | 64 |  |
| 4 | Field4 | uint | 32 |  |
| 5 | Field5 | uint | 64 |  |
| 6 | Field6 | uint | 32 |  |
| 7 | Field7 | uint | 64 |  |
| 8 | Field8 | uint | 18 |  |
| 9 | Field9 | bytes | 160 | length = 20 bytes |

<a id="c2s-struct-1400aa550"></a>
### Struct_1400aa550 (C→S)

Fixed size: 598 bits. Used by: ServerChallengeUpdate.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | Field1 | uint | 4 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 32 |  |
| 4 | Field4 | uint | 32 |  |
| 5 | Field5 | uint | 32 |  |
| 6 | Field6 | uint | 32 |  |
| 7 | Field7 | uint | 32 |  |
| 8 | Field8 | uint | 32 |  |
| 9 | Field9 | uint | 32 |  |
| 10 | Field10 | uint | 32 |  |
| 11 | Field11 | bool | 1 | client writes (value != 0) |
| 12 | Field12 | bool | 1 | client writes (value != 0) |
| 13 | Field13 | bool | 1 | client writes (value != 0) |
| 14 | Field14 | bool | 1 | client writes (value != 0) |
| 15 | Field15 | uint | 32 |  |
| 16 | Field16 | uint | 32 |  |
| 17 | Field17 | uint | 32 |  |
| 18 | Field18 | uint | 32 |  |
| 19 | Field19 | uint | 32 |  |
| 20 | Field20 | uint | 32 |  |
| 21 | Field21 | bytes | 96 | length = 12 bytes |

<a id="c2s-struct-1400aad70"></a>
### Struct_1400aad70 (C→S)

Fixed size: 200 bits. Used by: ServerHazardList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | Field1 | uint | 3 |  |
| 2 | Field2 | float | 32 |  |
| 3 | Field3 | float | 32 |  |
| 4 | Field4 | uint | 32 |  |
| 5 | Field5 | uint | 18 |  |
| 6 | Field6 | uint | 32 |  |
| 7 | Field7 | uint | 32 |  |
| 8 | Field8 | bool | 1 | client writes (value != 0) |
| 9 | Field9 | bool | 1 | client writes (value != 0) |
| 10 | Field10 | bool | 1 | client writes (value != 0) |
| 11 | Field11 | bool | 1 | client writes (value != 0) |
| 12 | Field12 | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-1400ab310"></a>
### Struct_1400ab310 (C→S)

Fixed size: 65 bits. Used by: ServerHazardModifiers.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | float | 32 |  |
| 1 | Field1 | float | 32 |  |
| 2 | Field2 | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-1400aba70"></a>
### Struct_1400aba70 (C→S)

Used by: ServerRealmList, ServerTransferDestinationRealmList, Unknown_0x0760.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | wstring | 1+7/15+16·n |  |
| 3 | Field3 | uint | 64 |  |

<a id="c2s-struct-1400abd30"></a>
### Struct_1400abd30 (C→S)

Used by: ServerRealmList, ServerTransferDestinationRealmList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | wstring | 1+7/15+16·n |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 32 |  |
| 4 | Field4 | uint | 2 |  |
| 5 | Field5 | uint | 3 |  |
| 6 | Field6 | uint | 3 |  |
| 7 | Field7 | uint | 32 |  |
| 8 | Field8 | bytes | 128 | length = 16 bytes |
| 9 | Struct_1400aba70 | [Struct_1400aba70](structs.md#c2s-struct-1400aba70) | var |  |
| 10 | Field10 | uint | 16 |  |
| 11 | Field11 | uint | 16 |  |
| 12 | Field12 | uint | 16 |  |
| 13 | Field13 | uint | 16 |  |

<a id="c2s-struct-1400ac2c0"></a>
### Struct_1400ac2c0 (C→S)

Used by: ServerTransferDestinationRealmList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_1400abd30 | [Struct_1400abd30](structs.md#c2s-struct-1400abd30) | var |  |
| 1 | Field1 | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-1400ac410"></a>
### Struct_1400ac410 (C→S)

Used by: ServerRealmList.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 8 |  |
| 2 | Entries | array | var | count = `Field1` |
| 2.0 | &emsp;↳ Field2_0 | wstring | 1+7/15+16·n |  |

<a id="c2s-struct-1400acf80"></a>
### Struct_1400acf80 (C→S)

Fixed size: 225 bits. Used by: ClientStorefrontPurchaseAccount, ClientStorefrontPurchaseCharacter.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 5 |  |
| 2 | Field2 | float | 32 |  |
| 3 | Field3 | uint | 14 |  |
| 4 | Field4 | uint | 32 |  |
| 5 | Identity | [Identity](structs.md#c2s-identity) | 78 |  |
| 6 | Field6 | uint | 32 |  |

<a id="c2s-struct-1400ad240"></a>
### Struct_1400ad240 (C→S)

Fixed size: 97 bits. Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | float | 32 |  |
| 1 | Field1 | float | 32 |  |
| 2 | Field2 | float | 32 |  |
| 3 | Field3 | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-1400ad400"></a>
### Struct_1400ad400 (C→S)

Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 10 |  |
| 1 | Field1 | bytes | 8·n | length = `Field0` × 4 bytes |
| 2 | Entries | array | var | count = `Field0` |
| 2.0 | &emsp;↳ Field2_0 | float | 32 |  |
| 2.1 | &emsp;↳ Field2_1 | float | 32 |  |
| 2.2 | &emsp;↳ Field2_2 | float | 32 |  |
| 3 | Field3 | uint | 2 |  |
| 4 | Field4 | uint | 32 |  |
| 5 | Field5 | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-1400ad8a0"></a>
### Struct_1400ad8a0 (C→S)

Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 10 |  |
| 1 | Entries | array | var | count = `Field0` |
| 1.0 | &emsp;↳ Field1_0 | float | 32 |  |
| 1.1 | &emsp;↳ Field1_1 | float | 32 |  |
| 1.2 | &emsp;↳ Field1_2 | float | 32 |  |
| 2 | Struct_1400a8a90 | [Struct_1400a8a90](structs.md#c2s-struct-1400a8a90) | 16 |  |
| 3 | Field3 | uint | 2 |  |
| 4 | Field4 | uint | 4 |  |
| 5 | Field5 | uint | 32 |  |
| 6 | Field6 | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-1400add60"></a>
### Struct_1400add60 (C→S)

Fixed size: 183 bits. Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | float | 32 |  |
| 2 | Field2 | float | 32 |  |
| 3 | Struct_1400a8b30 | [Struct_1400a8b30](structs.md#c2s-struct-1400a8b30) | 48 |  |
| 4 | Field4 | uint | 4 |  |
| 5 | Field5 | uint | 32 |  |
| 6 | Field6 | bool | 1 | client writes (value != 0) |
| 7 | Field7 | bool | 1 | client writes (value != 0) |
| 8 | Field8 | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-1400adfd0"></a>
### Struct_1400adfd0 (C→S)

Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 10 |  |
| 1 | Field1 | bytes | 8·n | length = `Field0` × 4 bytes |
| 2 | Struct_1400a8a90 | [Struct_1400a8a90](structs.md#c2s-struct-1400a8a90) | 16 |  |
| 3 | Field3 | float | 32 |  |
| 4 | Field4 | float | 32 |  |
| 5 | Field5 | float | 32 |  |
| 6 | Struct_1400a8b30 | [Struct_1400a8b30](structs.md#c2s-struct-1400a8b30) | 48 |  |
| 7 | Field7 | uint | 4 |  |
| 8 | Field8 | uint | 32 |  |
| 9 | Field9 | uint | 32 |  |
| 10 | Field10 | bool | 1 | client writes (value != 0) |
| 11 | Field11 | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-1400ae300"></a>
### Struct_1400ae300 (C→S)

Fixed size: 289 bits. Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | float | 32 |  |
| 1 | Field1 | float | 32 |  |
| 2 | Field2 | float | 32 |  |
| 3 | Field3 | float | 32 |  |
| 4 | Field4 | float | 32 |  |
| 5 | Field5 | float | 32 |  |
| 6 | Field6 | uint | 32 |  |
| 7 | Field7 | float | 32 |  |
| 8 | Field8 | uint | 32 |  |
| 9 | Field9 | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-1400ae530"></a>
### Struct_1400ae530 (C→S)

Fixed size: 49 bits. Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_1400a8a90 | [Struct_1400a8a90](structs.md#c2s-struct-1400a8a90) | 16 |  |
| 1 | Struct_1400a8a902 | [Struct_1400a8a90](structs.md#c2s-struct-1400a8a90) | 16 |  |
| 2 | Struct_1400a8a903 | [Struct_1400a8a90](structs.md#c2s-struct-1400a8a90) | 16 |  |
| 3 | Field3 | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-1400ae6d0"></a>
### Struct_1400ae6d0 (C→S)

Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 10 |  |
| 1 | Field1 | bytes | 8·n | length = `Field0` × 4 bytes |
| 2 | Field2 | bytes | 8·n | length = `Field0` × 6 bytes |
| 3 | Field3 | uint | 2 |  |
| 4 | Field4 | uint | 32 |  |
| 5 | Field5 | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-1400ae910"></a>
### Struct_1400ae910 (C→S)

Fixed size: 118 bits. Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Struct_1400a8a90 | [Struct_1400a8a90](structs.md#c2s-struct-1400a8a90) | 16 |  |
| 2 | Field2 | float | 32 |  |
| 3 | Field3 | uint | 4 |  |
| 4 | Field4 | uint | 32 |  |
| 5 | Field5 | bool | 1 | client writes (value != 0) |
| 6 | Field6 | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-1400aeb30"></a>
### Struct_1400aeb30 (C→S)

Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 10 |  |
| 1 | Field1 | bytes | 8·n | length = `Field0` × 4 bytes |
| 2 | Struct_1400a8a90 | [Struct_1400a8a90](structs.md#c2s-struct-1400a8a90) | 16 |  |
| 3 | Field3 | float | 32 |  |
| 4 | Field4 | float | 32 |  |
| 5 | Field5 | float | 32 |  |
| 6 | Field6 | uint | 4 |  |
| 7 | Field7 | uint | 32 |  |
| 8 | Field8 | uint | 32 |  |
| 9 | Field9 | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-1400aee00"></a>
### Struct_1400aee00 (C→S)

Fixed size: 177 bits. Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | float | 32 |  |
| 1 | Field1 | float | 32 |  |
| 2 | Field2 | float | 32 |  |
| 3 | Field3 | uint | 32 |  |
| 4 | Struct_1400a8a90 | [Struct_1400a8a90](structs.md#c2s-struct-1400a8a90) | 16 |  |
| 5 | Field5 | uint | 32 |  |
| 6 | Field6 | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-1400af000"></a>
### Struct_1400af000 (C→S)

Fixed size: 17 bits. Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_1400a8a90 | [Struct_1400a8a90](structs.md#c2s-struct-1400a8a90) | 16 |  |
| 1 | Field1 | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-1400af180"></a>
### Struct_1400af180 (C→S)

Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 8 |  |
| 1 | Field1 | bytes | 8·n | length = `Field0` × 4 bytes |
| 2 | Entries | array | var | count = `Field0` |
| 2.0 | &emsp;↳ Struct_1400a8a90 | [Struct_1400a8a90](structs.md#c2s-struct-1400a8a90) | 16 |  |
| 3 | Field3 | uint | 2 |  |
| 4 | Field4 | uint | 32 |  |
| 5 | Field5 | bool | 1 | client writes (value != 0) |

<a id="c2s-struct-1400af5d0"></a>
### Struct_1400af5d0 (C→S)

Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 8 |  |
| 1 | Field1 | bytes | 8·n | length = `Field0` × 4 bytes |
| 2 | Field2 | bytes | 8·n | length = `Field0` × 4 bytes |
| 3 | Field3 | uint | 32 |  |

<a id="c2s-struct-1400af790"></a>
### Struct_1400af790 (C→S)

Fixed size: 1 bits. Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 1 |  |

<a id="c2s-struct-1400af840"></a>
### Struct_1400af840 (C→S)

Used by: ClientEntityCommand, ServerEntityCommand.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Command | uint | 5 |  |
| 1 | Model | union | var | selected by `Command` |

Cases of `Model` (selected by `Command`):

| Value(s) | Structure | Bits |
|---|---|---|
| 0, 1, 24, 27 | [Struct_14007d010](structs.md#c2s-struct-14007d010) | 32 |
| 2, 14, 19 | [Struct_1400ad240](structs.md#c2s-struct-1400ad240) | 97 |
| 3, 15 | [Struct_1400ad400](structs.md#c2s-struct-1400ad400) | var |
| 4 | [Struct_1400ad8a0](structs.md#c2s-struct-1400ad8a0) | var |
| 5 | [Struct_1400add60](structs.md#c2s-struct-1400add60) | 183 |
| 6 | [Struct_1400adfd0](structs.md#c2s-struct-1400adfd0) | var |
| 7 | [Struct_1400ae300](structs.md#c2s-struct-1400ae300) | 289 |
| 8, 11 | [Struct_1400ae530](structs.md#c2s-struct-1400ae530) | 49 |
| 9, 12 | [Struct_1400ae6d0](structs.md#c2s-struct-1400ae6d0) | var |
| 10, 13, 21, 26 | [Struct_14007e610](structs.md#c2s-struct-14007e610) | 1 |
| 16 | [Struct_1400ae910](structs.md#c2s-struct-1400ae910) | 118 |
| 17 | [Struct_1400aeb30](structs.md#c2s-struct-1400aeb30) | var |
| 18 | [Struct_14007aea0](structs.md#c2s-struct-14007aea0) | 33 |
| 20 | [Struct_1400aee00](structs.md#c2s-struct-1400aee00) | 177 |
| 22 | [Struct_1400af000](structs.md#c2s-struct-1400af000) | 17 |
| 23 | [Struct_1400af180](structs.md#c2s-struct-1400af180) | var |
| 25, 28 | [Struct_1400af5d0](structs.md#c2s-struct-1400af5d0) | var |
| 29 | [Struct_1400af790](structs.md#c2s-struct-1400af790) | 1 |

<a id="c2s-struct-1400af9b0"></a>
### Struct_1400af9b0 (C→S)

Fixed size: 320 bits. Used by: Server081A.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | float | 32 |  |
| 1 | Field1 | float | 32 |  |
| 2 | Field2 | float | 32 |  |
| 3 | Field3 | float | 32 |  |
| 4 | Field4 | float | 32 |  |
| 5 | Field5 | float | 32 |  |
| 6 | Field6 | float | 32 |  |
| 7 | Field7 | float | 32 |  |
| 8 | Field8 | float | 32 |  |
| 9 | Field9 | uint | 32 |  |

