# PathExplorerContent

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Explorer path mission UIs: power maps (claim/race), scavenger hunts and hint display.

*Files:* `PathExplorerMissions.lua`, `PathExplorerMissions.xml`, `toc.xml` · 575 lines of Lua

## Server-driven state it needs

- LoadExplorerMission(pmMission), PlayerPathExplorerPowerMapStarted/Waiting/Exited/Failed, PlayerPathExplorerScavengerHuntStarted
- PlayerPathLib.CanExplorerShowHint and ExplorerShowHint

## Notable logic

- Mission progress comes from PathMission objects (pmMission) sent by the server

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [LoadExplorerMission](../events/L.md#ev-loadexplorermission) | addon (Lua generic event) |  |
| [PlayerPathExplorerPowerMapExited](../events/P.md#ev-playerpathexplorerpowermapexited) | traced (direct) | ServerPathExplorerPowerMapExited |
| [PlayerPathExplorerPowerMapFailed](../events/P.md#ev-playerpathexplorerpowermapfailed) | traced (direct) | ServerPathExplorerPowerMapFailed |
| [PlayerPathExplorerPowerMapStarted](../events/P.md#ev-playerpathexplorerpowermapstarted) | traced (direct) | ServerPathExplorerPowerMapStarted |
| [PlayerPathExplorerPowerMapWaiting](../events/P.md#ev-playerpathexplorerpowermapwaiting) | traced (direct) | ServerPathExplorerPowerMapWaiting |
| [PlayerPathExplorerScavengerHuntStarted](../events/P.md#ev-playerpathexplorerscavengerhuntstarted) | unknown |  |
| [PlayerResurrected](../events/P.md#ev-playerresurrected) | addon (Lua generic event) |  |
| [SetPlayerPath](../events/S.md#ev-setplayerpath) | traced (direct) | ServerPathInitialise |
| [ShowResurrectDialog](../events/S.md#ev-showresurrectdialog) | traced (indirect) | ServerResurrectionShow |
| [UnitTextBubbleCreate](../events/U.md#ev-unittextbubblecreate) | traced (indirect) | ServerStoryTextUnit |
| [UnitTextBubblesDestroyed](../events/U.md#ev-unittextbubblesdestroyed) | client-internal |  |

## Events it fires (Event_FireGenericEvent)

[PlayerPath_NotificationSent](../events/P.md#ev-playerpath-notificationsent)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 9 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 13 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 1 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetKeyBinding](../libraries/GameLib.md#fn-getkeybinding) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [Global](../libraries/Global.md) | [Creature_GetName](../libraries/Global.md#fn-creature-getname) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 4 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 3 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetExplorerClueRatio](../libraries/PathMission.md#m-getexplorerclueratio) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetExplorerClueStatus](../libraries/PathMission.md#m-getexplorercluestatus) | 2 |  |
| [PathMission](../libraries/PathMission.md) | [GetExplorerClueString](../libraries/PathMission.md#m-getexplorercluestring) | 2 |  |
| [PathMission](../libraries/PathMission.md) | [GetExplorerClueType](../libraries/PathMission.md#m-getexplorercluetype) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetExplorerHuntStartCreature](../libraries/PathMission.md#m-getexplorerhuntstartcreature) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetExplorerHuntStartText](../libraries/PathMission.md#m-getexplorerhuntstarttext) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetExplorerNodeInfo](../libraries/PathMission.md#m-getexplorernodeinfo) | 2 |  |
| [PathMission](../libraries/PathMission.md) | [GetExplorerPowerMapInfo](../libraries/PathMission.md#m-getexplorerpowermapinfo) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetExplorerPowerMapReadyText](../libraries/PathMission.md#m-getexplorerpowermapreadytext) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [IsExplorerPowerMapReady](../libraries/PathMission.md#m-isexplorerpowermapready) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [ShowExplorerClueHintArrow](../libraries/PathMission.md#m-showexplorercluehintarrow) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [CanExplorerShowHint](../libraries/PlayerPathLib.md#fn-canexplorershowhint) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [ExplorerShowHint](../libraries/PlayerPathLib.md#fn-explorershowhint) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [PathAction](../libraries/PlayerPathLib.md#fn-pathaction) | 3 | ClientPathScientistRequestScanbot, ClientPathScientistDismissScanbot, ClientPathExplorerProgressReport, ClientPathExplorerPowerMapProgress, ClientPathScientistDismissScanbotPathAction |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFullSprite](../libraries/ProgressBar.md#m-setfullsprite) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 4 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 7 |  |
| [Unit](../libraries/Unit.md) | [GetPlayerPathType](../libraries/Unit.md#m-getplayerpathtype) | 2 |  |
| [Unit](../libraries/Unit.md) | [HasTextBubble](../libraries/Unit.md#m-hastextbubble) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsDead](../libraries/Unit.md#m-isdead) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 2 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 4 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 84 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 26 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 4 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 3 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 10 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 3 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 13 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 34 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (13), `MouseButtonDown` (1)
