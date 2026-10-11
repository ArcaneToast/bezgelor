# Quest

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `que`

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 6 | 82 | 0 | 1 | 118 | 12 |

## Functions

[is](#fn-is) · [GetActiveQuest](#fn-getactivequest) · [GetCallbackList](#fn-getcallbacklist) · [IgnoreProximityFilter](#fn-ignoreproximityfilter) · [IsPvPQuest](#fn-ispvpquest) · [ShouldHideFromQuestLog](#fn-shouldhidefromquestlog)

## Methods

[GetId](#m-getid) · [GetState](#m-getstate) · [GetGroup](#m-getgroup) · [GetTitle](#m-gettitle) · [GetSummary](#m-getsummary) · [GetCompletedSummary](#m-getcompletedsummary) · [IsKnown](#m-isknown) · [IsMentioned](#m-ismentioned) · [IsTracked](#m-istracked) · [IsActiveQuest](#m-isactivequest) · [SetTracked](#m-settracked) · [SetActiveQuest](#m-setactivequest) · [ToggleActiveQuest](#m-toggleactivequest) · [ToggleTracked](#m-toggletracked) · [GetTrackBlinkTime](#m-gettrackblinktime) · [PulseTrackBlinkTime](#m-pulsetrackblinktime) · [CanAbandon](#m-canabandon) · [IsInLog](#m-isinlog) · [IsSelectedInLog](#m-isselectedinlog) · [GetObjectiveCount](#m-getobjectivecount) · [GetVisibleObjectiveData](#m-getvisibleobjectivedata) · [GetObjectiveDescription](#m-getobjectivedescription) · [GetObjectiveNeeded](#m-getobjectiveneeded) · [GetObjectiveCompleted](#m-getobjectivecompleted) · [ObjectiveIsVisible](#m-objectiveisvisible) · [CanCompleteObjective](#m-cancompleteobjective) · [GetContactInfo](#m-getcontactinfo) · [ObjectiveIsReward](#m-objectiveisreward) · [CalcRewardXP](#m-calcrewardxp) · [GetConLevel](#m-getconlevel) · [GetQuestItemCount](#m-getquestitemcount) · [GetQuestItemData](#m-getquestitemdata) · [GetRewardData](#m-getrewarddata) · [Abandon](#m-abandon) · [SetSelectedInLog](#m-setselectedinlog) · [IsQuestTimed](#m-isquesttimed) · [GetQuestTimeRemaining](#m-getquesttimeremaining) · [IsObjectiveTimed](#m-isobjectivetimed) · [GetObjectiveTimeRemaining](#m-getobjectivetimeremaining) · [AcceptShare](#m-acceptshare) · [RejectShare](#m-rejectshare) · [CanShare](#m-canshare) · [Share](#m-share) · [IsIgnored](#m-isignored) · [IsInactive](#m-isinactive) · [IsCommunicatorReceived](#m-iscommunicatorreceived) · [IsCommunicatorReceivedFromRec](#m-iscommunicatorreceivedfromrec) · [ToggleIgnored](#m-toggleignored) · [GetObjectiveShortDescription](#m-getobjectiveshortdescription) · [GetSpell](#m-getspell) · [ShowHintArrow](#m-showhintarrow) · [GetColoredDifficulty](#m-getcoloreddifficulty) · [GetType](#m-gettype) · [GetSubType](#m-getsubtype) · [GetObjectiveMaxTime](#m-getobjectivemaxtime) · [GetIntroductionText](#m-getintroductiontext) · [GetMoreInfoText](#m-getmoreinfotext) · [IsMoreInfoNonSequential](#m-ismoreinfononsequential) · [GetCompletionObjectiveShortText](#m-getcompletionobjectiveshorttext) · [GetCompletionObjectiveText](#m-getcompletionobjectivetext) · [IsPathQuest](#m-ispathquest) · [GetPathQuestType](#m-getpathquesttype) · [GetCategory](#m-getcategory) · [GetEpisode](#m-getepisode) · [GetMinLevel](#m-getminlevel) · [GetTradeskillSchematicsRequired](#m-gettradeskillschematicsrequired) · [IsAbleToAdvanceInRaid](#m-isabletoadvanceinraid) · [DisplayObjectiveProgressBar](#m-displayobjectiveprogressbar) · [GetChatLinkString](#m-getchatlinkstring) · [GetMapRegions](#m-getmapregions) · [__lt](#m-lt) · [__gt](#m-gt) · [__eq](#m-eq) · [__gc](#m-gc) · [IsOptionalForEpisode](#m-isoptionalforepisode) · [GetZoneId](#m-getzoneid) · [IsImbuementQuest](#m-isimbuementquest) · [IsContract](#m-iscontract) · [IsOnlyAdvanceInPvp](#m-isonlyadvanceinpvp) · [IsBreadcrumb](#m-isbreadcrumb) · [GetRepeatPeriod](#m-getrepeatperiod) · [GetDistance](#m-getdistance)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with Quest by name or because one of its functions fires them in the client binary.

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
| [WorkOrderLocate](../events/W.md#ev-workorderlocate) | Fires whenever the player clicks a work order quest in the Quest Tracker. | traced (indirect) | ServerQuestStateChange, ServerQuestObjectiveUpdate |
| [ZoneMap_OpenMapToQuest](../events/Z.md#ev-zonemap-openmaptoquest) | *(not in the client docs)* | addon (Lua generic event) |  |

## Function reference

<a id="fn-is"></a>
### is

`Quest.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 3 addons: [ContractTracker](../addons/ContractTracker.md) (2), [QuestTracker](../addons/QuestTracker.md) (2), [ChatLog](../addons/ChatLog.md) (1).

<a id="fn-getactivequest"></a>
### GetActiveQuest

`Quest.GetActiveQuest()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcallbacklist"></a>
### GetCallbackList

`Quest.GetCallbackList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Datachron](../addons/Datachron.md) (1).

<a id="fn-ignoreproximityfilter"></a>
### IgnoreProximityFilter

`Quest.IgnoreProximityFilter()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-ispvpquest"></a>
### IsPvPQuest

`Quest.IsPvPQuest()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-shouldhidefromquestlog"></a>
### ShouldHideFromQuestLog

`Quest.ShouldHideFromQuestLog()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getid"></a>
### GetId

`Quest:GetId()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the id.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getstate"></a>
### GetState

`Quest:GetState()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the quest state.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getgroup"></a>
### GetGroup

`Quest:GetGroup()`

*Docs flags:* Incomplete

Does a lua_pushstring of the group name after a UCS2ToUTF8.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettitle"></a>
### GetTitle

`Quest:GetTitle()`

*Docs flags:* Incomplete

Does a lua_pushstring of the quest title after a UCS2ToUTF8.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getsummary"></a>
### GetSummary

`Quest:GetSummary()`

*Docs flags:* Incomplete

Does a lua_pushstring of the quest summary after a UCS2ToUTF8.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcompletedsummary"></a>
### GetCompletedSummary

`Quest:GetCompletedSummary()`

*Docs flags:* Incomplete

Does a lua_pushstring of the quest completed summary after a UCS2ToUTF8.

*Used by shipped addons:* 4 call sites in 1 addon: [QuestLog](../addons/QuestLog.md) (4).

<a id="m-isknown"></a>
### IsKnown

`Quest:IsKnown()`

*Docs flags:* Incomplete

Does a lua_pushboolean if quest state is known.

*Used by shipped addons:* 1 call site in 1 addon: [QuestLog](../addons/QuestLog.md) (1).

<a id="m-ismentioned"></a>
### IsMentioned

`Quest:IsMentioned()`

*Docs flags:* Incomplete

Does a lua_pushboolean if quest data is mentioned.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-istracked"></a>
### IsTracked

`Quest:IsTracked()`

*Docs flags:* Incomplete

Does a lua_pushboolean if quest data is tracked.

*Used by shipped addons:* 3 call sites in 2 addons: [QuestTracker](../addons/QuestTracker.md) (2), [QuestLog](../addons/QuestLog.md) (1).

<a id="m-isactivequest"></a>
### IsActiveQuest

`Quest:IsActiveQuest()`

*Docs flags:* Incomplete

Does a lua_pushboolean if quest is active for the player and tracked.

*Used by shipped addons:* 3 call sites in 2 addons: [MiniMap](../addons/MiniMap.md) (2), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-settracked"></a>
### SetTracked

`Quest:SetTracked(bTracked)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `bTracked` | Boolean |  |

*Client binary trace:* sends `ClientQuestSetTracked` (0x364); fires [QuestTrackedChanged](../events/Q.md#ev-questtrackedchanged).

*Used by shipped addons:* 2 call sites in 1 addon: [QuestLog](../addons/QuestLog.md) (2).

<a id="m-setactivequest"></a>
### SetActiveQuest

`Quest:SetActiveQuest(bActive)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `bActive` | Boolean |  |

*Used by shipped addons:* 12 call sites in 3 addons: [QuestTracker](../addons/QuestTracker.md) (6), [ContractTracker](../addons/ContractTracker.md) (5), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-toggleactivequest"></a>
### ToggleActiveQuest

`Quest:ToggleActiveQuest()`

*Docs flags:* Incomplete

*Client binary trace:* fires [QuestHighlightChanged](../events/Q.md#ev-questhighlightchanged).

*Used by shipped addons:* 8 call sites in 3 addons: [ContractTracker](../addons/ContractTracker.md) (3), [QuestTracker](../addons/QuestTracker.md) (3), [ZoneMap](../addons/ZoneMap.md) (2).

<a id="m-toggletracked"></a>
### ToggleTracked

`Quest:ToggleTracked()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientQuestSetTracked` (0x364); fires [QuestTrackedChanged](../events/Q.md#ev-questtrackedchanged).

*Used by shipped addons:* 1 call site in 1 addon: [QuestTracker](../addons/QuestTracker.md) (1).

<a id="m-gettrackblinktime"></a>
### GetTrackBlinkTime

`Quest:GetTrackBlinkTime()`

*Docs flags:* Incomplete

Does a lua_pushnumber of blink time / 1000.0.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-pulsetrackblinktime"></a>
### PulseTrackBlinkTime

`Quest:PulseTrackBlinkTime(uTime)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `uTime` | Float - that is immediately * 1000.0 and cast to a UINT32 |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-canabandon"></a>
### CanAbandon

`Quest:CanAbandon()`

*Docs flags:* Incomplete

Does a lua_pushboolean of IsInAbandonableState.

*Used by shipped addons:* 3 call sites in 2 addons: [QuestTracker](../addons/QuestTracker.md) (2), [QuestLog](../addons/QuestLog.md) (1).

<a id="m-isinlog"></a>
### IsInLog

`Quest:IsInLog()`

*Docs flags:* Incomplete

Does a lua_pushboolean of IsVisibleInLog.

*Used by shipped addons:* 1 call site in 1 addon: [QuestLog](../addons/QuestLog.md) (1).

<a id="m-isselectedinlog"></a>
### IsSelectedInLog

`Quest:IsSelectedInLog()`

*Docs flags:* Incomplete

Does a lua_pushboolean of IsSelectedInLog.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getobjectivecount"></a>
### GetObjectiveCount

`Quest:GetObjectiveCount()`

*Docs flags:* Incomplete

Does a lua_pushinteger of GetNumObjectives.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getvisibleobjectivedata"></a>
### GetVisibleObjectiveData

`Quest:GetVisibleObjectiveData()`

*Docs flags:* Incomplete

Does a lua_newtable with index, description, needed, completed, and isReward.

*Used by shipped addons:* 13 call sites in 5 addons: [Contracts](../addons/Contracts.md) (4), [ContractTracker](../addons/ContractTracker.md) (3), [QuestTracker](../addons/QuestTracker.md) (3), [QuestLog](../addons/QuestLog.md) (2), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-getobjectivedescription"></a>
### GetObjectiveDescription

`Quest:GetObjectiveDescription(iReq)`

*Docs flags:* Incomplete

Does a lua_pushstring of a UCS2ToUTF8 description specified by iReq, or empty string if null.

| Parameter | Type | Description |
|---|---|---|
| `iReq` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getobjectiveneeded"></a>
### GetObjectiveNeeded

`Quest:GetObjectiveNeeded(iReq)`

*Docs flags:* Incomplete

Does a lua_pushinteger of GetNumRequired specified by iReq, or 0 if null.

| Parameter | Type | Description |
|---|---|---|
| `iReq` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getobjectivecompleted"></a>
### GetObjectiveCompleted

`Quest:GetObjectiveCompleted(iReq)`

*Docs flags:* Incomplete

Does a lua_pushinteger of GetNumCompleted specified by iReq, or 0 if null.

| Parameter | Type | Description |
|---|---|---|
| `iReq` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-objectiveisvisible"></a>
### ObjectiveIsVisible

`Quest:ObjectiveIsVisible(iReq)`

*Docs flags:* Incomplete

Does a lua_boolean of IsObjectiveVisible specified by iReq, or empty string if null.

| Parameter | Type | Description |
|---|---|---|
| `iReq` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-cancompleteobjective"></a>
### CanCompleteObjective

`Quest:CanCompleteObjective(iReq)`

*Docs flags:* Incomplete

Does a lua_boolean of CanCompleteObjective specified by iReq.

| Parameter | Type | Description |
|---|---|---|
| `iReq` | Integer |  |

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-getcontactinfo"></a>
### GetContactInfo

`Quest:GetContactInfo()`

*Docs flags:* Incomplete

Does several updates and lua pushes, including creatureId, IdName, and spriteName at the end.

*Used by shipped addons:* 5 call sites in 3 addons: [QuestLog](../addons/QuestLog.md) (3), [HUDAlerts](../addons/HUDAlerts.md) (1), [QuestTracker](../addons/QuestTracker.md) (1).

<a id="m-objectiveisreward"></a>
### ObjectiveIsReward

`Quest:ObjectiveIsReward(iReq)`

*Docs flags:* Incomplete

Does a lua_boolean if iReq is < 0 or equal to the number of objectives.

| Parameter | Type | Description |
|---|---|---|
| `iReq` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-calcrewardxp"></a>
### CalcRewardXP

`Quest:CalcRewardXP()`

*Docs flags:* Incomplete

Does a lua_pushinteger of GetXp.

*Used by shipped addons:* 3 call sites in 3 addons: [CommDisplay](../addons/CommDisplay.md) (1), [Dialog](../addons/Dialog.md) (1), [QuestLog](../addons/QuestLog.md) (1).

<a id="m-getconlevel"></a>
### GetConLevel

`Quest:GetConLevel()`

*Docs flags:* Incomplete

Does a lua_pushinteger of conLevel.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getquestitemcount"></a>
### GetQuestItemCount

`Quest:GetQuestItemCount()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the quest item count.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getquestitemdata"></a>
### GetQuestItemData

`Quest:GetQuestItemData(iIndex)`

*Docs flags:* Incomplete

Does a lua_newtable with item and num specified by iIndex.

| Parameter | Type | Description |
|---|---|---|
| `iIndex` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getrewarddata"></a>
### GetRewardData

`Quest:GetRewardData()`

*Docs flags:* Incomplete

Does two lua_newtables describing fields relating to the reward and money of the quest.

*Client binary trace:* deeper shared call paths (3–4 calls, often conditional or unrelated side effects) also reach `ClientRewardRotationsRequestUpdate` (0x7CC).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-abandon"></a>
### Abandon

`Quest:Abandon()`

*Docs flags:* Incomplete

Runs the caller's AbandonQuest method.

*Client binary trace:* sends `ClientQuestAbandon` (0x35A).

*Used by shipped addons:* 4 call sites in 3 addons: [QuestTracker](../addons/QuestTracker.md) (2), [Contracts](../addons/Contracts.md) (1), [QuestLog](../addons/QuestLog.md) (1).

<a id="m-setselectedinlog"></a>
### SetSelectedInLog

`Quest:SetSelectedInLog()`

*Docs flags:* Incomplete

Runs the quest log's SetSelectedQuestId method with the caller.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isquesttimed"></a>
### IsQuestTimed

`Quest:IsQuestTimed()`

*Docs flags:* Incomplete

Does a lua_pushboolean of IsQuestTimed.

*Used by shipped addons:* 2 call sites in 2 addons: [ContractTracker](../addons/ContractTracker.md) (1), [QuestTracker](../addons/QuestTracker.md) (1).

<a id="m-getquesttimeremaining"></a>
### GetQuestTimeRemaining

`Quest:GetQuestTimeRemaining()`

*Docs flags:* Incomplete

Does a lua_pushinteger of GetQuestTimeRemaining.

*Used by shipped addons:* 2 call sites in 2 addons: [ContractTracker](../addons/ContractTracker.md) (1), [QuestTracker](../addons/QuestTracker.md) (1).

<a id="m-isobjectivetimed"></a>
### IsObjectiveTimed

`Quest:IsObjectiveTimed(iReq)`

*Docs flags:* Incomplete

Does a lua_pushboolean of IsObjectiveTimed of an objective specified by iReq.

| Parameter | Type | Description |
|---|---|---|
| `iReq` | Integer |  |

*Used by shipped addons:* 5 call sites in 3 addons: [ContractTracker](../addons/ContractTracker.md) (2), [QuestTracker](../addons/QuestTracker.md) (2), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-getobjectivetimeremaining"></a>
### GetObjectiveTimeRemaining

`Quest:GetObjectiveTimeRemaining(iReq)`

*Docs flags:* Incomplete

Does a lua_pushinteger of IsObjectiveTimed of an objective specified by iReq.

| Parameter | Type | Description |
|---|---|---|
| `iReq` | Integer |  |

*Used by shipped addons:* 2 call sites in 2 addons: [ContractTracker](../addons/ContractTracker.md) (1), [QuestTracker](../addons/QuestTracker.md) (1).

<a id="m-acceptshare"></a>
### AcceptShare

`Quest:AcceptShare()`

*Docs flags:* Incomplete

Runs m_clientGroup's AcceptSharedQuest method with true.

*Client binary trace:* sends `ClientQuestShareResult` (0x45E).

*Used by shipped addons:* 1 call site in 1 addon: [QuestLog](../addons/QuestLog.md) (1).

<a id="m-rejectshare"></a>
### RejectShare

`Quest:RejectShare()`

*Docs flags:* Incomplete

Runs m_clientGroup's AcceptSharedQuest method with false.

*Client binary trace:* sends `ClientQuestShareResult` (0x45E).

*Used by shipped addons:* 1 call site in 1 addon: [QuestLog](../addons/QuestLog.md) (1).

<a id="m-canshare"></a>
### CanShare

`Quest:CanShare()`

*Docs flags:* Incomplete

Does a lua_pushboolean of CanShare.

*Used by shipped addons:* 2 call sites in 2 addons: [QuestLog](../addons/QuestLog.md) (1), [QuestTracker](../addons/QuestTracker.md) (1).

<a id="m-share"></a>
### Share

`Quest:Share()`

*Docs flags:* Incomplete

Runs m_clientGroup's ShareQuest with pLuaQuest's id.

*Client binary trace:* sends `ClientQuestShare` (0x45F).

*Used by shipped addons:* 2 call sites in 2 addons: [QuestLog](../addons/QuestLog.md) (1), [QuestTracker](../addons/QuestTracker.md) (1).

<a id="m-isignored"></a>
### IsIgnored

`Quest:IsIgnored()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isinactive"></a>
### IsInactive

`Quest:IsInactive()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-iscommunicatorreceived"></a>
### IsCommunicatorReceived

`Quest:IsCommunicatorReceived()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [QuestTracker](../addons/QuestTracker.md) (1).

<a id="m-iscommunicatorreceivedfromrec"></a>
### IsCommunicatorReceivedFromRec

`Quest:IsCommunicatorReceivedFromRec()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [QuestTracker](../addons/QuestTracker.md) (1).

<a id="m-toggleignored"></a>
### ToggleIgnored

`Quest:ToggleIgnored()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientQuestSetIgnore` (0x35E).

*Used by shipped addons:* 2 call sites in 2 addons: [Datachron](../addons/Datachron.md) (1), [QuestLog](../addons/QuestLog.md) (1).

<a id="m-getobjectiveshortdescription"></a>
### GetObjectiveShortDescription

`Quest:GetObjectiveShortDescription()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [ContractTracker](../addons/ContractTracker.md) (1), [QuestTracker](../addons/QuestTracker.md) (1).

<a id="m-getspell"></a>
### GetSpell

`Quest:GetSpell()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-showhintarrow"></a>
### ShowHintArrow

`Quest:ShowHintArrow()`

*Docs flags:* Incomplete

*Client binary trace:* fires [WorkOrderLocate](../events/W.md#ev-workorderlocate).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcoloreddifficulty"></a>
### GetColoredDifficulty

`Quest:GetColoredDifficulty()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 5 addons: [ContractTracker](../addons/ContractTracker.md) (1), [MatchMaker](../addons/MatchMaker.md) (1), [MiniMap](../addons/MiniMap.md) (1), [QuestTracker](../addons/QuestTracker.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-gettype"></a>
### GetType

`Quest:GetType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getsubtype"></a>
### GetSubType

`Quest:GetSubType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getobjectivemaxtime"></a>
### GetObjectiveMaxTime

`Quest:GetObjectiveMaxTime()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getintroductiontext"></a>
### GetIntroductionText

`Quest:GetIntroductionText()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmoreinfotext"></a>
### GetMoreInfoText

`Quest:GetMoreInfoText()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [QuestLog](../addons/QuestLog.md) (1).

<a id="m-ismoreinfononsequential"></a>
### IsMoreInfoNonSequential

`Quest:IsMoreInfoNonSequential()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcompletionobjectiveshorttext"></a>
### GetCompletionObjectiveShortText

`Quest:GetCompletionObjectiveShortText()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [ContractTracker](../addons/ContractTracker.md) (1), [QuestTracker](../addons/QuestTracker.md) (1).

<a id="m-getcompletionobjectivetext"></a>
### GetCompletionObjectiveText

`Quest:GetCompletionObjectiveText()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 3 addons: [ContractTracker](../addons/ContractTracker.md) (1), [QuestLog](../addons/QuestLog.md) (1), [QuestTracker](../addons/QuestTracker.md) (1).

<a id="m-ispathquest"></a>
### IsPathQuest

`Quest:IsPathQuest()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getpathquesttype"></a>
### GetPathQuestType

`Quest:GetPathQuestType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcategory"></a>
### GetCategory

`Quest:GetCategory()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getepisode"></a>
### GetEpisode

`Quest:GetEpisode()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getminlevel"></a>
### GetMinLevel

`Quest:GetMinLevel()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettradeskillschematicsrequired"></a>
### GetTradeskillSchematicsRequired

`Quest:GetTradeskillSchematicsRequired()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isabletoadvanceinraid"></a>
### IsAbleToAdvanceInRaid

`Quest:IsAbleToAdvanceInRaid()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-displayobjectiveprogressbar"></a>
### DisplayObjectiveProgressBar

`Quest:DisplayObjectiveProgressBar()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 3 addons: [ContractTracker](../addons/ContractTracker.md) (2), [QuestLog](../addons/QuestLog.md) (2), [QuestTracker](../addons/QuestTracker.md) (2).

<a id="m-getchatlinkstring"></a>
### GetChatLinkString

`Quest:GetChatLinkString()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmapregions"></a>
### GetMapRegions

`Quest:GetMapRegions()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-lt"></a>
### __lt

`Quest:__lt()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gt"></a>
### __gt

`Quest:__gt()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`Quest:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`Quest:__gc()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isoptionalforepisode"></a>
### IsOptionalForEpisode

`Quest:IsOptionalForEpisode()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [QuestLog](../addons/QuestLog.md) (3).

<a id="m-getzoneid"></a>
### GetZoneId

`Quest:GetZoneId()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isimbuementquest"></a>
### IsImbuementQuest

`Quest:IsImbuementQuest()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [QuestTracker](../addons/QuestTracker.md) (4).

<a id="m-iscontract"></a>
### IsContract

`Quest:IsContract()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isonlyadvanceinpvp"></a>
### IsOnlyAdvanceInPvp

`Quest:IsOnlyAdvanceInPvp()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isbreadcrumb"></a>
### IsBreadcrumb

`Quest:IsBreadcrumb()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [QuestTracker](../addons/QuestTracker.md) (1).

<a id="m-getrepeatperiod"></a>
### GetRepeatPeriod

`Quest:GetRepeatPeriod()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdistance"></a>
### GetDistance

`Quest:GetDistance()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for Quest or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`IgnoreProximityFilter`](#fn-ignoreproximityfilter), [`IsPvPQuest`](#fn-ispvpquest), [`ShouldHideFromQuestLog`](#fn-shouldhidefromquestlog)

## Enumerations

- **Quest.QuestRepeatPeriod**: `None`, `Daily`, `Weekly`, `Monthly`, `Yearly`

## Constants

`QuestRepeatPeriod`, `Quest2RewardType_Item`, `Quest2RewardType_Reputation`, `Quest2RewardType_Money`, `Quest2RewardType_TradeSkillXp`, `Quest2RewardType_GrantTradeskill`, `Quest2RewardType_AccountItem`, `Quest2RewardType_AccountCurrency`, `QuestState_Unknown`, `QuestState_Accepted`, `QuestState_Achieved`, `QuestState_Completed`, `QuestState_Botched`, `QuestState_Mentioned`, `QuestState_Abandoned`, `QuestState_Ignored`, `kQuestInvalidChecklistIndex`, `kQuestMaxObjective`, `kQuestInvalidObjectiveIdx`, `kQuestInvalidQuestId`, `kQuestShareAcceptTimeoutMs`
