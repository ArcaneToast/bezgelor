# Loot

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Discrepancies](../discrepancies.md)

14 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00b5 | [ClientLootAssignMaster](#0x00b5) | C→S | 3 | emulator-verified |
| 0x00dd | [ServerChannelUpdateLoot](#0x00dd) | S→C | 3 | oracle-verified |
| 0x011c | [ServerLootBindOnPickup](#0x011c) | S→C | 2 | emulator-verified |
| 0x014f | [ClientLootItem](#0x014f) | C→S | 3 | emulator-verified |
| 0x015d | [ClientLootRollAction](#0x015d) | C→S | 3 | emulator-verified |
| 0x015e | [ClientItemUseLootBag](#0x015e) | C→S | 2 | emulator-verified |
| 0x01ad | [ClientLootVacuum](#0x01ad) | C→S | 0 | emulator-verified |
| 0x07f2 | [ServerLootNotify](#0x07f2) | S→C | 5 | emulator-verified |
| 0x089f | [ServerLootCanLoot](#0x089f) | S→C | 1 | emulator-verified |
| 0x08a1 | [ServerLootRemove](#0x08a1) | S→C | 1 | emulator-verified |
| 0x08a2 | [ServerLootRoll](#0x08a2) | S→C | 5 | emulator-verified |
| 0x08a3 | [ServerLootWinner](#0x08a3) | S→C | 5 | emulator-verified |
| 0x08a5 | [ServerLootGrant](#0x08a5) | S→C | 3 | emulator-verified |
| 0x08a6 | [ServerLootNotification](#0x08a6) | S→C | 8 | emulator-verified |

<a id="0x00b5"></a>
### 0x00b5 ClientLootAssignMaster

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | OwnerUnitId | uint | 32 |  |
| 1 | LootUnitId | uint | 32 |  |
| 2 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |

Fixed size: 142 bits (18 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
OwnerUnitId = read_bits(32)
LootUnitId = read_bits(32)
Identity = read_Identity()
```

</details>

<a id="0x00dd"></a>
### 0x00dd ServerChannelUpdateLoot

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CurrencyId | uint | 4 |  |
| 1 | Amount | uint | 64 |  |
| 2 | SignatureBonus | uint | 64 |  |

Fixed size: 132 bits (17 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/loot_packets_test.exs`).

<a id="0x011c"></a>
### 0x011c ServerLootBindOnPickup

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Unused | uint | 32 |  |
| 1 | LootUnitId | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x014f"></a>
### 0x014f ClientLootItem

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | OwnerUnitId | uint | 32 |  |
| 1 | LootUnitId | uint | 32 |  |
| 2 | Request | bool | 1 | client writes (value != 0) |

Fixed size: 65 bits (9 bytes after padding).

<a id="0x015d"></a>
### 0x015d ClientLootRollAction

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | OwnerUnitId | uint | 32 |  |
| 1 | LootUnitId | uint | 32 |  |
| 2 | Action | uint | 2 |  |

Fixed size: 66 bits (9 bytes after padding).

<a id="0x015e"></a>
### 0x015e ClientItemUseLootBag

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ItemLocation | [ItemLocation](../structs.md#c2s-itemlocation) | 41 |  |
| 1 | Field1 | uint | 64 |  |

Fixed size: 105 bits (14 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
ItemLocation = read_ItemLocation()
Field1 = read_bits(64)
```

</details>

<a id="0x01ad"></a>
### 0x01ad ClientLootVacuum

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x07f2"></a>
### 0x07f2 ServerLootNotify

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | OwnerUnitId | uint | 32 |  |
| 1 | ParentUnitId | uint | 32 |  |
| 2 | Explosion | uint | 1 |  |
| 3 | LootItemsCount | uint | 32 |  |
| 4 | LootItems | array | var | count = `LootItemsCount` |
| 4.0 | &emsp;↳ LootItem | [LootItem](../structs.md#s2c-lootitem) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
OwnerUnitId = read_bits(32)
ParentUnitId = read_bits(32)
Explosion = read_bits(1)
LootItemsCount = read_bits(32)
repeat LootItemsCount times:  # LootItems[]
    LootItem = read_LootItem()
```

</details>

<a id="0x089f"></a>
### 0x089f ServerLootCanLoot

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | LootUnitId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x08a1"></a>
### 0x08a1 ServerLootRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | OwnerUnitId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x08a2"></a>
### 0x08a2 ServerLootRoll

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | LootUnitId | uint | 32 |  |
| 1 | RealmId | uint | 14 |  |
| 2 | Id | uint | 64 |  |
| 3 | ItemId | uint | 18 |  |
| 4 | Action | uint | 32 |  |

Fixed size: 160 bits (20 bytes after padding).

<a id="0x08a3"></a>
### 0x08a3 ServerLootWinner

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | LootUnitId | uint | 32 |  |
| 1 | LootRoll | [LootRoll](../structs.md#s2c-lootroll) | 110 |  |
| 2 | ItemId | uint | 18 |  |
| 3 | OtherRollsCount | uint | 32 |  |
| 4 | OtherRolls | array | var | count = `OtherRollsCount` |
| 4.0 | &emsp;↳ LootRoll | [LootRoll](../structs.md#s2c-lootroll) | 110 |  |

<details><summary>Structure (pseudocode)</summary>

```
LootUnitId = read_bits(32)
LootRoll = read_LootRoll()
ItemId = read_bits(18)
OtherRollsCount = read_bits(32)
repeat OtherRollsCount times:  # OtherRolls[]
    LootRoll = read_LootRoll()
```

</details>

<a id="0x08a5"></a>
### 0x08a5 ServerLootGrant

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | OwnerUnitId | uint | 32 |  |
| 1 | LooterUnitId | uint | 32 |  |
| 2 | LootItem | [LootItem](../structs.md#s2c-lootitem) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
OwnerUnitId = read_bits(32)
LooterUnitId = read_bits(32)
LootItem = read_LootItem()
```

</details>

<a id="0x08a6"></a>
### 0x08a6 ServerLootNotification

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | LootUnitId | uint | 32 |  |
| 1 | ItemId | uint | 32 |  |
| 2 | Amount | uint | 32 |  |
| 3 | LooterUnitId | uint | 32 |  |
| 4 | Type | uint | 32 |  |
| 5 | RandomCircuitData | uint | 64 |  |
| 6 | RandomGlyphData | uint | 32 |  |
| 7 | ItemQuality2Id | uint | 32 |  |

Fixed size: 288 bits (36 bytes after padding).

