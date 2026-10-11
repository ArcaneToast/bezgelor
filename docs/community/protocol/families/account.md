# Account

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

47 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0129 | [ServerUnlockMount](#0x0129) | S→C | 1 | oracle-verified |
| 0x0233 | [ClientPendingAccountItemClaim](#0x0233) | C→S | 1 | emulator-verified |
| 0x0265 | [ClientCreddExchangeBuyOrderSubmit](#0x0265) | C→S | 2 | emulator-verified |
| 0x0267 | [ClientCreddExchangeOrderCancel](#0x0267) | C→S | 2 | emulator-verified |
| 0x0269 | [ClientCreddExchangeInfoRequest](#0x0269) | C→S | 0 | emulator-verified |
| 0x026a | [ServerCreddExchangeInfo](#0x026a) | S→C | 6 | emulator-verified |
| 0x026b | [ClientCreddExchangeSellOrderSubmit](#0x026b) | C→S | 3 | emulator-verified |
| 0x03e7 | [ClientCreddHistoryRequest](#0x03e7) | C→S | 0 | emulator-verified |
| 0x03f1 | [ClientAccountItemGiftToAccountFriend](#0x03f1) | C→S | 4 | emulator-verified |
| 0x03f2 | [ClientAccountItemGiftByIdentity](#0x03f2) | C→S | 2 | emulator-verified |
| 0x0400 | [ClientItemGenericUnlock](#0x0400) | C→S | 1 | emulator-verified |
| 0x0770 | [ClientCreddRedeem](#0x0770) | C→S | 0 | emulator-verified |
| 0x078f | [ClientDailyLoginRewardsRequest](#0x078f) | C→S | 0 | emulator-verified |
| 0x079e | [ClientPremiumLockboxKeyRequest](#0x079e) | C→S | 0 | emulator-verified |
| 0x07c6 | [ClientAccountItemGiftReturn](#0x07c6) | C→S | 1 | emulator-verified |
| 0x0839 | [ClientAccountItemTake](#0x0839) | C→S | 1 | emulator-verified |
| 0x0918 | [ServerEntitlement](#0x0918) | S→C | 2 | emulator-verified |
| 0x0966 | [ServerAccountCurrencies](#0x0966) | S→C | 2 | emulator-verified |
| 0x0967 | [ServerAccountCurrencyGrant](#0x0967) | S→C | 4 | emulator-verified |
| 0x0968 | [ServerAccountEntitlements](#0x0968) | S→C | 2 | oracle-verified |
| 0x0969 | [ServerAccountItemCooldowns](#0x0969) | S→C | 2 | emulator-verified |
| 0x096a | [ServerAccountItemInProgressUpdate](#0x096a) | S→C | 2 | emulator-verified |
| 0x096b | [ServerAccountItemsInProgress](#0x096b) | S→C | 3 | emulator-verified |
| 0x096c | [ServerAccountItemInProgressRemove](#0x096c) | S→C | 2 | emulator-verified |
| 0x096d | [ServerAccountItems](#0x096d) | S→C | 2 | emulator-verified |
| 0x096e | [ServerDailyLoginUpdate](#0x096e) | S→C | 7 | emulator-verified |
| 0x096f | [ServerOmnibitsWeeklyBonus](#0x096f) | S→C | 1 | emulator-verified |
| 0x0970 | [ServerAccountOperationResult](#0x0970) | S→C | 2 | emulator-verified |
| 0x0971 | [ServerAccountPrivilegeRestrictionUpdate](#0x0971) | S→C | 2 | emulator-verified |
| 0x0973 | [ServerAccountEntitlement](#0x0973) | S→C | 2 | emulator-verified |
| 0x0974 | [ServerAccountItemCooldownSet](#0x0974) | S→C | 2 | emulator-verified |
| 0x0975 | [ServerAccountItemAdd](#0x0975) | S→C | 1 | emulator-verified |
| 0x0976 | [ServerPendingAccountItemAdd](#0x0976) | S→C | 1 | emulator-verified |
| 0x0977 | [ServerPendingAccountItemsClear](#0x0977) | S→C | 0 | emulator-verified |
| 0x0978 | [ServerCreddOperationHistory](#0x0978) | S→C | 2 | emulator-verified |
| 0x0979 | [ServerPendingAccountItemsAdd](#0x0979) | S→C | 2 | emulator-verified |
| 0x097b | [ServerCreddRedeemResult](#0x097b) | S→C | 1 | emulator-verified |
| 0x097c | [ServerAccountItemRemove](#0x097c) | S→C | 1 | emulator-verified |
| 0x097d | [ServerPendingAccountItemRemove](#0x097d) | S→C | 2 | emulator-verified |
| 0x097e | [ServerPendingAccountItemGroupRemove](#0x097e) | S→C | 2 | emulator-verified |
| 0x097f | [ServerAccountTier](#0x097f) | S→C | 1 | oracle-verified |
| 0x0980 | [ServerWalletUpdate](#0x0980) | S→C | 1 | emulator-verified |
| 0x0981 | [ServerGenericUnlockAccountList](#0x0981) | S→C | 2 | oracle-verified |
| 0x0982 | [ServerGenericUnlockAccount](#0x0982) | S→C | 1 | emulator-verified |
| 0x0983 | [ServerGenericUnlockCharacterList](#0x0983) | S→C | 2 | emulator-verified |
| 0x0984 | [ServerGenericUnlockCharacterRefresh](#0x0984) | S→C | 2 | emulator-verified |
| 0x0985 | [ServerGenericUnlockResult](#0x0985) | S→C | 1 | emulator-verified |

<a id="0x0129"></a>
### 0x0129 ServerUnlockMount

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Spell4Id | uint | 18 |  |

Fixed size: 18 bits (3 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/mount_packets_test.exs`).

<a id="0x0233"></a>
### 0x0233 ClientPendingAccountItemClaim

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TransactionId | wstring | 1+7/15+16·n |  |

<a id="0x0265"></a>
### 0x0265 ClientCreddExchangeBuyOrderSubmit

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Bid | uint | 64 |  |
| 1 | Immediate | bool | 1 | client writes (value != 0) |

Fixed size: 65 bits (9 bytes after padding).

<a id="0x0267"></a>
### 0x0267 ClientCreddExchangeOrderCancel

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | CreddOrderId | uint | 64 |  |

Fixed size: 142 bits (18 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
CreddOrderId = read_bits(64)
```

</details>

<a id="0x0269"></a>
### 0x0269 ClientCreddExchangeInfoRequest

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x026a"></a>
### 0x026a ServerCreddExchangeInfo

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | BuyOrderCount | uint | 32 |  |
| 1 | BuyOrderPrices | bytes | 192 | length = 24 bytes |
| 2 | SellOrderCount | uint | 32 |  |
| 3 | SellOrderPrices | bytes | 192 | length = 24 bytes |
| 4 | ListingsCount | uint | 32 |  |
| 5 | Listings | array | var | count = `ListingsCount` |
| 5.0 | &emsp;↳ CreddListing | [CreddListing](../structs.md#s2c-creddlisting) | 257 |  |

<details><summary>Structure (pseudocode)</summary>

```
BuyOrderCount = read_bits(32)
BuyOrderPrices = read_bytes(24)
SellOrderCount = read_bits(32)
SellOrderPrices = read_bytes(24)
ListingsCount = read_bits(32)
repeat ListingsCount times:  # Listings[]
    CreddListing = read_CreddListing()
```

</details>

<a id="0x026b"></a>
### 0x026b ClientCreddExchangeSellOrderSubmit

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Price | uint | 64 |  |
| 2 | Immediate | bool | 1 | client writes (value != 0) |

Fixed size: 143 bits (18 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Price = read_bits(64)
Immediate = read_bits(1)
```

</details>

<a id="0x03e7"></a>
### 0x03e7 ClientCreddHistoryRequest

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x03f1"></a>
### 0x03f1 ClientAccountItemGiftToAccountFriend

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TransactionId | wstring | 1+7/15+16·n |  |
| 1 | RecipientAccountFriendId | uint | 64 |  |
| 2 | Unused | uint | 32 |  |
| 3 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |

<details><summary>Structure (pseudocode)</summary>

```
TransactionId = read_wstring()
RecipientAccountFriendId = read_bits(64)
Unused = read_bits(32)
Identity = read_Identity()
```

</details>

<a id="0x03f2"></a>
### 0x03f2 ClientAccountItemGiftByIdentity

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TransactionId | wstring | 1+7/15+16·n |  |
| 1 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |

<details><summary>Structure (pseudocode)</summary>

```
TransactionId = read_wstring()
Identity = read_Identity()
```

</details>

<a id="0x0400"></a>
### 0x0400 ClientItemGenericUnlock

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

<a id="0x0770"></a>
### 0x0770 ClientCreddRedeem

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x078f"></a>
### 0x078f ClientDailyLoginRewardsRequest

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x079e"></a>
### 0x079e ClientPremiumLockboxKeyRequest

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x07c6"></a>
### 0x07c6 ClientAccountItemGiftReturn

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TransactionId | wstring | 1+7/15+16·n |  |

<a id="0x0839"></a>
### 0x0839 ClientAccountItemTake

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UserInventoryId | uint | 64 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0918"></a>
### 0x0918 ServerEntitlement

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Entitlement | uint | 14 |  |
| 1 | Count | uint | 32 |  |

Fixed size: 46 bits (6 bytes after padding).

<a id="0x0966"></a>
### 0x0966 ServerAccountCurrencies

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountCurrenciesCount | uint | 32 |  |
| 1 | AccountCurrencies | array | var | count = `AccountCurrenciesCount` |
| 1.0 | &emsp;↳ Type | uint | 5 |  |
| 1.1 | &emsp;↳ Amount | uint | 64 |  |

<details><summary>Structure (pseudocode)</summary>

```
AccountCurrenciesCount = read_bits(32)
repeat AccountCurrenciesCount times:  # AccountCurrencies[]
    Type = read_bits(5)
    Amount = read_bits(64)
```

</details>

<a id="0x0967"></a>
### 0x0967 ServerAccountCurrencyGrant

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerAccountCurrencyGrant` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0967-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 5 |  |
| 1 | NewAmount | uint | 64 |  |
| 2 | SignatureBonusAmount | uint | 64 |  |
| 3 | EssenceBonusAmount | uint | 64 |  |

Fixed size: 197 bits (25 bytes after padding).

<a id="0x0968"></a>
### 0x0968 ServerAccountEntitlements

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountEntitlementsCount | uint | 32 |  |
| 1 | AccountEntitlements | array | var | count = `AccountEntitlementsCount` |
| 1.0 | &emsp;↳ EntitlementId | uint | 32 |  |
| 1.1 | &emsp;↳ Count | uint | 32 |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/pregame_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
AccountEntitlementsCount = read_bits(32)
repeat AccountEntitlementsCount times:  # AccountEntitlements[]
    EntitlementId = read_bits(32)
    Count = read_bits(32)
```

</details>

<a id="0x0969"></a>
### 0x0969 ServerAccountItemCooldowns

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountItemCooldownsCount | uint | 32 |  |
| 1 | AccountItemCooldowns | array | var | count = `AccountItemCooldownsCount` |
| 1.0 | &emsp;↳ AccountItemCooldownGroup | uint | 32 |  |
| 1.1 | &emsp;↳ CooldownInSeconds | uint | 32 |  |

<details><summary>Structure (pseudocode)</summary>

```
AccountItemCooldownsCount = read_bits(32)
repeat AccountItemCooldownsCount times:  # AccountItemCooldowns[]
    AccountItemCooldownGroup = read_bits(32)
    CooldownInSeconds = read_bits(32)
```

</details>

<a id="0x096a"></a>
### 0x096a ServerAccountItemInProgressUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountId | uint | 32 |  |
| 1 | AccountInventoryItem | [AccountInventoryItem](../structs.md#s2c-accountinventoryitem) | 180 |  |

Fixed size: 212 bits (27 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
AccountId = read_bits(32)
AccountInventoryItem = read_AccountInventoryItem()
```

</details>

<a id="0x096b"></a>
### 0x096b ServerAccountItemsInProgress

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountId | uint | 32 |  |
| 1 | ItemsCount | uint | 32 |  |
| 2 | Items | array | var | count = `ItemsCount` |
| 2.0 | &emsp;↳ AccountInventoryItem | [AccountInventoryItem](../structs.md#s2c-accountinventoryitem) | 180 |  |

<details><summary>Structure (pseudocode)</summary>

```
AccountId = read_bits(32)
ItemsCount = read_bits(32)
repeat ItemsCount times:  # Items[]
    AccountInventoryItem = read_AccountInventoryItem()
```

</details>

<a id="0x096c"></a>
### 0x096c ServerAccountItemInProgressRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountId | uint | 32 |  |
| 1 | UserInventoryId | uint | 64 |  |

Fixed size: 96 bits (12 bytes after padding).

<a id="0x096d"></a>
### 0x096d ServerAccountItems

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountItemsCount | uint | 32 |  |
| 1 | AccountItems | array | var | count = `AccountItemsCount` |
| 1.0 | &emsp;↳ AccountInventoryItem | [AccountInventoryItem](../structs.md#s2c-accountinventoryitem) | 180 |  |

<details><summary>Structure (pseudocode)</summary>

```
AccountItemsCount = read_bits(32)
repeat AccountItemsCount times:  # AccountItems[]
    AccountInventoryItem = read_AccountInventoryItem()
```

</details>

<a id="0x096e"></a>
### 0x096e ServerDailyLoginUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | LoginDaysTotal | uint | 32 |  |
| 1 | Unknown1 | uint | 32 |  |
| 2 | CurrentLoginDays | uint | 32 |  |
| 3 | Unknown2 | uint | 32 |  |
| 4 | NextDailyRewardNotifyTime | uint | 32 |  |
| 5 | NextLockboxKeyTimeInDays | float | 32 |  |
| 6 | PremiumKeyStatus | uint | 3 |  |

Fixed size: 195 bits (25 bytes after padding).

<a id="0x096f"></a>
### 0x096f ServerOmnibitsWeeklyBonus

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | OmnibitsWeeklylBonusEarned | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0970"></a>
### 0x0970 ServerAccountOperationResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Operation | uint | 32 | **NF model: 64 bits** (implicit default) |
| 1 | Result | uint | 32 | **NF model: 64 bits** (implicit default) |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0971"></a>
### 0x0971 ServerAccountPrivilegeRestrictionUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Restriction | uint | 3 |  |
| 1 | PenaltyDays | float | 32 |  |

Fixed size: 35 bits (5 bytes after padding).

<a id="0x0973"></a>
### 0x0973 ServerAccountEntitlement

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | EntitlementId | uint | 32 |  |
| 1 | Count | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0974"></a>
### 0x0974 ServerAccountItemCooldownSet

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountItemCooldownGroup | uint | 32 |  |
| 1 | CooldownInSeconds | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0975"></a>
### 0x0975 ServerAccountItemAdd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AccountInventoryItem | [AccountInventoryItem](../structs.md#s2c-accountinventoryitem) | 180 |  |

Fixed size: 180 bits (23 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
AccountInventoryItem = read_AccountInventoryItem()
```

</details>

<a id="0x0976"></a>
### 0x0976 ServerPendingAccountItemAdd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PendingAccountItem | [PendingAccountItem](../structs.md#s2c-pendingaccountitem) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
PendingAccountItem = read_PendingAccountItem()
```

</details>

<a id="0x0977"></a>
### 0x0977 ServerPendingAccountItemsClear

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0978"></a>
### 0x0978 ServerCreddOperationHistory

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | HistoryEntriesCount | uint | 32 |  |
| 1 | HistoryEntries | array | var | count = `HistoryEntriesCount` |
| 1.0 | &emsp;↳ CreddOperationHistoryEntry | [CreddOperationHistoryEntry](../structs.md#s2c-creddoperationhistoryentry) | 349 |  |

<details><summary>Structure (pseudocode)</summary>

```
HistoryEntriesCount = read_bits(32)
repeat HistoryEntriesCount times:  # HistoryEntries[]
    CreddOperationHistoryEntry = read_CreddOperationHistoryEntry()
```

</details>

<a id="0x0979"></a>
### 0x0979 ServerPendingAccountItemsAdd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PendingItemsCount | uint | 32 |  |
| 1 | PendingItems | array | var | count = `PendingItemsCount` |
| 1.0 | &emsp;↳ PendingAccountItem | [PendingAccountItem](../structs.md#s2c-pendingaccountitem) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
PendingItemsCount = read_bits(32)
repeat PendingItemsCount times:  # PendingItems[]
    PendingAccountItem = read_PendingAccountItem()
```

</details>

<a id="0x097b"></a>
### 0x097b ServerCreddRedeemResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Result | uint | 6 |  |

Fixed size: 6 bits (1 bytes after padding).

<a id="0x097c"></a>
### 0x097c ServerAccountItemRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UserInventoryId | uint | 64 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x097d"></a>
### 0x097d ServerPendingAccountItemRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TransactionId | wstring | 1+7/15+16·n |  |
| 1 | Redeemed | uint | 1 |  |

<a id="0x097e"></a>
### 0x097e ServerPendingAccountItemGroupRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PendingItemGroupId | uint | 64 |  |
| 1 | Unused | uint | 1 |  |

Fixed size: 65 bits (9 bytes after padding).

<a id="0x097f"></a>
### 0x097f ServerAccountTier

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Tier | uint | 5 |  |

Fixed size: 5 bits (1 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/pregame_packets_test.exs`).

<a id="0x0980"></a>
### 0x0980 ServerWalletUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0981"></a>
### 0x0981 ServerGenericUnlockAccountList

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GenericUnlockEntryIdsCount | uint | 32 |  |
| 1 | GenericUnlockEntryIds | bytes | 8·n | length = `GenericUnlockEntryIdsCount` × 4 bytes |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/pregame_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
GenericUnlockEntryIdsCount = read_bits(32)
GenericUnlockEntryIds = read_bytes(GenericUnlockEntryIdsCount * 4)
```

</details>

<a id="0x0982"></a>
### 0x0982 ServerGenericUnlockAccount

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GenericUnlockEntryId | uint | 14 |  |

Fixed size: 14 bits (2 bytes after padding).

<a id="0x0983"></a>
### 0x0983 ServerGenericUnlockCharacterList

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GenericUnlockEntryIdsCount | uint | 32 |  |
| 1 | GenericUnlockEntryIds | bytes | 8·n | length = `GenericUnlockEntryIdsCount` × 4 bytes |

<details><summary>Structure (pseudocode)</summary>

```
GenericUnlockEntryIdsCount = read_bits(32)
GenericUnlockEntryIds = read_bytes(GenericUnlockEntryIdsCount * 4)
```

</details>

<a id="0x0984"></a>
### 0x0984 ServerGenericUnlockCharacterRefresh

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GenericUnlockEntryIdsCount | uint | 32 |  |
| 1 | GenericUnlockEntryIds | bytes | 8·n | length = `GenericUnlockEntryIdsCount` × 4 bytes |

<details><summary>Structure (pseudocode)</summary>

```
GenericUnlockEntryIdsCount = read_bits(32)
GenericUnlockEntryIds = read_bytes(GenericUnlockEntryIdsCount * 4)
```

</details>

<a id="0x0985"></a>
### 0x0985 ServerGenericUnlockResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Result | uint | 3 |  |

Fixed size: 3 bits (1 bytes after padding).

