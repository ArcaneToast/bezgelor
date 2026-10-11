# MatchingGame

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `match`

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 60 | 16 | 0 | 9 | 13 | 1 |

## Functions

[is](#fn-is) · [GetAvailableMatchingGames](#fn-getavailablematchinggames) · [LeaveMatchingQueue](#fn-leavematchingqueue) · [LeaveMatchingQueueAsGroup](#fn-leavematchingqueueasgroup) · [IsQueuedForMatching](#fn-isqueuedformatching) · [IsQueuedAsGroup](#fn-isqueuedasgroup) · [RespondToPendingGame](#fn-respondtopendinggame) · [IsInMatchingGame](#fn-isinmatchinggame) · [IsInPVPGame](#fn-isinpvpgame) · [IsInMatchingInstance](#fn-isinmatchinginstance) · [GetPVPMatchState](#fn-getpvpmatchstate) · [LeaveMatchingGame](#fn-leavematchinggame) · [TransferIntoMatchingGame](#fn-transferintomatchinggame) · [IsGamePending](#fn-isgamepending) · [GetPendingInfo](#fn-getpendinginfo) · [CanQueueAsGroup](#fn-canqueueasgroup) · [CanLeaveQueueAsGroup](#fn-canleavequeueasgroup) · [GetAverageWaitTime](#fn-getaveragewaittime) · [GetTimeInQueue](#fn-gettimeinqueue) · [GetEligibleRoles](#fn-geteligibleroles) · [GetSelectedRoles](#fn-getselectedroles) · [SelectRole](#fn-selectrole) · [IsRoleCheckActive](#fn-isrolecheckactive) · [ConfirmRole](#fn-confirmrole) · [DeclineRoleCheck](#fn-declinerolecheck) · [GetPvpRating](#fn-getpvprating) · [IsVoteKickActive](#fn-isvotekickactive) · [CastVoteKick](#fn-castvotekick) · [InitiateVoteToKick](#fn-initiatevotetokick) · [CanLookForReplacements](#fn-canlookforreplacements) · [IsLookingForReplacements](#fn-islookingforreplacements) · [LookForReplacements](#fn-lookforreplacements) · [StopLookingForReplacements](#fn-stoplookingforreplacements) · [IsWarpartyQueued](#fn-iswarpartyqueued) · [DoesRequestWarplotInit](#fn-doesrequestwarplotinit) · [Queue](#fn-queue) · [QueueAsGroup](#fn-queueasgroup) · [IsQueuedForRealmOnly](#fn-isqueuedforrealmonly) · [IsMatchingGameFinished](#fn-ismatchinggamefinished) · [IsVoteSurrenderActive](#fn-isvotesurrenderactive) · [CastVoteSurrender](#fn-castvotesurrender) · [InitiateVoteToSurrender](#fn-initiatevotetosurrender) · [GetWarPlotBattleState](#fn-getwarplotbattlestate) · [GetMatchingGameType](#fn-getmatchinggametype) · [GetSeasonForRatingType](#fn-getseasonforratingtype) · [GetMatchingGames](#fn-getmatchinggames) · [GetQueuedMatches](#fn-getqueuedmatches) · [CanVoteSurrender](#fn-canvotesurrender) · [GetCurrentMatchingGame](#fn-getcurrentmatchinggame) · [CanQueue](#fn-canqueue) · [GetInfo](#fn-getinfo) · [GetMatchHash](#fn-getmatchhash) · [GetQueuedRoles](#fn-getqueuedroles) · [GetRotationRewards](#fn-getrotationrewards) · [IsCurrentGame](#fn-iscurrentgame) · [IsMatchTeamQueued](#fn-ismatchteamqueued) · [IsPveGame](#fn-ispvegame) · [IsPvpGame](#fn-ispvpgame) · [LeaveQueue](#fn-leavequeue) · [LeaveQueueAsGroup](#fn-leavequeueasgroup)

## Methods

[GetName](#m-getname) · [GetDescription](#m-getdescription) · [IsRandom](#m-israndom) · [IsQueued](#m-isqueued) · [DoesGroupMeetRequirements](#m-doesgroupmeetrequirements) · [GetType](#m-gettype) · [GetMinLevel](#m-getminlevel) · [GetMaxLevel](#m-getmaxlevel) · [GetTeamSize](#m-getteamsize) · [GetMinGearScore](#m-getmingearscore) · [__eq](#m-eq) · [GetReward](#m-getreward) · [GetQueuedMatches](#m-getqueuedmatches) · [IsVeteran](#m-isveteran) · [GetGameId](#m-getgameid) · [GetRecommendedItemLevel](#m-getrecommendeditemlevel)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with MatchingGame by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [Dialog_ShowPvpFlagWarningChanged](../events/D.md#ev-dialog-showpvpflagwarningchanged) | *(not in the client docs)* | addon (Lua generic event) |  |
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

<a id="fn-is"></a>
### is

`MatchingGame.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getavailablematchinggames"></a>
### GetAvailableMatchingGames

`MatchingGame.GetAvailableMatchingGames()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-leavematchingqueue"></a>
### LeaveMatchingQueue

`MatchingGame.LeaveMatchingQueue()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-leavematchingqueueasgroup"></a>
### LeaveMatchingQueueAsGroup

`MatchingGame.LeaveMatchingQueueAsGroup()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isqueuedformatching"></a>
### IsQueuedForMatching

`MatchingGame.IsQueuedForMatching()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isqueuedasgroup"></a>
### IsQueuedAsGroup

`MatchingGame.IsQueuedAsGroup()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-respondtopendinggame"></a>
### RespondToPendingGame

`MatchingGame.RespondToPendingGame()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isinmatchinggame"></a>
### IsInMatchingGame

`MatchingGame.IsInMatchingGame()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isinpvpgame"></a>
### IsInPVPGame

`MatchingGame.IsInPVPGame()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isinmatchinginstance"></a>
### IsInMatchingInstance

`MatchingGame.IsInMatchingInstance()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getpvpmatchstate"></a>
### GetPVPMatchState

`MatchingGame.GetPVPMatchState()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-leavematchinggame"></a>
### LeaveMatchingGame

`MatchingGame.LeaveMatchingGame()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-transferintomatchinggame"></a>
### TransferIntoMatchingGame

`MatchingGame.TransferIntoMatchingGame()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isgamepending"></a>
### IsGamePending

`MatchingGame.IsGamePending()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getpendinginfo"></a>
### GetPendingInfo

`MatchingGame.GetPendingInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-canqueueasgroup"></a>
### CanQueueAsGroup

`MatchingGame.CanQueueAsGroup()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-canleavequeueasgroup"></a>
### CanLeaveQueueAsGroup

`MatchingGame.CanLeaveQueueAsGroup()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getaveragewaittime"></a>
### GetAverageWaitTime

`MatchingGame.GetAverageWaitTime()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gettimeinqueue"></a>
### GetTimeInQueue

`MatchingGame.GetTimeInQueue()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-geteligibleroles"></a>
### GetEligibleRoles

`MatchingGame.GetEligibleRoles()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getselectedroles"></a>
### GetSelectedRoles

`MatchingGame.GetSelectedRoles()`

*Docs flags:* Incomplete

*Remarks:* Known Issue: The values returned from this function carry over to characters with the same name on the same realm and same account. Because of this, the selected roles may be different than the roles the new character is eligible for.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-selectrole"></a>
### SelectRole

`MatchingGame.SelectRole()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isrolecheckactive"></a>
### IsRoleCheckActive

`MatchingGame.IsRoleCheckActive()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-confirmrole"></a>
### ConfirmRole

`MatchingGame.ConfirmRole()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-declinerolecheck"></a>
### DeclineRoleCheck

`MatchingGame.DeclineRoleCheck()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getpvprating"></a>
### GetPvpRating

`MatchingGame.GetPvpRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isvotekickactive"></a>
### IsVoteKickActive

`MatchingGame.IsVoteKickActive()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-castvotekick"></a>
### CastVoteKick

`MatchingGame.CastVoteKick()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-initiatevotetokick"></a>
### InitiateVoteToKick

`MatchingGame.InitiateVoteToKick()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-canlookforreplacements"></a>
### CanLookForReplacements

`MatchingGame.CanLookForReplacements()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-islookingforreplacements"></a>
### IsLookingForReplacements

`MatchingGame.IsLookingForReplacements()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-lookforreplacements"></a>
### LookForReplacements

`MatchingGame.LookForReplacements()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-stoplookingforreplacements"></a>
### StopLookingForReplacements

`MatchingGame.StopLookingForReplacements()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-iswarpartyqueued"></a>
### IsWarpartyQueued

`MatchingGame.IsWarpartyQueued()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-doesrequestwarplotinit"></a>
### DoesRequestWarplotInit

`MatchingGame.DoesRequestWarplotInit()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-queue"></a>
### Queue

`MatchingGame.Queue()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-queueasgroup"></a>
### QueueAsGroup

`MatchingGame.QueueAsGroup()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isqueuedforrealmonly"></a>
### IsQueuedForRealmOnly

`MatchingGame.IsQueuedForRealmOnly()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-ismatchinggamefinished"></a>
### IsMatchingGameFinished

`MatchingGame.IsMatchingGameFinished()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isvotesurrenderactive"></a>
### IsVoteSurrenderActive

`MatchingGame.IsVoteSurrenderActive()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-castvotesurrender"></a>
### CastVoteSurrender

`MatchingGame.CastVoteSurrender()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-initiatevotetosurrender"></a>
### InitiateVoteToSurrender

`MatchingGame.InitiateVoteToSurrender()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getwarplotbattlestate"></a>
### GetWarPlotBattleState

`MatchingGame.GetWarPlotBattleState()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmatchinggametype"></a>
### GetMatchingGameType

`MatchingGame.GetMatchingGameType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getseasonforratingtype"></a>
### GetSeasonForRatingType

`MatchingGame.GetSeasonForRatingType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmatchinggames"></a>
### GetMatchingGames

`MatchingGame.GetMatchingGames()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getqueuedmatches"></a>
### GetQueuedMatches

`MatchingGame.GetQueuedMatches()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-canvotesurrender"></a>
### CanVoteSurrender

`MatchingGame.CanVoteSurrender()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcurrentmatchinggame"></a>
### GetCurrentMatchingGame

`MatchingGame.GetCurrentMatchingGame()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-canqueue"></a>
### CanQueue

`MatchingGame.CanQueue()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getinfo"></a>
### GetInfo

`MatchingGame.GetInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmatchhash"></a>
### GetMatchHash

`MatchingGame.GetMatchHash()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getqueuedroles"></a>
### GetQueuedRoles

`MatchingGame.GetQueuedRoles()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrotationrewards"></a>
### GetRotationRewards

`MatchingGame.GetRotationRewards()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-iscurrentgame"></a>
### IsCurrentGame

`MatchingGame.IsCurrentGame()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-ismatchteamqueued"></a>
### IsMatchTeamQueued

`MatchingGame.IsMatchTeamQueued()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-ispvegame"></a>
### IsPveGame

`MatchingGame.IsPveGame()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-ispvpgame"></a>
### IsPvpGame

`MatchingGame.IsPvpGame()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-leavequeue"></a>
### LeaveQueue

`MatchingGame.LeaveQueue()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientMatchingQueueLeave` (0x5B5).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-leavequeueasgroup"></a>
### LeaveQueueAsGroup

`MatchingGame.LeaveQueueAsGroup()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientMatchingQueueLeaveAsGroup` (0x5B6).

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getname"></a>
### GetName

`MatchingGame:GetName()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdescription"></a>
### GetDescription

`MatchingGame:GetDescription()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-israndom"></a>
### IsRandom

`MatchingGame:IsRandom()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [MatchMaker](../addons/MatchMaker.md) (4).

<a id="m-isqueued"></a>
### IsQueued

`MatchingGame:IsQueued()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [MatchMaker](../addons/MatchMaker.md) (2).

<a id="m-doesgroupmeetrequirements"></a>
### DoesGroupMeetRequirements

`MatchingGame:DoesGroupMeetRequirements()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 11 RosterRequest (2 calls deep).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettype"></a>
### GetType

`MatchingGame:GetType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getminlevel"></a>
### GetMinLevel

`MatchingGame:GetMinLevel()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmaxlevel"></a>
### GetMaxLevel

`MatchingGame:GetMaxLevel()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getteamsize"></a>
### GetTeamSize

`MatchingGame:GetTeamSize()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmingearscore"></a>
### GetMinGearScore

`MatchingGame:GetMinGearScore()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`MatchingGame:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getreward"></a>
### GetReward

`MatchingGame:GetReward()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [MatchMaker](../addons/MatchMaker.md) (2).

<a id="m-getqueuedmatches"></a>
### GetQueuedMatches

`MatchingGame:GetQueuedMatches()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isveteran"></a>
### IsVeteran

`MatchingGame:IsVeteran()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 1 addon: [MatchMaker](../addons/MatchMaker.md) (5).

<a id="m-getgameid"></a>
### GetGameId

`MatchingGame:GetGameId()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getrecommendeditemlevel"></a>
### GetRecommendedItemLevel

`MatchingGame:GetRecommendedItemLevel()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for MatchingGame or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`CanQueue`](#fn-canqueue), [`GetInfo`](#fn-getinfo), [`GetMatchHash`](#fn-getmatchhash), [`GetQueuedRoles`](#fn-getqueuedroles), [`GetRotationRewards`](#fn-getrotationrewards), [`IsCurrentGame`](#fn-iscurrentgame), [`IsMatchTeamQueued`](#fn-ismatchteamqueued), [`IsPveGame`](#fn-ispvegame), [`IsPvpGame`](#fn-ispvpgame), [`LeaveQueue`](#fn-leavequeue), [`LeaveQueueAsGroup`](#fn-leavequeueasgroup)

## Enumerations

- **MatchingGame.MatchType**: `Battleground`, `Dungeon`, `Adventure`, `Arena`, `Warplot`, `RatedBattleground`, `OpenArena`, `Event`, `Shiphand`
- **MatchingGame.PVPGameState**: `Preparation`, `InProgress`, `Finished`
- **MatchingGame.Team**: `Team1`, `Team2`
- **MatchingGame.Winner**: `Team1`, `Team2`, `Draw`
- **MatchingGame.MatchEndReason**: `Completed`, `Forfeit`, `TimeExpired`
- **MatchingGame.Rules**: `Default`, `DeathmatchPool`, `WaveRespawn`
- **MatchingGame.Roles**: `Tank`, `Healer`, `DPS`
- **MatchingGame.RatingType**: `Arena2v2`, `Arena3v3`, `Arena5v5`, `RatedBattleground`, `Warplot`
- **MatchingGame.PvpDeathReason**: `KilledByPlayer`, `KilledByCreature`, `Falling`, `Drowning`
