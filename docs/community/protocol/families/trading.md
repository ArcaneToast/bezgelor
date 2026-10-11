# Trading

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

13 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x018c | [ClientP2PTradingAcceptInvite](#0x018c) | C→S | 0 | emulator-verified |
| 0x018d | [ClientP2PTradingAddItem](#0x018d) | C→S | 1 | emulator-verified |
| 0x018e | [ServerP2PTradeUpdateItem](#0x018e) | S→C C→S | 1 / 1 | emulator-verified |
| 0x018f | [ClientP2PTradingCancelTrade](#0x018f) | C→S | 0 | emulator-verified |
| 0x0190 | [ClientP2PTradingCommit](#0x0190) | C→S | 0 | emulator-verified |
| 0x0191 | [ClientP2PTradingDeclineInvite](#0x0191) | C→S | 0 | emulator-verified |
| 0x0192 | [ClientP2PTradingInitiateTrade](#0x0192) | C→S | 1 | emulator-verified |
| 0x0193 | [ServerP2PTradeInvite](#0x0193) | S→C | 1 | emulator-verified |
| 0x0194 | [ClientP2PTradingRemoveItem](#0x0194) | C→S | 1 | emulator-verified |
| 0x0195 | [ServerP2PTradeItemRemoved](#0x0195) | S→C | 1 | emulator-verified |
| 0x0196 | [ServerP2PTradeResult](#0x0196) | S→C | 2 | emulator-verified |
| 0x0197 | [ClientP2PTradingSetMoney](#0x0197) | C→S | 1 | emulator-verified |
| 0x0198 | [ServerP2PTradeUpdateMoney](#0x0198) | S→C C→S | 2 / 2 | emulator-verified |

<a id="0x018c"></a>
### 0x018c ClientP2PTradingAcceptInvite

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x018d"></a>
### 0x018d ClientP2PTradingAddItem

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ItemGuid | uint | 64 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x018e"></a>
### 0x018e ServerP2PTradeUpdateItem

**Direction:** server → client, client → server · **Confidence:** emulator-verified (S→C), emulator-verified (C→S)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_1400aa2b0 | [Struct_1400aa2b0](../structs.md#s2c-struct-1400aa2b0) | 516 |  |

Fixed size: 516 bits (65 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Struct_1400aa2b0 = read_Struct_1400aa2b0()
```

</details>

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_1400aa030 | [Struct_1400aa030](../structs.md#c2s-struct-1400aa030) | 516 |  |

Fixed size: 516 bits (65 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Struct_1400aa030 = read_Struct_1400aa030()
```

</details>

<a id="0x018f"></a>
### 0x018f ClientP2PTradingCancelTrade

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0190"></a>
### 0x0190 ClientP2PTradingCommit

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0191"></a>
### 0x0191 ClientP2PTradingDeclineInvite

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0192"></a>
### 0x0192 ClientP2PTradingInitiateTrade

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TargetUnitId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0193"></a>
### 0x0193 ServerP2PTradeInvite

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TradeInviterUnitId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0194"></a>
### 0x0194 ClientP2PTradingRemoveItem

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ItemGuid | uint | 64 | **NF model: 32 bits** (implicit default) |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0195"></a>
### 0x0195 ServerP2PTradeItemRemoved

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ItemGuid | uint | 64 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0196"></a>
### 0x0196 ServerP2PTradeResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Result | uint | 5 |  |
| 1 | Cancelled | uint | 1 |  |

Fixed size: 6 bits (1 bytes after padding).

<a id="0x0197"></a>
### 0x0197 ClientP2PTradingSetMoney

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Credits | uint | 64 | **NF model: 32 bits** (implicit default) |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0198"></a>
### 0x0198 ServerP2PTradeUpdateMoney

**Direction:** server → client, client → server · **Confidence:** emulator-verified (S→C), emulator-verified (C→S)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | Credits | uint | 64 |  |

Fixed size: 96 bits (12 bytes after padding).

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | Credits | uint | 64 |  |

Fixed size: 96 bits (12 bytes after padding).

