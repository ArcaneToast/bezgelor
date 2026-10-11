# Storefront

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

7 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00be | [ClientVendorPurchase](#0x00be) | C→S | 2 | emulator-verified |
| 0x0828 | [ClientStorefrontPurchaseAccount](#0x0828) | C→S | 4 | emulator-verified |
| 0x082a | [ClientStorefrontPurchaseCharacter](#0x082a) | C→S | 1 | emulator-verified |
| 0x082d | [ClientStorefrontRequestCatalog](#0x082d) | C→S | 1 | emulator-verified |
| 0x0987 | [ServerStoreFinalise](#0x0987) | S→C | 0 | oracle-verified |
| 0x0988 | [ServerStoreCategories](#0x0988) | S→C | 5 | oracle-verified |
| 0x098b | [ServerStoreOffers](#0x098b) | S→C | 2 | oracle-verified |

<a id="0x00be"></a>
### 0x00be ClientVendorPurchase

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | VendorIndex | uint | 32 |  |
| 1 | VendorItemQty | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0828"></a>
### 0x0828 ClientStorefrontPurchaseAccount

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_1400acf80 | [Struct_1400acf80](../structs.md#c2s-struct-1400acf80) | 225 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 3 | Field3 | wstring | 1+7/15+16·n |  |

<details><summary>Structure (pseudocode)</summary>

```
Struct_1400acf80 = read_Struct_1400acf80()
Field1 = read_bits(32)
Identity = read_Identity()
Field3 = read_wstring()
```

</details>

<a id="0x082a"></a>
### 0x082a ClientStorefrontPurchaseCharacter

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientStorefrontPurchaseCharacter` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x082a-c2s)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_1400acf80 | [Struct_1400acf80](../structs.md#c2s-struct-1400acf80) | 225 |  |

Fixed size: 225 bits (29 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Struct_1400acf80 = read_Struct_1400acf80()
```

</details>

<a id="0x082d"></a>
### 0x082d ClientStorefrontRequestCatalog

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Unknown0 | uint | 14 |  |

Fixed size: 14 bits (2 bytes after padding).

<a id="0x0987"></a>
### 0x0987 ServerStoreFinalise

**Direction:** server → client · **Confidence:** oracle-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/pregame_packets_test.exs`).

<a id="0x0988"></a>
### 0x0988 ServerStoreCategories

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | StoreCategoriesCount | uint | 32 |  |
| 1 | StoreCategories | array | var | count = `StoreCategoriesCount` |
| 1.0 | &emsp;↳ StoreCategory | [StoreCategory](../structs.md#s2c-storecategory) | var |  |
| 2 | RealCurrency | uint | 3 |  |
| 3 | CurrencyPackagesCount | uint | 32 |  |
| 4 | CurrencyPackages | array | var | count = `CurrencyPackagesCount` |
| 4.0 | &emsp;↳ CurrencyPackage | [CurrencyPackage](../structs.md#s2c-currencypackage) | var |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/world_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
StoreCategoriesCount = read_bits(32)
repeat StoreCategoriesCount times:  # StoreCategories[]
    StoreCategory = read_StoreCategory()
RealCurrency = read_bits(3)
CurrencyPackagesCount = read_bits(32)
repeat CurrencyPackagesCount times:  # CurrencyPackages[]
    CurrencyPackage = read_CurrencyPackage()
```

</details>

<a id="0x098b"></a>
### 0x098b ServerStoreOffers

**Direction:** server → client · **Confidence:** oracle-verified

> NexusForever's `ServerStoreOffers` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x098b-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | OfferGroupsCount | uint | 32 |  |
| 1 | OfferGroups | array | var | count = `OfferGroupsCount` |
| 1.0 | &emsp;↳ Struct_1400a0fa0 | [Struct_1400a0fa0](../structs.md#s2c-struct-1400a0fa0) | var |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/pregame_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
OfferGroupsCount = read_bits(32)
repeat OfferGroupsCount times:  # OfferGroups[]
    Struct_1400a0fa0 = read_Struct_1400a0fa0()
```

</details>

