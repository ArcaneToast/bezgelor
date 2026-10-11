# PublicEventStats

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Scoreboard and summary windows: live and final PvP or non-combat event scoreboards, the adventure/dungeon end summary, the dungeon medal breakdown, and warplot result headers.

*Files:* `PublicEventStats.lua`, `PublicEventStats.xml`, `toc.xml` · 1127 lines of Lua

## Server-driven state it needs

- peEvent:HasLiveStats / GetLiveStats() returns arTeamStats (strTeamName and totals) and arParticipantStats (strName, strTeamName, nKills, nDeaths, nAssists, nDamage, nHealed, nDamageReceived, nHealingReceived, nSaves, nKillStreak, nMedalPoints, and so on), plus eRewardTier and eRewardType
- peEvent:GetMyStats (including arCustomStats), GetStatsToDisplay, GetElapsedTime, IsActive, GetName
- PublicEventEnd(peEvent, eReason, tStats), PublicEventLeave, PublicEventLiveStatsUpdate, PVPMatchFinished(eWinner, eReason, nDeltaTeam1, nDeltaTeam2), WarPartyMatchResults(arResults: nRating, nDestroyedPlugs, nRepairCost, nWarCoinsEarned), GuildWarCoinsChanged
- MatchingGameLib.GetPvpMatchState().arTeams (strName, nTeam, nRating, nDelta) for arena team headers

## Notable logic

- On PublicEventStart, any event with HasLiveStats calls peEvent:RequestScoreboard(true), which subscribes to PublicEventLiveStatsUpdate (traced: ClientPublicEventRequestScoreboard), and pre-builds a hidden scoreboard.
- No scoreboard is built when arParticipantStats is empty.
- PublicEventEnd shows the scoreboard for PvP and NonCombat events using the tStats from the event. PvE instanced events (adventures, dungeons, shiphands) get the adventure summary instead, built from GetMyStats.
- PVPMatchFinished is handled only while the scoreboard is visible and never for warplots. Warplots use WarPartyMatchResults, and the surrender button is hidden for them.
- The Leave button (MatchingGameLib.LeaveGame) appears when final stats exist or the PvP state is Finished. Surrender calls InitiateVoteToSurrender only when IsVoteSurrenderActive() is false.
- OnClose tries RequestScoreboard(false) through the window's data, but this addon never calls SetData on the scoreboard window, so the unsubscribe may never be sent.
- Right-clicking a participant offers Add Rival (FriendshipLib.AddByName) and an infraction report built with peEvent:PrepareInfractionReport.
- GuildWarCoinsChanged with a positive amount posts to the loot channel.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [GenericEvent_OpenEventStats](../events/G.md#ev-genericevent-openeventstats) | addon (Lua generic event) |  |
| [GenericEvent_OpenEventStatsZombie](../events/G.md#ev-genericevent-openeventstatszombie) | addon (Lua generic event) |  |
| [GuildWarCoinsChanged](../events/G.md#ev-guildwarcoinschanged) | traced (direct) | ServerGuildInfluenceAndMoney |
| [PVPMatchFinished](../events/P.md#ev-pvpmatchfinished) | traced (direct) | ServerMatchingMatchPvpFinished |
| [PublicEventEnd](../events/P.md#ev-publiceventend) | inferred from naming | ServerPublicEventEnd |
| [PublicEventLeave](../events/P.md#ev-publiceventleave) | inferred from naming | ServerPublicEventLeave |
| [PublicEventLiveStatsUpdate](../events/P.md#ev-publiceventlivestatsupdate) | client-internal |  |
| [PublicEventStart](../events/P.md#ev-publiceventstart) | inferred from naming | ServerPublicEventStart |
| [ResolutionChanged](../events/R.md#ev-resolutionchanged) | client-internal |  |
| [WarPartyMatchResults](../events/W.md#ev-warpartymatchresults) | traced (direct) | ServerWarPartyMatchResults |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_ReportPlayerPvP](../events/G.md#ev-genericevent-reportplayerpvp), [GenericEvent_SystemChannelMessage](../events/G.md#ev-genericevent-systemchannelmessage), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [GetDisplaySize](../libraries/Apollo.md#fn-getdisplaysize) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetMouse](../libraries/Apollo.md#fn-getmouse) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 64 |  |
| [Apollo](../libraries/Apollo.md) | [GetTextWidth](../libraries/Apollo.md#fn-gettextwidth) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 7 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 12 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 4 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PostOnChannel](../libraries/ChatSystemLib.md#fn-postonchannel) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [AddByName](../libraries/FriendshipLib.md#fn-addbyname) | 1 | ClientFriendshipAddByName |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 6 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 24 |  |
| [GridWindow](../libraries/GridWindow.md) | [AddCol](../libraries/GridWindow.md#m-addcol) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [AddRow](../libraries/GridWindow.md#m-addrow) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [DeleteAllRowsAndColumns](../libraries/GridWindow.md#m-deleteallrowsandcolumns) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCellData](../libraries/GridWindow.md#m-getcelldata) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCellLuaData](../libraries/GridWindow.md#m-getcellluadata) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetColumnCount](../libraries/GridWindow.md#m-getcolumncount) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetSortColumn](../libraries/GridWindow.md#m-getsortcolumn) | 3 |  |
| [GridWindow](../libraries/GridWindow.md) | [IsSortAscending](../libraries/GridWindow.md#m-issortascending) | 3 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellDoc](../libraries/GridWindow.md#m-setcelldoc) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellSortText](../libraries/GridWindow.md#m-setcellsorttext) | 4 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetSortColumn](../libraries/GridWindow.md#m-setsortcolumn) | 3 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [GetPvpMatchState](../libraries/MatchingGameLib.md#fn-getpvpmatchstate) | 3 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [InitiateVoteToSurrender](../libraries/MatchingGameLib.md#fn-initiatevotetosurrender) | 1 | ClientMatchingMatchInitiateVoteToSurrender |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [IsInGameInstance](../libraries/MatchingGameLib.md#fn-isingameinstance) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [IsVoteSurrenderActive](../libraries/MatchingGameLib.md#fn-isvotesurrenderactive) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [LeaveGame](../libraries/MatchingGameLib.md#fn-leavegame) | 1 | ClientMatchingMatchLeave |
| [PublicEvent](../libraries/PublicEvent.md) | [GetActiveEvents](../libraries/PublicEvent.md#fn-getactiveevents) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetLiveStats](../libraries/PublicEvent.md#m-getlivestats) | 4 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetMyStats](../libraries/PublicEvent.md#m-getmystats) | 3 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetStatsToDisplay](../libraries/PublicEvent.md#m-getstatstodisplay) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [HasLiveStats](../libraries/PublicEvent.md#m-haslivestats) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [RequestScoreboard](../libraries/PublicEvent.md#m-requestscoreboard) | 3 | ClientPublicEventRequestScoreboard |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetShortDescription](../libraries/PublicEventObjective.md#m-getshortdescription) | 2 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [IsHidden](../libraries/PublicEventObjective.md#m-ishidden) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 5 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 3 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 6 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 82 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 5 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 14 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 5 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 3 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 3 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 5 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 8 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 5 |  |
| [Window](../libraries/Window.md) | [SetSizingMaximum](../libraries/Window.md#m-setsizingmaximum) | 1 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 6 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 22 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 1 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 3 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 20 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (9), `WindowClosed` (3), `GridSelChange` (2), `ButtonCheck` (1), `ButtonUncheck` (1)
