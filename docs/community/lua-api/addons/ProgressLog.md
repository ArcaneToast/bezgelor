# ProgressLog

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

The Codex container window that tabs between Quest Log, Achievements, Challenges and Path.

*Files:* `ProgressLog.lua`, `ProgressLog.xml`, `toc.xml` · 224 lines of Lua

## Notable logic

- Handles ToggleQuestLog, ShowQuestLog(idQuest), ToggleAchievementWindow, ToggleChallengesWindow, PlayerPathShow and ToggleCodex; fires PL_TabChanged and CodexWindowHasBeenClosed so child addons can react

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChallengesShow_NoHide](../events/C.md#ev-challengesshow-nohide) | addon (Lua generic event) |  |
| [FloatTextPanel_ToggleAchievementWindow](../events/F.md#ev-floattextpanel-toggleachievementwindow) | addon (Lua generic event) |  |
| [PlayerPathShow](../events/P.md#ev-playerpathshow) | client-internal |  |
| [PlayerPathShow_NoHide](../events/P.md#ev-playerpathshow-nohide) | addon (Lua generic event) |  |
| [ShowQuestLog](../events/S.md#ev-showquestlog) | client-internal |  |
| [ToggleAchievementWindow](../events/T.md#ev-toggleachievementwindow) | client-internal |  |
| [ToggleChallengesWindow](../events/T.md#ev-togglechallengeswindow) | client-internal |  |
| [ToggleCodex](../events/T.md#ev-togglecodex) | client-internal |  |
| [ToggleProgressLog](../events/T.md#ev-toggleprogresslog) | unknown |  |
| [ToggleQuestLog](../events/T.md#ev-togglequestlog) | client-internal |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[CodexWindowHasBeenClosed](../events/C.md#ev-codexwindowhasbeenclosed), [PL_TabChanged](../events/P.md#ev-pl-tabchanged), [PL_ToggleAchievementWindow](../events/P.md#ev-pl-toggleachievementwindow), [PL_ToggleChallengesWindow](../events/P.md#ev-pl-togglechallengeswindow), [PL_TogglePlayerPath](../events/P.md#ev-pl-toggleplayerpath), [ProgressLogLoaded](../events/P.md#ev-progresslogloaded), [ShowQuestLog](../events/S.md#ev-showquestlog), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 12 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 15 |  |
| [Global](../libraries/Global.md) | [Event_ShowTutorial](../libraries/Global.md#fn-event-showtutorial) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 6 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 2 |  |
| [Window](../libraries/Window.md) | [GetRadioSel](../libraries/Window.md#m-getradiosel) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 8 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 5 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 1 |  |
| [Window](../libraries/Window.md) | [SetRadioSel](../libraries/Window.md#m-setradiosel) | 7 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 4 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (4), `ButtonSignal` (1), `WindowClosed` (1)
