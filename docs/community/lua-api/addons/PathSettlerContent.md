# PathSettlerContent

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Settler mission UIs: infrastructure status and depot/hub resource displays.

*Files:* `PathSettlerMissions.lua`, `PathSettlerMissions.xml`, `toc.xml` · 434 lines of Lua

## Server-driven state it needs

- LoadSettlerMission(pmMission); PlayerPathLib.GetSettlerHubValues, GetCurrentSettlerInfrastructure, GetInfrastructureStatusForMission

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [LoadSettlerMission](../events/L.md#ev-loadsettlermission) | addon (Lua generic event) |  |
| [PlayerResurrected](../events/P.md#ev-playerresurrected) | addon (Lua generic event) |  |
| [SetPlayerPath](../events/S.md#ev-setplayerpath) | traced (direct) | ServerPathInitialise |
| [ShowResurrectDialog](../events/S.md#ev-showresurrectdialog) | traced (indirect) | ServerResurrectionShow |

## Events it fires (Event_FireGenericEvent)

[PlayerPath_NotificationSent](../events/P.md#ev-playerpath-notificationsent)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 13 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 5 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 3 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 8 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 2 |  |
| [PathMission](../libraries/PathMission.md) | [GetSettlerMayorInfo](../libraries/PathMission.md#m-getsettlermayorinfo) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetSettlerScoutInfo](../libraries/PathMission.md#m-getsettlerscoutinfo) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetSettlerSheriffInfo](../libraries/PathMission.md#m-getsettlersheriffinfo) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [ShowPathChecklistHintArrow](../libraries/PathMission.md#m-showpathchecklisthintarrow) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [ExplorerShowHint](../libraries/PlayerPathLib.md#fn-explorershowhint) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetInfrastructureStatusForMission](../libraries/PlayerPathLib.md#fn-getinfrastructurestatusformission) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetSettlerHubValues](../libraries/PlayerPathLib.md#fn-getsettlerhubvalues) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [PathAction](../libraries/PlayerPathLib.md#fn-pathaction) | 1 | ClientPathScientistRequestScanbot, ClientPathScientistDismissScanbot, ClientPathExplorerProgressReport, ClientPathExplorerPowerMapProgress, ClientPathScientistDismissScanbotPathAction |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 4 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetPlayerPathType](../libraries/Unit.md#m-getplayerpathtype) | 2 |  |
| [Unit](../libraries/Unit.md) | [IsDead](../libraries/Unit.md#m-isdead) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 3 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 61 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 3 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 17 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 3 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 3 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 2 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 3 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 5 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 3 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 14 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 4 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 10 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (7), `MouseEnter` (6), `MouseExit` (6), `MouseButtonDown` (1)
