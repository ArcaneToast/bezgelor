# Warplots

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

HUD for Warplot matches: team energy bars, nanopack currency, generator health and control-point ownership.

*Files:* `Warplots.lua`, `Warplots.xml`, `toc.xml` · 203 lines of Lua

## Server-driven state it needs

- An active PublicEvent of type PublicEventType_PVP_Warplot and a non-nil MatchingGameLib.GetPvpMatchState()
- Public event objectives by hardcoded ID: energy 1495 (blue) / 1494 (red); nanopacks 2463 (blue) / 2441 (red); generators 1387/1388 (blue N/S) and 1389/1390 (red N/S); control points 1605-1609

## Notable logic

- CheckForWarplot runs on PublicEventStart, MatchEntered and load. It caches the objective objects and starts a 1-second redraw timer.
- Energy and generators use objective GetCount / GetRequiredCount. A generator with count 0 is drawn as inactive.
- Control points use GetOwningTeam(): 0 means neutral, 6 means red, anything else means blue.
- Every listed objective ID must exist in the warplot public event. The draw code calls methods on GetObjective() results without nil checks.
- ChangeWorld tears the window down.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [MatchEntered](../events/M.md#ev-matchentered) | traced (direct) | ServerMatchingMatchEntered |
| [PublicEventStart](../events/P.md#ev-publiceventstart) | inferred from naming | ServerPublicEventStart |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 2 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [GetPvpMatchState](../libraries/MatchingGameLib.md#fn-getpvpmatchstate) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [GetQueueEntry](../libraries/MatchingGameLib.md#fn-getqueueentry) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFullSprite](../libraries/ProgressBar.md#m-setfullsprite) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 3 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetActiveEvents](../libraries/PublicEvent.md#fn-getactiveevents) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetJoinedTeam](../libraries/PublicEvent.md#m-getjoinedteam) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetObjective](../libraries/PublicEvent.md#m-getobjective) | 3 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetOwningTeam](../libraries/PublicEventObjective.md#m-getowningteam) | 2 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetRequiredCount](../libraries/PublicEventObjective.md#m-getrequiredcount) | 2 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetTeam](../libraries/PublicEventObjective.md#m-getteam) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 18 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 2 |  |
| [Window](../libraries/Window.md) | [SetStyleEx](../libraries/Window.md#m-setstyleex) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 5 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`MouseButtonDown` (1), `QueryDragDrop` (1), `DragDrop` (1)
