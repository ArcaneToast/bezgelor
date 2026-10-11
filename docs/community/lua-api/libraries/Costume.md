# Costume

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 1 | 12 | 0 | 0 | 28 | 3 |

## Functions

[is](#fn-is)

## Methods

[GetId](#m-getid) · [GetSlotItem](#m-getslotitem) · [GetSlotItemIcon](#m-getslotitemicon) · [IsSlotVisible](#m-isslotvisible) · [GetSlotDyes](#m-getslotdyes) · [SetSlotItem](#m-setslotitem) · [SetSlotVisible](#m-setslotvisible) · [SetSlotDyes](#m-setslotdyes) · [HasChanges](#m-haschanges) · [DiscardChanges](#m-discardchanges) · [SaveChanges](#m-savechanges) · [GetCostOfChanges](#m-getcostofchanges)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with Costume by name or because one of its functions fires them in the client binary.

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

<a id="fn-is"></a>
### is

`Costume.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getid"></a>
### GetId

`Costume:GetId()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getslotitem"></a>
### GetSlotItem

`Costume:GetSlotItem()`

*Docs flags:* Incomplete

*Used by shipped addons:* 8 call sites in 3 addons: [Costumes](../addons/Costumes.md) (6), [Character](../addons/Character.md) (1), [CharacterCustomization](../addons/CharacterCustomization.md) (1).

<a id="m-getslotitemicon"></a>
### GetSlotItemIcon

`Costume:GetSlotItemIcon()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isslotvisible"></a>
### IsSlotVisible

`Costume:IsSlotVisible()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 3 addons: [Costumes](../addons/Costumes.md) (3), [Character](../addons/Character.md) (1), [CharacterCustomization](../addons/CharacterCustomization.md) (1).

<a id="m-getslotdyes"></a>
### GetSlotDyes

`Costume:GetSlotDyes()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [Costumes](../addons/Costumes.md) (2), [Character](../addons/Character.md) (1).

<a id="m-setslotitem"></a>
### SetSlotItem

`Costume:SetSlotItem()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Costumes](../addons/Costumes.md) (3).

<a id="m-setslotvisible"></a>
### SetSlotVisible

`Costume:SetSlotVisible()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Costumes](../addons/Costumes.md) (1).

<a id="m-setslotdyes"></a>
### SetSlotDyes

`Costume:SetSlotDyes()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Costumes](../addons/Costumes.md) (1).

<a id="m-haschanges"></a>
### HasChanges

`Costume:HasChanges()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [Costumes](../addons/Costumes.md) (4).

<a id="m-discardchanges"></a>
### DiscardChanges

`Costume:DiscardChanges()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Costumes](../addons/Costumes.md) (1).

<a id="m-savechanges"></a>
### SaveChanges

`Costume:SaveChanges()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcostofchanges"></a>
### GetCostOfChanges

`Costume:GetCostOfChanges()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Costumes](../addons/Costumes.md) (2).
