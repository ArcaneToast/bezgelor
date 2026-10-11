# Sabotage

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Daggerstone Pass (Sabotage battleground) HUD: team health, control points and bomb carrier timers.

*Files:* `Sabotage.lua`, `Sabotage.xml`, `toc.xml` · 333 lines of Lua

## Server-driven state it needs

- Active only in a PvP match with a public event of type PublicEventType_PVP_Battleground_Sabotage; objective ids 1710/1711 (team health) and 1415-1417 (control points)
- PublicEventBombStatus(nTimeInMs, unitCarrier, idTeam) and PublicEventBombDropped(idCarrier)

## Notable logic

- Team ids are hard-coded (red 6, blue 7); the bomb timer maximum is 90000 ms

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [MatchEntered](../events/M.md#ev-matchentered) | traced (direct) | ServerMatchingMatchEntered |
| [PublicEventBombDropped](../events/P.md#ev-publiceventbombdropped) | traced (direct) | ServerPublicEventBombDropped |
| [PublicEventBombStatus](../events/P.md#ev-publiceventbombstatus) | traced (direct) | ServerPublicEventBombStatus |
| [PublicEventStart](../events/P.md#ev-publiceventstart) | inferred from naming | ServerPublicEventStart |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetUnitById](../libraries/GameLib.md#fn-getunitbyid) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [GetPvpMatchState](../libraries/MatchingGameLib.md#fn-getpvpmatchstate) | 3 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [GetQueueEntry](../libraries/MatchingGameLib.md#fn-getqueueentry) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFullSprite](../libraries/ProgressBar.md#m-setfullsprite) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 5 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetActiveEvents](../libraries/PublicEvent.md#fn-getactiveevents) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetJoinedTeam](../libraries/PublicEvent.md#m-getjoinedteam) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetObjective](../libraries/PublicEvent.md#m-getobjective) | 3 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetOwningTeam](../libraries/PublicEventObjective.md#m-getowningteam) | 2 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetRequiredCount](../libraries/PublicEventObjective.md#m-getrequiredcount) | 1 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetTeam](../libraries/PublicEventObjective.md#m-getteam) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 27 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 3 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 3 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 4 |  |
| [Window](../libraries/Window.md) | [SetStyleEx](../libraries/Window.md#m-setstyleex) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 11 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 12 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`MouseButtonDown` (1), `QueryDragDrop` (1), `DragDrop` (1)
