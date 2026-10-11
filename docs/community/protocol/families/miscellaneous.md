# Miscellaneous

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Discrepancies](../discrepancies.md)

5 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0635 | [Server0635](#0x0635) | S→C C→S | 1 / 1 | emulator-verified |
| 0x081a | [Server081A](#0x081a) | S→C C→S | 5 / 5 | emulator-verified |
| 0x081b | [Server081B](#0x081b) | S→C C→S | 5 / 7 | emulator-verified |
| 0x081c | [Server081C](#0x081c) | S→C C→S | 1 / 1 | emulator-verified |
| 0x089b | [Server089B](#0x089b) | S→C | 4 | emulator-verified |

<a id="0x0635"></a>
### 0x0635 Server0635

**Direction:** server → client, client → server · **Confidence:** emulator-verified (S→C), emulator-verified (C→S)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Unknown0 | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Unknown0 | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x081a"></a>
### 0x081a Server081A

**Direction:** server → client, client → server · **Confidence:** emulator-verified (S→C), emulator-verified (C→S)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 15 |  |
| 2 | Field2 | uint | 2 |  |
| 3 | Field3 | uint | 32 |  |
| 4 | Entries | array | var | count = `Field3` |
| 4.0 | &emsp;↳ Struct_1400afa80 | [Struct_1400afa80](../structs.md#s2c-struct-1400afa80) | 320 |  |

<details><summary>Structure (pseudocode)</summary>

```
Field0 = read_bits(32)
Field1 = read_bits(15)
Field2 = read_bits(2)
Field3 = read_bits(32)
repeat Field3 times:  # Entries[]
    Struct_1400afa80 = read_Struct_1400afa80()
```

</details>

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 15 |  |
| 2 | Field2 | uint | 2 |  |
| 3 | Field3 | uint | 32 |  |
| 4 | Entries | array | var | count = `Field3` |
| 4.0 | &emsp;↳ Struct_1400af9b0 | [Struct_1400af9b0](../structs.md#c2s-struct-1400af9b0) | 320 |  |

<details><summary>Structure (pseudocode)</summary>

```
Field0 = read_bits(32)
Field1 = read_bits(15)
Field2 = read_bits(2)
Field3 = read_bits(32)
repeat Field3 times:  # Entries[]
    Struct_1400af9b0 = read_Struct_1400af9b0()
```

</details>

<a id="0x081b"></a>
### 0x081b Server081B

**Direction:** server → client, client → server · **Confidence:** emulator-verified (S→C), emulator-verified (C→S)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Vector3 | [Vector3](../structs.md#s2c-vector3) | 96 |  |
| 3 | Field3 | uint | 32 |  |
| 4 | Field4 | bytes | 8·n | length = `Field3` × 4 bytes |

<details><summary>Structure (pseudocode)</summary>

```
Field0 = read_bits(32)
Field1 = read_bits(32)
Vector3 = read_Vector3()
Field3 = read_bits(32)
Field4 = read_bytes(Field3 * 4)
```

</details>

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | float | 32 |  |
| 3 | Field3 | float | 32 |  |
| 4 | Field4 | float | 32 |  |
| 5 | Field5 | uint | 32 |  |
| 6 | Field6 | bytes | 8·n | length = `Field5` × 4 bytes |

<details><summary>Structure (pseudocode)</summary>

```
Field0 = read_bits(32)
Field1 = read_bits(32)
Field2 = read_float32()
Field3 = read_float32()
Field4 = read_float32()
Field5 = read_bits(32)
Field6 = read_bytes(Field5 * 4)
```

</details>

<a id="0x081c"></a>
### 0x081c Server081C

**Direction:** server → client, client → server · **Confidence:** emulator-verified (S→C), emulator-verified (C→S)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x089b"></a>
### 0x089b Server089B

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Self | uint | 32 |  |
| 1 | Vehicle | uint | 32 |  |
| 2 | SeatType | uint | 2 |  |
| 3 | SeatPosition | uint | 3 |  |

Fixed size: 69 bits (9 bytes after padding).

