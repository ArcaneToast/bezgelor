# Rewards

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

24 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x01ac | [ServerExperienceGained](#0x01ac) | S→C | 5 | oracle-verified |
| 0x03cd | [ClientFortuneFlipCard](#0x03cd) | C→S | 1 | emulator-verified |
| 0x03cf | [ServerFortuneCardUpdate](#0x03cf) | S→C | 3 | emulator-verified |
| 0x03d0 | [ServerFortuneReset](#0x03d0) | S→C | 1 | emulator-verified |
| 0x03d1 | [ServerFortuneCards](#0x03d1) | S→C | 6 | emulator-verified |
| 0x03d2 | [ServerFortuneRewards](#0x03d2) | S→C | 8 | emulator-verified |
| 0x03d3 | [ClientFortuneNotifyStorefront](#0x03d3) | C→S | 0 | emulator-verified |
| 0x03d4 | [ClientFortuneStart](#0x03d4) | C→S | 0 | emulator-verified |
| 0x0793 | [ClientFortuneNotifyGame](#0x0793) | C→S | 0 | emulator-verified |
| 0x07a5 | [ClientReplayLevelRequest](#0x07a5) | C→S | 1 | emulator-verified |
| 0x07c7 | [ServerRewardRotationLockedRemove](#0x07c7) | S→C | 1 | emulator-verified |
| 0x07c8 | [ServerRewardRotationLockedList](#0x07c8) | S→C | 2 | emulator-verified |
| 0x07c9 | [ServerRewardRotationLockedUpdate](#0x07c9) | S→C | 1 | emulator-verified |
| 0x07ca | [ServerRewardRotations](#0x07ca) | S→C | 2 | emulator-verified |
| 0x07cb | [ServerRewardRotationLockedAdd](#0x07cb) | S→C | 1 | emulator-verified |
| 0x07cc | [ClientRewardRotationsRequestUpdate](#0x07cc) | C→S | 1 | emulator-verified |
| 0x07cd | [ServerRewardTrackAdd](#0x07cd) | S→C | 7 | emulator-verified |
| 0x07ce | [ClientRewardTrackClaimRewardPoint](#0x07ce) | C→S | 2 | emulator-verified |
| 0x07cf | [ClientRewardTrackChooseTrack](#0x07cf) | C→S | 1 | emulator-verified |
| 0x07d0 | [ServerRewardTrackRemove](#0x07d0) | S→C | 1 | emulator-verified |
| 0x07d3 | [ServerRewardTracksReload](#0x07d3) | S→C | 2 | emulator-verified |
| 0x07d5 | [ServerRewardTrackUpdate](#0x07d5) | S→C | 5 | emulator-verified |
| 0x0919 | [ServerCombatReward](#0x0919) | S→C | 4 | oracle-verified |
| 0x092c | [ServerPremiumRewards](#0x092c) | S→C | 2 | emulator-verified |

<a id="0x01ac"></a>
### 0x01ac ServerExperienceGained

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TotalXpGained | uint | 32 |  |
| 1 | RestXpAmount | uint | 32 |  |
| 2 | SignatureXpAmount | uint | 32 |  |
| 3 | Reason | uint | 32 |  |
| 4 | UnitTarget | uint | 32 |  |

Fixed size: 160 bits (20 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/quest_packets_test.exs`).

<a id="0x03cd"></a>
### 0x03cd ClientFortuneFlipCard

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SelectedCardIndex | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x03cf"></a>
### 0x03cf ServerFortuneCardUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Unknown | uint | 1 |  |
| 1 | Operation | uint | 3 |  |
| 2 | CardFlipped | array | var | count = 3 |
| 2.0 | &emsp;↳ CardFlipped | uint | 1 |  |

Fixed size: 7 bits (1 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Unknown = read_bits(1)
Operation = read_bits(3)
repeat 3 times:  # CardFlipped[]
    CardFlipped = read_bits(1)
```

</details>

<a id="0x03d0"></a>
### 0x03d0 ServerFortuneReset

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Unknown | uint | 3 |  |

Fixed size: 3 bits (1 bytes after padding).

<a id="0x03d1"></a>
### 0x03d1 ServerFortuneCards

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerFortuneCards` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x03d1-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 3 |  |
| 1 | Field1 | uint | 2 |  |
| 2 | Field2 | uint | 2 |  |
| 3 | Field3 | uint | 2 |  |
| 4 | Field4 | bytes | 96 | length = 12 bytes |
| 5 | CardFlipped | array | var | count = 3 |
| 5.0 | &emsp;↳ CardFlipped | uint | 1 |  |

Fixed size: 108 bits (14 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Field0 = read_bits(3)
Field1 = read_bits(2)
Field2 = read_bits(2)
Field3 = read_bits(2)
Field4 = read_bytes(12)
repeat 3 times:  # CardFlipped[]
    CardFlipped = read_bits(1)
```

</details>

<a id="0x03d2"></a>
### 0x03d2 ServerFortuneRewards

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Item2IdRewardsCount | uint | 32 |  |
| 1 | Item2IdRewards | bytes | 8·n | length = `Item2IdRewardsCount` × 4 bytes |
| 2 | MoneyRewardsCount | uint | 32 |  |
| 3 | MoneyRewards | array | var | count = `MoneyRewardsCount` |
| 3.0 | &emsp;↳ MoneyReward | [MoneyReward](../structs.md#s2c-moneyreward) | 37 |  |
| 4 | RewardItemProbabilitiesCount | uint | 32 |  |
| 5 | RewardItemProbabilities | bytes | 8·n | length = `RewardItemProbabilitiesCount` × 4 bytes |
| 6 | RewardMoneyProbabilitiesCount | uint | 32 |  |
| 7 | RewardMoneyProbabilities | bytes | 8·n | length = `RewardMoneyProbabilitiesCount` × 4 bytes |

<details><summary>Structure (pseudocode)</summary>

```
Item2IdRewardsCount = read_bits(32)
Item2IdRewards = read_bytes(Item2IdRewardsCount * 4)
MoneyRewardsCount = read_bits(32)
repeat MoneyRewardsCount times:  # MoneyRewards[]
    MoneyReward = read_MoneyReward()
RewardItemProbabilitiesCount = read_bits(32)
RewardItemProbabilities = read_bytes(RewardItemProbabilitiesCount * 4)
RewardMoneyProbabilitiesCount = read_bits(32)
RewardMoneyProbabilities = read_bytes(RewardMoneyProbabilitiesCount * 4)
```

</details>

<a id="0x03d3"></a>
### 0x03d3 ClientFortuneNotifyStorefront

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x03d4"></a>
### 0x03d4 ClientFortuneStart

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0793"></a>
### 0x0793 ClientFortuneNotifyGame

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x07a5"></a>
### 0x07a5 ClientReplayLevelRequest

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Level | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x07c7"></a>
### 0x07c7 ServerRewardRotationLockedRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | LockedReward | [LockedReward](../structs.md#s2c-lockedreward) | 107 |  |

Fixed size: 107 bits (14 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
LockedReward = read_LockedReward()
```

</details>

<a id="0x07c8"></a>
### 0x07c8 ServerRewardRotationLockedList

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RewardsCount | uint | 32 |  |
| 1 | Rewards | array | var | count = `RewardsCount` |
| 1.0 | &emsp;↳ LockedReward | [LockedReward](../structs.md#s2c-lockedreward) | 107 |  |

<details><summary>Structure (pseudocode)</summary>

```
RewardsCount = read_bits(32)
repeat RewardsCount times:  # Rewards[]
    LockedReward = read_LockedReward()
```

</details>

<a id="0x07c9"></a>
### 0x07c9 ServerRewardRotationLockedUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | LockedReward | [LockedReward](../structs.md#s2c-lockedreward) | 107 |  |

Fixed size: 107 bits (14 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
LockedReward = read_LockedReward()
```

</details>

<a id="0x07ca"></a>
### 0x07ca ServerRewardRotations

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RewardRotationsCount | uint | 32 |  |
| 1 | RewardRotations | array | var | count = `RewardRotationsCount` |
| 1.0 | &emsp;↳ RewardRotation | [RewardRotation](../structs.md#s2c-rewardrotation) | 118 |  |

<details><summary>Structure (pseudocode)</summary>

```
RewardRotationsCount = read_bits(32)
repeat RewardRotationsCount times:  # RewardRotations[]
    RewardRotation = read_RewardRotation()
```

</details>

<a id="0x07cb"></a>
### 0x07cb ServerRewardRotationLockedAdd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | LockedReward | [LockedReward](../structs.md#s2c-lockedreward) | 107 |  |

Fixed size: 107 bits (14 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
LockedReward = read_LockedReward()
```

</details>

<a id="0x07cc"></a>
### 0x07cc ClientRewardRotationsRequestUpdate

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ContentType | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x07cd"></a>
### 0x07cd ServerRewardTrackAdd

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerRewardTrackAdd` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x07cd-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RewardTrackId | uint | 14 |  |
| 1 | RewardPointsEarned | uint | 32 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | RewardTrackRewardsIdsCount | uint | 32 |  |
| 4 | Unlocked | uint | 32 |  |
| 5 | RewardTrackRewardsIds | bytes | 8·n | length = `RewardTrackRewardsIdsCount` × 4 bytes |
| 6 | IsActive | uint | 1 |  |

<details><summary>Structure (pseudocode)</summary>

```
RewardTrackId = read_bits(14)
RewardPointsEarned = read_bits(32)
Field2 = read_bits(32)
RewardTrackRewardsIdsCount = read_bits(32)
Unlocked = read_bits(32)
RewardTrackRewardsIds = read_bytes(RewardTrackRewardsIdsCount * 4)
IsActive = read_bits(1)
```

</details>

<a id="0x07ce"></a>
### 0x07ce ClientRewardTrackClaimRewardPoint

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RewardTrackRewardsId | uint | 14 |  |
| 1 | ChoiceIndex | uint | 32 |  |

Fixed size: 46 bits (6 bytes after padding).

<a id="0x07cf"></a>
### 0x07cf ClientRewardTrackChooseTrack

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RewardTrackId | uint | 14 |  |

Fixed size: 14 bits (2 bytes after padding).

<a id="0x07d0"></a>
### 0x07d0 ServerRewardTrackRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RewardTrackId | uint | 14 |  |

Fixed size: 14 bits (2 bytes after padding).

<a id="0x07d3"></a>
### 0x07d3 ServerRewardTracksReload

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerRewardTracksReload` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x07d3-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RewardsTracksCount | uint | 32 |  |
| 1 | RewardsTracks | array | var | count = `RewardsTracksCount` |
| 1.0 | &emsp;↳ Struct_14008fcb0 | [Struct_14008fcb0](../structs.md#s2c-struct-14008fcb0) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
RewardsTracksCount = read_bits(32)
repeat RewardsTracksCount times:  # RewardsTracks[]
    Struct_14008fcb0 = read_Struct_14008fcb0()
```

</details>

<a id="0x07d5"></a>
### 0x07d5 ServerRewardTrackUpdate

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerRewardTrackUpdate` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x07d5-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RewardTrackId | uint | 14 |  |
| 1 | RewardPointsEarned | uint | 32 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Unlocked | uint | 32 |  |
| 4 | IsActive | uint | 1 |  |

Fixed size: 111 bits (14 bytes after padding).

<a id="0x0919"></a>
### 0x0919 ServerCombatReward

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Stat | uint | 5 |  |
| 1 | NewValue | uint | 64 |  |
| 2 | CombatRewardId | uint | 32 |  |
| 3 | TargetUnitId | uint | 32 |  |

Fixed size: 133 bits (17 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/inventory_packets_test.exs`).

<a id="0x092c"></a>
### 0x092c ServerPremiumRewards

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerPremiumRewards` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x092c-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PropertiesCount | uint | 8 |  |
| 1 | Properties | array | var | count = `PropertiesCount` |
| 1.0 | &emsp;↳ RewardProperty | [RewardProperty](../structs.md#s2c-rewardproperty) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
PropertiesCount = read_bits(8)
repeat PropertiesCount times:  # Properties[]
    RewardProperty = read_RewardProperty()
```

</details>

