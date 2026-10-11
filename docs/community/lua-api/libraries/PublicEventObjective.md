# PublicEventObjective

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `peo`

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 4 | 36 | 0 | 0 | 67 | 10 |

## Functions

[is](#fn-is) · [GetDisplayOrder](#fn-getdisplayorder) · [GetJoinMessage](#fn-getjoinmessage) · [GetStartMessage](#fn-getstartmessage)

## Methods

[GetDescription](#m-getdescription) · [GetShortDescription](#m-getshortdescription) · [GetSpell](#m-getspell) · [GetStatus](#m-getstatus) · [GetElapsedTime](#m-getelapsedtime) · [GetTotalTime](#m-gettotaltime) · [GetCount](#m-getcount) · [ShowPercent](#m-showpercent) · [GetRequiredCount](#m-getrequiredcount) · [GetTeam](#m-getteam) · [GetLocations](#m-getlocations) · [ShowHintArrow](#m-showhintarrow) · [GetObjectiveType](#m-getobjectivetype) · [GetNotificationMode](#m-getnotificationmode) · [ShowHealthBar](#m-showhealthbar) · [GetOwningTeam](#m-getowningteam) · [GetMapRegions](#m-getmapregions) · [GetEvent](#m-getevent) · [IsBusy](#m-isbusy) · [ShouldShowOnMinimap](#m-shouldshowonminimap) · [GetTrackedUnits](#m-gettrackedunits) · [IsHidden](#m-ishidden) · [GetCategory](#m-getcategory) · [ShouldShowRequiredCount](#m-shouldshowrequiredcount) · [GetParentObjective](#m-getparentobjective) · [GetContestedAreaOwningTeam](#m-getcontestedareaowningteam) · [GetContestedAreaRatio](#m-getcontestedarearatio) · [GetVirtualDepotItems](#m-getvirtualdepotitems) · [ShouldShowOnMinimapEdge](#m-shouldshowonminimapedge) · [GetWarplotLocation](#m-getwarplotlocation) · [__eq](#m-eq) · [__gc](#m-gc) · [GetObjectiveId](#m-getobjectiveid) · [GetLiveEventSummary](#m-getliveeventsummary) · [GetMedalPoints](#m-getmedalpoints) · [GetLiveEventName](#m-getliveeventname)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with PublicEventObjective by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [PublicEventBombDropped](../events/P.md#ev-publiceventbombdropped) |  | traced (direct) | ServerPublicEventBombDropped |
| [PublicEventBombStatus](../events/P.md#ev-publiceventbombstatus) |  | traced (direct) | ServerPublicEventBombStatus |
| [PublicEventCleared](../events/P.md#ev-publiceventcleared) | Fires whenever a PublicEvent is removed from the player's list of active events. | client-internal |  |
| [PublicEventEnd](../events/P.md#ev-publiceventend) | Fires when a public event ends. | inferred from naming | (inferred) ServerPublicEventEnd |
| [PublicEventInitiateVote](../events/P.md#ev-publiceventinitiatevote) | Fires whenever the public event requires the group to vote on a decision before progressing. | traced (direct) | ServerPublicEventVoteInitate, ServerPublicEventDetailedVoteInitiate |
| [PublicEventLeave](../events/P.md#ev-publiceventleave) | Fires whenever the player leaves a public event area or zone. | inferred from naming | (inferred) ServerPublicEventLeave |
| [PublicEventLiveStatsUpdate](../events/P.md#ev-publiceventlivestatsupdate) | Fires once per second during events with live stats, such as PvP matches. | client-internal |  |
| [PublicEventLocationAdded](../events/P.md#ev-publiceventlocationadded) | Fires whenever a new location is added to a public event. | client-internal |  |
| [PublicEventLocationRemoved](../events/P.md#ev-publiceventlocationremoved) | Fires whenever a location is removed from the public event. | client-internal |  |
| [PublicEventObjectiveJoinedMessage](../events/P.md#ev-publiceventobjectivejoinedmessage) | *(not in the client docs)* | client-internal |  |
| [PublicEventObjectiveLocationAdded](../events/P.md#ev-publiceventobjectivelocationadded) | Fires whenever a location is added to a public event objective. | client-internal |  |
| [PublicEventObjectiveLocationRemoved](../events/P.md#ev-publiceventobjectivelocationremoved) | Fires whenever a location is removed from an objective. | client-internal |  |
| [PublicEventObjectiveStartMessage](../events/P.md#ev-publiceventobjectivestartmessage) | *(not in the client docs)* | traced (direct) | ServerPublicEventObjectiveStart |
| [PublicEventObjectiveUpdate](../events/P.md#ev-publiceventobjectiveupdate) | Fires whenever a player progresses a public event objective. | inferred from naming | (inferred) ServerPublicEventObjectiveUpdate |
| [PublicEventStart](../events/P.md#ev-publiceventstart) | Fires whenever a public event begins. | inferred from naming | (inferred) ServerPublicEventStart |
| [PublicEventStatsUpdate](../events/P.md#ev-publiceventstatsupdate) | Fires whenever players' public event stats update. | inferred from naming | (inferred) ServerPublicEventStatsUpdate |
| [PublicEventUnitUpdate](../events/P.md#ev-publiceventunitupdate) |  | traced (direct) | ServerPublicEventUnitAdd, ServerPublicEventUnitUpdate |
| [PublicEventUpdate](../events/P.md#ev-publiceventupdate) | Fires whenever a public event updates. | client-internal |  |
| [PublicEventVoteEnded](../events/P.md#ev-publiceventvoteended) | Fires when every member of a group has voted when the public event requires it, or when the voting timer runs out. | traced (direct) | ServerPublicEventVoteEnd |
| [PublicEventVoteTallied](../events/P.md#ev-publiceventvotetallied) | Fires whenever a group member selections an option during a public event vote. | traced (direct) | ServerPublicEventVoteTally |
| [ToggleShowPublicEvents](../events/T.md#ev-toggleshowpublicevents) | *(not in the client docs)* | unknown |  |
| [ZoneMap_OpenMapToPublicEvent](../events/Z.md#ev-zonemap-openmaptopublicevent) | *(not in the client docs)* | addon (Lua generic event) |  |

## Function reference

<a id="fn-is"></a>
### is

`PublicEventObjective.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [ZoneMap](../addons/ZoneMap.md) (4).

<a id="fn-getdisplayorder"></a>
### GetDisplayOrder

`PublicEventObjective.GetDisplayOrder()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getjoinmessage"></a>
### GetJoinMessage

`PublicEventObjective.GetJoinMessage()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getstartmessage"></a>
### GetStartMessage

`PublicEventObjective.GetStartMessage()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getdescription"></a>
### GetDescription

`PublicEventObjective:GetDescription()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getshortdescription"></a>
### GetShortDescription

`PublicEventObjective:GetShortDescription()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 4 addons: [PublicEventStats](../addons/PublicEventStats.md) (2), [PubliceventTracker](../addons/PubliceventTracker.md) (2), [MiniMap](../addons/MiniMap.md) (1), [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="m-getspell"></a>
### GetSpell

`PublicEventObjective:GetSpell()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getstatus"></a>
### GetStatus

`PublicEventObjective:GetStatus()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 4 addons: [PubliceventTracker](../addons/PubliceventTracker.md) (3), [MiniMap](../addons/MiniMap.md) (1), [WelcomeWindow](../addons/WelcomeWindow.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-getelapsedtime"></a>
### GetElapsedTime

`PublicEventObjective:GetElapsedTime()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettotaltime"></a>
### GetTotalTime

`PublicEventObjective:GetTotalTime()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcount"></a>
### GetCount

`PublicEventObjective:GetCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-showpercent"></a>
### ShowPercent

`PublicEventObjective:ShowPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 2 addons: [PubliceventTracker](../addons/PubliceventTracker.md) (3), [RewardIcons](../addons/RewardIcons.md) (2).

<a id="m-getrequiredcount"></a>
### GetRequiredCount

`PublicEventObjective:GetRequiredCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* 9 call sites in 6 addons: [Protogames](../addons/Protogames.md) (2), [PubliceventTracker](../addons/PubliceventTracker.md) (2), [Warplots](../addons/Warplots.md) (2), [MatchTracker](../addons/MatchTracker.md) (1), [RewardIcons](../addons/RewardIcons.md) (1), [Sabotage](../addons/Sabotage.md) (1).

<a id="m-getteam"></a>
### GetTeam

`PublicEventObjective:GetTeam()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 3 addons: [MatchTracker](../addons/MatchTracker.md) (1), [Sabotage](../addons/Sabotage.md) (1), [Warplots](../addons/Warplots.md) (1).

<a id="m-getlocations"></a>
### GetLocations

`PublicEventObjective:GetLocations()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-showhintarrow"></a>
### ShowHintArrow

`PublicEventObjective:ShowHintArrow()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getobjectivetype"></a>
### GetObjectiveType

`PublicEventObjective:GetObjectiveType()`

*Docs flags:* Incomplete

*Used by shipped addons:* 7 call sites in 2 addons: [PubliceventTracker](../addons/PubliceventTracker.md) (5), [RewardIcons](../addons/RewardIcons.md) (2).

<a id="m-getnotificationmode"></a>
### GetNotificationMode

`PublicEventObjective:GetNotificationMode()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-showhealthbar"></a>
### ShowHealthBar

`PublicEventObjective:ShowHealthBar()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [PubliceventTracker](../addons/PubliceventTracker.md) (3).

<a id="m-getowningteam"></a>
### GetOwningTeam

`PublicEventObjective:GetOwningTeam()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 3 addons: [Sabotage](../addons/Sabotage.md) (2), [Warplots](../addons/Warplots.md) (2), [MatchTracker](../addons/MatchTracker.md) (1).

<a id="m-getmapregions"></a>
### GetMapRegions

`PublicEventObjective:GetMapRegions()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getevent"></a>
### GetEvent

`PublicEventObjective:GetEvent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isbusy"></a>
### IsBusy

`PublicEventObjective:IsBusy()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PubliceventTracker](../addons/PubliceventTracker.md) (1).

<a id="m-shouldshowonminimap"></a>
### ShouldShowOnMinimap

`PublicEventObjective:ShouldShowOnMinimap()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettrackedunits"></a>
### GetTrackedUnits

`PublicEventObjective:GetTrackedUnits()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-ishidden"></a>
### IsHidden

`PublicEventObjective:IsHidden()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 3 addons: [PubliceventTracker](../addons/PubliceventTracker.md) (2), [PublicEventStats](../addons/PublicEventStats.md) (1), [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="m-getcategory"></a>
### GetCategory

`PublicEventObjective:GetCategory()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-shouldshowrequiredcount"></a>
### ShouldShowRequiredCount

`PublicEventObjective:ShouldShowRequiredCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getparentobjective"></a>
### GetParentObjective

`PublicEventObjective:GetParentObjective()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcontestedareaowningteam"></a>
### GetContestedAreaOwningTeam

`PublicEventObjective:GetContestedAreaOwningTeam()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PubliceventTracker](../addons/PubliceventTracker.md) (1).

<a id="m-getcontestedarearatio"></a>
### GetContestedAreaRatio

`PublicEventObjective:GetContestedAreaRatio()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PubliceventTracker](../addons/PubliceventTracker.md) (1).

<a id="m-getvirtualdepotitems"></a>
### GetVirtualDepotItems

`PublicEventObjective:GetVirtualDepotItems()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-shouldshowonminimapedge"></a>
### ShouldShowOnMinimapEdge

`PublicEventObjective:ShouldShowOnMinimapEdge()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MiniMap](../addons/MiniMap.md) (1).

<a id="m-getwarplotlocation"></a>
### GetWarplotLocation

`PublicEventObjective:GetWarplotLocation()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`PublicEventObjective:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`PublicEventObjective:__gc()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getobjectiveid"></a>
### GetObjectiveId

`PublicEventObjective:GetObjectiveId()`

*Docs flags:* Incomplete

*Used by shipped addons:* 11 call sites in 1 addon: [PubliceventTracker](../addons/PubliceventTracker.md) (11).

<a id="m-getliveeventsummary"></a>
### GetLiveEventSummary

`PublicEventObjective:GetLiveEventSummary()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmedalpoints"></a>
### GetMedalPoints

`PublicEventObjective:GetMedalPoints()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getliveeventname"></a>
### GetLiveEventName

`PublicEventObjective:GetLiveEventName()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for PublicEventObjective or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetDisplayOrder`](#fn-getdisplayorder), [`GetJoinMessage`](#fn-getjoinmessage), [`GetStartMessage`](#fn-getstartmessage)

## Constants

`PublicEventObjectiveType_BombDeployment`, `PublicEventStatus_Inactive`, `PublicEventStatus_Active`, `PublicEventStatus_Failed`, `PublicEventStatus_Succeeded`, `PublicEventObjectiveNotificationMode_Normal`, `PublicEventObjectiveNotificationMode_LowTime`, `PublicEventObjectiveNotificationMode_Warn`, `PublicEventObjectiveNotificationMode_Serious`, `PublicEventObjectiveNotificationMode_Critical`, `PublicEventObjectiveNotificationMode_Achieving`, `PublicEventObjectiveCategory_Main`, `PublicEventObjectiveCategory_Optional`, `PublicEventObjectiveCategory_PlayerPath`, `PublicEventObjectiveCategory_Challenge`, `PublicEventObjectiveType_KillTargetGroup`, `PublicEventObjectiveType_KillEventUnit`, `PublicEventObjectiveType_CollectItem`, `PublicEventObjectiveType_ActivateTargetGroup`, `PublicEventObjectiveType_ActivateTargetGroupChecklist`, `PublicEventObjectiveType_Script`, `PublicEventObjectiveType_ParticipantsInTriggerVolume`, `PublicEventObjectiveType_InteractDepot`, `PublicEventObjectiveType_KillEventObjectiveUnit`, `PublicEventObjectiveType_ScriptWithoutCount`, `PublicEventObjectiveType_KillOtherTeam`, `PublicEventObjectiveType_ControlPointDefend`, `PublicEventObjectiveType_DefendObjectiveUnits`, `PublicEventObjectiveType_TimedWin`, `PublicEventObjectiveType_KillClusterTargetGroup`, `PublicEventObjectiveType_KillClusterEventUnit`, `PublicEventObjectiveType_KillClusterEventObjectiveUnit`, `PublicEventObjectiveType_TalkTo`, `PublicEventObjectiveType_TalkToChecklist`, `PublicEventObjectiveType_Turnstile`, `PublicEventObjectiveType_Exterminate`, `PublicEventObjectiveType_ResourcePool`, `PublicEventObjectiveType_VirtualCollect`, `PublicEventObjectiveType_ContestedArea`, `PublicEventObjectiveType_ScriptWithoutMax`, `PublicEventObjectiveType_State`, `PublicEventObjectiveType_GatherResource`, `PublicEventObjectiveType_CapturePointDefend`, `PublicEventObjectiveType_CapturePoint`, `PublicEventObjectiveType_VictoryPool`
