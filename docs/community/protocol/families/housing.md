# Housing

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

46 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00c9 | [ClientHousingResidencePrivacyLevel](#0x00c9) | C→S | 1 | emulator-verified |
| 0x010e | [ServerHousingBasics](#0x010e) | S→C | 3 | emulator-verified |
| 0x024d | [ServerHousingCommunityRename](#0x024d) | S→C | 3 | emulator-verified |
| 0x04dd | [ServerHousingPlacedResidencesList](#0x04dd) | S→C | 2 | emulator-verified |
| 0x04de | [ServerHousingResidenceDecor](#0x04de) | S→C | 3 | emulator-verified |
| 0x04df | [ServerHousingResidences](#0x04df) | S→C | 2 | emulator-verified |
| 0x04e1 | [ServerHousingPlots](#0x04e1) | S→C | 3 | emulator-verified |
| 0x04e6 | [ClientHousingPlaceDecor](#0x04e6) | C→S | 11 | emulator-verified |
| 0x04e7 | [ClientHousingAddItemToCrate](#0x04e7) | C→S | 1 | emulator-verified |
| 0x04ea | [ClientHousingCommunityRemoval](#0x04ea) | C→S | 1 | emulator-verified |
| 0x04ec | [ClientHousingCrateAllDecor](#0x04ec) | C→S | 1 | emulator-verified |
| 0x04f5 | [ClientHousingCommunityDonate](#0x04f5) | C→S | 2 | emulator-verified |
| 0x04fe | [ServerHousingHarvestItemsSentToOwner](#0x04fe) | S→C | 3 | emulator-verified |
| 0x0501 | [ServerHousingDefaultResidenceNameUpdate](#0x0501) | S→C | 1 | emulator-verified |
| 0x0506 | [ServerHousingNeighbourhoods](#0x0506) | S→C | 3 | emulator-verified |
| 0x0507 | [ServerHousingNeighbours](#0x0507) | S→C | 2 | emulator-verified |
| 0x0508 | [ServerHousingVendorList](#0x0508) | S→C | 3 | emulator-verified |
| 0x050a | [ClientHousingRemodel](#0x050a) | C→S | 9 | emulator-verified |
| 0x050b | [ClientHousingDecorUpdate](#0x050b) | C→S | 4 | emulator-verified |
| 0x050d | [ClientHousingChangeInteriorWallpaper](#0x050d) | C→S | 2 | emulator-verified |
| 0x050e | [ClientHousingFlagsUpdate](#0x050e) | C→S | 4 | emulator-verified |
| 0x0510 | [ClientHousingPlugUpdate](#0x0510) | C→S | 7 | emulator-verified |
| 0x0514 | [ServerHousingNeighbourInviteReceived](#0x0514) | S→C | 3 | emulator-verified |
| 0x0515 | [ClientHousingNeighbourEvict](#0x0515) | C→S | 2 | emulator-verified |
| 0x0518 | [ClientHousingNeighbourSetPermission](#0x0518) | C→S | 3 | emulator-verified |
| 0x0519 | [ServerHousingNeighbourUpdate](#0x0519) | S→C | 2 | emulator-verified |
| 0x051f | [ServerHousingCrateAllDecorOnPlot](#0x051f) | S→C | 3 | emulator-verified |
| 0x0525 | [ClientHousingVendorList](#0x0525) | C→S | 2 | emulator-verified |
| 0x0526 | [ServerHousingRandomCommunityList](#0x0526) | S→C | 2 | emulator-verified |
| 0x0527 | [ServerHousingRandomResidenceList](#0x0527) | S→C | 2 | emulator-verified |
| 0x0529 | [ClientHousingRenameProperty](#0x0529) | C→S | 2 | emulator-verified |
| 0x052a | [ClientHousingRequestCommunityPlacedResidencesList](#0x052a) | C→S | 0 | emulator-verified |
| 0x052b | [ClientHousingRequestCommunityPlacement](#0x052b) | C→S | 2 | emulator-verified |
| 0x052c | [ClientHousingRequestRandomCommunityList](#0x052c) | C→S | 0 | emulator-verified |
| 0x052d | [ClientHousingRequestRandomResidenceList](#0x052d) | C→S | 0 | emulator-verified |
| 0x052e | [ClientHousingTakeMeHome](#0x052e) | C→S | 0 | emulator-verified |
| 0x052f | [ClientHousingDoorInteraction](#0x052f) | C→S | 1 | emulator-verified |
| 0x0531 | [ClientHousingVisit](#0x0531) | C→S | 5 | emulator-verified |
| 0x0533 | [ServerHousingOwnership](#0x0533) | S→C | 3 | emulator-verified |
| 0x0536 | [ServerHousingResult](#0x0536) | S→C | 4 | emulator-verified |
| 0x0538 | [ClientHousingCommunityPrivacyLevel](#0x0538) | C→S | 2 | emulator-verified |
| 0x053a | [ServerHousingAttachUnitToDecorItem](#0x053a) | S→C | 4 | emulator-verified |
| 0x053b | [ServerHousingBuildState](#0x053b) | S→C | 5 | emulator-verified |
| 0x053c | [ClientHousingEditMode](#0x053c) | C→S | 2 | emulator-verified |
| 0x0788 | [ClientHousingCommunityRename](#0x0788) | C→S | 3 | emulator-verified |
| 0x0958 | [ServerWarPlotPlugState](#0x0958) | S→C | 5 | emulator-verified |

<a id="0x00c9"></a>
### 0x00c9 ClientHousingResidencePrivacyLevel

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PrivacyLevel | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x010e"></a>
### 0x010e ServerHousingBasics

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ResidenceId | uint | 64 |  |
| 1 | NeighbourhoodId | uint | 64 |  |
| 2 | PrivacyLevel | uint | 32 |  |

Fixed size: 160 bits (20 bytes after padding).

<a id="0x024d"></a>
### 0x024d ServerHousingCommunityRename

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Result | uint | 7 |  |

Fixed size: 85 bits (11 bytes after padding).

<a id="0x04dd"></a>
### 0x04dd ServerHousingPlacedResidencesList

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ResidencesCount | uint | 32 |  |
| 1 | Residences | array | var | count = `ResidencesCount` |
| 1.0 | &emsp;↳ Residence_2 | [Residence_2](../structs.md#s2c-residence-2) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
ResidencesCount = read_bits(32)
repeat ResidencesCount times:  # Residences[]
    Residence_2 = read_Residence_2()
```

</details>

<a id="0x04de"></a>
### 0x04de ServerHousingResidenceDecor

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | DecorDataCount | uint | 32 |  |
| 1 | MessagesRemaining | uint | 32 |  |
| 2 | DecorData | array | var | count = `DecorDataCount` |
| 2.0 | &emsp;↳ Decor | [Decor](../structs.md#s2c-decor) | 700 |  |

<details><summary>Structure (pseudocode)</summary>

```
DecorDataCount = read_bits(32)
MessagesRemaining = read_bits(32)
repeat DecorDataCount times:  # DecorData[]
    Decor = read_Decor()
```

</details>

<a id="0x04df"></a>
### 0x04df ServerHousingResidences

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ResidencesCount | uint | 32 |  |
| 1 | Residences | array | var | count = `ResidencesCount` |
| 1.0 | &emsp;↳ Residence_1 | [Residence_1](../structs.md#s2c-residence-1) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
ResidencesCount = read_bits(32)
repeat ResidencesCount times:  # Residences[]
    Residence_1 = read_Residence_1()
```

</details>

<a id="0x04e1"></a>
### 0x04e1 ServerHousingPlots

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Struct_14009e5e0 | [Struct_14009e5e0](../structs.md#s2c-struct-14009e5e0) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
RealmId = read_bits(14)
Id = read_bits(64)
Struct_14009e5e0 = read_Struct_14009e5e0()
```

</details>

<a id="0x04e6"></a>
### 0x04e6 ClientHousingPlaceDecor

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientHousingPlaceDecor` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x04e6-c2s)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | DecorId | uint | 64 |  |
| 2 | HousingDecorInfoId | uint | 32 |  |
| 3 | Operation | uint | 3 |  |
| 4 | Field4 | float | 32 |  |
| 5 | Field5 | float | 32 |  |
| 6 | Field6 | float | 32 |  |
| 7 | Field7 | float | 32 |  |
| 8 | PositionX | float | 32 |  |
| 9 | PositionY | float | 32 |  |
| 10 | PositionZ | float | 32 |  |

Fixed size: 401 bits (51 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
DecorId = read_bits(64)
HousingDecorInfoId = read_bits(32)
Operation = read_bits(3)
Field4 = read_float32()
Field5 = read_float32()
Field6 = read_float32()
Field7 = read_float32()
PositionX = read_float32()
PositionY = read_float32()
PositionZ = read_float32()
```

</details>

<a id="0x04e7"></a>
### 0x04e7 ClientHousingAddItemToCrate

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ItemGuid | uint | 64 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x04ea"></a>
### 0x04ea ClientHousingCommunityRemoval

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

<a id="0x04ec"></a>
### 0x04ec ClientHousingCrateAllDecor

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

<a id="0x04f5"></a>
### 0x04f5 ClientHousingCommunityDonate

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientHousingCommunityDonate` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x04f5-c2s)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Count | uint | 32 |  |
| 1 | Decor | array | var | count = `Count` |
| 1.0 | &emsp;↳ Struct_14009d0a0 | [Struct_14009d0a0](../structs.md#c2s-struct-14009d0a0) | 700 |  |

<details><summary>Structure (pseudocode)</summary>

```
Count = read_bits(32)
repeat Count times:  # Decor[]
    Struct_14009d0a0 = read_Struct_14009d0a0()
```

</details>

<a id="0x04fe"></a>
### 0x04fe ServerHousingHarvestItemsSentToOwner

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | HarvestedItemsCount | uint | 32 |  |
| 1 | HarvestedItems | bytes | 8·n | length = `HarvestedItemsCount` × 4 bytes |
| 2 | HarvestedItems2 | bytes | 8·n | length = `HarvestedItemsCount` × 4 bytes |

<details><summary>Structure (pseudocode)</summary>

```
HarvestedItemsCount = read_bits(32)
HarvestedItems = read_bytes(HarvestedItemsCount * 4)
HarvestedItems2 = read_bytes(HarvestedItemsCount * 4)
```

</details>

<a id="0x0501"></a>
### 0x0501 ServerHousingDefaultResidenceNameUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Neighbourhood | [Neighbourhood](../structs.md#s2c-neighbourhood) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Neighbourhood = read_Neighbourhood()
```

</details>

<a id="0x0506"></a>
### 0x0506 ServerHousingNeighbourhoods

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Unused | uint | 14 |  |
| 1 | NeighbourhoodsCount | uint | 32 |  |
| 2 | Neighbourhoods | array | var | count = `NeighbourhoodsCount` |
| 2.0 | &emsp;↳ Neighbourhood | [Neighbourhood](../structs.md#s2c-neighbourhood) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Unused = read_bits(14)
NeighbourhoodsCount = read_bits(32)
repeat NeighbourhoodsCount times:  # Neighbourhoods[]
    Neighbourhood = read_Neighbourhood()
```

</details>

<a id="0x0507"></a>
### 0x0507 ServerHousingNeighbours

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | NeighboursCount | uint | 32 |  |
| 1 | Neighbours | array | var | count = `NeighboursCount` |
| 1.0 | &emsp;↳ Neighbour | [Neighbour](../structs.md#s2c-neighbour) | 238 |  |

<details><summary>Structure (pseudocode)</summary>

```
NeighboursCount = read_bits(32)
repeat NeighboursCount times:  # Neighbours[]
    Neighbour = read_Neighbour()
```

</details>

<a id="0x0508"></a>
### 0x0508 ServerHousingVendorList

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PlugItemsCount | uint | 32 |  |
| 1 | PlugItems | array | var | count = `PlugItemsCount` |
| 1.0 | &emsp;↳ PlugItem | [PlugItem](../structs.md#s2c-plugitem) | 160 |  |
| 2 | ListType | uint | 2 |  |

<details><summary>Structure (pseudocode)</summary>

```
PlugItemsCount = read_bits(32)
repeat PlugItemsCount times:  # PlugItems[]
    PlugItem = read_PlugItem()
ListType = read_bits(2)
```

</details>

<a id="0x050a"></a>
### 0x050a ClientHousingRemodel

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | WallpaperId | uint | 32 |  |
| 2 | RoofDecorInfoId | uint | 32 |  |
| 3 | EntrywayDecorInfoId | uint | 32 |  |
| 4 | DoorDecorInfoId | uint | 32 |  |
| 5 | SkyWallpaperId | uint | 32 |  |
| 6 | MusicId | uint | 32 |  |
| 7 | GroundWallpaperId | uint | 32 |  |
| 8 | Operation | uint | 3 |  |

Fixed size: 305 bits (39 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
WallpaperId = read_bits(32)
RoofDecorInfoId = read_bits(32)
EntrywayDecorInfoId = read_bits(32)
DoorDecorInfoId = read_bits(32)
SkyWallpaperId = read_bits(32)
MusicId = read_bits(32)
GroundWallpaperId = read_bits(32)
Operation = read_bits(3)
```

</details>

<a id="0x050b"></a>
### 0x050b ClientHousingDecorUpdate

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientHousingDecorUpdate` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x050b-c2s)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Operation | uint | 3 |  |
| 1 | Count | uint | 32 |  |
| 2 | DecorUpdate | array | var | count = `Count` |
| 2.0 | &emsp;↳ Struct_14009d0a0 | [Struct_14009d0a0](../structs.md#c2s-struct-14009d0a0) | 700 |  |
| 3 | DecorUpdates | array | var | count = `Count` |
| 3.0 | &emsp;↳ UseServiceToken | bool | 1 | client writes (value != 0) |

<details><summary>Structure (pseudocode)</summary>

```
Operation = read_bits(3)
Count = read_bits(32)
repeat Count times:  # DecorUpdate[]
    Struct_14009d0a0 = read_Struct_14009d0a0()
repeat Count times:  # DecorUpdates[]
    UseServiceToken = read_bits(1)
```

</details>

<a id="0x050d"></a>
### 0x050d ClientHousingChangeInteriorWallpaper

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientHousingChangeInteriorWallpaper` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | LayerUpdated | bytes | 192 | length = 24 bytes |
| 1 | DecorUpdates | array | var | count = 6 |
| 1.0 | &emsp;↳ Struct_14009d0a0 | [Struct_14009d0a0](../structs.md#c2s-struct-14009d0a0) | 700 |  |

Fixed size: 4392 bits (549 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
LayerUpdated = read_bytes(24)
repeat 6 times:  # DecorUpdates[]
    Struct_14009d0a0 = read_Struct_14009d0a0()
```

</details>

<a id="0x050e"></a>
### 0x050e ClientHousingFlagsUpdate

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Flags | uint | 32 |  |
| 2 | NeighbourHarvestSplit | uint | 3 |  |
| 3 | NeighbourGardenSplit | uint | 3 |  |

Fixed size: 116 bits (15 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Flags = read_bits(32)
NeighbourHarvestSplit = read_bits(3)
NeighbourGardenSplit = read_bits(3)
```

</details>

<a id="0x0510"></a>
### 0x0510 ClientHousingPlugUpdate

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientHousingPlugUpdate` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | HousingPlotInfoId | uint | 32 |  |
| 2 | HousingPlugItemId | uint | 32 |  |
| 3 | PlugFacing | uint | 32 |  |
| 4 | PlotFlags | uint | 32 |  |
| 5 | Operation | uint | 3 |  |
| 6 | HousingContributions | array | var | count = 5 |
| 6.0 | &emsp;↳ Field6_0 | bytes | 160 | length = 20 bytes |

Fixed size: 1009 bits (127 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
HousingPlotInfoId = read_bits(32)
HousingPlugItemId = read_bits(32)
PlugFacing = read_bits(32)
PlotFlags = read_bits(32)
Operation = read_bits(3)
repeat 5 times:  # HousingContributions[]
    Field6_0 = read_bytes(20)
```

</details>

<a id="0x0514"></a>
### 0x0514 ServerHousingNeighbourInviteReceived

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | InvitorName | wstring | 1+7/15+16·n |  |

<a id="0x0515"></a>
### 0x0515 ClientHousingNeighbourEvict

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | PlayerName | wstring | 1+7/15+16·n |  |

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
PlayerName = read_wstring()
```

</details>

<a id="0x0518"></a>
### 0x0518 ClientHousingNeighbourSetPermission

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Name | wstring | 1+7/15+16·n |  |
| 2 | Permissions | uint | 32 |  |

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Name = read_wstring()
Permissions = read_bits(32)
```

</details>

<a id="0x0519"></a>
### 0x0519 ServerHousingNeighbourUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Neighbour | [Neighbour](../structs.md#s2c-neighbour) | 238 |  |
| 1 | Result | uint | 3 | **NF model: 7 bits** (explicit) |

Fixed size: 241 bits (31 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Neighbour = read_Neighbour()
Result = read_bits(3)
```

</details>

<a id="0x051f"></a>
### 0x051f ServerHousingCrateAllDecorOnPlot

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | PlotIndex | uint | 32 |  |

Fixed size: 110 bits (14 bytes after padding).

<a id="0x0525"></a>
### 0x0525 ClientHousingVendorList

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | ResidenceIsBroker | uint | 2 |  |

Fixed size: 80 bits (10 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
ResidenceIsBroker = read_bits(2)
```

</details>

<a id="0x0526"></a>
### 0x0526 ServerHousingRandomCommunityList

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CommunitiesCount | uint | 32 |  |
| 1 | Communities | array | var | count = `CommunitiesCount` |
| 1.0 | &emsp;↳ Struct_14009cf80 | [Struct_14009cf80](../structs.md#s2c-struct-14009cf80) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
CommunitiesCount = read_bits(32)
repeat CommunitiesCount times:  # Communities[]
    Struct_14009cf80 = read_Struct_14009cf80()
```

</details>

<a id="0x0527"></a>
### 0x0527 ServerHousingRandomResidenceList

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ResidencesCount | uint | 32 |  |
| 1 | Residences | array | var | count = `ResidencesCount` |
| 1.0 | &emsp;↳ Struct_14009cf80 | [Struct_14009cf80](../structs.md#s2c-struct-14009cf80) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
ResidencesCount = read_bits(32)
repeat ResidencesCount times:  # Residences[]
    Struct_14009cf80 = read_Struct_14009cf80()
```

</details>

<a id="0x0529"></a>
### 0x0529 ClientHousingRenameProperty

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Name | wstring | 1+7/15+16·n |  |

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Name = read_wstring()
```

</details>

<a id="0x052a"></a>
### 0x052a ClientHousingRequestCommunityPlacedResidencesList

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x052b"></a>
### 0x052b ClientHousingRequestCommunityPlacement

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | PropertyIndex | uint | 32 |  |

Fixed size: 110 bits (14 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
PropertyIndex = read_bits(32)
```

</details>

<a id="0x052c"></a>
### 0x052c ClientHousingRequestRandomCommunityList

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x052d"></a>
### 0x052d ClientHousingRequestRandomResidenceList

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x052e"></a>
### 0x052e ClientHousingTakeMeHome

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x052f"></a>
### 0x052f ClientHousingDoorInteraction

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

<a id="0x0531"></a>
### 0x0531 ClientHousingVisit

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Unused | uint | 64 |  |
| 1 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 2 | PlayerToVisitName | wstring | 1+7/15+16·n |  |
| 3 | Identity2 | [Identity](../structs.md#c2s-identity) | 78 |  |
| 4 | CommunityToVisitName | wstring | 1+7/15+16·n |  |

<details><summary>Structure (pseudocode)</summary>

```
Unused = read_bits(64)
Identity = read_Identity()
PlayerToVisitName = read_wstring()
Identity2 = read_Identity()
CommunityToVisitName = read_wstring()
```

</details>

<a id="0x0533"></a>
### 0x0533 ServerHousingOwnership

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | Ownership | uint | 32 |  |

Fixed size: 110 bits (14 bytes after padding).

<a id="0x0536"></a>
### 0x0536 ServerHousingResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | PlayerName | wstring | 1+7/15+16·n |  |
| 3 | Result | uint | 7 |  |

<a id="0x0538"></a>
### 0x0538 ClientHousingCommunityPrivacyLevel

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | PrivacyLevel | bool | 1 | client writes (value != 0) |

Fixed size: 79 bits (10 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
PrivacyLevel = read_bits(1)
```

</details>

<a id="0x053a"></a>
### 0x053a ServerHousingAttachUnitToDecorItem

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | DecorId | uint | 64 |  |
| 3 | AttachedUnitId | uint | 32 | **NF model: 64 bits** (implicit default) |

Fixed size: 174 bits (22 bytes after padding).

<a id="0x053b"></a>
### 0x053b ServerHousingBuildState

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | HousingPlotIndex | uint | 32 |  |
| 3 | BuildStage | uint | 32 |  |
| 4 | State | uint | 3 |  |

Fixed size: 145 bits (19 bytes after padding).

<a id="0x053c"></a>
### 0x053c ClientHousingEditMode

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Enabled | bool | 1 | client writes (value != 0) |

Fixed size: 79 bits (10 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Enabled = read_bits(1)
```

</details>

<a id="0x0788"></a>
### 0x0788 ClientHousingCommunityRename

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Name | wstring | 1+7/15+16·n |  |
| 2 | UseServiceToken | bool | 1 | client writes (value != 0) |

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Name = read_wstring()
UseServiceToken = read_bits(1)
```

</details>

<a id="0x0958"></a>
### 0x0958 ServerWarPlotPlugState

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CratedDecorCount | uint | 32 |  |
| 1 | Unknown1 | uint | 16 |  |
| 2 | PlacedDecorCount | uint | 16 |  |
| 3 | PlugsCount | uint | 8 |  |
| 4 | Plugs | array | var | count = `PlugsCount` |
| 4.0 | &emsp;↳ WarPlotPlug | [WarPlotPlug](../structs.md#s2c-warplotplug) | 74 |  |

<details><summary>Structure (pseudocode)</summary>

```
CratedDecorCount = read_bits(32)
Unknown1 = read_bits(16)
PlacedDecorCount = read_bits(16)
PlugsCount = read_bits(8)
repeat PlugsCount times:  # Plugs[]
    WarPlotPlug = read_WarPlotPlug()
```

</details>

