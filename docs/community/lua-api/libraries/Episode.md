# Episode

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `epi`

Episodes are a set of quests that are linked by a storyline or area.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 2 | 22 | 0 | 0 | 55 | 9 |

## Functions

[is](#fn-is) · [GetColoredDifficulty](#fn-getcoloreddifficulty)

## Methods

[GetId](#m-getid) · [GetState](#m-getstate) · [GetTitle](#m-gettitle) · [GetDesc](#m-getdesc) · [GetSummary](#m-getsummary) · [GetConLevel](#m-getconlevel) · [IsTaskOnly](#m-istaskonly) · [GetZoneId](#m-getzoneid) · [GetZoneName](#m-getzonename) · [GetVisibleQuests](#m-getvisiblequests) · [GetTrackedQuests](#m-gettrackedquests) · [GetQuest](#m-getquest) · [GetProgress](#m-getprogress) · [GetCategories](#m-getcategories) · [GetAllQuests](#m-getallquests) · [IsWorldStory](#m-isworldstory) · [IsZoneStory](#m-iszonestory) · [IsRegionalStory](#m-isregionalstory) · [__gc](#m-gc) · [__eq](#m-eq) · [EpisodeState_Complete](#m-episodestate-complete) · [GetHub](#m-gethub)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with Episode by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [CloseDialog](../events/C.md#ev-closedialog) | *(not in the client docs)* | addon (Lua generic event) |  |
| [CommDisplayQuestText](../events/C.md#ev-commdisplayquesttext) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Communicator_ShowQuestMsg](../events/C.md#ev-communicator-showquestmsg) |  | client-internal |  |
| [Datachron_LoadQuestHoldoutContent](../events/D.md#ev-datachron-loadquestholdoutcontent) | *(not in the client docs)* | addon (Lua generic event) |  |
| [DialogClosing](../events/D.md#ev-dialogclosing) |  | unknown |  |
| [Dialog_Close](../events/D.md#ev-dialog-close) | Fires whenever the player picks a dialog option that should close the dialog window. | traced (direct) | ServerDialogEnd, ServerDialogStart, ServerUnitInUse |
| [Dialog_QuestShare](../events/D.md#ev-dialog-questshare) | Fires whenever a group member attempts to share a quest that the player does not have yet. | traced (direct) | ServerQuestShared |
| [Dialog_ResponseText](../events/D.md#ev-dialog-responsetext) | Fires whenever the player selects an option in the dialog text. | client-internal |  |
| [Dialog_ShowPvpFlagWarningChanged](../events/D.md#ev-dialog-showpvpflagwarningchanged) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Dialog_ShowState](../events/D.md#ev-dialog-showstate) | Updates and displays the Dialog's contents and responses based on the provided Ids. | client-internal |  |
| [Dialog_ViewIntro](../events/D.md#ev-dialog-viewintro) |  | unknown |  |
| [EpisodeStateChanged](../events/E.md#ev-episodestatechanged) | Fires whenever the episode becomes active or is completed. | client-internal |  |
| [ErrorDialogSetSelection](../events/E.md#ev-errordialogsetselection) |  | unknown |  |
| [GenericEvent_QuestLink](../events/G.md#ev-genericevent-questlink) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_QuestLog_TrackBtnClicked](../events/G.md#ev-genericevent-questlog-trackbtnclicked) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_QuestTrackerRenumbered](../events/G.md#ev-genericevent-questtrackerrenumbered) | *(not in the client docs)* | unknown |  |
| [GenericEvent_ShowQuestLog](../events/G.md#ev-genericevent-showquestlog) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Group_QuestList](../events/G.md#ev-group-questlist) |  | unknown |  |
| [HideFullDialog](../events/H.md#ev-hidefulldialog) | *(not in the client docs)* | addon (Lua generic event) |  |
| [HideInstanceGameModeDialog](../events/H.md#ev-hideinstancegamemodedialog) | Fires whenever the the player moves away from an instance portal or teleporter after receiving a ShowInstanceGameModeDialog event. | traced (direct) | ServerHideInstanceGameModeDialog |
| [HideQuestLog](../events/H.md#ev-hidequestlog) | Fires in response to the Event_HideQuestLog() function that can be called from Lua. | client-internal |  |
| [InvokeOptionsDialog](../events/I.md#ev-invokeoptionsdialog) |  | client-internal |  |
| [OptionsUpdated_QuestTracker](../events/O.md#ev-optionsupdated-questtracker) | *(not in the client docs)* | addon (Lua generic event) |  |
| [PlayerPath_EpisodeRewardsLootedLog](../events/P.md#ev-playerpath-episoderewardslootedlog) | *(not in the client docs)* | addon (Lua generic event) |  |
| [PopupText_ShowEpisodeAlert](../events/P.md#ev-popuptext-showepisodealert) | *(not in the client docs)* | addon (Lua generic event) |  |
| [QuestCalloutToggle](../events/Q.md#ev-questcallouttoggle) | Fires in response to the GameLib.ToggleQuestUnitCallouts() function. This event tells the UI that the gear / path interact icons on objects… | client-internal |  |
| [QuestFloater](../events/Q.md#ev-questfloater) | Fires whenever the quest is advanced, abandoned, failed, or completed. This event is meant to give the UI the information it needs to show… | traced (indirect) | ServerQuestStateChange |
| [QuestGetCurrentQuestId](../events/Q.md#ev-questgetcurrentquestid) |  | unknown |  |
| [QuestHighlightChanged](../events/Q.md#ev-questhighlightchanged) | *(not in the client docs)* | client-internal |  |
| [QuestInit](../events/Q.md#ev-questinit) | Fires when the quest system is initialized. | traced (direct) | ServerQuestInit |
| [QuestLog_ToggleLongQuestText](../events/Q.md#ev-questlog-togglelongquesttext) | *(not in the client docs)* | unknown |  |
| [QuestObjectiveUpdated](../events/Q.md#ev-questobjectiveupdated) | Fires whenever the player makes progress on a quest objective. | traced (indirect) | ServerQuestSpellShortcut, ServerQuestObjectiveUpdate |
| [QuestPeriodicReset](../events/Q.md#ev-questperiodicreset) |  | traced (direct) | ServerQuestPeriodicReset |
| [QuestShareFloater](../events/Q.md#ev-questsharefloater) | *(not in the client docs)* | unknown |  |
| [QuestStateChanged](../events/Q.md#ev-queststatechanged) | Fires whenever the quest's state is updated. | traced (indirect) | ServerQuestSpellShortcut, ServerQuestStateChange |
| [QuestTrackedChanged](../events/Q.md#ev-questtrackedchanged) | Fires whenever a quest becomes tracked or untracked. | client-internal |  |
| [RefreshOptionsDialog](../events/R.md#ev-refreshoptionsdialog) |  | unknown |  |
| [RequestConvertDialog](../events/R.md#ev-requestconvertdialog) | *(not in the client docs)* | addon (Lua generic event) |  |
| [RequestFullDialogPrompt](../events/R.md#ev-requestfulldialogprompt) | *(not in the client docs)* | addon (Lua generic event) |  |
| [RequestFullDialogSpinner](../events/R.md#ev-requestfulldialogspinner) | *(not in the client docs)* | addon (Lua generic event) |  |
| [RequestTopupDialog](../events/R.md#ev-requesttopupdialog) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ShowDialog](../events/S.md#ev-showdialog) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ShowInstanceGameModeDialog](../events/S.md#ev-showinstancegamemodedialog) | Fires whenever a player should be shown the instance difficulty window. This is primarily used when a player attempts to enter an adventure… | traced (indirect) | ServerShowInstanceGameModeDialog |
| [ShowInstanceRestrictedDialog](../events/S.md#ev-showinstancerestricteddialog) |  | traced (direct) | ServerShowInstanceRestrictedDialog |
| [ShowInstanceWaitingDialog](../events/S.md#ev-showinstancewaitingdialog) |  | unknown |  |
| [ShowQuestLog](../events/S.md#ev-showquestlog) | Fires when the UI calls the Event_ShowQuestLoc() function. | client-internal |  |
| [ShowResurrectDialog](../events/S.md#ev-showresurrectdialog) | Fires when the player shows up as a ghost after death and when the player's resurrect options update. | traced (indirect) | ServerResurrectionShow |
| [StoryPanelDialog_Hide](../events/S.md#ev-storypaneldialog-hide) | Fires whenever the UI is supposed to stop showing the currently displayed Story Panel. This event is fired to individual players. | traced (direct) | ServerStoryPanelHide, ServerCinematicComplete, ServerCinematicCamera |
| [StoryPanelDialog_Show](../events/S.md#ev-storypaneldialog-show) | Fires whenever the UI is supposed to show a Story Panel window. | client-internal |  |
| [TicketToBugDialog](../events/T.md#ev-tickettobugdialog) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ToggleErrorDialog](../events/T.md#ev-toggleerrordialog) | Fires whenever a Lua error occurs. This is only received by the client that the error occurred on. | client-internal |  |
| [ToggleQuestLog](../events/T.md#ev-togglequestlog) | Fires whenever the UI calls the Event_ToggleQuestLog() function or the player presses the key bound to the quest log. This is only sent to… | client-internal |  |
| [ToggleQuestOptions](../events/T.md#ev-togglequestoptions) | *(not in the client docs)* | unknown |  |
| [ToggleShowQuests](../events/T.md#ev-toggleshowquests) | *(not in the client docs)* | unknown |  |
| [UpdateResurrectDialog](../events/U.md#ev-updateresurrectdialog) |  | traced (direct) | ServerResurrectionUpdate |
| [ZoneMap_OpenMapToQuest](../events/Z.md#ev-zonemap-openmaptoquest) | *(not in the client docs)* | addon (Lua generic event) |  |

## Function reference

<a id="fn-is"></a>
### is

`Episode.is(oVariable) → Boolean`

Checks whether the variable that is passed in is an Episode or not.

| Parameter | Type | Description |
|---|---|---|
| `oVariable` | Variable | The variable that the function will check. This variable can be of any type. |

**Returns** *Boolean* — Whether the variable that was passed in is an Episode or not.

*Used by shipped addons:* 1 call site in 1 addon: [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="fn-getcoloreddifficulty"></a>
### GetColoredDifficulty

`Episode.GetColoredDifficulty()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getid"></a>
### GetId

`Episode:GetId() → Integer`

Gets the Episode's id.

**Returns** *Integer* — The Episode's id.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getstate"></a>
### GetState

`Episode:GetState() → Integer`

Gets the Episode's current state.

**Returns** *Integer* — The Episode's current state. This value corresponds with the Episode.EpisodeState set of constants.

*Developer note (from the docs):* Episode.EpisodeState constants should be enums

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettitle"></a>
### GetTitle

`Episode:GetTitle() → String`

Gets the Episode's title.

**Returns** *String* — The Episode's title.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdesc"></a>
### GetDesc

`Episode:GetDesc() → String`

Gets the description that should be shown for the Episode when it is incomplete.

**Returns** *String* — The string that should be used as the Episode's description while it is incomplete.

*Used by shipped addons:* 3 call sites in 2 addons: [QuestLog](../addons/QuestLog.md) (2), [MatchMaker](../addons/MatchMaker.md) (1).

<a id="m-getsummary"></a>
### GetSummary

`Episode:GetSummary() → String`

Gets the description that should be shown for the Episode once it's complete.

**Returns** *String* — The string that should be shown for the Episode's description once it's in the Completed state.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getconlevel"></a>
### GetConLevel

`Episode:GetConLevel() → Integer`

*Docs flags:* NotTested

Gets the level that the player is expected to be in order to complete the Episode.

**Returns** *Integer* — The level that the player is expected to be to complete the Episode.

*Developer note (from the docs):* This doesn't seem to be used anymore. Maybe it's depricated?

*Used by shipped addons:* not called by any shipped addon.

<a id="m-istaskonly"></a>
### IsTaskOnly

`Episode:IsTaskOnly() → Boolean`

Determines if the Episode only has Tasks. Tasks are Quests that are not part of any larger chain.

**Returns** *Boolean* — Whether the Episode's Quests are all Tasks or not.

*Used by shipped addons:* 1 call site in 1 addon: [FloatText](../addons/FloatText.md) (1).

<a id="m-getzoneid"></a>
### GetZoneId

`Episode:GetZoneId() → Integer`

Gets the id number of the zone that the Episode takes place in.

**Returns** *Integer* — The id number of the zone that the Episode is in.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getzonename"></a>
### GetZoneName

`Episode:GetZoneName() → String`

Gets the name of the zone that the Episode is found in.

**Returns** *String* — The name of the zone that the episode is in.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getvisiblequests"></a>
### GetVisibleQuests

`Episode:GetVisibleQuests(bShowCompleted, bShowOutLeveled, bSortByName, idQuestCategory) → Quest[]`

Gets a list of Quests that are part of the Episode and match the filters that are flagged with the variables that are passed in

| Parameter | Type | Description |
|---|---|---|
| `bShowCompleted` | Boolean | Whether completed quests should be added to the list or not. |
| `bShowOutLeveled` | Boolean | Whether Quests whose con level are 10 below the player's effective level should be added to the list or not. |
| `bSortByName` | Boolean | Whether the list should be sorted alphabetically by name or not. |
| `idQuestCategory` | Integer | The Quests that are returned will be filtered by this QuestCategory id. |

**Returns** *Quest[]* — An array of Quests that has been filtered and possibly sorted by the variables that were passed into the function.

*Used by shipped addons:* 1 call site in 1 addon: [ErrorDialog](../addons/ErrorDialog.md) (1).

<a id="m-gettrackedquests"></a>
### GetTrackedQuests

`Episode:GetTrackedQuests(idQuestCategory, bSortByDistance) → Quest[]`

Gets a list of tracked quests that have the specified QuestCategory and are part of the Episode.

| Parameter | Type | Description |
|---|---|---|
| `idQuestCategory` | Integer | The id of the QuestCategory that the function will use to filter the results. |
| `bSortByDistance` | Boolean | Whether the function should sort the results by distance, with the closest quests coming first in the list. |

**Returns** *Quest[]* — An array of Quests that are part of the Episode and have a QuestCategory whose id matches the one passed in.

*Used by shipped addons:* 8 call sites in 4 addons: [QuestTracker](../addons/QuestTracker.md) (4), [ZoneMap](../addons/ZoneMap.md) (2), [HUDAlerts](../addons/HUDAlerts.md) (1), [MiniMap](../addons/MiniMap.md) (1).

<a id="m-getquest"></a>
### GetQuest

`Episode:GetQuest(idQuest) → Quest`

Gets the Quest with the specified id if it is in this Episode.

| Parameter | Type | Description |
|---|---|---|
| `idQuest` | Integer | The id of the Quest that the function will look for. |

**Returns** *Quest* — The Quest whose id matches the one passed in.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getprogress"></a>
### GetProgress

`Episode:GetProgress(idQuestCategory) → Table`

Gets information on the player's progress towards completing every quest of a specific category in this Episode.

| Parameter | Type | Description |
|---|---|---|
| `idQuestCategory` | Integer | The function will get the Episode's progress for Quests whose category uses this id. |

**Returns** *Table* — A count of how many Quests the player has completed and how many the Episode has for the specified category.
  - `nTotal` *Integer* — The total number of Quests of the specified category that are in the Episode.
  - `nCompleted` *Integer* — The number of Quests of the specified category that the player has completed.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcategories"></a>
### GetCategories

`Episode:GetCategories() → QuestCategory[]`

*Docs flags:* Incomplete

Gets a list of all of the QuestCategories that are used by quests in the Episode.

**Returns** *QuestCategory[]* — An array of QuestCategories that are used by quests in the Episode.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getallquests"></a>
### GetAllQuests

`Episode:GetAllQuests(idQuestCategory) → Quest[]`

Gets a list of all of the quests in the Episode that match the passed in category id and that have been unlocked by the player.

| Parameter | Type | Description |
|---|---|---|
| `idQuestCategory` | Integer | The function will return all quests with this category. |

**Returns** *Quest[]* — An array of quests that have the same category as the one that was passed in and have been unlocked by the player.

*Used by shipped addons:* 5 call sites in 1 addon: [QuestLog](../addons/QuestLog.md) (5).

<a id="m-isworldstory"></a>
### IsWorldStory

`Episode:IsWorldStory() → Boolean`

*Docs flags:* Incomplete

Determines if the Episode is a World Story or not. World Stories are quest chains that span multiple zones.

**Returns** *Boolean* — Whether the Episode is a World Story or not.

*Used by shipped addons:* 17 call sites in 2 addons: [QuestLog](../addons/QuestLog.md) (14), [QuestTracker](../addons/QuestTracker.md) (3).

<a id="m-iszonestory"></a>
### IsZoneStory

`Episode:IsZoneStory() → Boolean`

Determines if the Episode is a Zone Story or not. Zone Stories are Episodes that span an entire zone.

**Returns** *Boolean* — Whether the Episode is a Zone Story or not.

*Used by shipped addons:* 8 call sites in 2 addons: [QuestLog](../addons/QuestLog.md) (5), [QuestTracker](../addons/QuestTracker.md) (3).

<a id="m-isregionalstory"></a>
### IsRegionalStory

`Episode:IsRegionalStory() → Boolean`

Checks if the Episode is a Regional Story. Regional Stories are Episodes that take place in a specific region within a zone, but do not breadcrumb to other areas.

**Returns** *Boolean* — Whether the Episode is a Regional Story or not.

*Used by shipped addons:* 8 call sites in 2 addons: [QuestLog](../addons/QuestLog.md) (5), [QuestTracker](../addons/QuestTracker.md) (3).

<a id="m-gc"></a>
### __gc

`Episode:__gc()`

*Docs flags:* Deprecated

Manually calls the garbage collector on this Episode.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`Episode:__eq(epiCompare) → Boolean`

*Docs flags:* Deprecated

Determines if two Episodes are the same.

| Parameter | Type | Description |
|---|---|---|
| `epiCompare` | Episode | The episode being compared to this Episode. |

**Returns** *Boolean* — Whether the two Episodes are the same or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-episodestate-complete"></a>
### EpisodeState_Complete

`Episode:EpisodeState_Complete()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gethub"></a>
### GetHub

`Episode:GetHub()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [MatchMaker](../addons/MatchMaker.md) (2), [WelcomeWindow](../addons/WelcomeWindow.md) (1).

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for Episode or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetColoredDifficulty`](#fn-getcoloreddifficulty)

## Constants

`EpisodeState_Unknown`, `EpisodeState_Mentioned`, `EpisodeState_Active`, `EpisodeState_Complete`
