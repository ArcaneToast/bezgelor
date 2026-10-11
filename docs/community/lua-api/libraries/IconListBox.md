# IconListBox

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* window control; inherits Window

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 0 | 2 | 1 | 0 | 0 | 0 |

## Methods

[AddEntry](#m-addentry) · [Clear](#m-clear)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Events fired by this window control

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [IconListBoxClicked](../events/I.md#ev-iconlistboxclicked) |  | unknown |  |

## Method reference

<a id="m-addentry"></a>
### AddEntry

`IconListBox:AddEntry(strText, strSubText, nEntryId, strSprite)`

*Docs flags:* Incomplete

Adds an entry to the caller with sText, sSubText, iEntryId, and sSprite.

| Parameter | Type | Description |
|---|---|---|
| `strText` | String |  |
| `strSubText` | String |  |
| `nEntryId` | Integer |  |
| `strSprite` | String |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-clear"></a>
### Clear

`IconListBox:Clear()`

*Docs flags:* Incomplete

Clears the caller of entries.

*Used by shipped addons:* not called by any shipped addon.

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-iconlistboxclicked"></a>
### IconListBoxClicked

- `id` *Integer* 

[Full entry →](../events/I.md#ev-iconlistboxclicked)
