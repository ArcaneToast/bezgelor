# ContractsLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 4 | 0 | 0 | 2 | 11 | 2 |

## Functions

[GetPeriodicContracts](#fn-getperiodiccontracts) · [GetActiveContracts](#fn-getactivecontracts) · [IsAtContractBoard](#fn-isatcontractboard) · [GetMaxActiveContracts](#fn-getmaxactivecontracts)

## Related global events

The client documents most events in a single global namespace. These are associated with ContractsLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [ContractBoardClose](../events/C.md#ev-contractboardclose) |  | client (NPC interaction) | NPC interaction ContractBoard close |
| [ContractBoardOpen](../events/C.md#ev-contractboardopen) |  | client (NPC interaction) | NPC interaction ContractBoard open |
| [ContractFloater](../events/C.md#ev-contractfloater) |  | traced (indirect) | ServerQuestStateChange |
| [ContractGoodQualityChanged](../events/C.md#ev-contractgoodqualitychanged) |  | traced (direct) | ServerQuestContractGoodQualityChanged |
| [ContractObjectiveUpdated](../events/C.md#ev-contractobjectiveupdated) |  | traced (direct) | ServerQuestSpellShortcut, ServerQuestObjectiveUpdate |
| [ContractStateChanged](../events/C.md#ev-contractstatechanged) |  | traced (direct) | ServerQuestSpellShortcut, ServerQuestStateChange |
| [GenericEvent_InterfaceMenu_OpenContracts](../events/G.md#ev-genericevent-interfacemenu-opencontracts) | *(not in the client docs)* | unknown |  |
| [LevelUpUnlock_PvE_Contracts](../events/L.md#ev-levelupunlock-pve-contracts) | *(not in the client docs)* | unknown |  |
| [ToggleContractsWindow](../events/T.md#ev-togglecontractswindow) |  | client-internal |  |
| [ToggleShowContracts](../events/T.md#ev-toggleshowcontracts) | *(not in the client docs)* | unknown |  |

## Function reference

<a id="fn-getperiodiccontracts"></a>
### GetPeriodicContracts

`ContractsLib.GetPeriodicContracts()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Contracts](../addons/Contracts.md) (2).

<a id="fn-getactivecontracts"></a>
### GetActiveContracts

`ContractsLib.GetActiveContracts()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 2 addons: [Contracts](../addons/Contracts.md) (3), [ContractTracker](../addons/ContractTracker.md) (2).

<a id="fn-isatcontractboard"></a>
### IsAtContractBoard

`ContractsLib.IsAtContractBoard()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Contracts](../addons/Contracts.md) (1).

<a id="fn-getmaxactivecontracts"></a>
### GetMaxActiveContracts

`ContractsLib.GetMaxActiveContracts()`

*Docs flags:* Undocumented

*Used by shipped addons:* 3 call sites in 1 addon: [Contracts](../addons/Contracts.md) (3).

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for ContractsLib or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetMaxActiveContracts`](#fn-getmaxactivecontracts)

## Enumerations

- **ContractsLib.ContractQuality**: `None`, `Good`, `Excellent`, `Superb`, `Legendary`
- **ContractsLib.ContractType**: `None`, `Pvp`, `Pve`

## Constants

`kMaxActiveContracts`
