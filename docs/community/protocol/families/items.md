# Items

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

20 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00ba | [ServerBuybackItemUpdated](#0x00ba) | S→C | 15 | oracle-verified |
| 0x00bb | [ClientBuybackItemFromVendor](#0x00bb) | C→S | 1 | emulator-verified |
| 0x00bc | [ServerBuybackItems](#0x00bc) | S→C | 2 | oracle-verified |
| 0x00bd | [ServerBuybackItemRemoved](#0x00bd) | S→C | 1 | oracle-verified |
| 0x0111 | [ServerItemAdd](#0x0111) | S→C | 2 | oracle-verified |
| 0x012a | [ClientItemMoveToSupplySatchel](#0x012a) | C→S | 2 | emulator-verified |
| 0x0148 | [ServerItemDelete](#0x0148) | S→C | 2 | oracle-verified |
| 0x0149 | [ClientItemDelete](#0x0149) | C→S | 1 | emulator-verified |
| 0x0166 | [ClientSellItemToVendor](#0x0166) | C→S | 2 | emulator-verified |
| 0x017d | [ClientItemSplit](#0x017d) | C→S | 3 | emulator-verified |
| 0x017f | [ServerItemStackCountUpdate](#0x017f) | S→C | 3 | oracle-verified |
| 0x0182 | [ClientItemMove](#0x0182) | C→S | 2 | emulator-verified |
| 0x0184 | [ClientItemMoveFromSupplySatchel](#0x0184) | C→S | 3 | emulator-verified |
| 0x0199 | [ServerSupplySatchelUpdate](#0x0199) | S→C | 2 | emulator-verified |
| 0x0568 | [ServerItemSwap](#0x0568) | S→C | 1 | oracle-verified |
| 0x0569 | [ServerItemMove](#0x0569) | S→C | 2 | oracle-verified |
| 0x056a | [ServerItemError](#0x056a) | S→C | 2 | oracle-verified |
| 0x090b | [ServerVendorItemsUpdated](#0x090b) | S→C | 10 | oracle-verified |
| 0x0933 | [ServerItemVisualUpdate](#0x0933) | S→C | 3 | emulator-verified |
| 0x0943 | [ClientItemUse](#0x0943) | C→S | 5 | emulator-verified |

<a id="0x00ba"></a>
### 0x00ba ServerBuybackItemUpdated

**Direction:** server → client · **Confidence:** oracle-verified

> NexusForever's `ServerBuybackItemUpdated` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x00ba-s2c)); names are only taken where fields line up exactly.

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
| 10 | Field10 | uint | 64 | **NF model: 2 bits** (explicit) |
| 11 | Field11 | uint | 64 |  |
| 12 | Field12 | uint | 4 |  |
| 13 | Field13 | uint | 4 |  |
| 14 | Field14 | uint | 32 |  |

Fixed size: 908 bits (114 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/inventory_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
UniqueId = read_bits(32)
ItemId = read_bits(18)
Quantity = read_bits(32)
Unk3 = read_bits(64)
Unk4 = read_bits(32)
Unk5 = read_bits(64)
Unk6 = read_bits(64)
Unk7 = read_bits(18)
Unk8 = read_bytes(20)
Unk9 = read_bytes(32)
Field10 = read_bits(64)
Field11 = read_bits(64)
Field12 = read_bits(4)
Field13 = read_bits(4)
Field14 = read_bits(32)
```

</details>

<a id="0x00bb"></a>
### 0x00bb ClientBuybackItemFromVendor

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UniqueId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x00bc"></a>
### 0x00bc ServerBuybackItems

**Direction:** server → client · **Confidence:** oracle-verified

> NexusForever's `ServerBuybackItems` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x00bc-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | BuybackItemsCount | uint | 32 |  |
| 1 | BuybackItems | array | var | count = `BuybackItemsCount` |
| 1.0 | &emsp;↳ Struct_14008e3e0 | [Struct_14008e3e0](../structs.md#s2c-struct-14008e3e0) | 908 |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/inventory_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
BuybackItemsCount = read_bits(32)
repeat BuybackItemsCount times:  # BuybackItems[]
    Struct_14008e3e0 = read_Struct_14008e3e0()
```

</details>

<a id="0x00bd"></a>
### 0x00bd ServerBuybackItemRemoved

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UniqueId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/inventory_packets_test.exs`).

<a id="0x0111"></a>
### 0x0111 ServerItemAdd

**Direction:** server → client · **Confidence:** oracle-verified

> NexusForever's `ServerItemAdd` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0111-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Item | [Item](../structs.md#s2c-item) | var |  |
| 1 | Reason | uint | 6 |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/ability_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
Item = read_Item()
Reason = read_bits(6)
```

</details>

<a id="0x012a"></a>
### 0x012a ClientItemMoveToSupplySatchel

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ItemGuid | uint | 64 |  |
| 1 | Amount | uint | 32 |  |

Fixed size: 96 bits (12 bytes after padding).

<a id="0x0148"></a>
### 0x0148 ServerItemDelete

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Guid | uint | 64 |  |
| 1 | Reason | uint | 6 |  |

Fixed size: 70 bits (9 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/inventory_packets_test.exs`).

<a id="0x0149"></a>
### 0x0149 ClientItemDelete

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

<a id="0x0166"></a>
### 0x0166 ClientSellItemToVendor

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ItemLocation | [ItemLocation](../structs.md#c2s-itemlocation) | 41 |  |
| 1 | Quantity | uint | 32 |  |

Fixed size: 73 bits (10 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
ItemLocation = read_ItemLocation()
Quantity = read_bits(32)
```

</details>

<a id="0x017d"></a>
### 0x017d ClientItemSplit

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Guid | uint | 64 |  |
| 1 | ItemLocation | [ItemLocation](../structs.md#c2s-itemlocation) | 41 |  |
| 2 | Count | uint | 32 |  |

Fixed size: 137 bits (18 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Guid = read_bits(64)
ItemLocation = read_ItemLocation()
Count = read_bits(32)
```

</details>

<a id="0x017f"></a>
### 0x017f ServerItemStackCountUpdate

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Guid | uint | 64 |  |
| 1 | StackCount | uint | 32 |  |
| 2 | Reason | uint | 6 |  |

Fixed size: 102 bits (13 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/inventory_packets_test.exs`).

<a id="0x0182"></a>
### 0x0182 ClientItemMove

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ItemLocation | [ItemLocation](../structs.md#c2s-itemlocation) | 41 |  |
| 1 | ItemLocation2 | [ItemLocation](../structs.md#c2s-itemlocation) | 41 |  |

Fixed size: 82 bits (11 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
ItemLocation = read_ItemLocation()
ItemLocation2 = read_ItemLocation()
```

</details>

<a id="0x0184"></a>
### 0x0184 ClientItemMoveFromSupplySatchel

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MaterialId | uint | 14 |  |
| 1 | Amount | uint | 32 |  |
| 2 | ItemLocation | [ItemLocation](../structs.md#c2s-itemlocation) | 41 |  |

Fixed size: 87 bits (11 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
MaterialId = read_bits(14)
Amount = read_bits(32)
ItemLocation = read_ItemLocation()
```

</details>

<a id="0x0199"></a>
### 0x0199 ServerSupplySatchelUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MaterialId | uint | 14 |  |
| 1 | StackCount | uint | 16 |  |

Fixed size: 30 bits (4 bytes after padding).

<a id="0x0568"></a>
### 0x0568 ServerItemSwap

**Direction:** server → client · **Confidence:** oracle-verified

> NexusForever's `ServerItemSwap` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0568-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Entries | array | var | count = 2 |
| 0.0 | &emsp;↳ Field0_0 | uint | 64 |  |
| 0.1 | &emsp;↳ Field0_1 | uint | 64 |  |

Fixed size: 256 bits (32 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/inventory_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
repeat 2 times:  # Entries[]
    Field0_0 = read_bits(64)
    Field0_1 = read_bits(64)
```

</details>

<a id="0x0569"></a>
### 0x0569 ServerItemMove

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Guid | uint | 64 |  |
| 1 | DragDrop | uint | 64 |  |

Fixed size: 128 bits (16 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/inventory_packets_test.exs`).

<a id="0x056a"></a>
### 0x056a ServerItemError

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ItemGuid | uint | 64 |  |
| 1 | ErrorCode | uint | 32 | **NF model: 64 bits** (implicit default) |

Fixed size: 96 bits (12 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/inventory_packets_test.exs`).

<a id="0x090b"></a>
### 0x090b ServerVendorItemsUpdated

**Direction:** server → client · **Confidence:** oracle-verified

> NexusForever's `ServerVendorItemsUpdated` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x090b-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Guid | uint | 32 |  |
| 1 | CategoriesCount | uint | 32 |  |
| 2 | Categories | array | var | count = `CategoriesCount` |
| 2.0 | &emsp;↳ Index | uint | 32 |  |
| 2.1 | &emsp;↳ LocalisedTextId | uint | 32 |  |
| 3 | ItemsCount | uint | 32 |  |
| 4 | Items | array | var | count = `ItemsCount` |
| 4.0 | &emsp;↳ Struct_140097ae0 | [Struct_140097ae0](../structs.md#s2c-struct-140097ae0) | 475 |  |
| 5 | SellPriceMultiplier | float | 32 |  |
| 6 | BuyPriceMultiplier | float | 32 |  |
| 7 | Unknown2 | uint | 1 |  |
| 8 | Unknown3 | uint | 1 |  |
| 9 | Unknown4 | uint | 1 |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/inventory_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
Guid = read_bits(32)
CategoriesCount = read_bits(32)
repeat CategoriesCount times:  # Categories[]
    Index = read_bits(32)
    LocalisedTextId = read_bits(32)
ItemsCount = read_bits(32)
repeat ItemsCount times:  # Items[]
    Struct_140097ae0 = read_Struct_140097ae0()
SellPriceMultiplier = read_float32()
BuyPriceMultiplier = read_float32()
Unknown2 = read_bits(1)
Unknown3 = read_bits(1)
Unknown4 = read_bits(1)
```

</details>

<a id="0x0933"></a>
### 0x0933 ServerItemVisualUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Guid | uint | 32 |  |
| 1 | ItemVisualsCount | uint | 32 |  |
| 2 | ItemVisuals | array | var | count = `ItemVisualsCount` |
| 2.0 | &emsp;↳ ItemVisual | [ItemVisual](../structs.md#s2c-itemvisual) | 68 |  |

<details><summary>Structure (pseudocode)</summary>

```
Guid = read_bits(32)
ItemVisualsCount = read_bits(32)
repeat ItemVisualsCount times:  # ItemVisuals[]
    ItemVisual = read_ItemVisual()
```

</details>

<a id="0x0943"></a>
### 0x0943 ClientItemUse

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientItemUse` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CastingId | uint | 32 |  |
| 1 | ItemLocation | [ItemLocation](../structs.md#c2s-itemlocation) | 41 |  |
| 2 | TargetUnitId | uint | 32 |  |
| 3 | ItemLocation2 | [ItemLocation](../structs.md#c2s-itemlocation) | 41 |  |
| 4 | Struct_1400a89e0 | [Struct_1400a89e0](../structs.md#c2s-struct-1400a89e0) | 96 |  |

Fixed size: 242 bits (31 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
CastingId = read_bits(32)
ItemLocation = read_ItemLocation()
TargetUnitId = read_bits(32)
ItemLocation2 = read_ItemLocation()
Struct_1400a89e0 = read_Struct_1400a89e0()
```

</details>

