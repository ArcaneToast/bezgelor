# MessageManagerLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 2 | 0 | 2 | 0 | 0 | 0 |

## Functions

[DisplayStoryPanel](#fn-displaystorypanel) · [HideStoryPanel](#fn-hidestorypanel)

## Events fired by this library

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [MessageManager_DisplayStoryPanel](../events/M.md#ev-messagemanager-displaystorypanel) |  | client-internal |  |
| [MessageManager_HideStoryPanel](../events/M.md#ev-messagemanager-hidestorypanel) |  | client-internal |  |

## Function reference

<a id="fn-displaystorypanel"></a>
### DisplayStoryPanel

`MessageManagerLib.DisplayStoryPanel(tMetaTable)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `tMetaTable` | LuaTable |  |

*Client binary trace:* fires [MessageManager_DisplayStoryPanel](../events/M.md#ev-messagemanager-displaystorypanel).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-hidestorypanel"></a>
### HideStoryPanel

`MessageManagerLib.HideStoryPanel()`

*Docs flags:* Incomplete

Runs LuaEvent MessageManager_HideStoryPanel.

*Client binary trace:* fires [MessageManager_HideStoryPanel](../events/M.md#ev-messagemanager-hidestorypanel).

*Used by shipped addons:* not called by any shipped addon.

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-messagemanager-displaystorypanel"></a>
### MessageManager_DisplayStoryPanel


[Full entry →](../events/M.md#ev-messagemanager-displaystorypanel)

<a id="ev-messagemanager-hidestorypanel"></a>
### MessageManager_HideStoryPanel


[Full entry →](../events/M.md#ev-messagemanager-hidestorypanel)
