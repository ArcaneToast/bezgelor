# CharacterTitle

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `title`

These are the titles that the character can set for themselves. These do not include guild tags.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 10 | 8 | 0 | 0 | 9 | 1 |

## Functions

[is](#fn-is) · [GetAvailableTitles](#fn-getavailabletitles) · [SetTitle](#fn-settitle) · [CanUseTitle](#fn-canusetitle) · [IsActiveTitle](#fn-isactivetitle) · [AttachWindowToScene](#fn-attachwindowtoscene) · [CloseGacha](#fn-closegacha) · [OpenInventory](#fn-openinventory) · [OpenLinkToStore](#fn-openlinktostore) · [String_GetWeaselString](#fn-string-getweaselstring)

## Methods

[GetCategory](#m-getcategory) · [GetForUnit](#m-getforunit) · [GetSpell](#m-getspell) · [GetLifetime](#m-getlifetime) · [CannotRemove](#m-cannotremove) · [GetTitle](#m-gettitle) · [__eq](#m-eq) · [__gc](#m-gc)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with CharacterTitle by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [AbilityAMPs_ToggleDirtyBit](../events/A.md#ev-abilityamps-toggledirtybit) | *(not in the client docs)* | addon (Lua generic event) |  |
| [AbilityBookChange](../events/A.md#ev-abilitybookchange) | Fires when a change is made to the Action Set Builder. | traced (direct) | ServerActionSetClearCache, ServerAbilityPoints, ServerSpellUpdate … |
| [AbilitySelected](../events/A.md#ev-abilityselected) |  | unknown |  |
| [AbilityWindowHasBeenToggled](../events/A.md#ev-abilitywindowhasbeentoggled) | *(not in the client docs)* | addon (Lua generic event) |  |
| [AlertTitle](../events/A.md#ev-alerttitle) | *(not in the client docs)* | client-internal |  |
| [DatachronPanel_PlayerPathShow](../events/D.md#ev-datachronpanel-playerpathshow) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Datachron_LoadPathExplorerContent](../events/D.md#ev-datachron-loadpathexplorercontent) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Datachron_LoadPathScientistContent](../events/D.md#ev-datachron-loadpathscientistcontent) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Datachron_LoadPathSettlerContent](../events/D.md#ev-datachron-loadpathsettlercontent) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Datachron_LoadPathSoldierContent](../events/D.md#ev-datachron-loadpathsoldiercontent) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Datachron_TogglePathContent](../events/D.md#ev-datachron-togglepathcontent) | *(not in the client docs)* | addon (Lua generic event) |  |
| [FlightPathUpdate](../events/F.md#ev-flightpathupdate) | Fires whenever the player learns a new flight path, a settler builds a flight path improvement, or a settler built flight path expires. | traced (direct) | ServerFlightPathUpdate |
| [LevelUpUnlock_AbilityTier2](../events/L.md#ev-levelupunlock-abilitytier2) | *(not in the client docs)* | unknown |  |
| [LevelUpUnlock_AbilityTier3](../events/L.md#ev-levelupunlock-abilitytier3) | *(not in the client docs)* | unknown |  |
| [LevelUpUnlock_AbilityTier4](../events/L.md#ev-levelupunlock-abilitytier4) | *(not in the client docs)* | unknown |  |
| [LevelUpUnlock_AbilityTier5](../events/L.md#ev-levelupunlock-abilitytier5) | *(not in the client docs)* | unknown |  |
| [LevelUpUnlock_AbilityTier6](../events/L.md#ev-levelupunlock-abilitytier6) | *(not in the client docs)* | unknown |  |
| [LevelUpUnlock_AbilityTier7](../events/L.md#ev-levelupunlock-abilitytier7) | *(not in the client docs)* | unknown |  |
| [LevelUpUnlock_AbilityTier8](../events/L.md#ev-levelupunlock-abilitytier8) | *(not in the client docs)* | unknown |  |
| [LevelUpUnlock_Class_Ability](../events/L.md#ev-levelupunlock-class-ability) | *(not in the client docs)* | unknown |  |
| [LevelUpUnlock_Path_Item](../events/L.md#ev-levelupunlock-path-item) | *(not in the client docs)* | unknown |  |
| [LevelUpUnlock_Path_Title](../events/L.md#ev-levelupunlock-path-title) | *(not in the client docs)* | unknown |  |
| [PL_TogglePlayerPath](../events/P.md#ev-pl-toggleplayerpath) | *(not in the client docs)* | addon (Lua generic event) |  |
| [PathAbilityUpdated](../events/P.md#ev-pathabilityupdated) | *(not in the client docs)* | addon (Lua generic event) |  |
| [PathChangeResult](../events/P.md#ev-pathchangeresult) | *(not in the client docs)* | traced (direct) | ServerPathChangeResult |
| [PathLevelUp](../events/P.md#ev-pathlevelup) | Fires whenever the player gains a path level. | traced (direct) | ServerPathUpdateXP |
| [PathUnlockResult](../events/P.md#ev-pathunlockresult) | *(not in the client docs)* | inferred from naming | (inferred) ServerPathUnlockResult |
| [PlayerPathAdd](../events/P.md#ev-playerpathadd) |  | traced (indirect) | ServerPathMissionActivate |
| [PlayerPathExplorerPlaceBeacon](../events/P.md#ev-playerpathexplorerplacebeacon) |  | unknown |  |
| [PlayerPathExplorerPowerMapEntered](../events/P.md#ev-playerpathexplorerpowermapentered) | Fires whenever the player enters an area where a Tracking mission can be started | traced (direct) | ServerPathExplorerPowerMapEntered |
| [PlayerPathExplorerPowerMapExited](../events/P.md#ev-playerpathexplorerpowermapexited) | Fires whenever the player leaves a location where a power map mission can be started. | traced (direct) | ServerPathExplorerPowerMapExited |
| [PlayerPathExplorerPowerMapFailed](../events/P.md#ev-playerpathexplorerpowermapfailed) | Fires whenever the player fails a Tracking mission. | traced (direct) | ServerPathExplorerPowerMapFailed |
| [PlayerPathExplorerPowerMapStarted](../events/P.md#ev-playerpathexplorerpowermapstarted) | Fires whenever the player successfully starts a Tracking mission. | traced (direct) | ServerPathExplorerPowerMapStarted |
| [PlayerPathExplorerPowerMapWaiting](../events/P.md#ev-playerpathexplorerpowermapwaiting) | Fires when the unit that is being tracked in a Tracking mission reaches its destination before the player. | traced (direct) | ServerPathExplorerPowerMapWaiting |
| [PlayerPathExplorerScavengerHuntStarted](../events/P.md#ev-playerpathexplorerscavengerhuntstarted) | Fires whenever the player interacts with the NPC that starts a Scavenger Hunt mission. | unknown |  |
| [PlayerPathExplorerZoneChange](../events/P.md#ev-playerpathexplorerzonechange) |  | unknown |  |
| [PlayerPathMissionActivate](../events/P.md#ev-playerpathmissionactivate) |  | inferred from naming | (inferred) ServerPathMissionActivate |
| [PlayerPathMissionAdvanced](../events/P.md#ev-playerpathmissionadvanced) | Fires whenever progress is made on a multi-step path mission. | traced (direct) | ServerPathMissionAdvanced |
| [PlayerPathMissionComplete](../events/P.md#ev-playerpathmissioncomplete) | Fires whenever the player completes a path mission. | client-internal |  |
| [PlayerPathMissionCompleteSound](../events/P.md#ev-playerpathmissioncompletesound) |  | traced (indirect) | ServerPathMissionUpdate |
| [PlayerPathMissionDeactivate](../events/P.md#ev-playerpathmissiondeactivate) |  | unknown |  |
| [PlayerPathMissionUnlocked](../events/P.md#ev-playerpathmissionunlocked) | Fires whenever the player unlocks a new path mission. If multiple missions are unlocked at once, an event will be fired for each of them. | traced (direct) | ServerPathMissionActivate |
| [PlayerPathMissionUnlockedSound](../events/P.md#ev-playerpathmissionunlockedsound) | Fires whenever a path mission is unlocked. | traced (direct) | ServerPathMissionActivate |
| [PlayerPathMissionUpdate](../events/P.md#ev-playerpathmissionupdate) | Fires whenever a path mission is unlocked, advanced, completed, or failed. | traced (direct) | ServerQuestSpellShortcut, ServerPathSoldierHoldoutEnd, ServerPathMissionActivate … |
| [PlayerPathRefresh](../events/P.md#ev-playerpathrefresh) | Fires whenever the player needs to redraw their path information, such as on reloadui or changing zones. | traced (direct) | ServerPathRefresh, ServerPathSetCurrentEpisode, ServerChangeWorld … |
| [PlayerPathRewardAvailable](../events/P.md#ev-playerpathrewardavailable) | Fires whenever the player completes all of the path missions in an episode. | traced (indirect) | ServerPathMissionUpdate |
| [PlayerPathScientistScanBotCooldown](../events/P.md#ev-playerpathscientistscanbotcooldown) | Fires when the player's ability to summon their scanbot is on cooldown, such as after the player despawns their scanbot or their scanbot is… | traced (direct) | ServerPathScientistScanbotState |
| [PlayerPathScientistScanBotDeployed](../events/P.md#ev-playerpathscientistscanbotdeployed) | Fires whenever the player summons their scanbot. | traced (direct) | ServerPathScientistScanbotState |
| [PlayerPathScientistScanBotDespawned](../events/P.md#ev-playerpathscientistscanbotdespawned) | Fires whenever the player manually despawns their scanbot or their scanbot runs out of HP. | traced (direct) | ServerPathScientistScanbotState |
| [PlayerPathScientistScanData](../events/P.md#ev-playerpathscientistscandata) |  | client-internal |  |
| [PlayerPathScientistScanEnd](../events/P.md#ev-playerpathscientistscanend) |  | unknown |  |
| [PlayerPathScientistScanStart](../events/P.md#ev-playerpathscientistscanstart) |  | unknown |  |
| [PlayerPathShow](../events/P.md#ev-playerpathshow) |  | client-internal |  |
| [PlayerPathShow_NoHide](../events/P.md#ev-playerpathshow-nohide) | *(not in the client docs)* | addon (Lua generic event) |  |
| [PlayerPathSoldierNewWhackAMoleBurrows](../events/P.md#ev-playerpathsoldiernewwhackamoleburrows) |  | traced (direct) | ServerPathSoliderWhackAMoleBurrows |
| [PlayerPathUpdate](../events/P.md#ev-playerpathupdate) |  | unknown |  |
| [PlayerPath_EpisodeRewardsLootedLog](../events/P.md#ev-playerpath-episoderewardslootedlog) | *(not in the client docs)* | addon (Lua generic event) |  |
| [PlayerPath_NotificationSent](../events/P.md#ev-playerpath-notificationsent) | *(not in the client docs)* | addon (Lua generic event) |  |
| [PlayerTitleChange](../events/P.md#ev-playertitlechange) | Fires whenever the player changes their title. This only fires to the current player. Other players should handle the UnitTitleChange event. | traced (direct) | ServerTitleSet, Msg_0x939 |
| [PlayerTitleUpdate](../events/P.md#ev-playertitleupdate) | Fires whenever the player gains a new title. | traced (direct) | ServerTitles |
| [PopupText_ShowPathAlert](../events/P.md#ev-popuptext-showpathalert) | *(not in the client docs)* | addon (Lua generic event) |  |
| [PrimalMatrixUpdated](../events/P.md#ev-primalmatrixupdated) | *(not in the client docs)* | traced (direct) | Msg_0x6DF |
| [ServiceTokenClosed_PlayerPath](../events/S.md#ev-servicetokenclosed-playerpath) | *(not in the client docs)* | unknown |  |
| [SetPlayerPath](../events/S.md#ev-setplayerpath) | Fires whenever the player's path changes. This should only be fired when the character is initially created. | traced (direct) | ServerPathInitialise |
| [ShowInventory](../events/S.md#ev-showinventory) | Fires in response to the ShowInventory() function. | client-internal |  |
| [TogglePrimalMatrix](../events/T.md#ev-toggleprimalmatrix) | *(not in the client docs)* | client-internal |  |
| [ToggleShowPathMissions](../events/T.md#ev-toggleshowpathmissions) | *(not in the client docs)* | unknown |  |
| [ToggleShowPathOptions](../events/T.md#ev-toggleshowpathoptions) | *(not in the client docs)* | unknown |  |
| [UnitTitleChanged](../events/U.md#ev-unittitlechanged) | Fires whenever a nearby unit changes their title. | traced (direct) | ServerTitleSet, Msg_0x939 |
| [UpdatePathXp](../events/U.md#ev-updatepathxp) | Fires whenever the player gains Path XP. | traced (direct) | ServerPathUpdateXP |

## Function reference

<a id="fn-is"></a>
### is

`CharacterTitle.is(oVariable) → Boolean`

Determines whether a variable is a CharacterTitle or not.

| Parameter | Type | Description |
|---|---|---|
| `oVariable` | Variable | The variable that the function will check. |

**Returns** *Boolean* — Whether the variable is a CharacterTitle or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getavailabletitles"></a>
### GetAvailableTitles

`CharacterTitle.GetAvailableTitles() → CharacterTitle[]`

*Docs flags:* NotStandard

Gets a list of all of the titles that the player has unlocked.

**Returns** *CharacterTitle[]* — An array of all of the titles that the player has unlocked.

*Developer note (from the docs):* Not using LuaTables in code.

*Used by shipped addons:* 2 call sites in 1 addon: [Character](../addons/Character.md) (2).

<a id="fn-settitle"></a>
### SetTitle

`CharacterTitle.SetTitle(titleActivated)`

Sends a request to the server to make a CharacterTitle the active title.

| Parameter | Type | Description |
|---|---|---|
| `titleActivated` | CharacterTitle | The title that the function will make active. |

*Client binary trace:* sends `ClientTitleSet` (0x78E).

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="fn-canusetitle"></a>
### CanUseTitle

`CharacterTitle.CanUseTitle() → Boolean`

Determines whether or not the player can use the specified title.

**Returns** *Boolean* — Whether the player can use the title or not.

*Used by shipped addons:* 2 call sites in 1 addon: [Character](../addons/Character.md) (2).

<a id="fn-isactivetitle"></a>
### IsActiveTitle

`CharacterTitle.IsActiveTitle(titleChecked) → Boolean`

Checks whether the a title is the one that the player has set as the active title.

| Parameter | Type | Description |
|---|---|---|
| `titleChecked` | CharacterTitle | The function will check if this title is currently active. |

**Returns** *Boolean* — Whether the CharacterTitle is the active title.

*Used by shipped addons:* 2 call sites in 1 addon: [Character](../addons/Character.md) (2).

<a id="fn-attachwindowtoscene"></a>
### AttachWindowToScene

`CharacterTitle.AttachWindowToScene()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-closegacha"></a>
### CloseGacha

`CharacterTitle.CloseGacha()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-openinventory"></a>
### OpenInventory

`CharacterTitle.OpenInventory()`

*Docs flags:* Undocumented

*Client binary trace:* fires [ShowInventory](../events/S.md#ev-showinventory).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-openlinktostore"></a>
### OpenLinkToStore

`CharacterTitle.OpenLinkToStore()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-string-getweaselstring"></a>
### String_GetWeaselString

`CharacterTitle.String_GetWeaselString()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getcategory"></a>
### GetCategory

`CharacterTitle:GetCategory() → String`

Gets the category that the CharacterTitle falls under.

**Returns** *String* — The CharacterTitle's category.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getforunit"></a>
### GetForUnit

`CharacterTitle:GetForUnit(unitChecked) → String`

Checks what a unit's name would look like with the CharacterTitle.

| Parameter | Type | Description |
|---|---|---|
| `unitChecked` | Unit | The function will add the CharacterTitle to this unit's name. |

**Returns** *String* — The unit's name, if the CharacterTitle was applyed to it.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getspell"></a>
### GetSpell

`CharacterTitle:GetSpell() → Spell`

Gets the spell that is granted to the player while the title is active.

**Returns** *Spell* — The spell that is granted to the player while the title is active.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getlifetime"></a>
### GetLifetime

`CharacterTitle:GetLifetime() → Integer`

*Docs flags:* NotStandard

Gets the amount of time, in milliseconds, that the title will be active before it is removed from the player.

**Returns** *Integer* — How long the title will remain active, in milliseconds.

*Developer note (from the docs):* Why is this in milliseconds? Is this a thing?

*Used by shipped addons:* not called by any shipped addon.

<a id="m-cannotremove"></a>
### CannotRemove

`CharacterTitle:CannotRemove() → Boolean`

Determines whether the player is able to remove this CharacterTitle.

**Returns** *Boolean* — Whether the player is able to remove this CharacterTitle or not

*Remarks:* This will very very rarely be true.

*Developer note (from the docs):* There are currently no non-testing titles with this flag. Is it still something that can be set?

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettitle"></a>
### GetTitle

`CharacterTitle:GetTitle() → String`

Gets the string that is added to the player's name while the title is active.

**Returns** *String* — The string that is added to the player's name when the title is active.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`CharacterTitle:__eq(titleComparison) → Boolean`

*Docs flags:* Deprecated

Compares a CharacterTitle to the one that called this function to make sure that they are equal.

| Parameter | Type | Description |
|---|---|---|
| `titleComparison` | CharacterTitle | The function will compare this CharacterTitle to the one that the function was called from. |

**Returns** *Boolean* — Whether the CharacterTitles were the same or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`CharacterTitle:__gc()`

*Docs flags:* Deprecated

CharacterTitle's garbage collection function. This will delete the CharacterTitle from memory.

*Used by shipped addons:* not called by any shipped addon.

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for CharacterTitle or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`AttachWindowToScene`](#fn-attachwindowtoscene), [`CloseGacha`](#fn-closegacha), [`OpenInventory`](#fn-openinventory), [`OpenLinkToStore`](#fn-openlinktostore), [`String_GetWeaselString`](#fn-string-getweaselstring)
