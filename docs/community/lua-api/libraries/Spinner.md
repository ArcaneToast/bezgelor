# Spinner

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* window control; inherits Window

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 0 | 6 | 2 | 0 | 2 | 2 |

## Methods

[SetMinMax](#m-setminmax) · [SetIncRates](#m-setincrates) · [SetValue](#m-setvalue) · [GetValue](#m-getvalue) · [GetMin](#m-getmin) · [GetMax](#m-getmax)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Events fired by this window control

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [SpinnerChanging](../events/S.md#ev-spinnerchanging) |  | unknown |  |
| [SpinnerChanged](../events/S.md#ev-spinnerchanged) |  | unknown |  |

## Method reference

<a id="m-setminmax"></a>
### SetMinMax

`Spinner:SetMinMax(fMin, fMax, nNumDecimals)`

*Docs flags:* Incomplete

Sets the caller's properties to fMin, fMax, and iNumDecimals.

| Parameter | Type | Description |
|---|---|---|
| `fMin` | Float |  |
| `fMax` | Float |  |
| `nNumDecimals` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setincrates"></a>
### SetIncRates

`Spinner:SetIncRates(tThresholdsAndRates)`

*Docs flags:* Incomplete

Sets the caller's rates to the entries in tThresholdsAndRates.

| Parameter | Type | Description |
|---|---|---|
| `tThresholdsAndRates` | Table |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setvalue"></a>
### SetValue

`Spinner:SetValue(fValue)`

*Docs flags:* Incomplete

Sets the caller's value to fValue.

| Parameter | Type | Description |
|---|---|---|
| `fValue` | Float |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getvalue"></a>
### GetValue

`Spinner:GetValue()`

*Docs flags:* Incomplete

Does a lua_pushnumber of the caller's value as a float.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmin"></a>
### GetMin

`Spinner:GetMin()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="m-getmax"></a>
### GetMax

`Spinner:GetMax()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-spinnerchanging"></a>
### SpinnerChanging

- `fNewValue` *Float* 
- `fOldValue` *Float* 
- `bOkToChange` *Boolean* 

[Full entry →](../events/S.md#ev-spinnerchanging)

<a id="ev-spinnerchanged"></a>
### SpinnerChanged

- `fNewValue` *Float* 
- `fOldValue` *Float* 

[Full entry →](../events/S.md#ev-spinnerchanged)
