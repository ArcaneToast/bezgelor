# AbilityBook

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

A library that contains a large number of functions that are centered around the Limited Action Set.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 25 | 0 | 0 | 4 | 58 | 8 |

## Functions

[GetAbilitiesList](#fn-getabilitieslist) · [ActivateSpell](#fn-activatespell) · [GetAbilityInfo](#fn-getabilityinfo) · [UpdateSpellTier](#fn-updatespelltier) · [ClearCachedLASUpdates](#fn-clearcachedlasupdates) · [IsLASChangeActive](#fn-islaschangeactive) · [GetTagsForSpell](#fn-gettagsforspell) · [GetSpellTierLevelRequirements](#fn-getspelltierlevelrequirements) · [SetCurrentSpec](#fn-setcurrentspec) · [NextSpec](#fn-nextspec) · [PrevSpec](#fn-prevspec) · [GetTotalPower](#fn-gettotalpower) · [GetAvailablePower](#fn-getavailablepower) · [GetEldanAugmentationData](#fn-geteldanaugmentationdata) · [CommitEldanAugmentationSpec](#fn-commiteldanaugmentationspec) · [ClearCachedEldanAugmentationSpec](#fn-clearcachedeldanaugmentationspec) · [UpdateEldanAugmentationSpec](#fn-updateeldanaugmentationspec) · [ValidateEldanAugmentationSpec](#fn-validateeldanaugmentationspec) · [GetCurrentSpec](#fn-getcurrentspec) · [GetNumUnlockedSpecs](#fn-getnumunlockedspecs) · [RespecEldanAugmentations](#fn-respeceldanaugmentations) · [GetEldanAugmentationRespecCost](#fn-geteldanaugmentationrespeccost) · [GetAvailableLockedInPower](#fn-getavailablelockedinpower) · [GetEldanAugmentationResetData](#fn-geteldanaugmentationresetdata) · [CheckSpellActivateRequirements](#fn-checkspellactivaterequirements)

## Related global events

The client documents most events in a single global namespace. These are associated with AbilityBook by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [AbilityAMPs_ToggleDirtyBit](../events/A.md#ev-abilityamps-toggledirtybit) | *(not in the client docs)* | addon (Lua generic event) |  |
| [AbilityBookChange](../events/A.md#ev-abilitybookchange) | Fires when a change is made to the Action Set Builder. | traced (direct) | ServerActionSetClearCache, ServerAbilityPoints, ServerSpellUpdate … |
| [AbilitySelected](../events/A.md#ev-abilityselected) |  | unknown |  |
| [AbilityWindowHasBeenToggled](../events/A.md#ev-abilitywindowhasbeentoggled) | *(not in the client docs)* | addon (Lua generic event) |  |
| [AlertTitle](../events/A.md#ev-alerttitle) | *(not in the client docs)* | client-internal |  |
| [CharacterEldanAugmentationsUpdated](../events/C.md#ev-charactereldanaugmentationsupdated) | Fires whenever the player selects an AMP or purchases an AMP reset. | traced (direct) | ServerAmpPowerUpdate, ServerAmpList, Msg_0x6DF |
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
| [SpecChanged](../events/S.md#ev-specchanged) | Fires whenever the player attempts to change their spec. This event is only seen by the player that triggers the event. | traced (direct) | ServerSpecChanged |
| [TogglePrimalMatrix](../events/T.md#ev-toggleprimalmatrix) | *(not in the client docs)* | client-internal |  |
| [ToggleShowPathMissions](../events/T.md#ev-toggleshowpathmissions) | *(not in the client docs)* | unknown |  |
| [ToggleShowPathOptions](../events/T.md#ev-toggleshowpathoptions) | *(not in the client docs)* | unknown |  |
| [UnitTitleChanged](../events/U.md#ev-unittitlechanged) | Fires whenever a nearby unit changes their title. | traced (direct) | ServerTitleSet, Msg_0x939 |
| [UpdatePathXp](../events/U.md#ev-updatepathxp) | Fires whenever the player gains Path XP. | traced (direct) | ServerPathUpdateXP |

## Function reference

<a id="fn-getabilitieslist"></a>
### GetAbilitiesList

`AbilityBook.GetAbilitiesList(eSpellType) → Table[]`

Returns a table with information on each of the character's abilities.

| Parameter | Type | Description |
|---|---|---|
| `eSpellType` | Spell.CodeEnumSpellTag | A number representing the spell's type. Non-Combat abilities have either the Mount, Misc, or Path tags. |

**Returns** *Table[]* — An array of tables that contain information on each spell that the player has access to.
  - `nId` *Integer* — The id number of the base spell.
  - `strName` *String* — The spell's name.
  - `nMaxTiers` *Integer* — The maximum number of tiers that the spell has.
  - `bIsActive` *Boolean* — Determines whether the ability is unlocked or not.
  - `nCurrentTier` *Integer* — The current tier set for the spell.
  - `strAbilityDescription` *String* — The description of the spell that is listed in the tooltip.
  - `strAbilityPerTierPointDescription` *String* — A listing of what is added to the spell after each tier upgrade. This does not include the Tier 4 and Tier 8 bonuses.
  - `tTiers` *Table[]* — An array of tables that contain information for each tier of the spell. The contents of this table differ depending on whether the spell is a combat or non-combat spell, or if the spell summons a mount.

*Used by shipped addons:* 13 call sites in 5 addons: [RecallFrame](../addons/RecallFrame.md) (4), [Abilities](../addons/Abilities.md) (3), [AbilityVendor](../addons/AbilityVendor.md) (3), [PathFrame](../addons/PathFrame.md) (2), [NonCombatSpellbook](../addons/NonCombatSpellbook.md) (1).

<a id="fn-activatespell"></a>
### ActivateSpell

`AbilityBook.ActivateSpell(idSpell, bActive) → Boolean`

Sets the spell's activated state. Spells are considered activated when they are able to be added to the player's limited action set.

| Parameter | Type | Description |
|---|---|---|
| `idSpell` | Integer | The id for the ability being activated |
| `bActive` | Boolean | Whether the spell should be made active or inactive. |

**Returns** *Boolean* — Returns a boolean stating whether or not the spell was successfully activated.

*Client binary trace:* sends `ClientAbilityBookActivateSpell` (0x17A).

*Used by shipped addons:* 1 call site in 1 addon: [AbilityVendor](../addons/AbilityVendor.md) (1).

<a id="fn-getabilityinfo"></a>
### GetAbilityInfo

`AbilityBook.GetAbilityInfo(idSpell, eSpellType) → Table`

Gives the UI information on a specific spell.

| Parameter | Type | Description |
|---|---|---|
| `idSpell` | Integer | The id number of the spell that is being queried. |
| `eSpellType` | Spell.CodeEnumSpellTag | The type of spell being queried. This should match up with the type of spell that was used in the first argument. |

**Returns** *Table* — A table that contains information on the spell
  - `nId` *Integer* — The id number of the base level of the spell.
  - `strName` *String* — The name of the spell.
  - `nMaxTiers` *Integer* — The maximum number of tiers allowed for the spell.
  - `bIsActive` *Boolean* — Whether the spell has been purchased or not.
  - `nCurrentTier` *Integer* — The tier that the spell is currently set to.
  - `strAbilityDescription` *String* — The description of the ability, as shown in the tooltip.
  - `strAbilityPerTierPointDescription` *String* — The description of the spell.
  - `tTiers` *Table[]* — Information on each tier of the spell.

*Used by shipped addons:* 5 call sites in 3 addons: [PrimalMatrix](../addons/PrimalMatrix.md) (3), [Abilities](../addons/Abilities.md) (1), [ToolTips](../addons/ToolTips.md) (1).

<a id="fn-updatespelltier"></a>
### UpdateSpellTier

`AbilityBook.UpdateSpellTier(idBaseSpell, nTier)`

*Docs flags:* NotStandard

Sets the spell to the specified tier in the cached copy of the Action Set. This is not the saved copy, so any changes that are not saved are not permenantly set.

| Parameter | Type | Description |
|---|---|---|
| `idBaseSpell` | Integer | The id number for the base spell. |
| `nTier` | Integer | The tier that the spell is being set to. |

*Developer note (from the docs):* Another one that returns false when it fails but nothing when it passes

*Used by shipped addons:* 4 call sites in 1 addon: [Abilities](../addons/Abilities.md) (4).

<a id="fn-clearcachedlasupdates"></a>
### ClearCachedLASUpdates

`AbilityBook.ClearCachedLASUpdates()`

Clears any unsaved changes to the player's limited action set.

*Used by shipped addons:* 2 call sites in 1 addon: [Abilities](../addons/Abilities.md) (2).

<a id="fn-islaschangeactive"></a>
### IsLASChangeActive

`AbilityBook.IsLASChangeActive() → Boolean`

Checks to make sure that the Change Spec ability is active.

**Returns** *Boolean* — Informs the UI whether the Limited Action Set can be chaged.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gettagsforspell"></a>
### GetTagsForSpell

`AbilityBook.GetTagsForSpell(idSpell) → String[]`

*Docs flags:* Incomplete

Gets the category that the spell belongs to.

| Parameter | Type | Description |
|---|---|---|
| `idSpell` | Integer | The id number for the spell that is being checked. |

**Returns** *String[]* — An array of strings that contain the names of the categories that the spell belongs to.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getspelltierlevelrequirements"></a>
### GetSpellTierLevelRequirements

`AbilityBook.GetSpellTierLevelRequirements() → Integer[]`

Gets the level requirememts for the player to learn each spell tier.

**Returns** *Integer[]* — The level the character has to be in order to unlock each tier of a spell. Index 1 is the base spell, while 2 is Tier 1, etc.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setcurrentspec"></a>
### SetCurrentSpec

`AbilityBook.SetCurrentSpec(nSpecNumber)`

*Docs flags:* NotStandard

Selects a specific Action Set for the player.

| Parameter | Type | Description |
|---|---|---|
| `nSpecNumber` | Integer | The Action Set that the player will switch to. |

*Developer note (from the docs):* We're returning false again when we don't return anything if it's successful...

*Client binary trace:* sends `ClientSetSpec` (0x174); fires [SpecChanged](../events/S.md#ev-specchanged).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-nextspec"></a>
### NextSpec

`AbilityBook.NextSpec()`

Cycles to the next Action Set available to the player. If the player is already at their latest action set, it cycles to the first Action Set.

*Developer note (from the docs):* This also has a case where it is returning false when it shouldnt.

*Client binary trace:* sends `ClientSetSpec` (0x174); fires [SpecChanged](../events/S.md#ev-specchanged).

*Used by shipped addons:* 1 call site in 1 addon: [Abilities](../addons/Abilities.md) (1).

<a id="fn-prevspec"></a>
### PrevSpec

`AbilityBook.PrevSpec()`

Cycles back to an earlier Action Set. If the player is already at their first Action Set, it cycles to the last one.

*Client binary trace:* sends `ClientSetSpec` (0x174); fires [SpecChanged](../events/S.md#ev-specchanged).

*Used by shipped addons:* 1 call site in 1 addon: [Abilities](../addons/Abilities.md) (1).

<a id="fn-gettotalpower"></a>
### GetTotalPower

`AbilityBook.GetTotalPower() → Integer`

Gets the total amount of AMP points availalble to the player.

**Returns** *Integer* — The total number of AMP points the player has.

*Used by shipped addons:* 4 call sites in 3 addons: [AbilityAMPs](../addons/AbilityAMPs.md) (2), [Abilities](../addons/Abilities.md) (1), [AbilityVendor](../addons/AbilityVendor.md) (1).

<a id="fn-getavailablepower"></a>
### GetAvailablePower

`AbilityBook.GetAvailablePower() → Integer`

Gets the amount of AMP power the player has left. This value accounts for any changes that have not been saved.

**Returns** *Integer* — The number of AMP points the player has not spent.

*Used by shipped addons:* 5 call sites in 3 addons: [Abilities](../addons/Abilities.md) (2), [AbilityAMPs](../addons/AbilityAMPs.md) (2), [AbilityVendor](../addons/AbilityVendor.md) (1).

<a id="fn-geteldanaugmentationdata"></a>
### GetEldanAugmentationData

`AbilityBook.GetEldanAugmentationData(nSpecIndex) → Table[]`

*Docs flags:* NotStandard

Gets information for each AMP for the player's class.

| Parameter | Type | Description |
|---|---|---|
| `nSpecIndex` | Integer | The index of the Action Set that the function should return the AMP data for. If this value is not valid, the function will return False. |

**Returns** *Table[]* — The information for each category and each AMP.
  - `tCategories` *Table[]* — The information for each category.
  - `tAugments` *Table[]* — The information for each AMP.

*Developer note (from the docs):* Why are we returning false in some cases?

*Used by shipped addons:* 1 call site in 1 addon: [AbilityAMPs](../addons/AbilityAMPs.md) (1).

<a id="fn-commiteldanaugmentationspec"></a>
### CommitEldanAugmentationSpec

`AbilityBook.CommitEldanAugmentationSpec()`

Submits the currently selected AMPs so they are saved to the player's current spec.

*Used by shipped addons:* 1 call site in 1 addon: [AbilityVendor](../addons/AbilityVendor.md) (1).

<a id="fn-clearcachedeldanaugmentationspec"></a>
### ClearCachedEldanAugmentationSpec

`AbilityBook.ClearCachedEldanAugmentationSpec()`

Removes any changes that were made to players AMPs but were not saved.

*Used by shipped addons:* 3 call sites in 2 addons: [Abilities](../addons/Abilities.md) (2), [AbilityAMPs](../addons/AbilityAMPs.md) (1).

<a id="fn-updateeldanaugmentationspec"></a>
### UpdateEldanAugmentationSpec

`AbilityBook.UpdateEldanAugmentationSpec(nSpecIdx, nActivatedAmps, tUnlockedAmps) → Boolean`

Saves the AMPs in the Action Set that the player has been working in.

| Parameter | Type | Description |
|---|---|---|
| `nSpecIdx` | Integer | The Action Set number that is being updated. |
| `nActivatedAmps` | Integer | The number of activated AMPs in the Action Set. |
| `tUnlockedAmps` | Table | A table with a list of activated AMP ids, indexed by those ids. |

**Returns** *Boolean* — Whether the operation was successful or not.

*Client binary trace:* fires [CharacterEldanAugmentationsUpdated](../events/C.md#ev-charactereldanaugmentationsupdated).

*Used by shipped addons:* 2 call sites in 2 addons: [AbilityAMPs](../addons/AbilityAMPs.md) (1), [AbilityVendor](../addons/AbilityVendor.md) (1).

<a id="fn-validateeldanaugmentationspec"></a>
### ValidateEldanAugmentationSpec

`AbilityBook.ValidateEldanAugmentationSpec(nSpecIdx, nUnlockedAmps, tUnlockedAMPIds) → ActionSetLib.CodeEnumLimitedActionSetResult`

*Docs flags:* Deprecated, NotStandard

Checks to make sure that the specified action set is valid and ready to be updated.

| Parameter | Type | Description |
|---|---|---|
| `nSpecIdx` | Integer | The Action Set that the function is trying to save. |
| `nUnlockedAmps` | Integer | The number of AMPS that the player has activated. |
| `tUnlockedAMPIds` | Table | A table that contains the id numbers of every AMP that the player has activated. |

**Returns** *ActionSetLib.CodeEnumLimitedActionSetResult* — The result of the operation

*Developer note (from the docs):* Failed operations are often returning false instead of enum values

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcurrentspec"></a>
### GetCurrentSpec

`AbilityBook.GetCurrentSpec() → Integer`

Gets the number of the Action Set that the player is currently using.

**Returns** *Integer* — The number of the Action Set that the player is currently using.

*Used by shipped addons:* 3 call sites in 3 addons: [Abilities](../addons/Abilities.md) (1), [AbilityAMPs](../addons/AbilityAMPs.md) (1), [AbilityVendor](../addons/AbilityVendor.md) (1).

<a id="fn-getnumunlockedspecs"></a>
### GetNumUnlockedSpecs

`AbilityBook.GetNumUnlockedSpecs() → Integer`

*Docs flags:* Incomplete

Gets the number of Action Sets the current player has unlocked.

**Returns** *Integer* — The number of Action Sets the player has unlocked.

*Used by shipped addons:* 1 call site in 1 addon: [Abilities](../addons/Abilities.md) (1).

<a id="fn-respeceldanaugmentations"></a>
### RespecEldanAugmentations

`AbilityBook.RespecEldanAugmentations() → Boolean`

Attempts to reset the player's AMPs for their current spec.

**Returns** *Boolean* — Whether the reset was successful or not.

*Client binary trace:* sends `ClientRespecAmps` (0x151); fires [CharacterEldanAugmentationsUpdated](../events/C.md#ev-charactereldanaugmentationsupdated).

*Used by shipped addons:* 4 call sites in 1 addon: [AbilityAMPs](../addons/AbilityAMPs.md) (4).

<a id="fn-geteldanaugmentationrespeccost"></a>
### GetEldanAugmentationRespecCost

`AbilityBook.GetEldanAugmentationRespecCost() → Integer`

Gets the cost to respec the character's AMPs, in copper.

**Returns** *Integer* — The number of credits required to reset the character's AMPs, in copper.

*Used by shipped addons:* 5 call sites in 1 addon: [AbilityAMPs](../addons/AbilityAMPs.md) (5).

<a id="fn-getavailablelockedinpower"></a>
### GetAvailableLockedInPower

`AbilityBook.GetAvailableLockedInPower() → Integer`

Gets the amount of unused AMP power the player has left in their current saved spec. This value does not account for any changes that the player has made that have not been saved.

**Returns** *Integer* — The amount of unused AMP power in the current spec.

*Used by shipped addons:* 1 call site in 1 addon: [AbilityAMPs](../addons/AbilityAMPs.md) (1).

<a id="fn-geteldanaugmentationresetdata"></a>
### GetEldanAugmentationResetData

`AbilityBook.GetEldanAugmentationResetData() → Table`

*Docs flags:* NotStandard

**Returns** *Table*
  - `nCount` *Integer* — The number of results possible when the player resets their AMPs.
  - `nSpecIndex` *Integer* — The spec that was affected most.
  - `eLimitedActionSetReslut` *Integer* — The result that the SpecIndex is tied to.

*Developer note (from the docs):* This is also returning false. Unsure how we get this to return anything but false and 0.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-checkspellactivaterequirements"></a>
### CheckSpellActivateRequirements

`AbilityBook.CheckSpellActivateRequirements()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [Abilities](../addons/Abilities.md) (1).

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for AbilityBook or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`CheckSpellActivateRequirements`](#fn-checkspellactivaterequirements)

## Enumerations

- **AbilityBook.CodeEnumSpecConstant** — This is a single value representing the maximum number of specs the player can have.: `MaxNumSpecs`
- **AbilityBook.CodeEnumSpecError** — Error messages that the player can receive when attempting to save their spec. Ok is the success case.: `Ok`, `InvalidIndex`, `NoChange`, `InCombat`, `InvalidPlayer`, `IndexLocked`, `PvPRestricted`, `InVoid`
- **AbilityBook.CodeEnumEldanAvailability** — This enum rempresents the AMP's current state. Unavailable - The player has not unlocked the AMP Inaccessible - The player has not unlocked that AMP's tier Inactivated - The player has not spent poin…: `Unavailable`, `Inaccessible`, `Inactivated`, `Activated`
- **AbilityBook.CodeEnumAMPRespecType**: `Full`, `Section`, `Single`
