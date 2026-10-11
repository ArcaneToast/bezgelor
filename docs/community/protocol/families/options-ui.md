# Options & UI

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

15 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00d5 | [ClientCombatOptions](#0x00d5) | C→S | 3 | emulator-verified |
| 0x012b | [ClientOptions](#0x012b) | C→S | 2 | emulator-verified |
| 0x0177 | [ClientToggleWeapons](#0x0177) | C→S | 1 | emulator-verified |
| 0x0248 | [ClientCombatLogDisableOthers](#0x0248) | C→S | 1 | emulator-verified |
| 0x0249 | [ClientCombatLogDisables](#0x0249) | C→S | 1 | emulator-verified |
| 0x03e0 | [ClientCheat](#0x03e0) | C→S | 1 | emulator-verified |
| 0x0552 | [ClientInspectPlayerRequest](#0x0552) | C→S | 1 | emulator-verified |
| 0x0553 | [ServerInspectPlayerResponse](#0x0553) | S→C | 3 | emulator-verified |
| 0x056f | [BiInputKeySet](#0x056f) | S→C C→S | 3 / 3 | emulator-verified |
| 0x0570 | [ClientRequestInputKeySet](#0x0570) | C→S | 1 | emulator-verified |
| 0x0571 | [ClientSetInputKeySet](#0x0571) | C→S | 1 | emulator-verified |
| 0x0693 | [ClientPlayedRequest](#0x0693) | C→S | 0 | emulator-verified |
| 0x0694 | [ServerPlayedResponse](#0x0694) | S→C | 4 | emulator-verified |
| 0x071b | [ClientRandomRollRequest](#0x071b) | C→S | 4 | emulator-verified |
| 0x071c | [ServerRandomRollResponse](#0x071c) | S→C C→S | 5 / 4 | emulator-verified |

<a id="0x00d5"></a>
### 0x00d5 ClientCombatOptions

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CastingOptions | uint | 4 |  |
| 1 | DisableOtherPlayersLogging | uint | 1 |  |
| 2 | CombatLogDisableFlags | uint | 14 |  |

Fixed size: 19 bits (3 bytes after padding).

<a id="0x012b"></a>
### 0x012b ClientOptions

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 32 |  |
| 1 | NewValue | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0177"></a>
### 0x0177 ClientToggleWeapons

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ToggleState | bool | 1 | client writes (value != 0) |

Fixed size: 1 bits (1 bytes after padding).

<a id="0x0248"></a>
### 0x0248 ClientCombatLogDisableOthers

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | DisableOtherPlayers | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0249"></a>
### 0x0249 ClientCombatLogDisables

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | DisableFlags | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x03e0"></a>
### 0x03e0 ClientCheat

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Message | wstring | 1+7/15+16·n |  |

<a id="0x0552"></a>
### 0x0552 ClientInspectPlayerRequest

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0553"></a>
### 0x0553 ServerInspectPlayerResponse

**Direction:** server → client · **Confidence:** emulator-verified

> NexusForever's `ServerInspectPlayerResponse` is shaped differently from the client's layout here (see the [layout notes](../layout-notes.md#0x0553-s2c)); names are only taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |
| 1 | ItemsCount | uint | 5 |  |
| 2 | Items | array | var | count = `ItemsCount` |
| 2.0 | &emsp;↳ Item | [Item](../structs.md#s2c-item) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
UnitId = read_bits(32)
ItemsCount = read_bits(5)
repeat ItemsCount times:  # Items[]
    Item = read_Item()
```

</details>

<a id="0x056f"></a>
### 0x056f BiInputKeySet

**Direction:** server → client, client → server · **Confidence:** emulator-verified (S→C), emulator-verified (C→S)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | BindingsCount | uint | 32 |  |
| 1 | Bindings | array | var | count = `BindingsCount` |
| 1.0 | &emsp;↳ Binding | [Binding](../structs.md#s2c-binding) | 398 |  |
| 2 | CharacterId | uint | 64 |  |

<details><summary>Structure (pseudocode)</summary>

```
BindingsCount = read_bits(32)
repeat BindingsCount times:  # Bindings[]
    Binding = read_Binding()
CharacterId = read_bits(64)
```

</details>

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Count | uint | 32 |  |
| 1 | Binding | array | var | count = `Count` |
| 1.0 | &emsp;↳ Binding | [Binding](../structs.md#c2s-binding) | 398 |  |
| 2 | CharacterId | uint | 64 |  |

<details><summary>Structure (pseudocode)</summary>

```
Count = read_bits(32)
repeat Count times:  # Binding[]
    Binding = read_Binding()
CharacterId = read_bits(64)
```

</details>

<a id="0x0570"></a>
### 0x0570 ClientRequestInputKeySet

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CharacterId | uint | 64 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0571"></a>
### 0x0571 ClientSetInputKeySet

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | InputKeySetEnum | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0693"></a>
### 0x0693 ClientPlayedRequest

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0694"></a>
### 0x0694 ServerPlayedResponse

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | ToFileTime | uint | 64 |  |
| 1 | TimePlayedSession | uint | 32 |  |
| 2 | TimePlayedTotal | uint | 32 |  |
| 3 | TimePlayedLevel | uint | 32 |  |

Fixed size: 160 bits (20 bytes after padding).

<a id="0x071b"></a>
### 0x071b ClientRandomRollRequest

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | MinRandom | uint | 32 |  |
| 2 | MaxRandom | uint | 32 |  |
| 3 | Unused | uint | 32 |  |

Fixed size: 174 bits (22 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
MinRandom = read_bits(32)
MaxRandom = read_bits(32)
Unused = read_bits(32)
```

</details>

<a id="0x071c"></a>
### 0x071c ServerRandomRollResponse

**Direction:** server → client, client → server · **Confidence:** emulator-verified (S→C), emulator-verified (C→S)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | RealmId | uint | 14 |  |
| 1 | Id | uint | 64 |  |
| 2 | MinRandom | uint | 32 |  |
| 3 | MaxRandom | uint | 32 |  |
| 4 | RandomRollResult | uint | 32 |  |

Fixed size: 174 bits (22 bytes after padding).

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 32 |  |

Fixed size: 174 bits (22 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Field1 = read_bits(32)
Field2 = read_bits(32)
Field3 = read_bits(32)
```

</details>

