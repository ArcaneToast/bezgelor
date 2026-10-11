# CostumesLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 10 | 0 | 0 | 3 | 33 | 3 |

## Functions

[GetCostumeCount](#fn-getcostumecount) · [GetCostumeUnlockLevel](#fn-getcostumeunlocklevel) · [GetCostumeIndex](#fn-getcostumeindex) · [SetCostumeIndex](#fn-setcostumeindex) · [GetCostume](#fn-getcostume) · [GetUnlockedSlotItems](#fn-getunlockedslotitems) · [GetUnlockItemCount](#fn-getunlockitemcount) · [GetActiveMannequinCostume](#fn-getactivemannequincostume) · [GetCostumeMaxCount](#fn-getcostumemaxcount) · [GetCostumeCooldownTimeRemaining](#fn-getcostumecooldowntimeremaining)

## Related global events

The client documents most events in a single global namespace. These are associated with CostumesLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [CostumeCooldownComplete](../events/C.md#ev-costumecooldowncomplete) |  | unknown |  |
| [CostumeForgetResult](../events/C.md#ev-costumeforgetresult) |  | traced (direct) | ServerCostumeItemUnlockMultiple, ServerCostumeItemUnlock |
| [CostumeSaveResult](../events/C.md#ev-costumesaveresult) |  | traced (direct) | ServerCostumeSaveResult |
| [CostumeSet](../events/C.md#ev-costumeset) | *(not in the client docs)* | addon (Lua generic event) |  |
| [CostumeUnlockResult](../events/C.md#ev-costumeunlockresult) |  | traced (direct) | ServerCostumeItemUnlockMultiple, ServerCostumeItemUnlock |
| [DyeLearned](../events/D.md#ev-dyelearned) | Fires whenever the player learns a new dye color. | client-internal |  |
| [GenerciEvent_CostumesWindowClosed](../events/G.md#ev-genercievent-costumeswindowclosed) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenerciEvent_CostumesWindowOpened](../events/G.md#ev-genercievent-costumeswindowopened) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_CostumeUnlock](../events/G.md#ev-genericevent-costumeunlock) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_OpenCostumes](../events/G.md#ev-genericevent-opencostumes) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_ToggleCostumes](../events/G.md#ev-genericevent-togglecostumes) | *(not in the client docs)* | unknown |  |
| [HideDye](../events/H.md#ev-hidedye) | Fires whenever the player is interacting with a Stylist NPC and either interacts with another unit or moves too far from the NPC. | client (NPC interaction) | NPC interaction Dye close |
| [HousingMannequinClose](../events/H.md#ev-housingmannequinclose) | Fires when the player is interacting with a mannequin and either interacts with another NPC or moves too far away from the mannequin. | client (NPC interaction) | NPC interaction HousingMannequin close |
| [HousingMannequinOpen](../events/H.md#ev-housingmannequinopen) | Fires whenever the player interacts with a Mannequin. | client (NPC interaction) | NPC interaction HousingMannequin open |
| [LevelUpUnlock_Character_CostumeSlot2](../events/L.md#ev-levelupunlock-character-costumeslot2) | *(not in the client docs)* | unknown |  |
| [LevelUpUnlock_Character_CostumeSlot3](../events/L.md#ev-levelupunlock-character-costumeslot3) | *(not in the client docs)* | unknown |  |
| [LevelUpUnlock_Character_CostumeSlot4](../events/L.md#ev-levelupunlock-character-costumeslot4) | *(not in the client docs)* | unknown |  |
| [LevelUpUnlock_Character_CostumeSlot5](../events/L.md#ev-levelupunlock-character-costumeslot5) | *(not in the client docs)* | unknown |  |
| [LevelUpUnlock_Character_CostumeSlot6](../events/L.md#ev-levelupunlock-character-costumeslot6) | *(not in the client docs)* | unknown |  |
| [LevelUpUnlock_Character_CostumeSystem](../events/L.md#ev-levelupunlock-character-costumesystem) | *(not in the client docs)* | unknown |  |
| [MannequinWindowClose](../events/M.md#ev-mannequinwindowclose) |  | client (NPC interaction) | NPC interaction Mannequin close |
| [MannequinWindowOpen](../events/M.md#ev-mannequinwindowopen) |  | client (NPC interaction) | NPC interaction Mannequin open |
| [ServiceTokenClosed_Costumes](../events/S.md#ev-servicetokenclosed-costumes) | *(not in the client docs)* | unknown |  |
| [ShowDye](../events/S.md#ev-showdye) | Fires whenever the player interacts with a stylist NPC. | client (NPC interaction) | NPC interaction Dye open |
| [UnlockCostumeItem](../events/U.md#ev-unlockcostumeitem) |  | inferred from naming | (inferred) ServerCostumeItemUnlock |

## Function reference

<a id="fn-getcostumecount"></a>
### GetCostumeCount

`CostumesLib.GetCostumeCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [Character](../addons/Character.md) (1), [Costumes](../addons/Costumes.md) (1).

<a id="fn-getcostumeunlocklevel"></a>
### GetCostumeUnlockLevel

`CostumesLib.GetCostumeUnlockLevel()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcostumeindex"></a>
### GetCostumeIndex

`CostumesLib.GetCostumeIndex()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 3 addons: [Costumes](../addons/Costumes.md) (2), [Character](../addons/Character.md) (1), [CharacterCustomization](../addons/CharacterCustomization.md) (1).

<a id="fn-setcostumeindex"></a>
### SetCostumeIndex

`CostumesLib.SetCostumeIndex()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientCostumeSet` (0x256).

*Used by shipped addons:* 4 call sites in 2 addons: [Character](../addons/Character.md) (2), [Costumes](../addons/Costumes.md) (2).

<a id="fn-getcostume"></a>
### GetCostume

`CostumesLib.GetCostume()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 3 addons: [Costumes](../addons/Costumes.md) (4), [Character](../addons/Character.md) (1), [CharacterCustomization](../addons/CharacterCustomization.md) (1).

<a id="fn-getunlockedslotitems"></a>
### GetUnlockedSlotItems

`CostumesLib.GetUnlockedSlotItems()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [Costumes](../addons/Costumes.md) (4).

<a id="fn-getunlockitemcount"></a>
### GetUnlockItemCount

`CostumesLib.GetUnlockItemCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* 7 call sites in 1 addon: [Costumes](../addons/Costumes.md) (7).

<a id="fn-getactivemannequincostume"></a>
### GetActiveMannequinCostume

`CostumesLib.GetActiveMannequinCostume()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Costumes](../addons/Costumes.md) (2).

<a id="fn-getcostumemaxcount"></a>
### GetCostumeMaxCount

`CostumesLib.GetCostumeMaxCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [Character](../addons/Character.md) (1), [Costumes](../addons/Costumes.md) (1).

<a id="fn-getcostumecooldowntimeremaining"></a>
### GetCostumeCooldownTimeRemaining

`CostumesLib.GetCostumeCooldownTimeRemaining()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Costumes](../addons/Costumes.md) (2).

## Enumerations

- **CostumesLib.CostumeSaveResult**: `Saved`, `InvalidCostumeIndex`, `CostumeIndexNotUnlocked`, `InvalidMannequinIndex`, `UnknownMannequinError`, `ItemNotUnlocked`, `InvalidItem`, `UnusableItem`, `InvalidDye`, `DyeNotUnlocked`, `NotEnoughTokens`, `InsufficientFunds`, `UnknownError`, `Saving`
- **CostumesLib.CostumeUnlockResult**: `UnlockSuccess`, `AlreadyKnown`, `OutOfSpace`, `UnknownFailure`, `ForgetItemSuccess`, `ForgetItemFailed`, `FailedPrerequisites`, `InsufficientCredits`, `ItemInUse`, `ItemNotKnown`, `UnlockRequested`, `ForgetRequested`, `InvalidItem`
- **CostumesLib.SetCostumeResult**: `Success`, `AlreadySet`, `InvalidIndex`, `InCombat`, `NotUnlocked`, `TooSoon`
