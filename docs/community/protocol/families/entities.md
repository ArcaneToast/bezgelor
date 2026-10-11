# Entities

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

50 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0070 | [ServerClientEntityUpdateInterval](#0x0070) | S→C | 1 | emulator-verified |
| 0x00c3 | [ClientCCStateStunUpdate](#0x00c3) | C→S | 2 | emulator-verified |
| 0x00c4 | [ServerCCStateStunDirection](#0x00c4) | S→C | 1 | emulator-verified |
| 0x00de | [ClientDash](#0x00de) | C→S | 1 | emulator-verified |
| 0x00fe | [ServerCharacterFlagsUpdated](#0x00fe) | S→C | 1 | emulator-verified |
| 0x0144 | [ClientCharacterAppearanceChange](#0x0144) | C→S | 8 | emulator-verified |
| 0x0145 | [ServerCharacterAppearanceResult](#0x0145) | S→C | 1 | emulator-verified |
| 0x014e | [ClientEntityInteractChair](#0x014e) | C→S | 2 | emulator-verified |
| 0x0150 | [ClientResetAttributePoints](#0x0150) | C→S | 0 | emulator-verified |
| 0x015c | [ClientCCStateKnockdownBreak](#0x015c) | C→S | 1 | emulator-verified |
| 0x017c | [ClientSpendAttributePoints](#0x017c) | C→S | 1 | emulator-verified |
| 0x017e | [ClientSetSprintState](#0x017e) | C→S | 1 | emulator-verified |
| 0x0185 | [ClientEntitySelect](#0x0185) | C→S | 1 | emulator-verified |
| 0x0189 | [ServerTitleSet](#0x0189) | S→C | 2 | emulator-verified |
| 0x018a | [ServerTitleUpdate](#0x018a) | S→C | 3 | emulator-verified |
| 0x018b | [ServerTitles](#0x018b) | S→C | 2 | emulator-verified |
| 0x019b | [ServerPlayerChanged](#0x019b) | S→C | 2 | emulator-verified |
| 0x019e | [ServerAttributePoints](#0x019e) | S→C | 1 | emulator-verified |
| 0x01af | [ClientVehicleDisembark](#0x01af) | C→S | 0 | emulator-verified |
| 0x023c | [ClientStatisticsWatchdog](#0x023c) | C→S | 7 | emulator-verified |
| 0x023d | [ClientStatisticsWindowOpen](#0x023d) | C→S | 9 | emulator-verified |
| 0x023e | [ClientStatisticsGfx](#0x023e) | C→S | 8 | emulator-verified |
| 0x023f | [ClientStatisticsConnection](#0x023f) | C→S | 4 | emulator-verified |
| 0x0240 | [ClientStatisticsFramerate](#0x0240) | C→S | 7 | emulator-verified |
| 0x025e | [ServerPlayerCreate](#0x025e) | S→C | 28 | oracle-verified |
| 0x0262 | [ServerEntityCreate](#0x0262) | S→C | 29 | oracle-verified |
| 0x0355 | [ServerEntityDestroy](#0x0355) | S→C | 2 | oracle-verified |
| 0x0636 | [ServerMovementControl](#0x0636) | S→C C→S | 3 / 3 | oracle-verified, emulator-verified |
| 0x0637 | [ClientEntityCommand](#0x0637) | S→C C→S | 3 / 3 | emulator-verified |
| 0x0638 | [ServerEntityCommand](#0x0638) | S→C C→S | 6 / 6 | oracle-verified, emulator-verified |
| 0x0639 | [ServerMovementControlRemove](#0x0639) | S→C C→S | 0 / 0 | oracle-verified, emulator-verified |
| 0x063b | [ClientPlayerMovementSpeedUpdate](#0x063b) | C→S | 1 | emulator-verified |
| 0x0755 | [ServerUnitInUse](#0x0755) | S→C | 2 | emulator-verified |
| 0x078e | [ClientTitleSet](#0x078e) | C→S | 1 | emulator-verified |
| 0x07ea | [ClientEntityInteract](#0x07ea) | C→S | 2 | emulator-verified |
| 0x086f | [ServerVehiclePassengerAdd](#0x086f) | S→C | 2 | oracle-verified |
| 0x087f | [ServerEntityCCStateSet](#0x087f) | S→C | 3 | oracle-verified |
| 0x0880 | [ServerEntityCCStateRemove](#0x0880) | S→C | 5 | oracle-verified |
| 0x0881 | [ServerEntityCCTetherUnit](#0x0881) | S→C | 1 | emulator-verified |
| 0x08c7 | [ServerVehiclePassengerRemove](#0x08c7) | S→C | 2 | oracle-verified |
| 0x08cf | [ServerUnitSetChair](#0x08cf) | S→C | 3 | emulator-verified |
| 0x0905 | [ServerEntityVisualUpdate](#0x0905) | S→C | 10 | oracle-verified |
| 0x0908 | [ServerEntityTargetUnit](#0x0908) | S→C | 3 | oracle-verified |
| 0x0931 | [ServerEntityBoneUpdate](#0x0931) | S→C | 3 | emulator-verified |
| 0x0934 | [ServerEntityFaction](#0x0934) | S→C | 2 | oracle-verified |
| 0x0935 | [ServerEntityStatUpdateFloat](#0x0935) | S→C | 3 | oracle-verified |
| 0x0938 | [ServerEntityStatUpdateInteger](#0x0938) | S→C | 3 | oracle-verified |
| 0x093a | [ServerEntityPropertiesUpdate](#0x093a) | S→C | 3 | oracle-verified |
| 0x093b | [ServerUnitUpdateObjectiveIndex](#0x093b) | S→C | 2 | emulator-verified |
| 0x093c | [ServerEntityStandState](#0x093c) | S→C | 3 | oracle-verified |

<a id="0x0070"></a>
### 0x0070 ServerClientEntityUpdateInterval

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ClientEntitySendUpdateInterval | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x00c3"></a>
### 0x00c3 ClientCCStateStunUpdate

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InputPressed | uint | 8 |  |
| 1 | InputHeld | uint | 8 |  |

Fixed size: 16 bits (2 bytes after padding).

<a id="0x00c4"></a>
### 0x00c4 ServerCCStateStunDirection

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Direction | uint | 8 |  |

Fixed size: 8 bits (1 bytes after padding).

<a id="0x00de"></a>
### 0x00de ClientDash

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | DashDirection | uint | 3 |  |

Fixed size: 3 bits (1 bytes after padding).

<a id="0x00fe"></a>
### 0x00fe ServerCharacterFlagsUpdated

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Flags | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0144"></a>
### 0x0144 ClientCharacterAppearanceChange

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Race | uint | 5 |  |
| 1 | Sex | uint | 2 |  |
| 2 | CustomisationCount | uint | 32 |  |
| 3 | Labels | bytes | 8·n | length = `CustomisationCount` × 4 bytes |
| 4 | Values | bytes | 8·n | length = `CustomisationCount` × 4 bytes |
| 5 | BoneCount | uint | 32 |  |
| 6 | Bones | bytes | 8·n | length = `BoneCount` × 4 bytes |
| 7 | UseServiceTokens | bool | 1 | client writes (value != 0) |

<details><summary>Structure (pseudocode)</summary>

```
Race = read_bits(5)
Sex = read_bits(2)
CustomisationCount = read_bits(32)
Labels = read_bytes(CustomisationCount * 4)
Values = read_bytes(CustomisationCount * 4)
BoneCount = read_bits(32)
Bones = read_bytes(BoneCount * 4)
UseServiceTokens = read_bits(1)
```

</details>

<a id="0x0145"></a>
### 0x0145 ServerCharacterAppearanceResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 3 |  |

Fixed size: 3 bits (1 bytes after padding).

<a id="0x014e"></a>
### 0x014e ClientEntityInteractChair

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ChairUnitId | uint | 32 |  |
| 1 | Remove | bool | 1 | client writes (value != 0) |

Fixed size: 33 bits (5 bytes after padding).

<a id="0x0150"></a>
### 0x0150 ClientResetAttributePoints

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x015c"></a>
### 0x015c ClientCCStateKnockdownBreak

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Direction | uint | 3 |  |

Fixed size: 3 bits (1 bytes after padding).

<a id="0x017c"></a>
### 0x017c ClientSpendAttributePoints

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | bytes | 192 | length = 24 bytes |

Fixed size: 192 bits (24 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Field0 = read_bytes(24)
```

</details>

<a id="0x017e"></a>
### 0x017e ClientSetSprintState

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | bool | 1 | client writes (value != 0) |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x0185"></a>
### 0x0185 ClientEntitySelect

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Guid | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0189"></a>
### 0x0189 ServerTitleSet

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Guid | uint | 32 |  |
| 1 | Title | uint | 14 |  |

Fixed size: 46 bits (6 bytes after padding).

<a id="0x018a"></a>
### 0x018a ServerTitleUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TitleId | uint | 14 |  |
| 1 | Alreadyowned | uint | 1 |  |
| 2 | Revoked | uint | 1 |  |

Fixed size: 16 bits (2 bytes after padding).

<a id="0x018b"></a>
### 0x018b ServerTitles

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TitlesCount | uint | 32 |  |
| 1 | Titles | array | var | count = `TitlesCount` |
| 1.0 | &emsp;↳ Title | [Title](../structs.md#s2c-title) | 48 |  |

<details><summary>Structure (pseudocode)</summary>

```
TitlesCount = read_bits(32)
repeat TitlesCount times:  # Titles[]
    Title = read_Title()
```

</details>

<a id="0x019b"></a>
### 0x019b ServerPlayerChanged

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Guid | uint | 32 |  |
| 1 | Unknown1 | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x019e"></a>
### 0x019e ServerAttributePoints

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x01af"></a>
### 0x01af ClientVehicleDisembark

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x023c"></a>
### 0x023c ClientStatisticsWatchdog

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PropertyHashSeed | uint | 64 |  |
| 1 | PlayerUnitPropertiesHash | uint | 64 |  |
| 2 | LongestTimeBetweenWatchdogLoops | uint | 32 |  |
| 3 | TimeToMiddleOfCircularBuffer | float | 32 |  |
| 4 | TimeBetweenWatchdogRunsWeightedAverage | float | 32 |  |
| 5 | WatchdogWeightedAverageError | float | 32 |  |
| 6 | UnknownPlayerPositionRelated | uint | 32 |  |

Fixed size: 288 bits (36 bytes after padding).

<a id="0x023d"></a>
### 0x023d ClientStatisticsWindowOpen

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Always35 | uint | 6 |  |
| 1 | WindowId | uint | 10 | **NF model: 32 bits** (implicit default) |
| 2 | CharacterId | uint | 64 |  |
| 3 | Always0_1 | uint | 64 |  |
| 4 | TimeSpentOpen | uint | 64 |  |
| 5 | Always0_2 | uint | 64 |  |
| 6 | Always0_3 | uint | 64 |  |
| 7 | Always0_4 | uint | 64 |  |
| 8 | WindowName | wstring | 1+7/15+16·n |  |

<a id="0x023e"></a>
### 0x023e ClientStatisticsGfx

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GfxStat1 | float | 32 |  |
| 1 | GfxStat2 | float | 32 |  |
| 2 | GfxStat3 | float | 32 |  |
| 3 | GfxStat4 | float | 32 |  |
| 4 | GfxStat5 | float | 32 |  |
| 5 | GfxStat6 | float | 32 |  |
| 6 | GfxStat7 | float | 32 |  |
| 7 | GfxStat8 | float | 32 |  |

Fixed size: 256 bits (32 bytes after padding).

<a id="0x023f"></a>
### 0x023f ClientStatisticsConnection

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AverageRoundTripInMs | uint | 32 |  |
| 1 | BytesReceivedPerSecond | uint | 32 |  |
| 2 | BytesSentPerSecond | uint | 32 |  |
| 3 | Temp | uint | 32 |  |

Fixed size: 128 bits (16 bytes after padding).

<a id="0x0240"></a>
### 0x0240 ClientStatisticsFramerate

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientStatisticsFramerate` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Temp | uint | 32 |  |
| 1 | Temp2 | uint | 32 |  |
| 2 | Field2 | float | 32 |  |
| 3 | Field3 | float | 32 |  |
| 4 | Field4 | float | 32 |  |
| 5 | GameTimeStepPreecedingSlowestFrame | float | 32 |  |
| 6 | Temp3 | uint | 32 |  |

Fixed size: 224 bits (28 bytes after padding).

<a id="0x025e"></a>
### 0x025e ServerPlayerCreate

**Direction:** server → client · **Confidence:** oracle-verified

> NexusForever's `ServerPlayerCreate` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x025e-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InventoryCount | uint | 32 |  |
| 1 | Inventory | array | var | count = `InventoryCount` |
| 1.0 | &emsp;↳ Item | [Item](../structs.md#s2c-item) | var |  |
| 1.1 | &emsp;↳ Reason | uint | 6 |  |
| 2 | Money | bytes | 960 | length = 120 bytes |
| 3 | Field3 | uint | 64 |  |
| 4 | Xp | uint | 32 |  |
| 5 | RestBonusXp | uint | 32 |  |
| 6 | ItemProficiencies | uint | 32 |  |
| 7 | ElderPoints | uint | 32 |  |
| 8 | DailyElderPoints | uint | 32 |  |
| 9 | SpecIndex | uint | 3 |  |
| 10 | BonusPower | uint | 16 |  |
| 11 | UnknownA0 | uint | 32 |  |
| 12 | Faction | [Faction](../structs.md#s2c-faction) | var |  |
| 13 | PetsCount | uint | 32 |  |
| 14 | Pets | array | var | count = `PetsCount` |
| 14.0 | &emsp;↳ Pet | [Pet](../structs.md#s2c-pet) | 60 |  |
| 15 | InputKeySet | uint | 32 |  |
| 16 | UnknownBC | uint | 16 |  |
| 17 | ActiveCostumeIndex | uint | 32 |  |
| 18 | UnknownC4 | uint | 32 |  |
| 19 | UnknownC8 | uint | 32 |  |
| 20 | KnownDyesCount | uint | 6 |  |
| 21 | KnownDyes | bytes | 8·n | length = `KnownDyesCount` × 2 bytes |
| 22 | TradeskillMaterials | bytes | 8192 | length = 1024 bytes |
| 23 | GearScore | float | 32 |  |
| 24 | IsPvpServer | uint | 1 |  |
| 25 | MatchingEligibilityFlagMask | uint | 32 |  |
| 26 | CharacterEntitlementsCount | uint | 32 |  |
| 27 | CharacterEntitlements | array | var | count = `CharacterEntitlementsCount` |
| 27.0 | &emsp;↳ Entitlement | uint | 14 |  |
| 27.1 | &emsp;↳ Count | uint | 32 |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/inventory_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
InventoryCount = read_bits(32)
repeat InventoryCount times:  # Inventory[]
    Item = read_Item()
    Reason = read_bits(6)
Money = read_bytes(120)
Field3 = read_bits(64)
Xp = read_bits(32)
RestBonusXp = read_bits(32)
ItemProficiencies = read_bits(32)
ElderPoints = read_bits(32)
DailyElderPoints = read_bits(32)
SpecIndex = read_bits(3)
BonusPower = read_bits(16)
UnknownA0 = read_bits(32)
Faction = read_Faction()
PetsCount = read_bits(32)
repeat PetsCount times:  # Pets[]
    Pet = read_Pet()
InputKeySet = read_bits(32)
UnknownBC = read_bits(16)
ActiveCostumeIndex = read_bits(32)
UnknownC4 = read_bits(32)
UnknownC8 = read_bits(32)
KnownDyesCount = read_bits(6)
KnownDyes = read_bytes(KnownDyesCount * 2)
TradeskillMaterials = read_bytes(1024)
GearScore = read_float32()
IsPvpServer = read_bits(1)
MatchingEligibilityFlagMask = read_bits(32)
CharacterEntitlementsCount = read_bits(32)
repeat CharacterEntitlementsCount times:  # CharacterEntitlements[]
    Entitlement = read_bits(14)
    Count = read_bits(32)
```

</details>

<a id="0x0262"></a>
### 0x0262 ServerEntityCreate

**Direction:** server → client · **Confidence:** oracle-verified

> NexusForever's `ServerEntityCreate` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0262-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Guid | uint | 32 |  |
| 1 | Type | uint | 6 |  |
| 2 | EntityModel | union | var | selected by `Type` |
| 3 | CreateFlags | uint | 8 |  |
| 4 | StatsCount | uint | 5 |  |
| 5 | Stats | array | var | count = `StatsCount` |
| 5.0 | &emsp;↳ StatValueInitial | [StatValueInitial](../structs.md#s2c-statvalueinitial) | var |  |
| 6 | Time | uint | 32 |  |
| 7 | CommandsCount | uint | 5 |  |
| 8 | Commands | array | var | count = `CommandsCount` |
| 8.0 | &emsp;↳ Struct_1400af930 | [Struct_1400af930](../structs.md#s2c-struct-1400af930) | var |  |
| 9 | PropertiesCount | uint | 8 |  |
| 10 | Properties | array | var | count = `PropertiesCount` |
| 10.0 | &emsp;↳ PropertyValue | [PropertyValue](../structs.md#s2c-propertyvalue) | 72 |  |
| 11 | VisibleItemsCount | uint | 7 |  |
| 12 | VisibleItems | array | var | count = `VisibleItemsCount` |
| 12.0 | &emsp;↳ ItemVisual | [ItemVisual](../structs.md#s2c-itemvisual) | 68 |  |
| 13 | SpellInitDataCount | uint | 9 |  |
| 14 | SpellInitData | array | var | count = `SpellInitDataCount` |
| 14.0 | &emsp;↳ SpellInit | [SpellInit](../structs.md#s2c-spellinit) | var |  |
| 15 | CurrentSpellUniqueId | uint | 32 |  |
| 16 | Faction1 | uint | 14 |  |
| 17 | Faction2 | uint | 14 |  |
| 18 | UnitTagOwner | uint | 32 |  |
| 19 | GroupTagOwner | uint | 64 |  |
| 20 | UnknownA8Type | uint | 2 |  |
| 21 | UnknownA8 | union | var | selected by `UnknownA8Type` |
| 22 | WorldPlacementDataType | uint | 2 |  |
| 23 | WorldPlacementData | union | var | selected by `WorldPlacementDataType` |
| 24 | UnknownC8Type | uint | 2 |  |
| 25 | UnknownC8 | union | var | selected by `UnknownC8Type` |
| 26 | MiniMapMarker | uint | 14 |  |
| 27 | DisplayInfo | uint | 17 |  |
| 28 | OutfitInfo | uint | 15 |  |

Cases of `EntityModel` (selected by `Type`):

| Value(s) | Structure | Bits | NexusForever model(s) |
|---|---|---|---|
| 0, 8, 10, 11, 13, 32 | [Struct_140095fb0](../structs.md#s2c-struct-140095fb0) | 26 | NonPlayerEntityModel (0), CollectableUnitEntityModel (8), SimpleEntityModel (10), PlatformEntityModel (11), AiTurretEntityModel (13), SimpleCollidableEntityModel (32) |
| 1, 2, 4, 5, 6, 12, 16, 19, 21, 30, 33 | [Struct_140080d30](../structs.md#s2c-struct-140080d30) | 18 | ChestEntityModel (1), DestructibleEntityModel (2), DoorEntityModel (4), HarvestUnitEntityModel (5), ResidenceEntityModel (16), HiddenEntityModel (21), DestructibleDoorEntityModel (30), HousingMannequinEntityModel (33) |
| 3, 9 | [Struct_140096750](../structs.md#s2c-struct-140096750) | var | VehicleEntityModel (3), TaxiEntityModel (9) |
| 7 | [Struct_140096850](../structs.md#s2c-struct-140096850) | var | MountEntityModel |
| 14, 29 | [Struct_140095ed0](../structs.md#s2c-struct-140095ed0) | 50 | InstancePortalEntityModel (14), TrapEntityModel (29) |
| 15 | [PlugModel](../structs.md#s2c-plugmodel) | 35 | PlugModel |
| 17 | [StructuredPlugEntityModel](../structs.md#s2c-structuredplugentitymodel) | 34 | StructuredPlugEntityModel |
| 18 | [PinataLootEntityModel](../structs.md#s2c-pinatalootentitymodel) | 86 | PinataLootEntityModel |
| 20 | [Struct_1400962d0](../structs.md#s2c-struct-1400962d0) | var | PlayerEntityModel |
| 22 | [Struct_1400965c0](../structs.md#s2c-struct-1400965c0) | var | TriggerEntityModel |
| 23 | [Struct_140096970](../structs.md#s2c-struct-140096970) | var | GhostEntityModel |
| 24 | [PetEntityModel](../structs.md#s2c-petentitymodel) | var | PetEntityModel |
| 25 | [EsperPetEntityModel](../structs.md#s2c-esperpetentitymodel) | 65 | EsperPetEntityModel |
| 26, 28 | [Struct_1400807f0](../structs.md#s2c-struct-1400807f0) | 1 | WorldUnitEntityModel (26), CameraEntityModel (28) |
| 27 | [ScannerUnitEntityModel](../structs.md#s2c-scannerunitentitymodel) | var | ScannerUnitEntityModel |
| 31 | [PickupEntityModel](../structs.md#s2c-pickupentitymodel) | 82 | PickupEntityModel |
| 34, 35 | [Struct_140096e20](../structs.md#s2c-struct-140096e20) | 32 | HousingHarvestPlugEntityModel (34), HousingPlantEntityModel (35) |
| 36 | [Struct_140096e80](../structs.md#s2c-struct-140096e80) | var | LockboxEntityModel |

Cases of `UnknownA8` (selected by `UnknownA8Type`):

| Value(s) | Structure | Bits |
|---|---|---|
| 0 | [Struct_1400853f0](../structs.md#s2c-struct-1400853f0) | 1 |
| 1 | [Struct_140096f80](../structs.md#s2c-struct-140096f80) | 17 |

Cases of `WorldPlacementData` (selected by `WorldPlacementDataType`):

| Value(s) | Structure | Bits |
|---|---|---|
| 0 | [Struct_1400853f0](../structs.md#s2c-struct-1400853f0) | 1 |
| 1 | [Struct_140096f30](../structs.md#s2c-struct-140096f30) | 78 |

Cases of `UnknownC8` (selected by `UnknownC8Type`):

| Value(s) | Structure | Bits |
|---|---|---|
| 0 | [Struct_1400853f0](../structs.md#s2c-struct-1400853f0) | 1 |
| 1 | [Struct_140080e80](../structs.md#s2c-struct-140080e80) | 50 |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/mount_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
Guid = read_bits(32)
Type = read_bits(6)
switch Type:  # EntityModel
    case 0, 8, 10, 11, 13, 32: read_Struct_140095fb0()
    case 1..33 (11 values): read_Struct_140080d30()
    case 3, 9: read_Struct_140096750()
    case 7: read_Struct_140096850()
    case 14, 29: read_Struct_140095ed0()
    case 15: read_PlugModel()
    case 17: read_StructuredPlugEntityModel()
    case 18: read_PinataLootEntityModel()
    case 20: read_Struct_1400962d0()
    case 22: read_Struct_1400965c0()
    case 23: read_Struct_140096970()
    case 24: read_PetEntityModel()
    case 25: read_EsperPetEntityModel()
    case 26, 28: read_Struct_1400807f0()
    case 27: read_ScannerUnitEntityModel()
    case 31: read_PickupEntityModel()
    case 34, 35: read_Struct_140096e20()
    case 36: read_Struct_140096e80()
CreateFlags = read_bits(8)
StatsCount = read_bits(5)
repeat StatsCount times:  # Stats[]
    StatValueInitial = read_StatValueInitial()
Time = read_bits(32)
CommandsCount = read_bits(5)
repeat CommandsCount times:  # Commands[]
    Struct_1400af930 = read_Struct_1400af930()
PropertiesCount = read_bits(8)
repeat PropertiesCount times:  # Properties[]
    PropertyValue = read_PropertyValue()
VisibleItemsCount = read_bits(7)
repeat VisibleItemsCount times:  # VisibleItems[]
    ItemVisual = read_ItemVisual()
SpellInitDataCount = read_bits(9)
repeat SpellInitDataCount times:  # SpellInitData[]
    SpellInit = read_SpellInit()
CurrentSpellUniqueId = read_bits(32)
Faction1 = read_bits(14)
Faction2 = read_bits(14)
UnitTagOwner = read_bits(32)
GroupTagOwner = read_bits(64)
UnknownA8Type = read_bits(2)
switch UnknownA8Type:  # UnknownA8
    case 0: read_Struct_1400853f0()
    case 1: read_Struct_140096f80()
WorldPlacementDataType = read_bits(2)
switch WorldPlacementDataType:  # WorldPlacementData
    case 0: read_Struct_1400853f0()
    case 1: read_Struct_140096f30()
UnknownC8Type = read_bits(2)
switch UnknownC8Type:  # UnknownC8
    case 0: read_Struct_1400853f0()
    case 1: read_Struct_140080e80()
MiniMapMarker = read_bits(14)
DisplayInfo = read_bits(17)
OutfitInfo = read_bits(15)
```

</details>

<a id="0x0355"></a>
### 0x0355 ServerEntityDestroy

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Guid | uint | 32 |  |
| 1 | Unknown0 | uint | 1 |  |

Fixed size: 33 bits (5 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/world_packets_test.exs`).

<a id="0x0636"></a>
### 0x0636 ServerMovementControl

**Direction:** server → client, client → server · **Confidence:** oracle-verified (S→C), emulator-verified (C→S)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Ticket | uint | 32 |  |
| 1 | Immediate | uint | 1 |  |
| 2 | UnitId | uint | 32 |  |

Fixed size: 65 bits (9 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/mount_packets_test.exs`).

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Ticket | uint | 32 |  |
| 1 | Immediate | bool | 1 | client writes (value != 0) |
| 2 | UnitId | uint | 32 |  |

Fixed size: 65 bits (9 bytes after padding).

<a id="0x0637"></a>
### 0x0637 ClientEntityCommand

**Direction:** server → client, client → server · **Confidence:** emulator-verified (S→C), emulator-verified (C→S)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Time | uint | 32 |  |
| 1 | CommandCount | uint | 32 |  |
| 2 | Entries | array | var | count = `CommandCount` |
| 2.0 | &emsp;↳ Struct_1400af930 | [Struct_1400af930](../structs.md#s2c-struct-1400af930) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Time = read_bits(32)
CommandCount = read_bits(32)
repeat CommandCount times:  # Entries[]
    Struct_1400af930 = read_Struct_1400af930()
```

</details>

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Time | uint | 32 |  |
| 1 | CommandCount | uint | 32 |  |
| 2 | Entries | array | var | count = `CommandCount` |
| 2.0 | &emsp;↳ Struct_1400af840 | [Struct_1400af840](../structs.md#c2s-struct-1400af840) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Time = read_bits(32)
CommandCount = read_bits(32)
repeat CommandCount times:  # Entries[]
    Struct_1400af840 = read_Struct_1400af840()
```

</details>

<a id="0x0638"></a>
### 0x0638 ServerEntityCommand

**Direction:** server → client, client → server · **Confidence:** oracle-verified (S→C), emulator-verified (C→S)

**server → client**

> NexusForever's `ServerEntityCommand` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0638-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Guid | uint | 32 |  |
| 1 | Time | uint | 32 |  |
| 2 | TimeReset | uint | 1 |  |
| 3 | ServerControlled | uint | 1 |  |
| 4 | CommandsCount | uint | 5 |  |
| 5 | Commands | array | var | count = `CommandsCount` |
| 5.0 | &emsp;↳ Struct_1400af930 | [Struct_1400af930](../structs.md#s2c-struct-1400af930) | var |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/mount_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
Guid = read_bits(32)
Time = read_bits(32)
TimeReset = read_bits(1)
ServerControlled = read_bits(1)
CommandsCount = read_bits(5)
repeat CommandsCount times:  # Commands[]
    Struct_1400af930 = read_Struct_1400af930()
```

</details>

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Guid | uint | 32 |  |
| 1 | Time | uint | 32 |  |
| 2 | TimeReset | bool | 1 | client writes (value != 0) |
| 3 | ServerControlled | bool | 1 | client writes (value != 0) |
| 4 | CommandsCount | uint | 5 |  |
| 5 | Commands | array | var | count = `CommandsCount` |
| 5.0 | &emsp;↳ Struct_1400af840 | [Struct_1400af840](../structs.md#c2s-struct-1400af840) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Guid = read_bits(32)
Time = read_bits(32)
TimeReset = read_bits(1)
ServerControlled = read_bits(1)
CommandsCount = read_bits(5)
repeat CommandsCount times:  # Commands[]
    Struct_1400af840 = read_Struct_1400af840()
```

</details>

<a id="0x0639"></a>
### 0x0639 ServerMovementControlRemove

**Direction:** server → client, client → server · **Confidence:** oracle-verified (S→C), emulator-verified (C→S)

**server → client**

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/travel_packets_test.exs`).

**client → server**

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x063b"></a>
### 0x063b ClientPlayerMovementSpeedUpdate

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0755"></a>
### 0x0755 ServerUnitInUse

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | InUse | uint | 1 |  |

Fixed size: 33 bits (5 bytes after padding).

<a id="0x078e"></a>
### 0x078e ClientTitleSet

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TitleId | uint | 14 |  |

Fixed size: 14 bits (2 bytes after padding).

<a id="0x07ea"></a>
### 0x07ea ClientEntityInteract

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | Type | uint | 7 |  |

Fixed size: 39 bits (5 bytes after padding).

<a id="0x086f"></a>
### 0x086f ServerVehiclePassengerAdd

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Self | uint | 32 |  |
| 1 | Struct_1400966e0 | [Struct_1400966e0](../structs.md#s2c-struct-1400966e0) | 37 |  |

Fixed size: 69 bits (9 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/mount_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
Self = read_bits(32)
Struct_1400966e0 = read_Struct_1400966e0()
```

</details>

<a id="0x087f"></a>
### 0x087f ServerEntityCCStateSet

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | CCType | uint | 5 |  |
| 2 | SpellEffectUniqueId | uint | 32 |  |

Fixed size: 69 bits (9 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/aura_packets_test.exs`).

<a id="0x0880"></a>
### 0x0880 ServerEntityCCStateRemove

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | CCType | uint | 5 |  |
| 2 | SpellCastUniqueId | uint | 32 |  |
| 3 | SpellEffectUniqueId | uint | 32 |  |
| 4 | Removed | uint | 1 |  |

Fixed size: 102 bits (13 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/aura_packets_test.exs`).

<a id="0x0881"></a>
### 0x0881 ServerEntityCCTetherUnit

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x08c7"></a>
### 0x08c7 ServerVehiclePassengerRemove

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Self | uint | 32 |  |
| 1 | Passenger | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/mount_packets_test.exs`).

<a id="0x08cf"></a>
### 0x08cf ServerUnitSetChair

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | UnitIdChair | uint | 32 |  |
| 2 | WaitForUnit | uint | 1 |  |

Fixed size: 65 bits (9 bytes after padding).

<a id="0x0905"></a>
### 0x0905 ServerEntityVisualUpdate

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | Race | uint | 5 |  |
| 2 | Sex | uint | 2 |  |
| 3 | CreatureId | uint | 18 |  |
| 4 | DisplayInfo | uint | 17 |  |
| 5 | OutfitInfo | uint | 15 |  |
| 6 | ItemColorSetId | float | 32 |  |
| 7 | Unknown6 | uint | 1 |  |
| 8 | ItemVisualsCount | uint | 32 |  |
| 9 | ItemVisuals | array | var | count = `ItemVisualsCount` |
| 9.0 | &emsp;↳ ItemVisual | [ItemVisual](../structs.md#s2c-itemvisual) | 68 |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/inventory_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
UnitId = read_bits(32)
Race = read_bits(5)
Sex = read_bits(2)
CreatureId = read_bits(18)
DisplayInfo = read_bits(17)
OutfitInfo = read_bits(15)
ItemColorSetId = read_float32()
Unknown6 = read_bits(1)
ItemVisualsCount = read_bits(32)
repeat ItemVisualsCount times:  # ItemVisuals[]
    ItemVisual = read_ItemVisual()
```

</details>

<a id="0x0908"></a>
### 0x0908 ServerEntityTargetUnit

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | NewTargetId | uint | 32 |  |
| 2 | ThreatLevel | uint | 32 |  |

Fixed size: 96 bits (12 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/creature_combat_packets_test.exs`).

<a id="0x0931"></a>
### 0x0931 ServerEntityBoneUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | BonesCount | uint | 32 |  |
| 2 | Bones | bytes | 8·n | length = `BonesCount` × 4 bytes |

<details><summary>Structure (pseudocode)</summary>

```
UnitId = read_bits(32)
BonesCount = read_bits(32)
Bones = read_bytes(BonesCount * 4)
```

</details>

<a id="0x0934"></a>
### 0x0934 ServerEntityFaction

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | Faction | uint | 14 |  |

Fixed size: 46 bits (6 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/mount_packets_test.exs`).

<a id="0x0935"></a>
### 0x0935 ServerEntityStatUpdateFloat

**Direction:** server → client · **Confidence:** oracle-verified

> NexusForever's `ServerEntityStatUpdateFloat` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0935-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | Stat | uint | 5 |  |
| 2 | Field2 | float | 32 |  |

Fixed size: 69 bits (9 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/combat_packets_test.exs`).

<a id="0x0938"></a>
### 0x0938 ServerEntityStatUpdateInteger

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 5 |  |
| 2 | Field2 | uint | 32 |  |

Fixed size: 69 bits (9 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/creature_combat_packets_test.exs`).

<a id="0x093a"></a>
### 0x093a ServerEntityPropertiesUpdate

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | PropertiesCount | uint | 8 |  |
| 2 | Properties | array | var | count = `PropertiesCount` |
| 2.0 | &emsp;↳ PropertyValue | [PropertyValue](../structs.md#s2c-propertyvalue) | 72 |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/creature_combat_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
UnitId = read_bits(32)
PropertiesCount = read_bits(8)
repeat PropertiesCount times:  # Properties[]
    PropertyValue = read_PropertyValue()
```

</details>

<a id="0x093b"></a>
### 0x093b ServerUnitUpdateObjectiveIndex

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | ObjectiveIndex | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x093c"></a>
### 0x093c ServerEntityStandState

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Guid | uint | 32 |  |
| 1 | StandState | uint | 4 |  |
| 2 | EmoteId | uint | 14 |  |

Fixed size: 50 bits (7 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/creature_combat_packets_test.exs`).

