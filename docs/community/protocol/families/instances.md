# Instances

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

14 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00d2 | [ClientClosedInstanceSettings](#0x00d2) | C→S | 1 | emulator-verified |
| 0x00d3 | [ServerHideInstanceGameModeDialog](#0x00d3) | S→C | 1 | emulator-verified |
| 0x00f1 | [ServerInstanceSettings](#0x00f1) | S→C | 4 | emulator-verified |
| 0x0153 | [ClientResetSingleInstance](#0x0153) | C→S | 1 | emulator-verified |
| 0x0154 | [ServerInstanceResetFailed](#0x0154) | S→C | 1 | emulator-verified |
| 0x0155 | [ServerInstanceResetResult](#0x0155) | S→C | 2 | emulator-verified |
| 0x0158 | [ServerShowInstanceRestrictedDialog](#0x0158) | S→C | 1 | emulator-verified |
| 0x0163 | [ClientSetInstanceSettings](#0x0163) | C→S | 4 | emulator-verified |
| 0x0164 | [ServerShowInstanceGameModeDialog](#0x0164) | S→C | 11 | emulator-verified |
| 0x0555 | [ServerInstanceBusy](#0x0555) | S→C | 1 | emulator-verified |
| 0x057c | [ClientLeavePendingRemovalInstance](#0x057c) | C→S | 0 | emulator-verified |
| 0x0719 | [ClientRaidInfoRequest](#0x0719) | C→S | 0 | emulator-verified |
| 0x071a | [ServerRaidInfoResponse](#0x071a) | S→C | 2 | emulator-verified |
| 0x07b4 | [ClientResetInstances](#0x07b4) | C→S | 0 | emulator-verified |

<a id="0x00d2"></a>
### 0x00d2 ClientClosedInstanceSettings

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InstancePortalUnitId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x00d3"></a>
### 0x00d3 ServerHideInstanceGameModeDialog

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerHideInstanceGameModeDialog` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x00d3-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x00f1"></a>
### 0x00f1 ServerInstanceSettings

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Difficulty | uint | 2 |  |
| 1 | PrimeLevel | uint | 32 |  |
| 2 | Flags | uint | 8 |  |
| 3 | ClientEntitySendUpdateInterval | uint | 32 |  |

Fixed size: 74 bits (10 bytes after padding).

<a id="0x0153"></a>
### 0x0153 ClientResetSingleInstance

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InstancePortalUnitId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0154"></a>
### 0x0154 ServerInstanceResetFailed

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerInstanceResetFailed` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0154-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0155"></a>
### 0x0155 ServerInstanceResetResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Unused | uint | 15 |  |
| 1 | Success | uint | 1 |  |

Fixed size: 16 bits (2 bytes after padding).

<a id="0x0158"></a>
### 0x0158 ServerShowInstanceRestrictedDialog

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerShowInstanceRestrictedDialog` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0158-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0163"></a>
### 0x0163 ClientSetInstanceSettings

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InstancePortalUnitId | uint | 32 |  |
| 1 | Difficulty | uint | 2 |  |
| 2 | PrimeLevel | uint | 8 |  |
| 3 | Rally | uint | 11 |  |

Fixed size: 53 bits (7 bytes after padding).

<a id="0x0164"></a>
### 0x0164 ServerShowInstanceGameModeDialog

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InstancePortalUnitId | uint | 32 |  |
| 1 | Difficulty | uint | 2 |  |
| 2 | Parameters | uint | 11 |  |
| 3 | ExistingDifficulty | uint | 2 |  |
| 4 | MaxPrimeLevelWorld | uint | 8 |  |
| 5 | MaxPrimeLevelGroup | uint | 8 |  |
| 6 | ScalingLevel | uint | 8 |  |
| 7 | ExistingScaling | uint | 1 |  |
| 8 | ExistingPrimeLevel | uint | 8 |  |
| 9 | IsRaid | uint | 1 |  |
| 10 | PrimeAllowed | uint | 1 |  |

Fixed size: 82 bits (11 bytes after padding).

<a id="0x0555"></a>
### 0x0555 ServerInstanceBusy

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Busy | uint | 1 |  |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x057c"></a>
### 0x057c ClientLeavePendingRemovalInstance

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0719"></a>
### 0x0719 ClientRaidInfoRequest

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x071a"></a>
### 0x071a ServerRaidInfoResponse

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RaidsCount | uint | 32 |  |
| 1 | Raids | array | var | count = `RaidsCount` |
| 1.0 | &emsp;↳ RaidInfo | [RaidInfo](../structs.md#s2c-raidinfo) | 207 |  |

<details><summary>Structure (pseudocode)</summary>

```
RaidsCount = read_bits(32)
repeat RaidsCount times:  # Raids[]
    RaidInfo = read_RaidInfo()
```

</details>

<a id="0x07b4"></a>
### 0x07b4 ClientResetInstances

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

