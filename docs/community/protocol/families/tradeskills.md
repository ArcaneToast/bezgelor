# Tradeskills

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

22 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x084a | [ClientCraftingAdditive](#0x084a) | C→S | 3 | emulator-verified |
| 0x084c | [ServerProfessionModifiers](#0x084c) | S→C | 2 | emulator-verified |
| 0x084d | [ClientCraftingAbandon](#0x084d) | C→S | 0 | emulator-verified |
| 0x084e | [ClientTradeskillPickTalent](#0x084e) | C→S | 3 | emulator-verified |
| 0x084f | [ClientCraftingComplexCraft](#0x084f) | C→S | 6 | emulator-verified |
| 0x0850 | [ClientCraftingSimpleCraft](#0x0850) | C→S | 3 | emulator-verified |
| 0x0851 | [ClientCraftingCraftItem](#0x0851) | C→S | 2 | emulator-verified |
| 0x0852 | [ClientCraftingCraftItemAutoCraft](#0x0852) | C→S | 4 | emulator-verified |
| 0x0853 | [ServerCraftingFinish](#0x0853) | S→C | 9 | emulator-verified |
| 0x0854 | [ServerCraftingCurrentCraft](#0x0854) | S→C | 13 | emulator-verified |
| 0x0856 | [ServerProfessionsLoad](#0x0856) | S→C | 9 | emulator-verified |
| 0x0857 | [ClientTradeskillLearn](#0x0857) | C→S | 2 | emulator-verified |
| 0x0858 | [ClientTradeskillResetTalents](#0x0858) | C→S | 1 | emulator-verified |
| 0x0859 | [ClientCraftingRuneSlotAdd](#0x0859) | C→S | 3 | emulator-verified |
| 0x085a | [ClientCraftingRuneSlotClear](#0x085a) | C→S | 4 | emulator-verified |
| 0x085b | [ClientCraftingRuneInstall](#0x085b) | C→S | 3 | emulator-verified |
| 0x085c | [ClientCraftingRuneSlotReroll](#0x085c) | C→S | 3 | emulator-verified |
| 0x085d | [ServerTradeskillSigilResult](#0x085d) | S→C | 1 | emulator-verified |
| 0x085e | [ServerSchematicRemoveLearned](#0x085e) | S→C | 2 | emulator-verified |
| 0x085f | [ServerSchematicAddLearned](#0x085f) | S→C | 4 | emulator-verified |
| 0x0860 | [ServerProfessionUpdate](#0x0860) | S→C | 6 | emulator-verified |
| 0x0861 | [ServerTradeskillRelearnCooldown](#0x0861) | S→C | 1 | emulator-verified |

<a id="0x084a"></a>
### 0x084a ClientCraftingAdditive

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CraftingStationUnitId | uint | 32 |  |
| 1 | AdditiveItem2Id | uint | 18 |  |
| 2 | CatalystItem2Id | uint | 18 |  |

Fixed size: 68 bits (9 bytes after padding).

<a id="0x084c"></a>
### 0x084c ServerProfessionModifiers

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ModifiersCount | uint | 32 |  |
| 1 | Modifiers | array | var | count = `ModifiersCount` |
| 1.0 | &emsp;↳ CraftingModifier | [CraftingModifier](../structs.md#s2c-craftingmodifier) | 192 |  |

<details><summary>Structure (pseudocode)</summary>

```
ModifiersCount = read_bits(32)
repeat ModifiersCount times:  # Modifiers[]
    CraftingModifier = read_CraftingModifier()
```

</details>

<a id="0x084d"></a>
### 0x084d ClientCraftingAbandon

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x084e"></a>
### 0x084e ClientTradeskillPickTalent

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TradeskillId | uint | 32 |  |
| 1 | Tier | uint | 32 |  |
| 2 | TradeskillBonusId | uint | 32 |  |

Fixed size: 96 bits (12 bytes after padding).

<a id="0x084f"></a>
### 0x084f ClientCraftingComplexCraft

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_1400a5b50 | [Struct_1400a5b50](../structs.md#c2s-struct-1400a5b50) | 96 |  |
| 1 | Temp | uint | 64 |  |
| 2 | PowerCoreItem2Id | uint | 18 |  |
| 3 | ApSpSplitDelta | uint | 32 |  |
| 4 | Count | uint | 3 |  |
| 5 | ChargeCounts | bytes | 8·n | length = `Count` × 4 bytes |

<details><summary>Structure (pseudocode)</summary>

```
Struct_1400a5b50 = read_Struct_1400a5b50()
Temp = read_bits(64)
PowerCoreItem2Id = read_bits(18)
ApSpSplitDelta = read_bits(32)
Count = read_bits(3)
ChargeCounts = read_bytes(Count * 4)
```

</details>

<a id="0x0850"></a>
### 0x0850 ClientCraftingSimpleCraft

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ClientSpellcastUniqueId | uint | 32 |  |
| 1 | CraftingStationUnitId | uint | 32 |  |
| 2 | TradeskillSchematic2Id | uint | 32 |  |

Fixed size: 96 bits (12 bytes after padding).

<a id="0x0851"></a>
### 0x0851 ClientCraftingCraftItem

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientCraftingCraftItem` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0851-c2s)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_14007d4a0 | [Struct_14007d4a0](../structs.md#c2s-struct-14007d4a0) | 128 |  |
| 1 | SchematicCount | uint | 18 |  |

Fixed size: 146 bits (19 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Struct_14007d4a0 = read_Struct_14007d4a0()
SchematicCount = read_bits(18)
```

</details>

<a id="0x0852"></a>
### 0x0852 ClientCraftingCraftItemAutoCraft

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientCraftingCraftItemAutoCraft` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0852-c2s)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ClientSpellcastUniqueId | uint | 32 |  |
| 1 | CraftingStationUnitId | uint | 32 |  |
| 2 | TradeskillSchematic2Id | uint | 32 |  |
| 3 | SchematicCount | uint | 32 |  |

Fixed size: 128 bits (16 bytes after padding).

<a id="0x0853"></a>
### 0x0853 ServerCraftingFinish

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Pass | uint | 1 |  |
| 1 | TradeskillSchematic2IdCrafted | uint | 15 |  |
| 2 | Item2IdCrafted | uint | 18 |  |
| 3 | Unused | uint | 32 |  |
| 4 | HotOrCold | uint | 32 |  |
| 5 | Direction | uint | 4 |  |
| 6 | EarnedXp | uint | 32 |  |
| 7 | MaterialReturnedIdsCount | uint | 32 |  |
| 8 | MaterialReturnedIds | bytes | 8·n | length = `MaterialReturnedIdsCount` × 4 bytes |

<details><summary>Structure (pseudocode)</summary>

```
Pass = read_bits(1)
TradeskillSchematic2IdCrafted = read_bits(15)
Item2IdCrafted = read_bits(18)
Unused = read_bits(32)
HotOrCold = read_bits(32)
Direction = read_bits(4)
EarnedXp = read_bits(32)
MaterialReturnedIdsCount = read_bits(32)
MaterialReturnedIds = read_bytes(MaterialReturnedIdsCount * 4)
```

</details>

<a id="0x0854"></a>
### 0x0854 ServerCraftingCurrentCraft

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TradeskillSchematic2Id | uint | 15 |  |
| 1 | Temp | uint | 64 |  |
| 2 | GlyphData | uint | 32 |  |
| 3 | SchematicCount | uint | 32 |  |
| 4 | AdditiveCount | uint | 32 |  |
| 5 | Unused | uint | 32 |  |
| 6 | Item2IdModifiers | bytes | 160 | length = 20 bytes |
| 7 | Item2Id | uint | 18 |  |
| 8 | DiscoveryCoordinatesX | float | 32 |  |
| 9 | DiscoveryCoordinatesY | float | 32 |  |
| 10 | DiscoveryVectorMultiplierX | float | 32 |  |
| 11 | DiscoveryVectorMultiplierY | float | 32 |  |
| 12 | DiscoveryRadiusMultiplier | float | 32 |  |

Fixed size: 545 bits (69 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
TradeskillSchematic2Id = read_bits(15)
Temp = read_bits(64)
GlyphData = read_bits(32)
SchematicCount = read_bits(32)
AdditiveCount = read_bits(32)
Unused = read_bits(32)
Item2IdModifiers = read_bytes(20)
Item2Id = read_bits(18)
DiscoveryCoordinatesX = read_float32()
DiscoveryCoordinatesY = read_float32()
DiscoveryVectorMultiplierX = read_float32()
DiscoveryVectorMultiplierY = read_float32()
DiscoveryRadiusMultiplier = read_float32()
```

</details>

<a id="0x0856"></a>
### 0x0856 ServerProfessionsLoad

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TradeskillsCount | uint | 32 |  |
| 1 | Tradeskills | array | var | count = `TradeskillsCount` |
| 1.0 | &emsp;↳ Struct_1400a3850 | [Struct_1400a3850](../structs.md#s2c-struct-1400a3850) | 480 |  |
| 2 | LearnedSchematicsCount | uint | 32 |  |
| 3 | LearnedSchematics | bytes | 8·n | length = `LearnedSchematicsCount` × 4 bytes |
| 4 | DiscoveredSchematicsCount | uint | 32 |  |
| 5 | DiscoveredSchematics | array | var | count = `DiscoveredSchematicsCount` |
| 5.0 | &emsp;↳ DiscoveredSchematic | [DiscoveredSchematic](../structs.md#s2c-discoveredschematic) | 96 |  |
| 6 | LearnedSchematicDiscoveredFlagsCount | uint | 32 |  |
| 7 | LearnedSchematicDiscoveredFlags | bytes | 8·n | length = `LearnedSchematicDiscoveredFlagsCount` × 4 bytes |
| 8 | RelearnCooldown | uint | 32 |  |

<details><summary>Structure (pseudocode)</summary>

```
TradeskillsCount = read_bits(32)
repeat TradeskillsCount times:  # Tradeskills[]
    Struct_1400a3850 = read_Struct_1400a3850()
LearnedSchematicsCount = read_bits(32)
LearnedSchematics = read_bytes(LearnedSchematicsCount * 4)
DiscoveredSchematicsCount = read_bits(32)
repeat DiscoveredSchematicsCount times:  # DiscoveredSchematics[]
    DiscoveredSchematic = read_DiscoveredSchematic()
LearnedSchematicDiscoveredFlagsCount = read_bits(32)
LearnedSchematicDiscoveredFlags = read_bytes(LearnedSchematicDiscoveredFlagsCount * 4)
RelearnCooldown = read_bits(32)
```

</details>

<a id="0x0857"></a>
### 0x0857 ClientTradeskillLearn

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ToLearnTradeskillId | uint | 32 |  |
| 1 | ToDropTradeskillId | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0858"></a>
### 0x0858 ClientTradeskillResetTalents

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TradeskillId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0859"></a>
### 0x0859 ClientCraftingRuneSlotAdd

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ItemGuid | uint | 64 |  |
| 1 | IsNotFusion | bool | 1 | client writes (value != 0) |
| 2 | Type | uint | 5 |  |

Fixed size: 70 bits (9 bytes after padding).

<a id="0x085a"></a>
### 0x085a ClientCraftingRuneSlotClear

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ItemGuid | uint | 64 |  |
| 1 | RuneSlotIndex | uint | 32 |  |
| 2 | RecoverRune | bool | 1 | client writes (value != 0) |
| 3 | UseGroupCurrency | bool | 1 | client writes (value != 0) |

Fixed size: 98 bits (13 bytes after padding).

<a id="0x085b"></a>
### 0x085b ClientCraftingRuneInstall

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ItemGuid | uint | 64 |  |
| 1 | Count | uint | 32 |  |
| 2 | RuneSlotItem2Id | bytes | 8·n | length = `Count` × 4 bytes |

<details><summary>Structure (pseudocode)</summary>

```
ItemGuid = read_bits(64)
Count = read_bits(32)
RuneSlotItem2Id = read_bytes(Count * 4)
```

</details>

<a id="0x085c"></a>
### 0x085c ClientCraftingRuneSlotReroll

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ItemGuid | uint | 64 |  |
| 1 | SlotIndex | uint | 32 |  |
| 2 | Type | uint | 5 |  |

Fixed size: 101 bits (13 bytes after padding).

<a id="0x085d"></a>
### 0x085d ServerTradeskillSigilResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TradeskillSigilResult | uint | 4 | **NF model: 32 bits** (explicit) |

Fixed size: 4 bits (1 bytes after padding).

<a id="0x085e"></a>
### 0x085e ServerSchematicRemoveLearned

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TradeskillId | uint | 32 |  |
| 1 | TradeskillSchematic2Id | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x085f"></a>
### 0x085f ServerSchematicAddLearned

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TradeskillId | uint | 32 |  |
| 1 | TradeskillSchematic2Id | uint | 32 |  |
| 2 | DiscoveryCoordinatesX | float | 32 |  |
| 3 | DiscoveryCoordinatesY | float | 32 |  |

Fixed size: 128 bits (16 bytes after padding).

<a id="0x0860"></a>
### 0x0860 ServerProfessionUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TradeskillId | uint | 32 |  |
| 1 | TradeskillXp | uint | 32 |  |
| 2 | IsActive | uint | 32 |  |
| 3 | PropertyProficiencyFlags | uint | 32 |  |
| 4 | TalentPoints | uint | 32 |  |
| 5 | TradeskillTalentTierIds | bytes | 320 | length = 40 bytes |

Fixed size: 480 bits (60 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
TradeskillId = read_bits(32)
TradeskillXp = read_bits(32)
IsActive = read_bits(32)
PropertyProficiencyFlags = read_bits(32)
TalentPoints = read_bits(32)
TradeskillTalentTierIds = read_bytes(40)
```

</details>

<a id="0x0861"></a>
### 0x0861 ServerTradeskillRelearnCooldown

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RelearnCooldown | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

