# Support

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Discrepancies](../discrepancies.md)

8 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x033e | [ServerCustomerSurveyRequest](#0x033e) | S→C | 2 | emulator-verified |
| 0x033f | [ClientCustomerSurveySubmit](#0x033f) | C→S | 4 | emulator-verified |
| 0x06c5 | [ClientIncidentReport](#0x06c5) | C→S | 7 | emulator-verified |
| 0x06d1 | [ClientSupportTicket](#0x06d1) | C→S | 8 | emulator-verified |
| 0x0830 | [ClientReportBug](#0x0830) | C→S | 4 | emulator-verified |
| 0x0831 | [ClientStuck](#0x0831) | C→S | 2 | emulator-verified |
| 0x0833 | [ClientSuggest](#0x0833) | C→S | 1 | emulator-verified |
| 0x0972 | [ServerSupportTicketResult](#0x0972) | S→C | 1 | emulator-verified |

<a id="0x033e"></a>
### 0x033e ServerCustomerSurveyRequest

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | CustomerSurveyId | uint | 14 |  |
| 1 | ObjectId | uint | 32 |  |

Fixed size: 46 bits (6 bytes after padding).

<a id="0x033f"></a>
### 0x033f ClientCustomerSurveySubmit

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientCustomerSurveySubmit` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | bytes | 32 | length = 4 bytes |
| 3 | Field3 | wstring | 1+7/15+16·n |  |

<details><summary>Structure (pseudocode)</summary>

```
Field0 = read_bits(14)
Field1 = read_bits(32)
Field2 = read_bytes(4)
Field3 = read_wstring()
```

</details>

<a id="0x06c5"></a>
### 0x06c5 ClientIncidentReport

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](../structs.md#c2s-identity) | 78 |  |
| 1 | Reason | uint | 3 |  |
| 2 | Source | uint | 4 |  |
| 3 | Note | wstring | 1+7/15+16·n |  |
| 4 | ObjectId | uint | 64 |  |
| 5 | DaysAgo | float | 32 |  |
| 6 | PermanentIgnore | bool | 1 | client writes (value != 0) |

<details><summary>Structure (pseudocode)</summary>

```
Identity = read_Identity()
Reason = read_bits(3)
Source = read_bits(4)
Note = read_wstring()
ObjectId = read_bits(64)
DaysAgo = read_float32()
PermanentIgnore = read_bits(1)
```

</details>

<a id="0x06d1"></a>
### 0x06d1 ClientSupportTicket

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | TicketCategoryId | uint | 16 |  |
| 1 | TicketSubCategoryId | uint | 16 |  |
| 2 | PositionX | float | 32 |  |
| 3 | PositionY | float | 32 |  |
| 4 | PositionZ | float | 32 |  |
| 5 | Subject | wstring | 1+7/15+16·n |  |
| 6 | Body | wstring | 1+7/15+16·n |  |
| 7 | LanguageId | uint | 32 |  |

<a id="0x0830"></a>
### 0x0830 ClientReportBug

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | BugCategoryId | uint | 16 |  |
| 1 | SelectedUnitId | uint | 32 |  |
| 2 | Quest2Id | uint | 32 |  |
| 3 | Description | wstring | 1+7/15+16·n |  |

<a id="0x0831"></a>
### 0x0831 ClientStuck

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnstickingType | uint | 3 |  |
| 1 | ClientSpellCastUniqueId | uint | 32 |  |

Fixed size: 35 bits (5 bytes after padding).

<a id="0x0833"></a>
### 0x0833 ClientSuggest

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SuggestionText | wstring | 1+7/15+16·n |  |

<a id="0x0972"></a>
### 0x0972 ServerSupportTicketResult

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Success | uint | 1 |  |

Fixed size: 1 bits (1 bytes after padding).

