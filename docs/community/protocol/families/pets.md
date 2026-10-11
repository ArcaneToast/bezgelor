# Pets

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

12 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0068 | [ServerPetSpawned](#0x0068) | S→C | 1 | emulator-verified |
| 0x012e | [ServerPetCustomisationList](#0x012e) | S→C | 3 | emulator-verified |
| 0x012f | [ServerPetCustomisation](#0x012f) | S→C | 1 | emulator-verified |
| 0x01ae | [ServerUnlockVanityPet](#0x01ae) | S→C | 1 | emulator-verified |
| 0x023b | [ServerPetClearFlair](#0x023b) | S→C | 0 | emulator-verified |
| 0x068b | [ServerPetCustomisationFailed](#0x068b) | S→C | 5 | emulator-verified |
| 0x068d | [ServerUnlockPetFlair](#0x068d) | S→C | 1 | emulator-verified |
| 0x068e | [ClientPetSetStance](#0x068e) | C→S | 2 | emulator-verified |
| 0x068f | [ServerPetStanceChanged](#0x068f) | S→C | 2 | emulator-verified |
| 0x077f | [ServerPetDespawned](#0x077f) | S→C | 1 | emulator-verified |
| 0x07ed | [ClientPetCustomisation](#0x07ed) | C→S | 4 | emulator-verified |
| 0x082f | [ClientSummonVanityPet](#0x082f) | C→S | 1 | emulator-verified |

<a id="0x0068"></a>
### 0x0068 ServerPetSpawned

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Pet | [Pet](../structs.md#s2c-pet) | 60 |  |

Fixed size: 60 bits (8 bytes after padding).

<details><summary>Structure (pseudocode)</summary>

```
Pet = read_Pet()
```

</details>

<a id="0x012e"></a>
### 0x012e ServerPetCustomisationList

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | GetBuffer | bytes | 512 | length = 64 bytes |
| 1 | PetCustomisationsCount | uint | 32 |  |
| 2 | PetCustomisations | array | var | count = `PetCustomisationsCount` |
| 2.0 | &emsp;↳ Struct_14008f6c0 | [Struct_14008f6c0](../structs.md#s2c-struct-14008f6c0) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
GetBuffer = read_bytes(64)
PetCustomisationsCount = read_bits(32)
repeat PetCustomisationsCount times:  # PetCustomisations[]
    Struct_14008f6c0 = read_Struct_14008f6c0()
```

</details>

<a id="0x012f"></a>
### 0x012f ServerPetCustomisation

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_14008f6c0 | [Struct_14008f6c0](../structs.md#s2c-struct-14008f6c0) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
Struct_14008f6c0 = read_Struct_14008f6c0()
```

</details>

<a id="0x01ae"></a>
### 0x01ae ServerUnlockVanityPet

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Spell4Id | uint | 18 |  |

Fixed size: 18 bits (3 bytes after padding).

<a id="0x023b"></a>
### 0x023b ServerPetClearFlair

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x068b"></a>
### 0x068b ServerPetCustomisationFailed

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Reason | uint | 4 |  |
| 1 | Type | uint | 2 |  |
| 2 | PetUnitId | uint | 32 |  |
| 3 | FlairSlotIndex | uint | 16 |  |
| 4 | PetFlairId | uint | 14 |  |

Fixed size: 68 bits (9 bytes after padding).

<a id="0x068d"></a>
### 0x068d ServerUnlockPetFlair

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PetFlairId | uint | 14 |  |

Fixed size: 14 bits (2 bytes after padding).

<a id="0x068e"></a>
### 0x068e ClientPetSetStance

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PetUnitId | uint | 32 |  |
| 1 | Stance | uint | 5 | **NF model: 8 bits** (explicit) |

Fixed size: 37 bits (5 bytes after padding).

<a id="0x068f"></a>
### 0x068f ServerPetStanceChanged

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PetUnitId | uint | 32 |  |
| 1 | Stance | uint | 5 |  |

Fixed size: 37 bits (5 bytes after padding).

<a id="0x077f"></a>
### 0x077f ServerPetDespawned

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PetUnitId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x07ed"></a>
### 0x07ed ClientPetCustomisation

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | PetType | uint | 2 |  |
| 1 | PetObjectId | uint | 32 |  |
| 2 | FlairSlotIndex | uint | 16 |  |
| 3 | FlairId | uint | 14 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x082f"></a>
### 0x082f ClientSummonVanityPet

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Spell4BaseId | uint | 18 |  |

Fixed size: 18 bits (3 bytes after padding).

