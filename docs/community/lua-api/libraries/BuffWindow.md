# BuffWindow

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* window control; inherits Window

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 0 | 2 | 1 | 0 | 1 | 1 |

## Methods

[SetUnit](#m-setunit) · [GetBuffTooltip](#m-getbufftooltip)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Events fired by this window control

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [BuffRemoved](../events/B.md#ev-buffremoved) |  | traced (indirect) | ServerSpellBuffRemoveSingle |

## Method reference

<a id="m-setunit"></a>
### SetUnit

`BuffWindow:SetUnit(newUnit)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `newUnit` | CUnit |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbufftooltip"></a>
### GetBuffTooltip

`BuffWindow:GetBuffTooltip()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-buffremoved"></a>
### BuffRemoved


[Full entry →](../events/B.md#ev-buffremoved)
