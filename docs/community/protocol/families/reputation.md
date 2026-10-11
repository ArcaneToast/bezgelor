# Reputation

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Discrepancies](../discrepancies.md)

3 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x01a5 | [ServerReputationUpdate](#0x01a5) | S→C | 2 | emulator-verified |
| 0x0885 | [ServerReputationOverrideRemove](#0x0885) | S→C | 2 | emulator-verified |
| 0x08d7 | [ServerReputationOverrideAdd](#0x08d7) | S→C | 3 | emulator-verified |

<a id="0x01a5"></a>
### 0x01a5 ServerReputationUpdate

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | FactionId | uint | 14 |  |
| 1 | Value | float | 32 |  |

Fixed size: 46 bits (6 bytes after padding).

<a id="0x0885"></a>
### 0x0885 ServerReputationOverrideRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | FactionId | uint | 14 |  |

Fixed size: 46 bits (6 bytes after padding).

<a id="0x08d7"></a>
### 0x08d7 ServerReputationOverrideAdd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | FactionId | uint | 14 |  |
| 2 | Value | float | 32 |  |

Fixed size: 78 bits (10 bytes after padding).

