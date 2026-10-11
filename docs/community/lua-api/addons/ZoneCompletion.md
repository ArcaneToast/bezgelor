# ZoneCompletion

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Zone-map side panel showing zone and world completion percentages broken down by completion type and path.

*Files:* `ZoneCompletion.lua`, `ZoneCompletion.xml`, `toc.xml` · 303 lines of Lua

## Server-driven state it needs

- GameLib.GetAllZoneCompletionMapZones, GetZoneCompletionTypes, GetZoneCompletion(zoneId) (tOverallValues nComplete/nGoal, tExplorationValues, per-path values), GetWorldCompletionPercent; PlayerPathLib.GetPlayerPathType

## Notable logic

- Pull-only: it re-reads data on open and on the zone-map events GenericEvent_ZoneMap_ZoneChanged and ZoomLevelChanged. It does not register ZoneCompletionUpdated (which trace shows firing from ServerPlayerEnteredWorld).
- Exploration is hidden when tExplorationValues.bHideExploration.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [GenericEvent_CloseZoneCompletion](../events/G.md#ev-genericevent-closezonecompletion) | addon (Lua generic event) |  |
| [GenericEvent_MinimizeZoneCompletion](../events/G.md#ev-genericevent-minimizezonecompletion) | unknown |  |
| [GenericEvent_OpenZoneCompletion](../events/G.md#ev-genericevent-openzonecompletion) | addon (Lua generic event) |  |
| [GenericEvent_ZoneMap_SetMapCompletionShown](../events/G.md#ev-genericevent-zonemap-setmapcompletionshown) | addon (Lua generic event) |  |
| [GenericEvent_ZoneMap_ZoneChanged](../events/G.md#ev-genericevent-zonemap-zonechanged) | addon (Lua generic event) |  |
| [GenericEvent_ZoneMap_ZoomLevelChanged](../events/G.md#ev-genericevent-zonemap-zoomlevelchanged) | addon (Lua generic event) |  |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 15 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 7 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 3 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 3 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [GetAllZoneCompletionMapZones](../libraries/GameLib.md#fn-getallzonecompletionmapzones) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetCurrentZoneMap](../libraries/GameLib.md#fn-getcurrentzonemap) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetWorldCompletionPercent](../libraries/GameLib.md#fn-getworldcompletionpercent) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetZoneCompletion](../libraries/GameLib.md#fn-getzonecompletion) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetZoneCompletionTypes](../libraries/GameLib.md#fn-getzonecompletiontypes) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 10 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPlayerPathType](../libraries/PlayerPathLib.md#fn-getplayerpathtype) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 40 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 3 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 3 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 8 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 5 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 3 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 6 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 6 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonUncheck` (1), `ButtonCheck` (1)
