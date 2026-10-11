# SliderBar

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* window control; inherits Window

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 0 | 4 | 2 | 0 | 0 | 0 |

## Methods

[GetValue](#m-getvalue) · [SetMinMax](#m-setminmax) · [SetValue](#m-setvalue) · [IsThumbDragging](#m-isthumbdragging)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Events fired by this window control

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [SliderBarChanged](../events/S.md#ev-sliderbarchanged) |  | unknown |  |
| [SliderBarChanging](../events/S.md#ev-sliderbarchanging) |  | unknown |  |

## Method reference

<a id="m-getvalue"></a>
### GetValue

`SliderBar:GetValue()`

*Docs flags:* Incomplete

Does a lua_pushnumber of the caller's value as a float.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setminmax"></a>
### SetMinMax

`SliderBar:SetMinMax(fMin, fMax, fTickAmount?)`

*Docs flags:* Incomplete

Sets the caller's properties to fMin, fMax, and fTickAmount.

| Parameter | Type | Description |
|---|---|---|
| `fMin` | Float |  |
| `fMax` | Float |  |
| `fTickAmount` | Float |  (default: `1`) |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setvalue"></a>
### SetValue

`SliderBar:SetValue(fValue)`

*Docs flags:* Incomplete

Set the caller's value to fValue.

| Parameter | Type | Description |
|---|---|---|
| `fValue` | Float |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isthumbdragging"></a>
### IsThumbDragging

`SliderBar:IsThumbDragging()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-sliderbarchanged"></a>
### SliderBarChanged

- `fNewValue` *Float* 
- `fOldValue` *Float* 

[Full entry →](../events/S.md#ev-sliderbarchanged)

<a id="ev-sliderbarchanging"></a>
### SliderBarChanging

- `fNewValue` *Float* 
- `fOldValue` *Float* 
- `bOkToChange` *Boolean* 

[Full entry →](../events/S.md#ev-sliderbarchanging)
