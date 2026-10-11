# MatchMakingLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Undocumented

Not in the client's bundled docs, which predate this library. Function names come from shipped addon usage and the client's Lua registration table; signatures are not documented.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 15 | 0 | 0 | 0 | 34 | 3 |

## Functions

[CanLeaveQueueAsGroup](#fn-canleavequeueasgroup) · [CanQueueAsGroup](#fn-canqueueasgroup) · [GetEligibleRoles](#fn-geteligibleroles) · [GetMatchMakingEntries](#fn-getmatchmakingentries) · [GetMatchQueueResultString](#fn-getmatchqueueresultstring) · [GetPenalizedPartyMembers](#fn-getpenalizedpartymembers) · [GetPvpRatingByType](#fn-getpvpratingbytype) · [GetPvpSeason](#fn-getpvpseason) · [GetQueuedEntries](#fn-getqueuedentries) · [GetSelectedEntry](#fn-getselectedentry) · [IsQueuedAsGroupForMatching](#fn-isqueuedasgroupformatching) · [IsQueuedForMatching](#fn-isqueuedformatching) · [LeaveAllQueues](#fn-leaveallqueues) · [Queue](#fn-queue) · [QueueAsGroup](#fn-queueasgroup)

## Related global events

The client documents most events in a single global namespace. These are associated with MatchMakingLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [Dialog_ShowPvpFlagWarningChanged](../events/D.md#ev-dialog-showpvpflagwarningchanged) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericError](../events/G.md#ev-genericerror) | Fires whenever the player causes a generic error that is flashed on the screen. | traced (direct) | ServerGenericError, Msg_0x110, ServerHousingResult … |
| [GenericEvent_ReportPlayerPvP](../events/G.md#ev-genericevent-reportplayerpvp) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Generic_MatchMaker_ToggleCombatRole](../events/G.md#ev-generic-matchmaker-togglecombatrole) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GuildPvp](../events/G.md#ev-guildpvp) | Fires whenever an Arena Team's or Warparty's win/loss record or rating has updated. | traced (direct) | ServerGuildPvpStatsUpdate |
| [HideInstanceGameModeDialog](../events/H.md#ev-hideinstancegamemodedialog) | Fires whenever the the player moves away from an instance portal or teleporter after receiving a ShowInstanceGameModeDialog event. | traced (direct) | ServerHideInstanceGameModeDialog |
| [MatchEntered](../events/M.md#ev-matchentered) | Fired whenever the player enters a PvP Match. | traced (direct) | ServerMatchingMatchEntered |
| [MatchExited](../events/M.md#ev-matchexited) | Fires whenever the player leaves a PvP Match. | traced (direct) | ServerMatchingMatchExited |
| [MatchFinished](../events/M.md#ev-matchfinished) | Fires when the PvP Match ends. | traced (direct) | ServerMatchingMatchFinished |
| [MatchJoined](../events/M.md#ev-matchjoined) | Fires when the player initially joins a match. | traced (direct) | ServerMatchingMatchJoined |
| [MatchLeft](../events/M.md#ev-matchleft) | Fires whenever the player leaves the matching game. | traced (direct) | ServerMatchingMatchLeft, ServerMatchingQueueResultAnnounce, ServerMatchingQueueStatus |
| [MatchLookingForReplacements](../events/M.md#ev-matchlookingforreplacements) | Fires when an existing group starts looking for replacements. This event is the result of the MatchingGame:LookForReplacements() function s… | traced (direct) | ServerMatchingGroupIsQueued |
| [MatchStoppedLookingForReplacements](../events/M.md#ev-matchstoppedlookingforreplacements) | Fires whenever a group that is looking for replacements fills or in response to MatchingGame:StopLookingForReplacements() | traced (direct) | ServerMatchingLeftQueue |
| [MatchVoteKickBegin](../events/M.md#ev-matchvotekickbegin) | Fires in response to someone in the group starting a vote to kick another player from the group using the MatchingGame:InitiateVoteToKick()… | traced (direct) | ServerMatchingMatchVoteKickBegin |
| [MatchVoteKickEnd](../events/M.md#ev-matchvotekickend) | Fires when the server determines that a vote to kick a player has finished or was canceled. | traced (direct) | ServerMatchingMatchVoteKickCancelled, ServerMatchingMatchVoteKickFailed, ServerMatchingMatchVoteKickSucceeded |
| [MatchVoteSurrenderBegin](../events/M.md#ev-matchvotesurrenderbegin) | Fires whenever a call to MatchingGame:InitiateVoteToSurrender() is successfully called by someone on the player's team during a PvP match. | traced (direct) | ServerMatchingMatchVoteSurrenderBegin |
| [MatchVoteSurrenderEnd](../events/M.md#ev-matchvotesurrenderend) | Fires when the server determines that a vote to surrender a PvP match has finished or was canceled. | traced (direct) | ServerMatchingMatchVoteSurrenderFailed |
| [MatchingAverageWaitTimeUpdated](../events/M.md#ev-matchingaveragewaittimeupdated) | Fires whenever the server recognizes a change in the average wait time for the Match the player is queued for. | traced (direct) | ServerMatchingAverageWaitTimeUpdate |
| [MatchingCancelPendingGame](../events/M.md#ev-matchingcancelpendinggame) | Fires whenever a player fails to respond to a pending Match notification before it times out or a member of the group declines to join the… | traced (direct) | ServerMatchingMatchReadyCancel, ServerMatchingQueueResultAnnounce |
| [MatchingEligibilityChanged](../events/M.md#ev-matchingeligibilitychanged) | Fires whenever a group member's eligibility for the dungeon that the group is queued for changes. | inferred from naming | (inferred) ServerMatchingEligibilityChanged |
| [MatchingGamePendingUpdate](../events/M.md#ev-matchinggamependingupdate) | Fires whenever players that were sent the pending game notification accept or decline to join the match. | traced (direct) | ServerMatchingMatchInProgressReady, ServerMatchingMatchParticipantCountUpdate |
| [MatchingGameReady](../events/M.md#ev-matchinggameready) | Fires whenever the player is able to join a matching game. | traced (direct) | ServerMatchingMatchInProgressReady, ServerMatchingMatchReady |
| [MatchingGameRespondedToPending](../events/M.md#ev-matchinggamerespondedtopending) |  | unknown |  |
| [MatchingJoinQueue](../events/M.md#ev-matchingjoinqueue) | Fires whenever the player successfully joins a matching queue. | traced (direct) | ServerMatchingQueueJoin |
| [MatchingLeaveQueue](../events/M.md#ev-matchingleavequeue) | Fires whenever the player successfully leaves a matching queue, declines to join a pending match, or allows a pending match notification to… | traced (indirect) | ServerMatchingQueueResultAnnounce, ServerMatchingQueueStatus |
| [MatchingPenaltyUpdated](../events/M.md#ev-matchingpenaltyupdated) | *(not in the client docs)* | traced (direct) | Msg_0x436, ServerMatchingPenaltyUpdated |
| [MatchingPvpInactivityAlert](../events/M.md#ev-matchingpvpinactivityalert) | Fires at regular intervals if the player is AFK in a PvP match. This is triggered when the player has 2 minutes, 1 minute, 30 seconds, and… | traced (direct) | ServerMatchingPvpInactivityAlert |
| [MatchingRoleCheckCanceled](../events/M.md#ev-matchingrolecheckcanceled) |  | traced (direct) | ServerMatchingQueueResultAnnounce |
| [MatchingRoleCheckHidden](../events/M.md#ev-matchingrolecheckhidden) | Fires if the player is the one who joined the queue for a dungeon or adventure. If the player is part of a group that joined the queue toge… | unknown |  |
| [MatchingRoleCheckStarted](../events/M.md#ev-matchingrolecheckstarted) | Fires when a group queues for a dungeon or adventure or when they look for new members from the queue. | traced (direct) | ServerMatchingRoleCheckStarted |
| [OptionsInterface_ShowPvpFlagWarningChanged](../events/O.md#ev-optionsinterface-showpvpflagwarningchanged) | *(not in the client docs)* | addon (Lua generic event) |  |
| [PvP_CTF_FlagCollected](../events/P.md#ev-pvp-ctf-flagcollected) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_CTF_FlagDropped](../events/P.md#ev-pvp-ctf-flagdropped) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_CTF_FlagRecovered](../events/P.md#ev-pvp-ctf-flagrecovered) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_CTF_FlagSocketed](../events/P.md#ev-pvp-ctf-flagsocketed) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_CTF_FlagSpawned](../events/P.md#ev-pvp-ctf-flagspawned) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_CTF_FlagStolen](../events/P.md#ev-pvp-ctf-flagstolen) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_CTF_FlagStolenDroppedCollected](../events/P.md#ev-pvp-ctf-flagstolendroppedcollected) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_CTF_NeutralDespawned](../events/P.md#ev-pvp-ctf-neutraldespawned) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_HTL_CaptureModifier](../events/P.md#ev-pvp-htl-capturemodifier) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_HTL_PrepPhase](../events/P.md#ev-pvp-htl-prepphase) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_HTL_Respawn](../events/P.md#ev-pvp-htl-respawn) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_HTL_TimeToBeat](../events/P.md#ev-pvp-htl-timetobeat) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvpKillNotification](../events/P.md#ev-pvpkillnotification) | Fires when a player is killed in PvP. | traced (direct) | ServerMatchingPvpKillNotification |
| [PvpRatingUpdated](../events/P.md#ev-pvpratingupdated) | Fires whenever a player's or PvP team's rating changes. | traced (direct) | ServerPvpRatingUpdate, ServerMatchingPvpRatingUpdated |
| [RequestShowPvpFlagWarningState](../events/R.md#ev-requestshowpvpflagwarningstate) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ShowInstanceGameModeDialog](../events/S.md#ev-showinstancegamemodedialog) | Fires whenever a player should be shown the instance difficulty window. This is primarily used when a player attempts to enter an adventure… | traced (indirect) | ServerShowInstanceGameModeDialog |
| [SuggestedContent_ShowMatch](../events/S.md#ev-suggestedcontent-showmatch) | *(not in the client docs)* | addon (Lua generic event) |  |
| [UnitPvpFlagsChanged](../events/U.md#ev-unitpvpflagschanged) | Fires whenever a nearby player changes their PvP flag state. | traced (direct) | ServerPvpCooldownClear, ServerPvpCooldownUpdate, ServerUnitPvpStateChange |
| [WarPartyMatchResults](../events/W.md#ev-warpartymatchresults) | Fires when a Warplot match ends. This event is sent to every player involved in the match. | traced (direct) | ServerWarPartyMatchResults |
| [WarplotBattleStateChanged](../events/W.md#ev-warplotbattlestatechanged) | Fires when the player enters the warplot or when one of the warparty's plugs is destroyed. | unknown |  |

## Function reference

<a id="fn-canleavequeueasgroup"></a>
### CanLeaveQueueAsGroup

`MatchMakingLib.CanLeaveQueueAsGroup()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-canqueueasgroup"></a>
### CanQueueAsGroup

`MatchMakingLib.CanQueueAsGroup()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 1 addon: [MatchMaker](../addons/MatchMaker.md) (2).

<a id="fn-geteligibleroles"></a>
### GetEligibleRoles

`MatchMakingLib.GetEligibleRoles()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 1 addon: [MatchMaker](../addons/MatchMaker.md) (2).

<a id="fn-getmatchmakingentries"></a>
### GetMatchMakingEntries

`MatchMakingLib.GetMatchMakingEntries()`

*Docs flags:* Undocumented

*Used by shipped addons:* 6 call sites in 2 addons: [Leaderboards](../addons/Leaderboards.md) (4), [MatchMaker](../addons/MatchMaker.md) (2).

<a id="fn-getmatchqueueresultstring"></a>
### GetMatchQueueResultString

`MatchMakingLib.GetMatchQueueResultString()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 1 addon: [MatchMaker](../addons/MatchMaker.md) (2).

<a id="fn-getpenalizedpartymembers"></a>
### GetPenalizedPartyMembers

`MatchMakingLib.GetPenalizedPartyMembers()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientPlayerInfoRequest` (0x597).

*Used by shipped addons:* 3 call sites in 1 addon: [MatchMaker](../addons/MatchMaker.md) (3).

<a id="fn-getpvpratingbytype"></a>
### GetPvpRatingByType

`MatchMakingLib.GetPvpRatingByType()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-getpvpseason"></a>
### GetPvpSeason

`MatchMakingLib.GetPvpSeason()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 2 addons: [Leaderboards](../addons/Leaderboards.md) (1), [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-getqueuedentries"></a>
### GetQueuedEntries

`MatchMakingLib.GetQueuedEntries()`

*Docs flags:* Undocumented

*Used by shipped addons:* 6 call sites in 1 addon: [MatchMaker](../addons/MatchMaker.md) (6).

<a id="fn-getselectedentry"></a>
### GetSelectedEntry

`MatchMakingLib.GetSelectedEntry()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isqueuedasgroupformatching"></a>
### IsQueuedAsGroupForMatching

`MatchMakingLib.IsQueuedAsGroupForMatching()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-isqueuedformatching"></a>
### IsQueuedForMatching

`MatchMakingLib.IsQueuedForMatching()`

*Docs flags:* Undocumented

*Used by shipped addons:* 5 call sites in 2 addons: [MatchMaker](../addons/MatchMaker.md) (4), [MiniMap](../addons/MiniMap.md) (1).

<a id="fn-leaveallqueues"></a>
### LeaveAllQueues

`MatchMakingLib.LeaveAllQueues()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientMatchingQueueLeaveAll` (0x5B4).

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-queue"></a>
### Queue

`MatchMakingLib.Queue()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientMatchingQueueRandom` (0x5F8), `ClientMatchingQueue` (0x5EF); fires [GenericError](../events/G.md#ev-genericerror).

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-queueasgroup"></a>
### QueueAsGroup

`MatchMakingLib.QueueAsGroup()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientMatchingQueueRandom` (0x5F8), `ClientMatchingQueue` (0x5EF); fires [GenericError](../events/G.md#ev-genericerror).

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).
