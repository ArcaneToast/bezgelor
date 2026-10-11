# MatchingGameLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Undocumented

Not in the client's bundled docs, which predate this library. Function names come from shipped addon usage and the client's Lua registration table; signatures are not documented.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 25 | 0 | 0 | 0 | 67 | 13 |

## Functions

[CanLookForReplacements](#fn-canlookforreplacements) · [CanVoteKick](#fn-canvotekick) · [CanVoteSurrender](#fn-canvotesurrender) · [CastVoteKick](#fn-castvotekick) · [CastVoteSurrender](#fn-castvotesurrender) · [ConfirmRole](#fn-confirmrole) · [DeclineRoleCheck](#fn-declinerolecheck) · [GetPendingInfo](#fn-getpendinginfo) · [GetPvpMatchState](#fn-getpvpmatchstate) · [GetQueueEntry](#fn-getqueueentry) · [GetWarplotBattleState](#fn-getwarplotbattlestate) · [InitiateVoteToKick](#fn-initiatevotetokick) · [InitiateVoteToSurrender](#fn-initiatevotetosurrender) · [IsFinished](#fn-isfinished) · [IsInGameInstance](#fn-isingameinstance) · [IsInPvpGame](#fn-isinpvpgame) · [IsLookingForReplacements](#fn-islookingforreplacements) · [IsPendingGame](#fn-ispendinggame) · [IsRoleCheckActive](#fn-isrolecheckactive) · [IsVoteKickActive](#fn-isvotekickactive) · [IsVoteSurrenderActive](#fn-isvotesurrenderactive) · [LeaveGame](#fn-leavegame) · [LookForReplacements](#fn-lookforreplacements) · [StopLookingForReplacements](#fn-stoplookingforreplacements) · [TransferIntoMatch](#fn-transferintomatch)

## Related global events

The client documents most events in a single global namespace. These are associated with MatchingGameLib by name or because one of its functions fires them in the client binary.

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

<a id="fn-canlookforreplacements"></a>
### CanLookForReplacements

`MatchingGameLib.CanLookForReplacements()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-canvotekick"></a>
### CanVoteKick

`MatchingGameLib.CanVoteKick()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-canvotesurrender"></a>
### CanVoteSurrender

`MatchingGameLib.CanVoteSurrender()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-castvotekick"></a>
### CastVoteKick

`MatchingGameLib.CastVoteKick()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientMatchingMatchCastVoteKick` (0x617).

*Used by shipped addons:* 2 call sites in 1 addon: [MatchMaker](../addons/MatchMaker.md) (2).

<a id="fn-castvotesurrender"></a>
### CastVoteSurrender

`MatchingGameLib.CastVoteSurrender()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientMatchingMatchCastVoteSurrender` (0x624).

*Used by shipped addons:* 2 call sites in 1 addon: [MatchMaker](../addons/MatchMaker.md) (2).

<a id="fn-confirmrole"></a>
### ConfirmRole

`MatchingGameLib.ConfirmRole()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientMatchingRoleCheckResponse` (0x5B2).

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-declinerolecheck"></a>
### DeclineRoleCheck

`MatchingGameLib.DeclineRoleCheck()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientMatchingRoleCheckResponse` (0x5B2).

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-getpendinginfo"></a>
### GetPendingInfo

`MatchingGameLib.GetPendingInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 1 addon: [MatchMaker](../addons/MatchMaker.md) (2).

<a id="fn-getpvpmatchstate"></a>
### GetPvpMatchState

`MatchingGameLib.GetPvpMatchState()`

*Docs flags:* Undocumented

*Used by shipped addons:* 15 call sites in 7 addons: [MatchTracker](../addons/MatchTracker.md) (5), [PublicEventStats](../addons/PublicEventStats.md) (3), [Sabotage](../addons/Sabotage.md) (3), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [Death](../addons/Death.md) (1), [PvPKillBoard](../addons/PvPKillBoard.md) (1), [Warplots](../addons/Warplots.md) (1).

<a id="fn-getqueueentry"></a>
### GetQueueEntry

`MatchingGameLib.GetQueueEntry()`

*Docs flags:* Undocumented

*Used by shipped addons:* 11 call sites in 5 addons: [MatchMaker](../addons/MatchMaker.md) (7), [MatchTracker](../addons/MatchTracker.md) (1), [Nameplates](../addons/Nameplates.md) (1), [Sabotage](../addons/Sabotage.md) (1), [Warplots](../addons/Warplots.md) (1).

<a id="fn-getwarplotbattlestate"></a>
### GetWarplotBattleState

`MatchingGameLib.GetWarplotBattleState()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [Warparty](../addons/Warparty.md) (1).

<a id="fn-initiatevotetokick"></a>
### InitiateVoteToKick

`MatchingGameLib.InitiateVoteToKick()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientMatchingMatchInitiateVoteToKick` (0x5D1).

*Used by shipped addons:* 1 call site in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="fn-initiatevotetosurrender"></a>
### InitiateVoteToSurrender

`MatchingGameLib.InitiateVoteToSurrender()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientMatchingMatchInitiateVoteToSurrender` (0x5D3).

*Used by shipped addons:* 3 call sites in 3 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [MatchMaker](../addons/MatchMaker.md) (1), [PublicEventStats](../addons/PublicEventStats.md) (1).

<a id="fn-isfinished"></a>
### IsFinished

`MatchingGameLib.IsFinished()`

*Docs flags:* Undocumented

*Used by shipped addons:* 3 call sites in 2 addons: [MatchMaker](../addons/MatchMaker.md) (2), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="fn-isingameinstance"></a>
### IsInGameInstance

`MatchingGameLib.IsInGameInstance()`

*Docs flags:* Undocumented

*Used by shipped addons:* 6 call sites in 5 addons: [MatchMaker](../addons/MatchMaker.md) (2), [AdventureNorthernWilds](../addons/AdventureNorthernWilds.md) (1), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [MatchTracker](../addons/MatchTracker.md) (1), [PublicEventStats](../addons/PublicEventStats.md) (1).

<a id="fn-isinpvpgame"></a>
### IsInPvpGame

`MatchingGameLib.IsInPvpGame()`

*Docs flags:* Undocumented

*Used by shipped addons:* 6 call sites in 5 addons: [PvPKillBoard](../addons/PvPKillBoard.md) (2), [LoreWindow](../addons/LoreWindow.md) (1), [MatchMaker](../addons/MatchMaker.md) (1), [MatchTracker](../addons/MatchTracker.md) (1), [ReportPlayer](../addons/ReportPlayer.md) (1).

<a id="fn-islookingforreplacements"></a>
### IsLookingForReplacements

`MatchingGameLib.IsLookingForReplacements()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-ispendinggame"></a>
### IsPendingGame

`MatchingGameLib.IsPendingGame()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-isrolecheckactive"></a>
### IsRoleCheckActive

`MatchingGameLib.IsRoleCheckActive()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isvotekickactive"></a>
### IsVoteKickActive

`MatchingGameLib.IsVoteKickActive()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="fn-isvotesurrenderactive"></a>
### IsVoteSurrenderActive

`MatchingGameLib.IsVoteSurrenderActive()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 2 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [PublicEventStats](../addons/PublicEventStats.md) (1).

<a id="fn-leavegame"></a>
### LeaveGame

`MatchingGameLib.LeaveGame()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientMatchingMatchLeave` (0x5DA).

*Used by shipped addons:* 3 call sites in 3 addons: [MatchMaker](../addons/MatchMaker.md) (1), [MatchTracker](../addons/MatchTracker.md) (1), [PublicEventStats](../addons/PublicEventStats.md) (1).

<a id="fn-lookforreplacements"></a>
### LookForReplacements

`MatchingGameLib.LookForReplacements()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientMatchingMatchInitiateLookingForReplacements` (0x5D5).

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-stoplookingforreplacements"></a>
### StopLookingForReplacements

`MatchingGameLib.StopLookingForReplacements()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientMatchingStopLookingForReplacements` (0x602).

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-transferintomatch"></a>
### TransferIntoMatch

`MatchingGameLib.TransferIntoMatch()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientMatchingTransferIntoMatch` (0x606).

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).
