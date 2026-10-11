# PlayerPathLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 34 | 0 | 9 | 0 | 108 | 20 |

## Functions

[GetPathLevel](#fn-getpathlevel) · [GetPathXP](#fn-getpathxp) · [GetPathXPAtLevel](#fn-getpathxpatlevel) · [GetPathXPForLevel](#fn-getpathxpforlevel) · [GetPathXPForNextLevel](#fn-getpathxpfornextlevel) · [GetPathLevelData](#fn-getpathleveldata) · [GetPathEpisodeForZone](#fn-getpathepisodeforzone) · [GetEpisodes](#fn-getepisodes) · [GetCurrentEpisode](#fn-getcurrentepisode) · [GetSettlerHubValues](#fn-getsettlerhubvalues) · [GetPlayerPathType](#fn-getplayerpathtype) · [ExplorerShowHint](#fn-explorershowhint) · [CanExplorerShowHint](#fn-canexplorershowhint) · [ScientistToggleScanBot](#fn-scientisttogglescanbot) · [ScientistHasScanBot](#fn-scientisthasscanbot) · [ScientistAllGetScanBotProfiles](#fn-scientistallgetscanbotprofiles) · [ScientistGetScanBotProfile](#fn-scientistgetscanbotprofile) · [ScientistSetScanBotProfile](#fn-scientistsetscanbotprofile) · [ScientistGetScanBotUnit](#fn-scientistgetscanbotunit) · [PathAction](#fn-pathaction) · [ExplorerApplyRelicSpell](#fn-explorerapplyrelicspell) · [GetCurrentSettlerHubMission](#fn-getcurrentsettlerhubmission) · [GetCurrentSettlerInfrastructure](#fn-getcurrentsettlerinfrastructure) · [GetInfrastructureStatusForMission](#fn-getinfrastructurestatusformission) · [PathAction2](#fn-pathaction2) · [SetScannerName](#fn-setscannername) · [GetScannerName](#fn-getscannername) · [GetPathLevelCap](#fn-getpathlevelcap) · [GetUnlockedPathLevelCap](#fn-getunlockedpathlevelcap) · [GetPathChangeCooldown](#fn-getpathchangecooldown) · [GetPathChangeCooldownBypassCost](#fn-getpathchangecooldownbypasscost) · [GetPathStatuses](#fn-getpathstatuses) · [GetPathUnlockCost](#fn-getpathunlockcost) · [IsPathUnlocked](#fn-ispathunlocked)

## Events fired by this library

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [PlayerPathMissionActivate](../events/P.md#ev-playerpathmissionactivate) |  | inferred from naming | (inferred) ServerPathMissionActivate |
| [PlayerPathMissionDeactivate](../events/P.md#ev-playerpathmissiondeactivate) |  | unknown |  |
| [PlayerPathUpdate](../events/P.md#ev-playerpathupdate) |  | unknown |  |
| [PlayerPathShow](../events/P.md#ev-playerpathshow) |  | client-internal |  |
| [PlayerPathExplorerZoneChange](../events/P.md#ev-playerpathexplorerzonechange) |  | unknown |  |
| [PlayerPathExplorerPlaceBeacon](../events/P.md#ev-playerpathexplorerplacebeacon) |  | unknown |  |
| [PlayerPathScientistScanStart](../events/P.md#ev-playerpathscientistscanstart) |  | unknown |  |
| [PlayerPathScientistScanData](../events/P.md#ev-playerpathscientistscandata) |  | client-internal |  |
| [PlayerPathScientistScanEnd](../events/P.md#ev-playerpathscientistscanend) |  | unknown |  |

## Related global events

The client documents most events in a single global namespace. These are associated with PlayerPathLib by name or because one of its functions fires them in the client binary.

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
| [PlayerPathExplorerPowerMapEntered](../events/P.md#ev-playerpathexplorerpowermapentered) | Fires whenever the player enters an area where a Tracking mission can be started | traced (direct) | ServerPathExplorerPowerMapEntered |
| [PlayerPathExplorerPowerMapExited](../events/P.md#ev-playerpathexplorerpowermapexited) | Fires whenever the player leaves a location where a power map mission can be started. | traced (direct) | ServerPathExplorerPowerMapExited |
| [PlayerPathExplorerPowerMapFailed](../events/P.md#ev-playerpathexplorerpowermapfailed) | Fires whenever the player fails a Tracking mission. | traced (direct) | ServerPathExplorerPowerMapFailed |
| [PlayerPathExplorerPowerMapStarted](../events/P.md#ev-playerpathexplorerpowermapstarted) | Fires whenever the player successfully starts a Tracking mission. | traced (direct) | ServerPathExplorerPowerMapStarted |
| [PlayerPathExplorerPowerMapWaiting](../events/P.md#ev-playerpathexplorerpowermapwaiting) | Fires when the unit that is being tracked in a Tracking mission reaches its destination before the player. | traced (direct) | ServerPathExplorerPowerMapWaiting |
| [PlayerPathExplorerScavengerHuntStarted](../events/P.md#ev-playerpathexplorerscavengerhuntstarted) | Fires whenever the player interacts with the NPC that starts a Scavenger Hunt mission. | unknown |  |
| [PlayerPathMissionAdvanced](../events/P.md#ev-playerpathmissionadvanced) | Fires whenever progress is made on a multi-step path mission. | traced (direct) | ServerPathMissionAdvanced |
| [PlayerPathMissionComplete](../events/P.md#ev-playerpathmissioncomplete) | Fires whenever the player completes a path mission. | client-internal |  |
| [PlayerPathMissionCompleteSound](../events/P.md#ev-playerpathmissioncompletesound) |  | traced (indirect) | ServerPathMissionUpdate |
| [PlayerPathMissionUnlocked](../events/P.md#ev-playerpathmissionunlocked) | Fires whenever the player unlocks a new path mission. If multiple missions are unlocked at once, an event will be fired for each of them. | traced (direct) | ServerPathMissionActivate |
| [PlayerPathMissionUnlockedSound](../events/P.md#ev-playerpathmissionunlockedsound) | Fires whenever a path mission is unlocked. | traced (direct) | ServerPathMissionActivate |
| [PlayerPathMissionUpdate](../events/P.md#ev-playerpathmissionupdate) | Fires whenever a path mission is unlocked, advanced, completed, or failed. | traced (direct) | ServerQuestSpellShortcut, ServerPathSoldierHoldoutEnd, ServerPathMissionActivate … |
| [PlayerPathRefresh](../events/P.md#ev-playerpathrefresh) | Fires whenever the player needs to redraw their path information, such as on reloadui or changing zones. | traced (direct) | ServerPathRefresh, ServerPathSetCurrentEpisode, ServerChangeWorld … |
| [PlayerPathRewardAvailable](../events/P.md#ev-playerpathrewardavailable) | Fires whenever the player completes all of the path missions in an episode. | traced (indirect) | ServerPathMissionUpdate |
| [PlayerPathScientistScanBotCooldown](../events/P.md#ev-playerpathscientistscanbotcooldown) | Fires when the player's ability to summon their scanbot is on cooldown, such as after the player despawns their scanbot or their scanbot is… | traced (direct) | ServerPathScientistScanbotState |
| [PlayerPathScientistScanBotDeployed](../events/P.md#ev-playerpathscientistscanbotdeployed) | Fires whenever the player summons their scanbot. | traced (direct) | ServerPathScientistScanbotState |
| [PlayerPathScientistScanBotDespawned](../events/P.md#ev-playerpathscientistscanbotdespawned) | Fires whenever the player manually despawns their scanbot or their scanbot runs out of HP. | traced (direct) | ServerPathScientistScanbotState |
| [PlayerPathShow_NoHide](../events/P.md#ev-playerpathshow-nohide) | *(not in the client docs)* | addon (Lua generic event) |  |
| [PlayerPathSoldierNewWhackAMoleBurrows](../events/P.md#ev-playerpathsoldiernewwhackamoleburrows) |  | traced (direct) | ServerPathSoliderWhackAMoleBurrows |
| [PlayerPath_EpisodeRewardsLootedLog](../events/P.md#ev-playerpath-episoderewardslootedlog) | *(not in the client docs)* | addon (Lua generic event) |  |
| [PlayerPath_NotificationSent](../events/P.md#ev-playerpath-notificationsent) | *(not in the client docs)* | addon (Lua generic event) |  |
| [PlayerTitleChange](../events/P.md#ev-playertitlechange) | Fires whenever the player changes their title. This only fires to the current player. Other players should handle the UnitTitleChange event. | traced (direct) | ServerTitleSet, Msg_0x939 |
| [PlayerTitleUpdate](../events/P.md#ev-playertitleupdate) | Fires whenever the player gains a new title. | traced (direct) | ServerTitles |
| [PopupText_ShowPathAlert](../events/P.md#ev-popuptext-showpathalert) | *(not in the client docs)* | addon (Lua generic event) |  |
| [PrimalMatrixUpdated](../events/P.md#ev-primalmatrixupdated) | *(not in the client docs)* | traced (direct) | Msg_0x6DF |
| [ServiceTokenClosed_PlayerPath](../events/S.md#ev-servicetokenclosed-playerpath) | *(not in the client docs)* | unknown |  |
| [SetPlayerPath](../events/S.md#ev-setplayerpath) | Fires whenever the player's path changes. This should only be fired when the character is initially created. | traced (direct) | ServerPathInitialise |
| [TogglePrimalMatrix](../events/T.md#ev-toggleprimalmatrix) | *(not in the client docs)* | client-internal |  |
| [ToggleShowPathMissions](../events/T.md#ev-toggleshowpathmissions) | *(not in the client docs)* | unknown |  |
| [ToggleShowPathOptions](../events/T.md#ev-toggleshowpathoptions) | *(not in the client docs)* | unknown |  |
| [UnitTitleChanged](../events/U.md#ev-unittitlechanged) | Fires whenever a nearby unit changes their title. | traced (direct) | ServerTitleSet, Msg_0x939 |
| [UpdatePathXp](../events/U.md#ev-updatepathxp) | Fires whenever the player gains Path XP. | traced (direct) | ServerPathUpdateXP |

## Function reference

<a id="fn-getpathlevel"></a>
### GetPathLevel

`PlayerPathLib.GetPathLevel()`

*Docs flags:* Incomplete

Returns the character's current path level

*Used by shipped addons:* 6 call sites in 4 addons: [LevelUpUnlocks](../addons/LevelUpUnlocks.md) (2), [XPBar](../addons/XPBar.md) (2), [Character](../addons/Character.md) (1), [PlayerPath](../addons/PlayerPath.md) (1).

<a id="fn-getpathxp"></a>
### GetPathXP

`PlayerPathLib.GetPathXP()`

*Docs flags:* Incomplete

Returns the total path XP that the player has earned

*Used by shipped addons:* 3 call sites in 2 addons: [XPBar](../addons/XPBar.md) (2), [PlayerPath](../addons/PlayerPath.md) (1).

<a id="fn-getpathxpatlevel"></a>
### GetPathXPAtLevel

`PlayerPathLib.GetPathXPAtLevel()`

*Docs flags:* Incomplete

Returns the amount of path XP needed to reach a given path level

*Used by shipped addons:* 6 call sites in 2 addons: [XPBar](../addons/XPBar.md) (4), [PlayerPath](../addons/PlayerPath.md) (2).

<a id="fn-getpathxpforlevel"></a>
### GetPathXPForLevel

`PlayerPathLib.GetPathXPForLevel()`

*Docs flags:* Incomplete

Returns the amount of path XP the player has earned during the current path level

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getpathxpfornextlevel"></a>
### GetPathXPForNextLevel

`PlayerPathLib.GetPathXPForNextLevel()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the character's path xp for next level

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getpathleveldata"></a>
### GetPathLevelData

`PlayerPathLib.GetPathLevelData(nLevel)`

*Docs flags:* Incomplete

Does a lua_newtable with level, xp, and the rewards specified at nLevel, or nil if null.

| Parameter | Type | Description |
|---|---|---|
| `nLevel` | Integer |  |

*Remarks:* a remark!

*Developer note (from the docs):* note!

*Used by shipped addons:* 1 call site in 1 addon: [PlayerPath](../addons/PlayerPath.md) (1).

<a id="fn-getpathepisodeforzone"></a>
### GetPathEpisodeForZone

`PlayerPathLib.GetPathEpisodeForZone()`

*Docs flags:* Incomplete

Does a PushEpisodeInfo of the episode Id at the current zone.

*Used by shipped addons:* 1 call site in 1 addon: [PlayerPath](../addons/PlayerPath.md) (1).

<a id="fn-getepisodes"></a>
### GetEpisodes

`PlayerPathLib.GetEpisodes()`

*Docs flags:* Incomplete

Returns a table with all of the PathEpisodes where the player has unlocked at least one PathMission

*Used by shipped addons:* 3 call sites in 2 addons: [PathTracker](../addons/PathTracker.md) (2), [PlayerPath](../addons/PlayerPath.md) (1).

<a id="fn-getcurrentepisode"></a>
### GetCurrentEpisode

`PlayerPathLib.GetCurrentEpisode()`

*Docs flags:* Incomplete

Returns the PathEpisode that is currently active for the player

*Used by shipped addons:* 8 call sites in 6 addons: [PathTracker](../addons/PathTracker.md) (2), [ZoneMap](../addons/ZoneMap.md) (2), [Challenges](../addons/Challenges.md) (1), [MiniMap](../addons/MiniMap.md) (1), [PathSoldierContent](../addons/PathSoldierContent.md) (1), [PlayerPath](../addons/PlayerPath.md) (1).

<a id="fn-getsettlerhubvalues"></a>
### GetSettlerHubValues

`PlayerPathLib.GetSettlerHubValues()`

*Docs flags:* Incomplete

Does a lua_newtable with an index, name, value, and max of a settler's hub.

*Used by shipped addons:* 2 call sites in 2 addons: [BuildMap](../addons/BuildMap.md) (1), [PathSettlerContent](../addons/PathSettlerContent.md) (1).

<a id="fn-getplayerpathtype"></a>
### GetPlayerPathType

`PlayerPathLib.GetPlayerPathType()`

*Docs flags:* Incomplete

Does a lua_pushinteger of GetPathType, or nil if null.

*Used by shipped addons:* 28 call sites in 12 addons: [FloatText](../addons/FloatText.md) (8), [PathTracker](../addons/PathTracker.md) (7), [OptionsInterface](../addons/OptionsInterface.md) (2), [PlayerPath](../addons/PlayerPath.md) (2), [ZoneMap](../addons/ZoneMap.md) (2), [BuildMap](../addons/BuildMap.md) (1), [Nameplates](../addons/Nameplates.md) (1), [PathScientistContent](../addons/PathScientistContent.md) (1), [PubliceventTracker](../addons/PubliceventTracker.md) (1), [RewardIcons](../addons/RewardIcons.md) (1), [XPBar](../addons/XPBar.md) (1), [ZoneCompletion](../addons/ZoneCompletion.md) (1).

<a id="fn-explorershowhint"></a>
### ExplorerShowHint

`PlayerPathLib.ExplorerShowHint()`

*Docs flags:* Incomplete

Displays a hint for the passed path mission

*Used by shipped addons:* 2 call sites in 2 addons: [PathExplorerContent](../addons/PathExplorerContent.md) (1), [PathSettlerContent](../addons/PathSettlerContent.md) (1).

<a id="fn-canexplorershowhint"></a>
### CanExplorerShowHint

`PlayerPathLib.CanExplorerShowHint()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PathExplorerContent](../addons/PathExplorerContent.md) (1).

<a id="fn-scientisttogglescanbot"></a>
### ScientistToggleScanBot

`PlayerPathLib.ScientistToggleScanBot()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientPathScientistRequestScanbot` (0x180), `ClientPathScientistDismissScanbot` (0x0F0).

*Used by shipped addons:* 5 call sites in 2 addons: [PathScientistContent](../addons/PathScientistContent.md) (4), [PathTracker](../addons/PathTracker.md) (1).

<a id="fn-scientisthasscanbot"></a>
### ScientistHasScanBot

`PlayerPathLib.ScientistHasScanBot()`

*Docs flags:* Incomplete

*Used by shipped addons:* 7 call sites in 3 addons: [PathScientistContent](../addons/PathScientistContent.md) (3), [PathTracker](../addons/PathTracker.md) (3), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="fn-scientistallgetscanbotprofiles"></a>
### ScientistAllGetScanBotProfiles

`PlayerPathLib.ScientistAllGetScanBotProfiles()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PathScientistContent](../addons/PathScientistContent.md) (1).

<a id="fn-scientistgetscanbotprofile"></a>
### ScientistGetScanBotProfile

`PlayerPathLib.ScientistGetScanBotProfile()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 1 addon: [PathScientistContent](../addons/PathScientistContent.md) (5).

<a id="fn-scientistsetscanbotprofile"></a>
### ScientistSetScanBotProfile

`PlayerPathLib.ScientistSetScanBotProfile()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PathScientistContent](../addons/PathScientistContent.md) (1).

<a id="fn-scientistgetscanbotunit"></a>
### ScientistGetScanBotUnit

`PlayerPathLib.ScientistGetScanBotUnit()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [PathScientistContent](../addons/PathScientistContent.md) (1), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="fn-pathaction"></a>
### PathAction

`PlayerPathLib.PathAction()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientPathScientistRequestScanbot` (0x180), `ClientPathScientistDismissScanbot` (0x0F0); deeper shared call paths (3–4 calls, often conditional or unrelated side effects) also reach `ClientPathExplorerProgressReport` (0x0F3), `ClientPathExplorerPowerMapProgress` (0x0F9), `ClientPathScientistDismissScanbotPathAction` (0x15F).

*Used by shipped addons:* 8 call sites in 3 addons: [PathTracker](../addons/PathTracker.md) (4), [PathExplorerContent](../addons/PathExplorerContent.md) (3), [PathSettlerContent](../addons/PathSettlerContent.md) (1).

<a id="fn-explorerapplyrelicspell"></a>
### ExplorerApplyRelicSpell

`PlayerPathLib.ExplorerApplyRelicSpell()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcurrentsettlerhubmission"></a>
### GetCurrentSettlerHubMission

`PlayerPathLib.GetCurrentSettlerHubMission()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [BuildMap](../addons/BuildMap.md) (2).

<a id="fn-getcurrentsettlerinfrastructure"></a>
### GetCurrentSettlerInfrastructure

`PlayerPathLib.GetCurrentSettlerInfrastructure()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getinfrastructurestatusformission"></a>
### GetInfrastructureStatusForMission

`PlayerPathLib.GetInfrastructureStatusForMission()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [PathTracker](../addons/PathTracker.md) (2), [PathSettlerContent](../addons/PathSettlerContent.md) (1).

<a id="fn-pathaction2"></a>
### PathAction2

`PlayerPathLib.PathAction2()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientPathScientistRequestScanbot` (0x180), `ClientPathScientistDismissScanbot` (0x0F0).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setscannername"></a>
### SetScannerName

`PlayerPathLib.SetScannerName()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientPathScientistSetScannerName` (0x68C).

*Used by shipped addons:* 1 call site in 1 addon: [PathScientistContent](../addons/PathScientistContent.md) (1).

<a id="fn-getscannername"></a>
### GetScannerName

`PlayerPathLib.GetScannerName()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [PathScientistContent](../addons/PathScientistContent.md) (3).

<a id="fn-getpathlevelcap"></a>
### GetPathLevelCap

`PlayerPathLib.GetPathLevelCap()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getunlockedpathlevelcap"></a>
### GetUnlockedPathLevelCap

`PlayerPathLib.GetUnlockedPathLevelCap()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getpathchangecooldown"></a>
### GetPathChangeCooldown

`PlayerPathLib.GetPathChangeCooldown()`

*Docs flags:* Undocumented

*Used by shipped addons:* 3 call sites in 1 addon: [PlayerPath](../addons/PlayerPath.md) (3).

<a id="fn-getpathchangecooldownbypasscost"></a>
### GetPathChangeCooldownBypassCost

`PlayerPathLib.GetPathChangeCooldownBypassCost()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 1 addon: [PlayerPath](../addons/PlayerPath.md) (2).

<a id="fn-getpathstatuses"></a>
### GetPathStatuses

`PlayerPathLib.GetPathStatuses()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 1 addon: [PlayerPath](../addons/PlayerPath.md) (2).

<a id="fn-getpathunlockcost"></a>
### GetPathUnlockCost

`PlayerPathLib.GetPathUnlockCost()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [PlayerPath](../addons/PlayerPath.md) (1).

<a id="fn-ispathunlocked"></a>
### IsPathUnlocked

`PlayerPathLib.IsPathUnlocked()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [PlayerPath](../addons/PlayerPath.md) (1).

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-playerpathmissionactivate"></a>
### PlayerPathMissionActivate

- `nTableRef` *Lua Table* 

[Full entry →](../events/P.md#ev-playerpathmissionactivate)

<a id="ev-playerpathmissiondeactivate"></a>
### PlayerPathMissionDeactivate

- `missionId` *Integer* 

[Full entry →](../events/P.md#ev-playerpathmissiondeactivate)

<a id="ev-playerpathupdate"></a>
### PlayerPathUpdate


[Full entry →](../events/P.md#ev-playerpathupdate)

<a id="ev-playerpathshow"></a>
### PlayerPathShow


[Full entry →](../events/P.md#ev-playerpathshow)

<a id="ev-playerpathexplorerzonechange"></a>
### PlayerPathExplorerZoneChange

- `enter` *Boolean* 

[Full entry →](../events/P.md#ev-playerpathexplorerzonechange)

<a id="ev-playerpathexplorerplacebeacon"></a>
### PlayerPathExplorerPlaceBeacon

- `state` *Integer* 
- `complete` *Boolean* 

[Full entry →](../events/P.md#ev-playerpathexplorerplacebeacon)

<a id="ev-playerpathscientistscanstart"></a>
### PlayerPathScientistScanStart


[Full entry →](../events/P.md#ev-playerpathscientistscanstart)

<a id="ev-playerpathscientistscandata"></a>
### PlayerPathScientistScanData

- `nTableRef` *Lua Table* 

[Full entry →](../events/P.md#ev-playerpathscientistscandata)

<a id="ev-playerpathscientistscanend"></a>
### PlayerPathScientistScanEnd


[Full entry →](../events/P.md#ev-playerpathscientistscanend)

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for PlayerPathLib or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetPathChangeCooldown`](#fn-getpathchangecooldown), [`GetPathChangeCooldownBypassCost`](#fn-getpathchangecooldownbypasscost), [`GetPathStatuses`](#fn-getpathstatuses), [`GetPathUnlockCost`](#fn-getpathunlockcost), [`IsPathUnlocked`](#fn-ispathunlocked)

## Constants

`SettlerInfrastructureState_Building`, `PlayerPathType_Soldier`, `PlayerPathType_Settler`, `PlayerPathType_Scientist`, `PlayerPathType_Explorer`, `PathRewardType_Item`, `PathRewardType_Spell`, `PathRewardType_Title`, `PathRewardType_Quest`, `PathRewardType_ScanBot`, `SettlerInfrastructureState_Inactive`, `SettlerInfrastructureState_Built`
