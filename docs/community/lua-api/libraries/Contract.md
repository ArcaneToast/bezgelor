# Contract

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 1 | 12 | 0 | 0 | 47 | 1 |

## Functions

[is](#fn-is)

## Methods

[GetId](#m-getid) · [GetQuest](#m-getquest) · [GetQuality](#m-getquality) · [GetType](#m-gettype) · [GetRewardTrackType](#m-getrewardtracktype) · [GetRewardTrackValue](#m-getrewardtrackvalue) · [IsAvailable](#m-isavailable) · [IsAccepted](#m-isaccepted) · [IsAchieved](#m-isachieved) · [IsCompleted](#m-iscompleted) · [Accept](#m-accept) · [Complete](#m-complete)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with Contract by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [ContractBoardClose](../events/C.md#ev-contractboardclose) |  | client (NPC interaction) | NPC interaction ContractBoard close |
| [ContractBoardOpen](../events/C.md#ev-contractboardopen) |  | client (NPC interaction) | NPC interaction ContractBoard open |
| [ContractFloater](../events/C.md#ev-contractfloater) |  | traced (indirect) | ServerQuestStateChange |
| [ContractGoodQualityChanged](../events/C.md#ev-contractgoodqualitychanged) |  | traced (direct) | ServerQuestContractGoodQualityChanged |
| [ContractObjectiveUpdated](../events/C.md#ev-contractobjectiveupdated) |  | traced (direct) | ServerQuestSpellShortcut, ServerQuestObjectiveUpdate |
| [ContractStateChanged](../events/C.md#ev-contractstatechanged) |  | traced (direct) | ServerQuestSpellShortcut, ServerQuestStateChange |
| [GenericEvent_InterfaceMenu_OpenContracts](../events/G.md#ev-genericevent-interfacemenu-opencontracts) | *(not in the client docs)* | unknown |  |
| [GenericFloater](../events/G.md#ev-genericfloater) | *(not in the client docs)* | traced (direct) | ServerGenericFloaterLocalised, ServerGenericFloaterString, ServerGenericFloaterComplex |
| [LevelUpUnlock_PvE_Contracts](../events/L.md#ev-levelupunlock-pve-contracts) | *(not in the client docs)* | unknown |  |
| [ToggleContractsWindow](../events/T.md#ev-togglecontractswindow) |  | client-internal |  |
| [ToggleShowContracts](../events/T.md#ev-toggleshowcontracts) | *(not in the client docs)* | unknown |  |

## Function reference

<a id="fn-is"></a>
### is

`Contract.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Contracts](../addons/Contracts.md) (3).

## Method reference

<a id="m-getid"></a>
### GetId

`Contract:GetId()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getquest"></a>
### GetQuest

`Contract:GetQuest()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getquality"></a>
### GetQuality

`Contract:GetQuality()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 1 addon: [Contracts](../addons/Contracts.md) (6).

<a id="m-gettype"></a>
### GetType

`Contract:GetType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getrewardtracktype"></a>
### GetRewardTrackType

`Contract:GetRewardTrackType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getrewardtrackvalue"></a>
### GetRewardTrackValue

`Contract:GetRewardTrackValue()`

*Docs flags:* Incomplete

*Used by shipped addons:* 7 call sites in 1 addon: [Contracts](../addons/Contracts.md) (7).

<a id="m-isavailable"></a>
### IsAvailable

`Contract:IsAvailable()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 1 addon: [Contracts](../addons/Contracts.md) (5).

<a id="m-isaccepted"></a>
### IsAccepted

`Contract:IsAccepted()`

*Docs flags:* Incomplete

*Used by shipped addons:* 7 call sites in 1 addon: [Contracts](../addons/Contracts.md) (7).

<a id="m-isachieved"></a>
### IsAchieved

`Contract:IsAchieved()`

*Docs flags:* Incomplete

*Used by shipped addons:* 12 call sites in 1 addon: [Contracts](../addons/Contracts.md) (12).

<a id="m-iscompleted"></a>
### IsCompleted

`Contract:IsCompleted()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 1 addon: [Contracts](../addons/Contracts.md) (5).

<a id="m-accept"></a>
### Accept

`Contract:Accept()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientQuestAccept` (0x35B); fires [GenericFloater](../events/G.md#ev-genericfloater).

*Used by shipped addons:* 1 call site in 1 addon: [Contracts](../addons/Contracts.md) (1).

<a id="m-complete"></a>
### Complete

`Contract:Complete()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientQuestComplete` (0x35D); fires [GenericFloater](../events/G.md#ev-genericfloater).

*Used by shipped addons:* 1 call site in 1 addon: [Contracts](../addons/Contracts.md) (1).
