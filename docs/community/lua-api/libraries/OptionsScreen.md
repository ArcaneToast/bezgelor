# OptionsScreen

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* DevOnly, Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 0 | 0 | 5 | 4 | 0 | 0 |

## Events fired by this library

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [TriggerDemoOptions](../events/T.md#ev-triggerdemooptions) |  | client-internal |  |
| [EnteredCombat](../events/E.md#ev-enteredcombat) |  | inferred from naming | (inferred) ServerUnitEnteredCombat |
| [RefreshOptionsDialog](../events/R.md#ev-refreshoptionsdialog) |  | unknown |  |
| [OpenOptions](../events/O.md#ev-openoptions) |  | client-internal |  |
| [OpenAddons](../events/O.md#ev-openaddons) |  | client-internal |  |

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-triggerdemooptions"></a>
### TriggerDemoOptions


[Full entry →](../events/T.md#ev-triggerdemooptions)

<a id="ev-enteredcombat"></a>
### EnteredCombat


[Full entry →](../events/E.md#ev-enteredcombat)

<a id="ev-refreshoptionsdialog"></a>
### RefreshOptionsDialog


[Full entry →](../events/R.md#ev-refreshoptionsdialog)

<a id="ev-openoptions"></a>
### OpenOptions


[Full entry →](../events/O.md#ev-openoptions)

<a id="ev-openaddons"></a>
### OpenAddons


[Full entry →](../events/O.md#ev-openaddons)

## Enumerations

- **OptionsScreen.CodeEnumLoadType**: `Default`, `Yes`, `No`
- **OptionsScreen.CodeEnumLoadLevel**: `Machine`, `Account`, `Realm`, `Character`
- **OptionsScreen.CodeEnumAddonStatus**: `Invalid`, `NotLoaded`, `ParsingError`, `Loaded`, `Suspended`, `RunningWithError`, `RunningOk`
- **OptionsScreen.CodeEnumConfirmButtonType**: `CopyToClipboard`
