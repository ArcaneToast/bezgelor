# ColorPicker

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* window control

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 0 | 2 | 1 | 0 | 6 | 2 |

## Methods

[SetColor](#m-setcolor) · [GetColor](#m-getcolor)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Events fired by this window control

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [ColorChanged](../events/C.md#ev-colorchanged) | Fired whent he player selects a color from the ColorPicker window | unknown |  |

## Method reference

<a id="m-setcolor"></a>
### SetColor

`ColorPicker:SetColor()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 2 addons: [Housing](../addons/Housing.md) (4), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (2).

<a id="m-getcolor"></a>
### GetColor

`ColorPicker:GetColor()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-colorchanged"></a>
### ColorChanged

Fired whent he player selects a color from the ColorPicker window

- `crNewColor` *CColor* The color that was selected when this event was fired.

[Full entry →](../events/C.md#ev-colorchanged)
