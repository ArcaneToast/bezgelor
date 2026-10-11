# Leaderboards

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Leaderboard window for PvP (rated 3v3 arena, per-class battleground) and PvE (prime dungeon and expedition times and medals).

*Files:* `Leaderboards.lua`, `Leaderboards.xml`, `toc.xml` · 698 lines of Lua

## Server-driven state it needs

- LeaderboardLib.GetLeaderboard(eType[, eMatchingMap, nPrimeLevel, eMedal]) returns bReady, tEntries and tOwnEntry. Entries carry strName, nRating, nRank, nLastRank and tTeamMembers (strName, eClass); PvE entries add nPrimeLevel, nCompletionTimeMS and nRewardedTier.
- LeaderboardLib.GetNextUpdate(...) text, and the LeaderboardUpdate(eLeaderboardType) event
- LeaderboardLib.CodeEnumLeaderboardType: Arena3v3, Battleground<Class>, PveDungeon, PveExpeditionGroup, PveExpeditionSolo

## Notable logic

- A loading blocker stays up while tLeaderboard.bReady is false. The list redraws only when LeaderboardUpdate fires for that type.
- Trace: 0x579 ServerLeaderboardPve and 0x57a ServerLeaderboardPvp -> LeaderboardUpdate. GetLeaderboard sends the request (traced: ClientLeaderboardPvpRequest; NexusForever's ClientLeaderboardPveRequest is not traced).
- The window opens on the PvP Arena3v3 board by default.
- The PvE instance lists come from MatchMakingLib.GetMatchMakingEntries(PrimeLevelDungeon/PrimeLevelExpedition, true, true).
- A tOwnEntry.nRank of 0 or less is shown as unranked. The player's own row is matched to a list entry by strName.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [LeaderboardUpdate](../events/L.md#ev-leaderboardupdate) | traced (direct) | ServerLeaderboardPve, ServerLeaderboardPvp |
| [ToggleLeaderboardsWindow](../events/T.md#ev-toggleleaderboardswindow) | client-internal |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister), [WindowManagementRemove](../events/W.md#ev-windowmanagementremove)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 23 |  |
| [Apollo](../libraries/Apollo.md) | [GetTextWidth](../libraries/Apollo.md#fn-gettextwidth) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 8 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 4 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Set](../libraries/ApolloTimer.md#m-set) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 2 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 9 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 6 |  |
| [Button](../libraries/Button.md) | [SetDisabledTextColor](../libraries/Button.md#m-setdisabledtextcolor) | 2 |  |
| [Button](../libraries/Button.md) | [SetNormalTextColor](../libraries/Button.md#m-setnormaltextcolor) | 2 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 4 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 4 |  |
| [LeaderboardLib](../libraries/LeaderboardLib.md) | [GetLeaderboard](../libraries/LeaderboardLib.md#fn-getleaderboard) | 2 | ClientLeaderboardPvpRequest |
| [LeaderboardLib](../libraries/LeaderboardLib.md) | [GetNextUpdate](../libraries/LeaderboardLib.md#fn-getnextupdate) | 1 |  |
| [MatchMakingLib](../libraries/MatchMakingLib.md) | [GetMatchMakingEntries](../libraries/MatchMakingLib.md#fn-getmatchmakingentries) | 4 |  |
| [MatchMakingLib](../libraries/MatchMakingLib.md) | [GetPvpSeason](../libraries/MatchMakingLib.md#fn-getpvpseason) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetInfo](../libraries/Unit.md#m-getinfo) | 3 |  |
| [Window](../libraries/Window.md) | [AddEventHandler](../libraries/Window.md#m-addeventhandler) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 5 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 5 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 4 |  |
| [Window](../libraries/Window.md) | [EnsureChildVisible](../libraries/Window.md#m-ensurechildvisible) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 117 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [GetAnchorPoints](../libraries/Window.md#m-getanchorpoints) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 14 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 4 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 5 |  |
| [Window](../libraries/Window.md) | [GetRadioSelButton](../libraries/Window.md#m-getradioselbutton) | 4 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 2 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 3 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [SetAnchorPoints](../libraries/Window.md#m-setanchorpoints) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 21 |  |
| [Window](../libraries/Window.md) | [SetRadioSel](../libraries/Window.md#m-setradiosel) | 4 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 10 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 31 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 4 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 2 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (40), `ButtonSignal` (9), `ButtonUncheck` (7), `WindowClosed` (7), `MouseButtonUp` (2)
