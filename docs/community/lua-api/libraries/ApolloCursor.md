# ApolloCursor

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `ac`

ApolloCursors are the sprites that are used on the cursor in different situations.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 3 | 1 | 0 | 0 | 0 | 0 |

## Functions

[is](#fn-is) · [new](#fn-new) · [GetCursor](#fn-getcursor)

## Methods

[__gc](#m-gc)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Function reference

<a id="fn-is"></a>
### is

`ApolloCursor.is(oVariable) → Boolean`

Determines if the variable is an ApolloCursor.

| Parameter | Type | Description |
|---|---|---|
| `oVariable` | Variable | The variable that the function will check. |

**Returns** *Boolean* — Whether the variable is an ApolloCursor or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-new"></a>
### new

`ApolloCursor.new() → ApolloCursor`

Creates a new ApolloCursor with no cursor set.

**Returns** *ApolloCursor* — A fresh, empty ApolloCursor.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcursor"></a>
### GetCursor

`ApolloCursor.GetCursor(strCursorName) → ApolloCursor`

Returns the ApolloCursor with the specified name.

| Parameter | Type | Description |
|---|---|---|
| `strCursorName` | String | The name of the cursor that should be returned. |

**Returns** *ApolloCursor* — The cursor that was requested. If no cursor was found, this returns nil.

*Remarks:* The values that can be passed in for this are: Attack AttackWarrior AttackSpellslinger Attack ESPer (this is not a typo) AttackMedic Default DefaultGame DefaultResizeNS DefaultResizeEW DefaultResizeNESW DefaultResizeNWSE DragDropIgnore DragDropValid DragDropInvalid DragDropTrash DragDropTrade Feath…

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-gc"></a>
### __gc

`ApolloCursor:__gc()`

*Docs flags:* Deprecated

The ApolloCursor's garbage collection function. This will delete the ApolloCursor and free up the memory used for it.

*Developer note (from the docs):* Is there ever a reason to explicitly call this?

*Used by shipped addons:* not called by any shipped addon.
