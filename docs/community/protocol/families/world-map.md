# World & Map

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Discrepancies](../discrepancies.md)

20 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0061 | [ServerPlayerEnteredWorld](#0x0061) | S→C | 0 | emulator-verified |
| 0x0091 | [ServerGameCameraRotation](#0x0091) | S→C | 2 | emulator-verified |
| 0x00ad | [ServerChangeWorld](#0x00ad) | S→C | 2 | oracle-verified |
| 0x00f2 | [ClientEnteredWorld](#0x00f2) | C→S | 1 | emulator-verified |
| 0x0109 | [ServerHazardAction](#0x0109) | S→C | 2 | emulator-verified |
| 0x010a | [ServerHazardList](#0x010a) | S→C C→S | 2 / 2 | emulator-verified |
| 0x010b | [ServerHazardModifiers](#0x010b) | S→C C→S | 4 / 4 | emulator-verified |
| 0x0171 | [ServerPhaseVisibilityWorldLocation](#0x0171) | S→C | 2 | emulator-verified |
| 0x0178 | [Server_0x178_SoundTrigger](#0x0178) | S→C | 0 | emulator-verified |
| 0x01b4 | [ServerZoneMap](#0x01b4) | S→C | 3 | emulator-verified |
| 0x063a | [ClientZoneChange](#0x063a) | S→C C→S | 2 / 2 | emulator-verified |
| 0x0688 | [ServerPendingWorldRemovalCancel](#0x0688) | S→C | 0 | emulator-verified |
| 0x0689 | [ServerPendingWorldRemoval](#0x0689) | S→C | 1 | emulator-verified |
| 0x0737 | [ServerGenericMapNode](#0x0737) | S→C | 2 | emulator-verified |
| 0x0754 | [ClientGenericMapNodeChosen](#0x0754) | C→S | 1 | emulator-verified |
| 0x0758 | [ServerGenericMapShow](#0x0758) | S→C | 3 | emulator-verified |
| 0x07e4 | [ServerDestinationArrowClear](#0x07e4) | S→C | 0 | emulator-verified |
| 0x07e5 | [ServerDestinationArrowSet](#0x07e5) | S→C | 4 | emulator-verified |
| 0x083c | [ServerLoadingScreen](#0x083c) | S→C | 0 | emulator-verified |
| 0x0965 | [ServerMapUpdateHexGroup](#0x0965) | S→C | 4 | emulator-verified |

<a id="0x0061"></a>
### 0x0061 ServerPlayerEnteredWorld

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0091"></a>
### 0x0091 ServerGameCameraRotation

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Yaw | float | 32 |  |
| 1 | Pitch | float | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x00ad"></a>
### 0x00ad ServerChangeWorld

**Direction:** server → client · **Confidence:** oracle-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | WorldId | uint | 15 |  |
| 1 | WorldLocation | [WorldLocation](../structs.md#s2c-worldlocation) | 160 |  |

Fixed size: 175 bits (22 bytes after padding). Bezgelor's encoder is accepted by the client parser (`apps/bezgelor_protocol/test/client_oracle/travel_packets_test.exs`).

<details><summary>Structure (pseudocode)</summary>

```
WorldId = read_bits(15)
WorldLocation = read_WorldLocation()
```

</details>

<a id="0x00f2"></a>
### 0x00f2 ClientEnteredWorld

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | WorldZoneId | uint | 15 |  |

Fixed size: 15 bits (2 bytes after padding).

<a id="0x0109"></a>
### 0x0109 ServerHazardAction

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | HazardId | uint | 14 |  |
| 1 | Action | uint | 3 |  |

Fixed size: 17 bits (3 bytes after padding).

<a id="0x010a"></a>
### 0x010a ServerHazardList

**Direction:** server → client, client → server · **Confidence:** emulator-verified (S→C), emulator-verified (C→S)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | HazardsCount | uint | 32 |  |
| 1 | Hazards | array | var | count = `HazardsCount` |
| 1.0 | &emsp;↳ Hazard | [Hazard](../structs.md#s2c-hazard) | 200 |  |

<details><summary>Structure (pseudocode)</summary>

```
HazardsCount = read_bits(32)
repeat HazardsCount times:  # Hazards[]
    Hazard = read_Hazard()
```

</details>

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | HazardsCount | uint | 32 |  |
| 1 | Hazards | array | var | count = `HazardsCount` |
| 1.0 | &emsp;↳ Struct_1400aad70 | [Struct_1400aad70](../structs.md#c2s-struct-1400aad70) | 200 |  |

<details><summary>Structure (pseudocode)</summary>

```
HazardsCount = read_bits(32)
repeat HazardsCount times:  # Hazards[]
    Struct_1400aad70 = read_Struct_1400aad70()
```

</details>

<a id="0x010b"></a>
### 0x010b ServerHazardModifiers

**Direction:** server → client, client → server · **Confidence:** emulator-verified (S→C), emulator-verified (C→S)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | HazardIdModifiersCount | uint | 32 |  |
| 1 | HazardIdModifiers | array | var | count = `HazardIdModifiersCount` |
| 1.0 | &emsp;↳ Struct_1400ab410 | [Struct_1400ab410](../structs.md#s2c-struct-1400ab410) | 65 |  |
| 2 | HazardTypeModifiersCount | uint | 32 |  |
| 3 | HazardTypeModifiers | array | var | count = `HazardTypeModifiersCount` |
| 3.0 | &emsp;↳ Multiplier | float | 32 |  |
| 3.1 | &emsp;↳ Offset | float | 32 |  |
| 3.2 | &emsp;↳ Suspended | uint | 1 |  |

<details><summary>Structure (pseudocode)</summary>

```
HazardIdModifiersCount = read_bits(32)
repeat HazardIdModifiersCount times:  # HazardIdModifiers[]
    Struct_1400ab410 = read_Struct_1400ab410()
HazardTypeModifiersCount = read_bits(32)
repeat HazardTypeModifiersCount times:  # HazardTypeModifiers[]
    Multiplier = read_float32()
    Offset = read_float32()
    Suspended = read_bits(1)
```

</details>

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | HazardIdModifiersCount | uint | 32 |  |
| 1 | HazardIdModifiers | array | var | count = `HazardIdModifiersCount` |
| 1.0 | &emsp;↳ Struct_1400ab310 | [Struct_1400ab310](../structs.md#c2s-struct-1400ab310) | 65 |  |
| 2 | HazardTypeModifiersCount | uint | 32 |  |
| 3 | HazardTypeModifiers | array | var | count = `HazardTypeModifiersCount` |
| 3.0 | &emsp;↳ Multiplier | [Struct_1400ab310](../structs.md#c2s-struct-1400ab310) | 65 |  |

<details><summary>Structure (pseudocode)</summary>

```
HazardIdModifiersCount = read_bits(32)
repeat HazardIdModifiersCount times:  # HazardIdModifiers[]
    Struct_1400ab310 = read_Struct_1400ab310()
HazardTypeModifiersCount = read_bits(32)
repeat HazardTypeModifiersCount times:  # HazardTypeModifiers[]
    Multiplier = read_Struct_1400ab310()
```

</details>

<a id="0x0171"></a>
### 0x0171 ServerPhaseVisibilityWorldLocation

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PhasesThatPerceiveMe | uint | 32 |  |
| 1 | PhasesIPerceive | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0178"></a>
### 0x0178 Server_0x178_SoundTrigger

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x01b4"></a>
### 0x01b4 ServerZoneMap

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ZoneMapId | uint | 32 |  |
| 1 | Count | uint | 32 |  |
| 2 | GetBuffer | bytes | 8·n | length = `Count` bytes |

<details><summary>Structure (pseudocode)</summary>

```
ZoneMapId = read_bits(32)
Count = read_bits(32)
GetBuffer = read_bytes(Count)
```

</details>

<a id="0x063a"></a>
### 0x063a ClientZoneChange

**Direction:** server → client, client → server · **Confidence:** emulator-verified (S→C), emulator-verified (C→S)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PreviousZoneId | uint | 15 |  |
| 1 | NewZoneId | uint | 15 |  |

Fixed size: 30 bits (4 bytes after padding).

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PreviousZoneId | uint | 15 |  |
| 1 | NewZoneId | uint | 15 |  |

Fixed size: 30 bits (4 bytes after padding).

<a id="0x0688"></a>
### 0x0688 ServerPendingWorldRemovalCancel

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0689"></a>
### 0x0689 ServerPendingWorldRemoval

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Reason | uint | 3 |  |

Fixed size: 3 bits (1 bytes after padding).

<a id="0x0737"></a>
### 0x0737 ServerGenericMapNode

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GenericMapModeId | uint | 14 |  |
| 1 | Enabled | uint | 1 |  |

Fixed size: 15 bits (2 bytes after padding).

<a id="0x0754"></a>
### 0x0754 ClientGenericMapNodeChosen

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GenericMapNodeId | uint | 14 |  |

Fixed size: 14 bits (2 bytes after padding).

<a id="0x0758"></a>
### 0x0758 ServerGenericMapShow

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GenericMapId | uint | 14 |  |
| 1 | NodesCount | uint | 32 |  |
| 2 | Nodes | array | var | count = `NodesCount` |
| 2.0 | &emsp;↳ GenericMapNode | [GenericMapNode](../structs.md#s2c-genericmapnode) | 15 |  |

<details><summary>Structure (pseudocode)</summary>

```
GenericMapId = read_bits(14)
NodesCount = read_bits(32)
repeat NodesCount times:  # Nodes[]
    GenericMapNode = read_GenericMapNode()
```

</details>

<a id="0x07e4"></a>
### 0x07e4 ServerDestinationArrowClear

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x07e5"></a>
### 0x07e5 ServerDestinationArrowSet

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | DestinationPositionX | float | 32 |  |
| 1 | DestinationPositionY | float | 32 |  |
| 2 | DestinationPositionZ | float | 32 |  |
| 3 | Radius | float | 32 |  |

Fixed size: 128 bits (16 bytes after padding).

<a id="0x083c"></a>
### 0x083c ServerLoadingScreen

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0965"></a>
### 0x0965 ServerMapUpdateHexGroup

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MapZoneHexGroupId | uint | 14 |  |
| 1 | TooltipLocalizedTextId | uint | 21 |  |
| 2 | Color | uint | 32 |  |
| 3 | IsVisible | uint | 1 |  |

Fixed size: 68 bits (9 bytes after padding).

