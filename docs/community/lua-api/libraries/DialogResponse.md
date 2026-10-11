# DialogResponse

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `dr`

DialogResponses are the various options that the player can select when conversing with NPCs and turning in quests.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 1 | 7 | 0 | 0 | 8 | 1 |

## Functions

[is](#fn-is)

## Methods

[GetText](#m-gettext) · [GetType](#m-gettype) · [GetUniqueId](#m-getuniqueid) · [GetQuestId](#m-getquestid) · [GetRewardId](#m-getrewardid) · [Select](#m-select) · [__gc](#m-gc)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with DialogResponse by name or because one of its functions fires them in the client binary.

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

`DialogResponse.is(oVariable) → Boolean`

Determines whether a variable is a DialogResponse or not.

| Parameter | Type | Description |
|---|---|---|
| `oVariable` | Variable | The object that the function will check. |

**Returns** *Boolean* — Whether the object is a dialog response or not.

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-gettext"></a>
### GetText

`DialogResponse:GetText() → String`

Gets the text for this DialogResponse.

**Returns** *String* — The DialogResponse's text.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettype"></a>
### GetType

`DialogResponse:GetType() → Integer`

Gets the DialogResponse's type.

**Returns** *Integer* — The response's type. This value corresponds with the DialogResponse.DialogResponseType enum.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getuniqueid"></a>
### GetUniqueId

`DialogResponse:GetUniqueId() → Integer`

Gets the dialog's unique id number.

**Returns** *Integer* — The dialog's unique id number.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getquestid"></a>
### GetQuestId

`DialogResponse:GetQuestId() → Integer`

Gets the id of the quest associated with this dialog.

**Returns** *Integer* — The id number of the quest associated with this dialog response.

*Used by shipped addons:* 2 call sites in 1 addon: [Dialog](../addons/Dialog.md) (2).

<a id="m-getrewardid"></a>
### GetRewardId

`DialogResponse:GetRewardId() → Integer`

Gets the id of the reward associated with this dialog response.

**Returns** *Integer* — The id number of the reward associated with this response.

*Used by shipped addons:* 6 call sites in 1 addon: [Dialog](../addons/Dialog.md) (6).

<a id="m-select"></a>
### Select

`DialogResponse:Select()`

Tells the client that the player has chosen this DialogResponse

*Client binary trace:* sends `ClientQuestAccept` (0x35B) (2 calls deep); fires [Dialog_ResponseText](../events/D.md#ev-dialog-responsetext), [Dialog_Close](../events/D.md#ev-dialog-close).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`DialogResponse:__gc()`

*Docs flags:* Deprecated

Forces the garbage collector to be called on this variable.

*Used by shipped addons:* not called by any shipped addon.

## Constants

`DialogResponseType_QuestIncomplete`, `DialogResponseType_ViewVending`, `DialogResponseType_ViewTraining`, `DialogResponseType_ViewTradeskillTraining`, `DialogResponseType_ViewCraftingStation`, `DialogResponseType_ViewGuildRegistrar`, `DialogResponseType_ViewWarPartyRegistrar`, `DialogResponseType_ViewQuestAccept`, `DialogResponseType_ViewQuestComplete`, `DialogResponseType_ViewQuestIncomplete`, `DialogResponseType_Goodbye`, `DialogResponseType_QuestComplete`, `DialogResponseType_QuestAccept`, `DialogResponseType_QuestMoreInfo`
