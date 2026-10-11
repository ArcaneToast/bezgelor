# Costumes

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Discrepancies](../discrepancies.md)

10 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00d8 | [ServerCostume](#0x00d8) | S→C | 5 | emulator-verified |
| 0x00d9 | [ServerCostumeList](#0x00d9) | S→C | 2 | emulator-verified |
| 0x0255 | [ClientCostumeSave](#0x0255) | C→S | 6 | emulator-verified |
| 0x0256 | [ClientCostumeSet](#0x0256) | C→S | 1 | emulator-verified |
| 0x0257 | [ServerCostumeSaveResult](#0x0257) | S→C | 3 | emulator-verified |
| 0x0258 | [ServerCostumeItemUnlockMultiple](#0x0258) | S→C | 3 | emulator-verified |
| 0x0259 | [ServerCostumeItemUnlock](#0x0259) | S→C | 2 | emulator-verified |
| 0x025a | [ServerCostumeItemList](#0x025a) | S→C | 2 | emulator-verified |
| 0x038b | [ClientCostumeItemForget](#0x038b) | C→S | 1 | emulator-verified |
| 0x090f | [ClientCostumeItemUnlock](#0x090f) | C→S | 1 | emulator-verified |

<a id="0x00d8"></a>
### 0x00d8 ServerCostume

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Index | uint | 32 |  |
| 1 | VisibilityMask | uint | 32 |  |
| 2 | Type | uint | 2 |  |
| 3 | Item2Ids | bytes | 224 | length = 28 bytes |
| 4 | DyeData | bytes | 224 | length = 28 bytes |

Fixed size: 514 bits (65 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Index = read_bits(32)
VisibilityMask = read_bits(32)
Type = read_bits(2)
Item2Ids = read_bytes(28)
DyeData = read_bytes(28)
```

</details>

<a id="0x00d9"></a>
### 0x00d9 ServerCostumeList

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CostumesCount | uint | 32 |  |
| 1 | Costumes | array | var | count = `CostumesCount` |
| 1.0 | &emsp;↳ Struct_1400a4390 | [Struct_1400a4390](../structs.md#s2c-struct-1400a4390) | 514 |  |

<details><summary>Structure (pseudocode)</summary>

```
CostumesCount = read_bits(32)
repeat CostumesCount times:  # Costumes[]
    Struct_1400a4390 = read_Struct_1400a4390()
```

</details>

<a id="0x0255"></a>
### 0x0255 ClientCostumeSave

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Index | uint | 32 |  |
| 1 | Type | uint | 2 |  |
| 2 | MannequinDecorId | uint | 64 |  |
| 3 | Part | array | var | count = 7 |
| 3.0 | &emsp;↳ Struct_1400a63a0 | [Struct_1400a63a0](../structs.md#c2s-struct-1400a63a0) | 114 |  |
| 4 | VisibilityMask | uint | 32 |  |
| 5 | UserServiceToken | bool | 1 | client writes (value != 0) |

Fixed size: 929 bits (117 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Index = read_bits(32)
Type = read_bits(2)
MannequinDecorId = read_bits(64)
repeat 7 times:  # Part[]
    Struct_1400a63a0 = read_Struct_1400a63a0()
VisibilityMask = read_bits(32)
UserServiceToken = read_bits(1)
```

</details>

<a id="0x0256"></a>
### 0x0256 ClientCostumeSet

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Index | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0257"></a>
### 0x0257 ServerCostumeSaveResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Index | uint | 32 |  |
| 1 | Type | uint | 2 |  |
| 2 | Result | uint | 4 |  |

Fixed size: 38 bits (5 bytes after padding).

<a id="0x0258"></a>
### 0x0258 ServerCostumeItemUnlockMultiple

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Result | uint | 32 |  |
| 1 | Item2IdsCount | uint | 32 |  |
| 2 | Item2Ids | bytes | 8·n | length = `Item2IdsCount` × 4 bytes |

<details><summary>Structure (pseudocode)</summary>

```
Result = read_bits(32)
Item2IdsCount = read_bits(32)
Item2Ids = read_bytes(Item2IdsCount * 4)
```

</details>

<a id="0x0259"></a>
### 0x0259 ServerCostumeItemUnlock

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Item2Id | uint | 18 |  |
| 1 | Result | uint | 32 |  |

Fixed size: 50 bits (7 bytes after padding).

<a id="0x025a"></a>
### 0x025a ServerCostumeItemList

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Item2IdsCount | uint | 32 |  |
| 1 | Item2Ids | bytes | 8·n | length = `Item2IdsCount` × 4 bytes |

<details><summary>Structure (pseudocode)</summary>

```
Item2IdsCount = read_bits(32)
Item2Ids = read_bytes(Item2IdsCount * 4)
```

</details>

<a id="0x038b"></a>
### 0x038b ClientCostumeItemForget

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Item2Id | uint | 18 |  |

Fixed size: 18 bits (3 bytes after padding).

<a id="0x090f"></a>
### 0x090f ClientCostumeItemUnlock

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ItemLocation | [ItemLocation](../structs.md#c2s-itemlocation) | 41 |  |

Fixed size: 41 bits (6 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
ItemLocation = read_ItemLocation()
```

</details>

