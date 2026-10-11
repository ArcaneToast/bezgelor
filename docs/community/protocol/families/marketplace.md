# Marketplace

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Discrepancies](../discrepancies.md)

24 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0093 | [ClientCommodityOrderCancel](#0x0093) | C→S | 3 | emulator-verified |
| 0x0094 | [ClientAuctionCancel](#0x0094) | C→S | 2 | emulator-verified |
| 0x024a | [ServerCommodityAuctionFilledPartial](#0x024a) | S→C | 2 | emulator-verified |
| 0x024b | [ServerCommodityAuctionRemoved](#0x024b) | S→C | 2 | emulator-verified |
| 0x024c | [ServerCommodityInfoResults](#0x024c) | S→C | 7 | emulator-verified |
| 0x03e6 | [ClientRequestCommodityInfo](#0x03e6) | C→S | 1 | emulator-verified |
| 0x03ec | [ClientRequestOwnedCommodityOrders](#0x03ec) | C→S | 0 | emulator-verified |
| 0x03ed | [ClientRequestOwnedItemAuctions](#0x03ed) | C→S | 0 | emulator-verified |
| 0x055e | [ClientAuctionBuyOrderSubmit](#0x055e) | C→S | 3 | emulator-verified |
| 0x055f | [ServerAuctionBidPosted](#0x055f) | S→C | 1 | emulator-verified |
| 0x0560 | [ServerAuctionBidResult](#0x0560) | S→C | 2 | emulator-verified |
| 0x0561 | [ServerAuctionExpired](#0x0561) | S→C | 1 | emulator-verified |
| 0x0562 | [ServerAuctionOutbid](#0x0562) | S→C | 1 | emulator-verified |
| 0x0563 | [ServerAuctionSearchResults](#0x0563) | S→C | 4 | emulator-verified |
| 0x0564 | [ServerAuctionWon](#0x0564) | S→C | 1 | emulator-verified |
| 0x0565 | [ServerAuctionCancelResult](#0x0565) | S→C | 2 | emulator-verified |
| 0x0640 | [ServerMarketplaceStatus](#0x0640) | S→C | 1 | emulator-verified |
| 0x064c | [ServerOwnedCommodityOrders](#0x064c) | S→C | 2 | emulator-verified |
| 0x064d | [ServerOwnedItemAuctions](#0x064d) | S→C | 2 | emulator-verified |
| 0x06da | [ClientCommoditySellOrderSubmit](#0x06da) | C→S | 1 | emulator-verified |
| 0x06db | [ServerCommodityOrderResult](#0x06db) | S→C | 3 | emulator-verified |
| 0x06dc | [ClientAuctionSellOrderSubmit](#0x06dc) | C→S | 3 | emulator-verified |
| 0x06dd | [ServerAuctionPostResult](#0x06dd) | S→C | 2 | emulator-verified |
| 0x07dc | [ClientAuctionsByFilterRequest](#0x07dc) | C→S | 11 | emulator-verified |

<a id="0x0093"></a>
### 0x0093 ClientCommodityOrderCancel

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CommodityOrderId | uint | 64 |  |
| 1 | Item2Id | uint | 18 |  |
| 2 | IsBuyOrder | bool | 1 | client writes (value != 0) |

Fixed size: 83 bits (11 bytes after padding).

<a id="0x0094"></a>
### 0x0094 ClientAuctionCancel

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Item2Id | uint | 18 |  |
| 1 | AuctionId | uint | 64 |  |

Fixed size: 82 bits (11 bytes after padding).

<a id="0x024a"></a>
### 0x024a ServerCommodityAuctionFilledPartial

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CommodityOrder | [CommodityOrder](../structs.md#s2c-commodityorder) | 372 |  |
| 1 | Type | uint | 32 |  |

Fixed size: 404 bits (51 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
CommodityOrder = read_CommodityOrder()
Type = read_bits(32)
```

</details>

<a id="0x024b"></a>
### 0x024b ServerCommodityAuctionRemoved

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CommodityOrder | [CommodityOrder](../structs.md#s2c-commodityorder) | 372 |  |
| 1 | Type | uint | 32 |  |

Fixed size: 404 bits (51 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
CommodityOrder = read_CommodityOrder()
Type = read_bits(32)
```

</details>

<a id="0x024c"></a>
### 0x024c ServerCommodityInfoResults

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Item2Id | uint | 18 |  |
| 1 | BuyOrderCount | uint | 32 |  |
| 2 | BuyOrderPrices | bytes | 192 | length = 24 bytes |
| 3 | SellOrderCount | uint | 32 |  |
| 4 | SellOrderPrices | bytes | 192 | length = 24 bytes |
| 5 | OrdersCount | uint | 32 |  |
| 6 | Orders | array | var | count = `OrdersCount` |
| 6.0 | &emsp;↳ CommodityOrder | [CommodityOrder](../structs.md#s2c-commodityorder) | 372 |  |

<details><summary>Structure (pseudocode)</summary>

```
Item2Id = read_bits(18)
BuyOrderCount = read_bits(32)
BuyOrderPrices = read_bytes(24)
SellOrderCount = read_bits(32)
SellOrderPrices = read_bytes(24)
OrdersCount = read_bits(32)
repeat OrdersCount times:  # Orders[]
    CommodityOrder = read_CommodityOrder()
```

</details>

<a id="0x03e6"></a>
### 0x03e6 ClientRequestCommodityInfo

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Item2Id | uint | 18 |  |

Fixed size: 18 bits (3 bytes after padding).

<a id="0x03ec"></a>
### 0x03ec ClientRequestOwnedCommodityOrders

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x03ed"></a>
### 0x03ed ClientRequestOwnedItemAuctions

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x055e"></a>
### 0x055e ClientAuctionBuyOrderSubmit

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Item2Id | uint | 18 |  |
| 1 | AuctionId | uint | 64 |  |
| 2 | AmountOffered | uint | 64 |  |

Fixed size: 146 bits (19 bytes after padding).

<a id="0x055f"></a>
### 0x055f ServerAuctionBidPosted

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_140099c90 | [Struct_140099c90](../structs.md#s2c-struct-140099c90) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Struct_140099c90 = read_Struct_140099c90()
```

</details>

<a id="0x0560"></a>
### 0x0560 ServerAuctionBidResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Result | uint | 8 |  |
| 1 | Struct_140099c90 | [Struct_140099c90](../structs.md#s2c-struct-140099c90) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Result = read_bits(8)
Struct_140099c90 = read_Struct_140099c90()
```

</details>

<a id="0x0561"></a>
### 0x0561 ServerAuctionExpired

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_140099c90 | [Struct_140099c90](../structs.md#s2c-struct-140099c90) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Struct_140099c90 = read_Struct_140099c90()
```

</details>

<a id="0x0562"></a>
### 0x0562 ServerAuctionOutbid

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_140099c90 | [Struct_140099c90](../structs.md#s2c-struct-140099c90) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Struct_140099c90 = read_Struct_140099c90()
```

</details>

<a id="0x0563"></a>
### 0x0563 ServerAuctionSearchResults

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TotalResultCount | uint | 32 |  |
| 1 | CurrentPage | uint | 32 |  |
| 2 | AuctionsCount | uint | 32 |  |
| 3 | Auctions | array | var | count = `AuctionsCount` |
| 3.0 | &emsp;↳ Struct_140099c90 | [Struct_140099c90](../structs.md#s2c-struct-140099c90) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
TotalResultCount = read_bits(32)
CurrentPage = read_bits(32)
AuctionsCount = read_bits(32)
repeat AuctionsCount times:  # Auctions[]
    Struct_140099c90 = read_Struct_140099c90()
```

</details>

<a id="0x0564"></a>
### 0x0564 ServerAuctionWon

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_140099c90 | [Struct_140099c90](../structs.md#s2c-struct-140099c90) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Struct_140099c90 = read_Struct_140099c90()
```

</details>

<a id="0x0565"></a>
### 0x0565 ServerAuctionCancelResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_140099c90 | [Struct_140099c90](../structs.md#s2c-struct-140099c90) | var |  |
| 1 | Result | uint | 8 |  |

<details><summary>Structure (pseudocode)</summary>

```
Struct_140099c90 = read_Struct_140099c90()
Result = read_bits(8)
```

</details>

<a id="0x0640"></a>
### 0x0640 ServerMarketplaceStatus

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Status | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x064c"></a>
### 0x064c ServerOwnedCommodityOrders

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | OrdersCount | uint | 32 |  |
| 1 | Orders | array | var | count = `OrdersCount` |
| 1.0 | &emsp;↳ CommodityOrder | [CommodityOrder](../structs.md#s2c-commodityorder) | 372 |  |

<details><summary>Structure (pseudocode)</summary>

```
OrdersCount = read_bits(32)
repeat OrdersCount times:  # Orders[]
    CommodityOrder = read_CommodityOrder()
```

</details>

<a id="0x064d"></a>
### 0x064d ServerOwnedItemAuctions

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AuctionsCount | uint | 32 |  |
| 1 | Auctions | array | var | count = `AuctionsCount` |
| 1.0 | &emsp;↳ Struct_140099c90 | [Struct_140099c90](../structs.md#s2c-struct-140099c90) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
AuctionsCount = read_bits(32)
repeat AuctionsCount times:  # Auctions[]
    Struct_140099c90 = read_Struct_140099c90()
```

</details>

<a id="0x06da"></a>
### 0x06da ClientCommoditySellOrderSubmit

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CommodityOrder | [CommodityOrder](../structs.md#c2s-commodityorder) | 372 |  |

Fixed size: 372 bits (47 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
CommodityOrder = read_CommodityOrder()
```

</details>

<a id="0x06db"></a>
### 0x06db ServerCommodityOrderResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Result | uint | 8 |  |
| 1 | CommodityOrder | [CommodityOrder](../structs.md#s2c-commodityorder) | 372 |  |
| 2 | CostToPostOrder | uint | 64 |  |

Fixed size: 444 bits (56 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Result = read_bits(8)
CommodityOrder = read_CommodityOrder()
CostToPostOrder = read_bits(64)
```

</details>

<a id="0x06dc"></a>
### 0x06dc ClientAuctionSellOrderSubmit

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ItemGuid | uint | 64 |  |
| 1 | MinimumBid | uint | 64 |  |
| 2 | BuyoutPrice | uint | 64 |  |

Fixed size: 192 bits (24 bytes after padding).

<a id="0x06dd"></a>
### 0x06dd ServerAuctionPostResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Result | uint | 8 |  |
| 1 | Struct_140099c90 | [Struct_140099c90](../structs.md#s2c-struct-140099c90) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Result = read_bits(8)
Struct_140099c90 = read_Struct_140099c90()
```

</details>

<a id="0x07dc"></a>
### 0x07dc ClientAuctionsByFilterRequest

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Item2FamilyId | uint | 14 |  |
| 1 | Item2CategoryId | uint | 14 |  |
| 2 | Item2TypeId | uint | 14 |  |
| 3 | Count | uint | 32 |  |
| 4 | Item2Ids | bytes | 8·n | length = `Count` × 4 bytes |
| 5 | Count2 | uint | 32 |  |
| 6 | Filter | array | var | count = `Count2` |
| 6.0 | &emsp;↳ AuctionFilter | [AuctionFilter](../structs.md#c2s-auctionfilter) | var |  |
| 7 | ReverseSort | uint | 32 |  |
| 8 | AuctionSort | uint | 3 |  |
| 9 | SortPropertyId | uint | 8 |  |
| 10 | Page | uint | 32 |  |

<details><summary>Structure (pseudocode)</summary>

```
Item2FamilyId = read_bits(14)
Item2CategoryId = read_bits(14)
Item2TypeId = read_bits(14)
Count = read_bits(32)
Item2Ids = read_bytes(Count * 4)
Count2 = read_bits(32)
repeat Count2 times:  # Filter[]
    AuctionFilter = read_AuctionFilter()
ReverseSort = read_bits(32)
AuctionSort = read_bits(3)
SortPropertyId = read_bits(8)
Page = read_bits(32)
```

</details>

