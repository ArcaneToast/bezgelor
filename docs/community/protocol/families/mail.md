# Mail

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Discrepancies](../discrepancies.md)

13 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x011e | [ClientMailDelete](#0x011e) | C→S | 2 | emulator-verified |
| 0x0122 | [ClientMailOpen](#0x0122) | C→S | 2 | emulator-verified |
| 0x0123 | [ClientMailPayCod](#0x0123) | C→S | 2 | emulator-verified |
| 0x0124 | [ClientMailReturn](#0x0124) | C→S | 1 | emulator-verified |
| 0x0125 | [ClientMailTakeAllFromSelection](#0x0125) | C→S | 3 | emulator-verified |
| 0x0126 | [ClientMailTakeAttachment](#0x0126) | C→S | 3 | emulator-verified |
| 0x0127 | [ClientMailTakeCash](#0x0127) | C→S | 2 | emulator-verified |
| 0x0168 | [ClientMailSend](#0x0168) | C→S | 9 | emulator-verified |
| 0x0566 | [ServerMailItemDeprecation](#0x0566) | S→C | 2 | emulator-verified |
| 0x05a2 | [ServerMailResult](#0x05a2) | S→C | 3 | emulator-verified |
| 0x05a3 | [ServerMailAvailable](#0x05a3) | S→C C→S | 3 / 3 | emulator-verified |
| 0x05a7 | [ServerMailUnavailable](#0x05a7) | S→C | 1 | emulator-verified |
| 0x05a8 | [ServerMailTakeAttachment](#0x05a8) | S→C | 3 | emulator-verified |

<a id="0x011e"></a>
### 0x011e ClientMailDelete

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Count | uint | 32 |  |
| 1 | MailList | bytes | 8·n | length = `Count` × 8 bytes |

<details><summary>Structure (pseudocode)</summary>

```
Count = read_bits(32)
MailList = read_bytes(Count * 8)
```

</details>

<a id="0x0122"></a>
### 0x0122 ClientMailOpen

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Count | uint | 32 |  |
| 1 | MailList | bytes | 8·n | length = `Count` × 8 bytes |

<details><summary>Structure (pseudocode)</summary>

```
Count = read_bits(32)
MailList = read_bytes(Count * 8)
```

</details>

<a id="0x0123"></a>
### 0x0123 ClientMailPayCod

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MailId | uint | 64 |  |
| 1 | MailboxUnitId | uint | 32 |  |

Fixed size: 96 bits (12 bytes after padding).

<a id="0x0124"></a>
### 0x0124 ClientMailReturn

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MailId | uint | 64 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0125"></a>
### 0x0125 ClientMailTakeAllFromSelection

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Count | uint | 32 |  |
| 1 | MailList | bytes | 8·n | length = `Count` × 8 bytes |
| 2 | MailboxUnitId | uint | 32 |  |

<details><summary>Structure (pseudocode)</summary>

```
Count = read_bits(32)
MailList = read_bytes(Count * 8)
MailboxUnitId = read_bits(32)
```

</details>

<a id="0x0126"></a>
### 0x0126 ClientMailTakeAttachment

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MailId | uint | 64 |  |
| 1 | Index | uint | 32 |  |
| 2 | MailboxUnitId | uint | 32 |  |

Fixed size: 128 bits (16 bytes after padding).

<a id="0x0127"></a>
### 0x0127 ClientMailTakeCash

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MailId | uint | 64 |  |
| 1 | MailboxUnitId | uint | 32 |  |

Fixed size: 96 bits (12 bytes after padding).

<a id="0x0168"></a>
### 0x0168 ClientMailSend

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Name | wstring | 1+7/15+16·n |  |
| 1 | Realm | wstring | 1+7/15+16·n |  |
| 2 | Subject | wstring | 1+7/15+16·n |  |
| 3 | Message | wstring | 1+7/15+16·n |  |
| 4 | CreditsSent | uint | 64 |  |
| 5 | CashOnDeliveryAmount | uint | 64 |  |
| 6 | DeliverySpeed | uint | 2 |  |
| 7 | MailboxUnitId | uint | 32 |  |
| 8 | Items | bytes | 640 | length = 80 bytes |

<details><summary>Structure (pseudocode)</summary>

```
Name = read_wstring()
Realm = read_wstring()
Subject = read_wstring()
Message = read_wstring()
CreditsSent = read_bits(64)
CashOnDeliveryAmount = read_bits(64)
DeliverySpeed = read_bits(2)
MailboxUnitId = read_bits(32)
Items = read_bytes(80)
```

</details>

<a id="0x0566"></a>
### 0x0566 ServerMailItemDeprecation

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MailIdsCount | uint | 32 |  |
| 1 | MailIds | bytes | 8·n | length = `MailIdsCount` × 8 bytes |

<details><summary>Structure (pseudocode)</summary>

```
MailIdsCount = read_bits(32)
MailIds = read_bytes(MailIdsCount * 8)
```

</details>

<a id="0x05a2"></a>
### 0x05a2 ServerMailResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Action | uint | 32 |  |
| 1 | MailId | uint | 64 |  |
| 2 | Result | uint | 8 |  |

Fixed size: 104 bits (13 bytes after padding).

<a id="0x05a3"></a>
### 0x05a3 ServerMailAvailable

**Direction:** server → client, client → server · **Confidence:** emulator-verified (S→C), emulator-verified (C→S)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | NewMail | uint | 1 |  |
| 1 | MailListCount | uint | 32 |  |
| 2 | MailList | array | var | count = `MailListCount` |
| 2.0 | &emsp;↳ Mail | [Mail](../structs.md#s2c-mail) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
NewMail = read_bits(1)
MailListCount = read_bits(32)
repeat MailListCount times:  # MailList[]
    Mail = read_Mail()
```

</details>

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | NewMail | bool | 1 | client writes (value != 0) |
| 1 | MailListCount | uint | 32 |  |
| 2 | MailList | array | var | count = `MailListCount` |
| 2.0 | &emsp;↳ Struct_1400a9540 | [Struct_1400a9540](../structs.md#c2s-struct-1400a9540) | var |  |

<details><summary>Structure (pseudocode)</summary>

```
NewMail = read_bits(1)
MailListCount = read_bits(32)
repeat MailListCount times:  # MailList[]
    Struct_1400a9540 = read_Struct_1400a9540()
```

</details>

<a id="0x05a7"></a>
### 0x05a7 ServerMailUnavailable

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MailId | uint | 64 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x05a8"></a>
### 0x05a8 ServerMailTakeAttachment

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | MailId | uint | 64 |  |
| 1 | Result | uint | 8 |  |
| 2 | Index | uint | 32 |  |

Fixed size: 104 bits (13 bytes after padding).

