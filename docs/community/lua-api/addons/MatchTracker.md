# MatchTracker

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

HUD tracker for PvP matches. It shows the match timer, the Walatiki (CTF) mask state, Hold the Line round and progress, the deathmatch lives pool, and the victory/defeat blocker with a Leave button.

*Files:* `MatchTracker.lua`, `MatchTracker.xml`, `toc.xml` · 898 lines of Lua

## Server-driven state it needs

- MatchingGameLib.GetPvpMatchState(): eState (MatchingGameLib.PVPGameState Preparation/InProgress/Finished), fTimeRemaining, eMyTeam, eRules (MatchingGameLib.Rules Default/DeathmatchPool/WaveRespawn), tLivesRemaining[MatchingGameLib.Team.Team1/Team2]
- Active PvP public event (PublicEvent.GetActiveEvents) with objectives: GetObjectives, GetObjective(id), GetCount, GetRequiredCount, GetTeam, GetOwningTeam, GetJoinedTeam; plus a PublicEventType_SubEvent for HTL rounds
- Events: MatchEntered, MatchExited, PVPMatchStateUpdated, PVPMatchFinished(eWinner, eReason), PVPDeathmatchPoolUpdated, MatchingPvpInactivityAlert(nRemainingTimeMs), PublicEventEnd, PvP_CTF_* and PvP_HTL_* script events, PVP_BG_HALLS_ROUND_WINNER

## Notable logic

- The 1-second OneSecMatchTimer starts on MatchEntered only if MatchingGameLib.IsInPvpGame() is true. PVPMatchStateUpdated and PVPDeathmatchPoolUpdated force an immediate redraw.
- Nothing is drawn while GetPvpMatchState() returns nil. The server must have sent the PvP match state, which is traced as ServerMatchingMatchPvpStateInitial/Updated -> PVPMatchStateUpdated.
- It assumes one PvP public event at a time. The first non-SubEvent active event becomes peMatch.
- Hold the Line uses hardcoded objective IDs: progress 5170 (red) and 5171 (blue), rounds 5173, 5174 and 5203. Owning-team value 6 means red and 7 means blue.
- eMyTeam is compared against a local enum (Red=0, Blue=1) to colour the team alerts.
- PVPMatchFinished picks the message from MatchingGameLib.MatchEndReason.Forfeit, MatchingGameLib.Winner.Draw and eMyTeam versus eWinner, then shows a blocker whose Leave button calls MatchingGameLib.LeaveGame (only if IsInGameInstance).
- On PublicEventEnd with CompleteSuccess/CompleteFailure for PvP event types it keeps the stats. The 'view stats' button fires GenericEvent_OpenEventStats with peEvent:GetLiveStats().
- MatchingPvpInactivityAlert posts the remaining AFK time (ms / 1000) to the system chat channel.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [MatchEntered](../events/M.md#ev-matchentered) | traced (direct) | ServerMatchingMatchEntered |
| [MatchExited](../events/M.md#ev-matchexited) | traced (direct) | ServerMatchingMatchExited |
| [MatchingPvpInactivityAlert](../events/M.md#ev-matchingpvpinactivityalert) | traced (direct) | ServerMatchingPvpInactivityAlert |
| [PVPDeathmatchPoolUpdated](../events/P.md#ev-pvpdeathmatchpoolupdated) | traced (direct) | ServerMatchingMatchPvpPoolUpdated |
| [PVPMatchFinished](../events/P.md#ev-pvpmatchfinished) | traced (direct) | ServerMatchingMatchPvpFinished |
| [PVPMatchStateUpdated](../events/P.md#ev-pvpmatchstateupdated) | traced (direct) | ServerMatchingMatchPvpStateInitial, ServerMatchingMatchPvpStateUpdated |
| [PVP_BG_HALLS_ROUND_WINNER](../events/P.md#ev-pvp-bg-halls-round-winner) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [PublicEventEnd](../events/P.md#ev-publiceventend) | inferred from naming | ServerPublicEventEnd |
| [PvP_CTF_FlagCollected](../events/P.md#ev-pvp-ctf-flagcollected) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [PvP_CTF_FlagDropped](../events/P.md#ev-pvp-ctf-flagdropped) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [PvP_CTF_FlagRecovered](../events/P.md#ev-pvp-ctf-flagrecovered) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [PvP_CTF_FlagSocketed](../events/P.md#ev-pvp-ctf-flagsocketed) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [PvP_CTF_FlagSpawned](../events/P.md#ev-pvp-ctf-flagspawned) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [PvP_CTF_FlagStolen](../events/P.md#ev-pvp-ctf-flagstolen) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [PvP_CTF_FlagStolenDroppedCollected](../events/P.md#ev-pvp-ctf-flagstolendroppedcollected) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [PvP_CTF_NeutralDespawned](../events/P.md#ev-pvp-ctf-neutraldespawned) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [PvP_HTL_CaptureModifier](../events/P.md#ev-pvp-htl-capturemodifier) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [PvP_HTL_PrepPhase](../events/P.md#ev-pvp-htl-prepphase) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [PvP_HTL_Respawn](../events/P.md#ev-pvp-htl-respawn) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [PvP_HTL_TimeToBeat](../events/P.md#ev-pvp-htl-timetobeat) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_OpenEventStats](../events/G.md#ev-genericevent-openeventstats)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 13 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 21 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RemoveEventHandler](../libraries/Apollo.md#fn-removeeventhandler) | 17 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 2 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Set](../libraries/ApolloTimer.md#m-set) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 2 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PostOnChannel](../libraries/ChatSystemLib.md#fn-postonchannel) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [GetPvpMatchState](../libraries/MatchingGameLib.md#fn-getpvpmatchstate) | 5 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [GetQueueEntry](../libraries/MatchingGameLib.md#fn-getqueueentry) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [IsInGameInstance](../libraries/MatchingGameLib.md#fn-isingameinstance) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [IsInPvpGame](../libraries/MatchingGameLib.md#fn-isinpvpgame) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [LeaveGame](../libraries/MatchingGameLib.md#fn-leavegame) | 1 | ClientMatchingMatchLeave |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 2 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetActiveEvents](../libraries/PublicEvent.md#fn-getactiveevents) | 5 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetJoinedTeam](../libraries/PublicEvent.md#m-getjoinedteam) | 2 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetLiveStats](../libraries/PublicEvent.md#m-getlivestats) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetMyStats](../libraries/PublicEvent.md#m-getmystats) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetObjective](../libraries/PublicEvent.md#m-getobjective) | 3 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetObjectives](../libraries/PublicEvent.md#m-getobjectives) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [HasLiveStats](../libraries/PublicEvent.md#m-haslivestats) | 1 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetOwningTeam](../libraries/PublicEventObjective.md#m-getowningteam) | 1 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetRequiredCount](../libraries/PublicEventObjective.md#m-getrequiredcount) | 1 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetTeam](../libraries/PublicEventObjective.md#m-getteam) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 59 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 3 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 4 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 4 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 4 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 7 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 4 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 6 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 11 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 11 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 9 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 16 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`MouseButtonUp` (2), `ButtonSignal` (2), `MouseButtonDown` (1)
