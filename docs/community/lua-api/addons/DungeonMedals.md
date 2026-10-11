# DungeonMedals

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

HUD showing elapsed time and medal points against bronze, silver and gold thresholds in dungeons.

*Files:* `DungeonMedals.lua`, `DungeonMedals.xml`, `toc.xml` · 197 lines of Lua

## Server-driven state it needs

- A public event where peEvent:ShouldShowMedalsUI() is true, with GetRewardThreshold(PublicEventRewardTier_None/Bronze/Silver/Gold), GetElapsedTime (ms) and GetStat(PublicEvent.PublicEventStatType.MedalPoints)
- PublicEventStatsUpdate(peUpdated), PublicEventStart, MatchEntered

## Notable logic

- The HUD stays hidden until peMatch:GetElapsedTime() > 0, so the event time must be sent.
- The point delta '+N' floater appears only for PublicEventType_Dungeon stat updates.
- Tier progress bars are computed client-side from the three thresholds.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [MatchEntered](../events/M.md#ev-matchentered) | traced (direct) | ServerMatchingMatchEntered |
| [PublicEventStart](../events/P.md#ev-publiceventstart) | inferred from naming | ServerPublicEventStart |
| [PublicEventStatsUpdate](../events/P.md#ev-publiceventstatsupdate) | inferred from naming | ServerPublicEventStatsUpdate |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 4 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 5 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetBarColor](../libraries/ProgressBar.md#m-setbarcolor) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 3 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetActiveEvents](../libraries/PublicEvent.md#fn-getactiveevents) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetRewardThreshold](../libraries/PublicEvent.md#m-getrewardthreshold) | 4 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetStat](../libraries/PublicEvent.md#m-getstat) | 2 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [ShouldShowMedalsUI](../libraries/PublicEvent.md#m-shouldshowmedalsui) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 14 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 3 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 3 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 3 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 7 |  |
| [Window](../libraries/Window.md) | [TransitionMove](../libraries/Window.md#m-transitionmove) | 1 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
