# PathTracker

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Path missions section of the objective tracker: active and unlocked missions per episode, with mission-specific widgets (power map, scan data, holdout).

*Files:* `PathTracker.lua`, `PathTracker.xml`, `toc.xml` · 2008 lines of Lua

## Server-driven state it needs

- PlayerPathMissionUnlocked/Activate/Deactivate/Update/Advanced/Complete(pmMission), PlayerPathRefresh, SetPlayerPath
- PlayerPathLib.GetEpisodes and GetCurrentEpisode; PlayerPathScientistScanData(tScannedUnits)

## Notable logic

- Registers into ObjectiveTracker; sets the interact hint arrow on a mission's target (GameLib.SetInteractHintArrowObject)

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [KeyBindingUpdated](../events/K.md#ev-keybindingupdated) | traced (direct) | BiInputKeySet |
| [Mount](../events/M.md#ev-mount) | traced (direct) | ServerVehiclePassengerAdd, Server089B, ServerVehiclePassengerRemove |
| [ObjectiveTrackerLoaded](../events/O.md#ev-objectivetrackerloaded) | addon (Lua generic event) |  |
| [PlayerPathExplorerPowerMapEntered](../events/P.md#ev-playerpathexplorerpowermapentered) | traced (direct) | ServerPathExplorerPowerMapEntered |
| [PlayerPathExplorerPowerMapExited](../events/P.md#ev-playerpathexplorerpowermapexited) | traced (direct) | ServerPathExplorerPowerMapExited |
| [PlayerPathExplorerPowerMapFailed](../events/P.md#ev-playerpathexplorerpowermapfailed) | traced (direct) | ServerPathExplorerPowerMapFailed |
| [PlayerPathExplorerPowerMapStarted](../events/P.md#ev-playerpathexplorerpowermapstarted) | traced (direct) | ServerPathExplorerPowerMapStarted |
| [PlayerPathExplorerPowerMapWaiting](../events/P.md#ev-playerpathexplorerpowermapwaiting) | traced (direct) | ServerPathExplorerPowerMapWaiting |
| [PlayerPathExplorerScavengerHuntStarted](../events/P.md#ev-playerpathexplorerscavengerhuntstarted) | unknown |  |
| [PlayerPathMissionActivate](../events/P.md#ev-playerpathmissionactivate) | inferred from naming | ServerPathMissionActivate |
| [PlayerPathMissionAdvanced](../events/P.md#ev-playerpathmissionadvanced) | traced (direct) | ServerPathMissionAdvanced |
| [PlayerPathMissionComplete](../events/P.md#ev-playerpathmissioncomplete) | client-internal |  |
| [PlayerPathMissionDeactivate](../events/P.md#ev-playerpathmissiondeactivate) | unknown |  |
| [PlayerPathMissionUnlocked](../events/P.md#ev-playerpathmissionunlocked) | traced (direct) | ServerPathMissionActivate |
| [PlayerPathMissionUpdate](../events/P.md#ev-playerpathmissionupdate) | traced (direct) | ServerQuestSpellShortcut, ServerPathSoldierHoldoutEnd, ServerPathMissionActivate |
| [PlayerPathRefresh](../events/P.md#ev-playerpathrefresh) | traced (direct) | ServerPathRefresh, ServerPathSetCurrentEpisode, ServerChangeWorld |
| [PlayerPathScientistScanBotCooldown](../events/P.md#ev-playerpathscientistscanbotcooldown) | traced (direct) | ServerPathScientistScanbotState |
| [PlayerPathScientistScanBotDeployed](../events/P.md#ev-playerpathscientistscanbotdeployed) | traced (direct) | ServerPathScientistScanbotState |
| [PlayerPathScientistScanBotDespawned](../events/P.md#ev-playerpathscientistscanbotdespawned) | traced (direct) | ServerPathScientistScanbotState |
| [PlayerPathScientistScanData](../events/P.md#ev-playerpathscientistscandata) | client-internal |  |
| [SetPlayerPath](../events/S.md#ev-setplayerpath) | traced (direct) | ServerPathInitialise |
| [SoldierHoldoutEnd](../events/S.md#ev-soldierholdoutend) | traced (direct) | ServerPathSoldierHoldoutEnd |
| [SoldierHoldoutNextWave](../events/S.md#ev-soldierholdoutnextwave) | traced (direct) | ServerPathSoldierHoldOutNextWave |
| [SoldierHoldoutStatus](../events/S.md#ev-soldierholdoutstatus) | traced (direct) | ServerPathSoldierHoldoutStatus |
| [SubZoneChanged](../events/S.md#ev-subzonechanged) | client-internal |  |
| [ToggleShowPathMissions](../events/T.md#ev-toggleshowpathmissions) | unknown |  |
| [ToggleShowPathOptions](../events/T.md#ev-toggleshowpathoptions) | unknown |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[DatachronPanel_PlayerPathShow](../events/D.md#ev-datachronpanel-playerpathshow), [GenericEvent_ToggleScanBotCustomize](../events/G.md#ev-genericevent-togglescanbotcustomize), [LoadExplorerMission](../events/L.md#ev-loadexplorermission), [LoadSettlerMission](../events/L.md#ev-loadsettlermission), [LoadSoldierMission](../events/L.md#ev-loadsoldiermission), [ObjectiveTracker_NewAddOn](../events/O.md#ev-objectivetracker-newaddon), [ObjectiveTracker_RemoveAddOn](../events/O.md#ev-objectivetracker-removeaddon), [ObjectiveTracker_RequestParent](../events/O.md#ev-objectivetracker-requestparent), [ObjectiveTracker_UpdateAddOn](../events/O.md#ev-objectivetracker-updateaddon), [PlayerPath_NotificationSent](../events/P.md#ev-playerpath-notificationsent), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetMouse](../libraries/Apollo.md#fn-getmouse) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 71 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 15 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 29 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RemoveEventHandler](../libraries/Apollo.md#fn-removeeventhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 5 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Set](../libraries/ApolloTimer.md#m-set) | 4 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 28 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 6 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 9 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 12 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetInteractHintArrowObject](../libraries/GameLib.md#fn-getinteracthintarrowobject) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetKeyBinding](../libraries/GameLib.md#fn-getkeybinding) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SetInteractHintArrowObject](../libraries/GameLib.md#fn-setinteracthintarrowobject) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 14 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 15 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 6 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 2 |  |
| [PathEpisode](../libraries/PathEpisode.md) | [GetMissions](../libraries/PathEpisode.md#m-getmissions) | 3 |  |
| [PathMission](../libraries/PathMission.md) | [GetDisplayType](../libraries/PathMission.md#m-getdisplaytype) | 2 |  |
| [PathMission](../libraries/PathMission.md) | [GetExplorerClueRatio](../libraries/PathMission.md#m-getexplorerclueratio) | 3 |  |
| [PathMission](../libraries/PathMission.md) | [GetExplorerNodeInfo](../libraries/PathMission.md#m-getexplorernodeinfo) | 19 |  |
| [PathMission](../libraries/PathMission.md) | [GetMissionState](../libraries/PathMission.md#m-getmissionstate) | 2 |  |
| [PathMission](../libraries/PathMission.md) | [GetScientistFieldStudy](../libraries/PathMission.md#m-getscientistfieldstudy) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetScientistIcon](../libraries/PathMission.md#m-getscientisticon) | 2 |  |
| [PathMission](../libraries/PathMission.md) | [GetScientistSpecimenSurvey](../libraries/PathMission.md#m-getscientistspecimensurvey) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetSettlerMayorInfo](../libraries/PathMission.md#m-getsettlermayorinfo) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetSettlerScoutInfo](../libraries/PathMission.md#m-getsettlerscoutinfo) | 7 |  |
| [PathMission](../libraries/PathMission.md) | [GetSettlerSheriffInfo](../libraries/PathMission.md#m-getsettlersheriffinfo) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetSoldierHoldout](../libraries/PathMission.md#m-getsoldierholdout) | 3 |  |
| [PathMission](../libraries/PathMission.md) | [IsExplorerPowerMapActive](../libraries/PathMission.md#m-isexplorerpowermapactive) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [IsExplorerPowerMapReady](../libraries/PathMission.md#m-isexplorerpowermapready) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [IsInArea](../libraries/PathMission.md#m-isinarea) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [IsStarted](../libraries/PathMission.md#m-isstarted) | 6 |  |
| [PathMission](../libraries/PathMission.md) | [ShowPathChecklistHintArrow](../libraries/PathMission.md#m-showpathchecklisthintarrow) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetCurrentEpisode](../libraries/PlayerPathLib.md#fn-getcurrentepisode) | 2 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetEpisodes](../libraries/PlayerPathLib.md#fn-getepisodes) | 2 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetInfrastructureStatusForMission](../libraries/PlayerPathLib.md#fn-getinfrastructurestatusformission) | 2 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPlayerPathType](../libraries/PlayerPathLib.md#fn-getplayerpathtype) | 7 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [PathAction](../libraries/PlayerPathLib.md#fn-pathaction) | 4 | ClientPathScientistRequestScanbot, ClientPathScientistDismissScanbot, ClientPathExplorerProgressReport, ClientPathExplorerPowerMapProgress, ClientPathScientistDismissScanbotPathAction |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [ScientistHasScanBot](../libraries/PlayerPathLib.md#fn-scientisthasscanbot) | 3 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [ScientistToggleScanBot](../libraries/PlayerPathLib.md#fn-scientisttogglescanbot) | 1 | ClientPathScientistRequestScanbot, ClientPathScientistDismissScanbot |
| [ProgressBar](../libraries/ProgressBar.md) | [EnableGlow](../libraries/ProgressBar.md#m-enableglow) | 6 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 7 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 12 |  |
| [SoldierEvent](../libraries/SoldierEvent.md) | [GetMaxTime](../libraries/SoldierEvent.md#m-getmaxtime) | 3 |  |
| [SoldierEvent](../libraries/SoldierEvent.md) | [GetWaveCount](../libraries/SoldierEvent.md#m-getwavecount) | 3 |  |
| [SoldierEvent](../libraries/SoldierEvent.md) | [GetWavesReleased](../libraries/SoldierEvent.md#m-getwavesreleased) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 2 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSpellTooltipForm](../libraries/Tooltip.md#fn-getspelltooltipform) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsMounted](../libraries/Unit.md#m-ismounted) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 7 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [ContainsMouse](../libraries/Window.md#m-containsmouse) | 7 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 6 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 2 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 4 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 120 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 2 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 8 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 15 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 13 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 23 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 8 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 12 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 2 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 8 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 27 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 8 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 10 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 5 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 13 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 6 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 58 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [HighlightRegionsByUserData](../libraries/ZoneMapWindow.md#m-highlightregionsbyuserdata) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [UnhighlightRegionsByUserData](../libraries/ZoneMapWindow.md#m-unhighlightregionsbyuserdata) | 1 |  |

## Window events used in its forms

`ButtonSignal` (9), `ButtonCheck` (8), `ButtonUncheck` (7), `MouseEnter` (4), `MouseExit` (4), `EditBoxChanged` (2), `GenerateTooltip` (1), `EditBoxReturn` (1), `WindowClosed` (1)
