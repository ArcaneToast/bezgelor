# Achievements

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Discrepancies](../discrepancies.md)

4 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00ae | [ServerAchievementInit](#0x00ae) | S→C | 2 | oracle-verified |
| 0x00af | [ServerAchievementUpdate](#0x00af) | S→C | 3 | emulator-verified |
| 0x075f | [ServerRealmFirstAchievement](#0x075f) | S→C | 3 | emulator-verified |
| 0x0823 | [ClientSteamAchievements](#0x0823) | C→S | 3 | emulator-verified |

<a id="0x00ae"></a>
### 0x00ae ServerAchievementInit

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AchievementsCount | uint | 32 |  |
| 1 | Achievements | array | var | count = `AchievementsCount` |
| 1.0 | &emsp;↳ Achievement | [Achievement](../structs.md#s2c-achievement) | 143 |  |

Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/achievement_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
AchievementsCount = read_bits(32)
repeat AchievementsCount times:  # Achievements[]
    Achievement = read_Achievement()
```

</details>

<a id="0x00af"></a>
### 0x00af ServerAchievementUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Deleted | uint | 1 |  |
| 1 | AchievementsCount | uint | 32 |  |
| 2 | Achievements | array | var | count = `AchievementsCount` |
| 2.0 | &emsp;↳ Achievement | [Achievement](../structs.md#s2c-achievement) | 143 |  |

<details><summary>Structure (pseudocode)</summary>

```
Deleted = read_bits(1)
AchievementsCount = read_bits(32)
repeat AchievementsCount times:  # Achievements[]
    Achievement = read_Achievement()
```

</details>

<a id="0x075f"></a>
### 0x075f ServerRealmFirstAchievement

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AchievementId | uint | 15 |  |
| 1 | IsGuildAchievement | uint | 1 |  |
| 2 | Name | wstring | 1+7/15+16·n |  |

<a id="0x0823"></a>
### 0x0823 ClientSteamAchievements

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SteamGameId | uint | 32 |  |
| 1 | Length | uint | 32 |  |
| 2 | Bytes | bytes | 8·n | length = `Length` bytes |

<details><summary>Structure (pseudocode)</summary>

```
SteamGameId = read_bits(32)
Length = read_bits(32)
Bytes = read_bytes(Length)
```

</details>

