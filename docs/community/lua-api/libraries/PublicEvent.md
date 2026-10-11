# PublicEvent

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `pe`

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 9 | 30 | 0 | 1 | 80 | 16 |

## Functions

[is](#fn-is) · [GetActiveEvents](#fn-getactiveevents) · [GetActiveVote](#fn-getactivevote) · [CastVote](#fn-castvote) · [CanVote](#fn-canvote) · [GetEndMessage](#fn-getendmessage) · [GetMapZone](#fn-getmapzone) · [IsPriorityDisplay](#fn-isprioritydisplay) · [ShouldUseCustomTracker](#fn-shouldusecustomtracker)

## Methods

[GetName](#m-getname) · [IsActive](#m-isactive) · [GetObjectives](#m-getobjectives) · [GetElapsedTime](#m-getelapsedtime) · [GetTotalTime](#m-gettotaltime) · [GetJoinedTeam](#m-getjoinedteam) · [GetTeamCount](#m-getteamcount) · [GetLocations](#m-getlocations) · [ShowHintArrow](#m-showhintarrow) · [GetMapRegions](#m-getmapregions) · [GetTrackedUnits](#m-gettrackedunits) · [GetLiveStats](#m-getlivestats) · [HasLiveStats](#m-haslivestats) · [GetMyStats](#m-getmystats) · [GetTrackedSpawns](#m-gettrackedspawns) · [GetEventType](#m-geteventtype) · [GetParentEvent](#m-getparentevent) · [GetRewardType](#m-getrewardtype) · [GetRewardThreshold](#m-getrewardthreshold) · [ShouldShowOnMiniMapEdge](#m-shouldshowonminimapedge) · [RequestScoreboard](#m-requestscoreboard) · [__eq](#m-eq) · [__gc](#m-gc) · [GetObjective](#m-getobjective) · [GetLiveEvent](#m-getliveevent) · [PrepareInfractionReport](#m-prepareinfractionreport) · [GetStat](#m-getstat) · [GetId](#m-getid) · [GetStatsToDisplay](#m-getstatstodisplay) · [ShouldShowMedalsUI](#m-shouldshowmedalsui)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with PublicEvent by name or because one of its functions fires them in the client binary.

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

`PublicEvent.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [ZoneMap](../addons/ZoneMap.md) (3).

<a id="fn-getactiveevents"></a>
### GetActiveEvents

`PublicEvent.GetActiveEvents()`

*Docs flags:* Incomplete

*Used by shipped addons:* 18 call sites in 12 addons: [MatchTracker](../addons/MatchTracker.md) (5), [MiniMap](../addons/MiniMap.md) (2), [PubliceventTracker](../addons/PubliceventTracker.md) (2), [AdventureClueTracker](../addons/AdventureClueTracker.md) (1), [AdventureMalgrave](../addons/AdventureMalgrave.md) (1), [AdventureNorthernWilds](../addons/AdventureNorthernWilds.md) (1), [AdventureWhitevale](../addons/AdventureWhitevale.md) (1), [DungeonMedals](../addons/DungeonMedals.md) (1), [Protogames](../addons/Protogames.md) (1), [PublicEventStats](../addons/PublicEventStats.md) (1), [Sabotage](../addons/Sabotage.md) (1), [Warplots](../addons/Warplots.md) (1).

<a id="fn-getactivevote"></a>
### GetActiveVote

`PublicEvent.GetActiveVote()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [PublicEventVote](../addons/PublicEventVote.md) (2).

<a id="fn-castvote"></a>
### CastVote

`PublicEvent.CastVote()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientPublicEventVote` (0x6EE).

*Used by shipped addons:* 1 call site in 1 addon: [PublicEventVote](../addons/PublicEventVote.md) (1).

<a id="fn-canvote"></a>
### CanVote

`PublicEvent.CanVote()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PublicEventVote](../addons/PublicEventVote.md) (1).

<a id="fn-getendmessage"></a>
### GetEndMessage

`PublicEvent.GetEndMessage()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmapzone"></a>
### GetMapZone

`PublicEvent.GetMapZone()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isprioritydisplay"></a>
### IsPriorityDisplay

`PublicEvent.IsPriorityDisplay()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-shouldusecustomtracker"></a>
### ShouldUseCustomTracker

`PublicEvent.ShouldUseCustomTracker()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getname"></a>
### GetName

`PublicEvent:GetName()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isactive"></a>
### IsActive

`PublicEvent:IsActive()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getobjectives"></a>
### GetObjectives

`PublicEvent:GetObjectives()`

*Docs flags:* Incomplete

*Used by shipped addons:* 11 call sites in 5 addons: [MiniMap](../addons/MiniMap.md) (3), [PubliceventTracker](../addons/PubliceventTracker.md) (3), [ZoneMap](../addons/ZoneMap.md) (3), [MatchTracker](../addons/MatchTracker.md) (1), [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="m-getelapsedtime"></a>
### GetElapsedTime

`PublicEvent:GetElapsedTime()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettotaltime"></a>
### GetTotalTime

`PublicEvent:GetTotalTime()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getjoinedteam"></a>
### GetJoinedTeam

`PublicEvent:GetJoinedTeam()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 3 addons: [MatchTracker](../addons/MatchTracker.md) (2), [Sabotage](../addons/Sabotage.md) (1), [Warplots](../addons/Warplots.md) (1).

<a id="m-getteamcount"></a>
### GetTeamCount

`PublicEvent:GetTeamCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getlocations"></a>
### GetLocations

`PublicEvent:GetLocations()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-showhintarrow"></a>
### ShowHintArrow

`PublicEvent:ShowHintArrow()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmapregions"></a>
### GetMapRegions

`PublicEvent:GetMapRegions()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettrackedunits"></a>
### GetTrackedUnits

`PublicEvent:GetTrackedUnits()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getlivestats"></a>
### GetLiveStats

`PublicEvent:GetLiveStats()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 3 addons: [PublicEventStats](../addons/PublicEventStats.md) (4), [MatchTracker](../addons/MatchTracker.md) (1), [PubliceventTracker](../addons/PubliceventTracker.md) (1).

<a id="m-haslivestats"></a>
### HasLiveStats

`PublicEvent:HasLiveStats()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 3 addons: [PubliceventTracker](../addons/PubliceventTracker.md) (2), [MatchTracker](../addons/MatchTracker.md) (1), [PublicEventStats](../addons/PublicEventStats.md) (1).

<a id="m-getmystats"></a>
### GetMyStats

`PublicEvent:GetMyStats()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 3 addons: [PublicEventStats](../addons/PublicEventStats.md) (3), [MatchTracker](../addons/MatchTracker.md) (1), [PubliceventTracker](../addons/PubliceventTracker.md) (1).

<a id="m-gettrackedspawns"></a>
### GetTrackedSpawns

`PublicEvent:GetTrackedSpawns()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-geteventtype"></a>
### GetEventType

`PublicEvent:GetEventType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getparentevent"></a>
### GetParentEvent

`PublicEvent:GetParentEvent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getrewardtype"></a>
### GetRewardType

`PublicEvent:GetRewardType()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [PrimalMatrix](../addons/PrimalMatrix.md) (3).

<a id="m-getrewardthreshold"></a>
### GetRewardThreshold

`PublicEvent:GetRewardThreshold()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [DungeonMedals](../addons/DungeonMedals.md) (4).

<a id="m-shouldshowonminimapedge"></a>
### ShouldShowOnMiniMapEdge

`PublicEvent:ShouldShowOnMiniMapEdge()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MiniMap](../addons/MiniMap.md) (1).

<a id="m-requestscoreboard"></a>
### RequestScoreboard

`PublicEvent:RequestScoreboard(bRegister)`

Toggles whether the PublicEventLiveStatsUpdate event will fire for this public event.

| Parameter | Type | Description |
|---|---|---|
| `bRegister` | Boolean | Registers or unregisters the public event for the PublicEventLiveStatsUpdate event. |

*Remarks:* This is primarily done to throttle how often we should call the GetLiveStats event.

*Client binary trace:* sends `ClientPublicEventRequestScoreboard` (0x6FA).

*Used by shipped addons:* 3 call sites in 1 addon: [PublicEventStats](../addons/PublicEventStats.md) (3).

<a id="m-eq"></a>
### __eq

`PublicEvent:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`PublicEvent:__gc()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getobjective"></a>
### GetObjective

`PublicEvent:GetObjective()`

*Docs flags:* Incomplete

*Used by shipped addons:* 10 call sites in 4 addons: [MatchTracker](../addons/MatchTracker.md) (3), [Sabotage](../addons/Sabotage.md) (3), [Warplots](../addons/Warplots.md) (3), [Protogames](../addons/Protogames.md) (1).

<a id="m-getliveevent"></a>
### GetLiveEvent

`PublicEvent:GetLiveEvent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-prepareinfractionreport"></a>
### PrepareInfractionReport

`PublicEvent:PrepareInfractionReport()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getstat"></a>
### GetStat

`PublicEvent:GetStat()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [DungeonMedals](../addons/DungeonMedals.md) (2).

<a id="m-getid"></a>
### GetId

`PublicEvent:GetId()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getstatstodisplay"></a>
### GetStatsToDisplay

`PublicEvent:GetStatsToDisplay()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PublicEventStats](../addons/PublicEventStats.md) (1).

<a id="m-shouldshowmedalsui"></a>
### ShouldShowMedalsUI

`PublicEvent:ShouldShowMedalsUI()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [DungeonMedals](../addons/DungeonMedals.md) (1).

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for PublicEvent or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetEndMessage`](#fn-getendmessage), [`GetMapZone`](#fn-getmapzone), [`IsPriorityDisplay`](#fn-isprioritydisplay), [`ShouldUseCustomTracker`](#fn-shouldusecustomtracker)

## Enumerations

- **PublicEvent.PublicEventStatType**: `Damage`, `Hits`, `Haters`, `Kills`, `Deaths`, `Healed`, `Contributions`, `DamageReceived`, `HealingReceived`, `Assists`, `Saves`, `Overhealed`, `OverhealingReceived`, `MedalPoints`, `MaxMultiKill`, `LongestImpulse`, `LongestLife`, `KillStreak`, `CustomStat00`, `CustomStat01`, `CustomStat02`, `CustomStat03`, `CustomStat04`, `CustomStat05`

## Constants

`PublicEventStatType`, `PublicEventParticipantRemoveReason_Logout`, `PublicEventParticipantRemoveReason_CompleteSuccess`, `PublicEventParticipantRemoveReason_CompleteFailure`, `PublicEventParticipantRemoveReason_LeftArea`, `PublicEventRewardTier_None`, `PublicEventRewardTier_Bronze`, `PublicEventRewardTier_Silver`, `PublicEventRewardTier_Gold`, `PublicEventRewardType_None`, `PublicEventRewardType_Individual`, `PublicEventRewardType_Speed`, `PublicEventRewardType_Completion`, `PublicEventRewardType_Nightmare`, `PublicEventRewardType_Script`, `PublicEventType_WorldEvent`, `PublicEventType_Dungeon`, `PublicEventType_PVP_Warplot`, `PublicEventType_PVP_Battleground_Vortex`, `PublicEventType_PVP_Battleground_HoldTheLine`, `PublicEventType_PVP_Battleground_Cannon`, `PublicEventType_PVP_Battleground_Sabotage`, `PublicEventType_Adventure_Malgrave`, `PublicEventType_Adventure_Hycrest`, `PublicEventType_Adventure_Skywatch`, `PublicEventType_Adventure_Whitevale`, `PublicEventType_Adventure_Galeras`, `PublicEventType_Adventure_Astrovoid`, `PublicEventType_Adventure_Farside`, `PublicEventType_PVP_Arena`, `PublicEventType_SubEvent`, `PublicEventType_Adventure_NorthernWilds`, `PublicEventType_LiveEvent`, `PublicEventType_Adventure_LevianBay`, `PublicEventType_Shiphand`, `PublicEventType_NonCombatEvent`, `PublicEventStatus_Inactive`, `PublicEventStatus_Active`, `PublicEventStatus_Failed`, `PublicEventStatus_Succeeded`, `PublicEventObjectiveNotificationMode_Normal`, `PublicEventObjectiveNotificationMode_LowTime`, `PublicEventObjectiveNotificationMode_Warn`, `PublicEventObjectiveNotificationMode_Serious`, `PublicEventObjectiveNotificationMode_Critical`, `PublicEventObjectiveNotificationMode_Achieving`, `PublicEventObjectiveCategory_Main`, `PublicEventObjectiveCategory_Optional`, `PublicEventObjectiveCategory_PlayerPath`, `PublicEventObjectiveCategory_Challenge`, `PublicEventObjectiveType_KillTargetGroup`, `PublicEventObjectiveType_KillEventUnit`, `PublicEventObjectiveType_CollectItem`, `PublicEventObjectiveType_ActivateTargetGroup`, `PublicEventObjectiveType_ActivateTargetGroupChecklist`, `PublicEventObjectiveType_Script`, `PublicEventObjectiveType_ParticipantsInTriggerVolume`, `PublicEventObjectiveType_InteractDepot`, `PublicEventObjectiveType_KillEventObjectiveUnit`, `PublicEventObjectiveType_ScriptWithoutCount`, `PublicEventObjectiveType_KillOtherTeam`, `PublicEventObjectiveType_ControlPointDefend`, `PublicEventObjectiveType_DefendObjectiveUnits`, `PublicEventObjectiveType_TimedWin`, `PublicEventObjectiveType_KillClusterTargetGroup`, `PublicEventObjectiveType_KillClusterEventUnit`, `PublicEventObjectiveType_KillClusterEventObjectiveUnit`, `PublicEventObjectiveType_TalkTo`, `PublicEventObjectiveType_TalkToChecklist`, `PublicEventObjectiveType_Turnstile`, `PublicEventObjectiveType_Exterminate`, `PublicEventObjectiveType_ResourcePool`, `PublicEventObjectiveType_VirtualCollect`, `PublicEventObjectiveType_ContestedArea`, `PublicEventObjectiveType_ScriptWithoutMax`, `PublicEventObjectiveType_State`, `PublicEventObjectiveType_GatherResource`, `PublicEventObjectiveType_CapturePointDefend`, `PublicEventObjectiveType_CapturePoint`, `PublicEventObjectiveType_BombDeployment`, `PublicEventObjectiveType_VictoryPool`
