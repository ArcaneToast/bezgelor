# BuildMap

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Settler build map (choose and upgrade infrastructure nodes at a depot) and the Soldier holdout build panel.

*Files:* `BuildMap.lua`, `BuildMap.xml`, `toc.xml` · 563 lines of Lua

## Server-driven state it needs

- InvokeSettlerBuild(unitPlayer, tList) and InvokeSoldierBuild(unitPlayer, tList) open the window with a list of build-node objects
- SettlerHubUpdated, SettlerBuildStatusUpdate(nHub, unitDepot), SettlerBuildResult, SettlerHubClose; PlayerPathLib.GetSettlerHubValues for resources
- SoldierHoldoutStatus and UpdateSoldierBuild for soldier builds

## Notable logic

- Each node object exposes GetAvenueType, GetName and BuildTier(nTier); the Build button calls node:BuildTier(tier) directly
- Nodes are placed on a ZoneMap-style world map control at their positions

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [InvokeSettlerBuild](../events/I.md#ev-invokesettlerbuild) | client-internal |  |
| [InvokeSoldierBuild](../events/I.md#ev-invokesoldierbuild) | traced (direct) | ServerPathSoldierSoldierBuildInvoke |
| [SettlerBuildResult](../events/S.md#ev-settlerbuildresult) | traced (direct) | ServerPathSettlerBuildResult |
| [SettlerBuildStatusUpdate](../events/S.md#ev-settlerbuildstatusupdate) | traced (direct) | ServerPathSettlerBuildStatus |
| [SettlerHubClose](../events/S.md#ev-settlerhubclose) | client (NPC interaction) | NPC interaction: SettlerImprovement close |
| [SettlerHubUpdated](../events/S.md#ev-settlerhubupdated) | traced (direct) | ServerPathSettlerHubUpdate |
| [SoldierHoldoutStatus](../events/S.md#ev-soldierholdoutstatus) | traced (direct) | ServerPathSoldierHoldoutStatus |
| [UpdateSoldierBuild](../events/U.md#ev-updatesoldierbuild) | client-internal |  |
| [ZoneMapPlayerIndicatorUpdated](../events/Z.md#ev-zonemapplayerindicatorupdated) | client-internal |  |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 18 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 7 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 5 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [ChangeArt](../libraries/Button.md#m-changeart) | 3 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 2 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 3 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [GetCurrentZoneMap](../libraries/GameLib.md#fn-getcurrentzonemap) | 2 |  |
| [Global](../libraries/Global.md) | [Event_CancelSettlerHub](../libraries/Global.md#fn-event-cancelsettlerhub) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 8 |  |
| [Item](../libraries/Item.md) | [GetBackpackCount](../libraries/Item.md#fn-getbackpackcount) | 1 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetCurrentSettlerHubMission](../libraries/PlayerPathLib.md#fn-getcurrentsettlerhubmission) | 2 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPlayerPathType](../libraries/PlayerPathLib.md#fn-getplayerpathtype) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetSettlerHubValues](../libraries/PlayerPathLib.md#fn-getsettlerhubvalues) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 1 |  |
| [SettlerImprovement](../libraries/SettlerImprovement.md) | [BuildTier](../libraries/SettlerImprovement.md#m-buildtier) | 1 | ClientPathSettlerImprovementBuildTier |
| [SettlerImprovement](../libraries/SettlerImprovement.md) | [GetAvenueType](../libraries/SettlerImprovement.md#m-getavenuetype) | 6 |  |
| [SettlerImprovement](../libraries/SettlerImprovement.md) | [GetContributionValue](../libraries/SettlerImprovement.md#m-getcontributionvalue) | 2 |  |
| [SettlerImprovement](../libraries/SettlerImprovement.md) | [GetRemainingTime](../libraries/SettlerImprovement.md#m-getremainingtime) | 1 |  |
| [SettlerImprovement](../libraries/SettlerImprovement.md) | [IsInfiniteDuration](../libraries/SettlerImprovement.md#m-isinfiniteduration) | 1 |  |
| [SoldierImprovement](../libraries/SoldierImprovement.md) | [is](../libraries/SoldierImprovement.md#fn-is) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 2 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 4 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 4 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 49 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 7 |  |
| [Window](../libraries/Window.md) | [GetHScrollPos](../libraries/Window.md#m-gethscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 3 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 8 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 2 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 3 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 5 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 1 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 5 |  |
| [Window](../libraries/Window.md) | [SetHScrollPos](../libraries/Window.md#m-sethscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [SetSizingMaximum](../libraries/Window.md#m-setsizingmaximum) | 1 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 5 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 6 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 5 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 3 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltipDocSecondary](../libraries/Window.md#m-settooltipdocsecondary) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 5 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [CenterOnPlayer](../libraries/ZoneMapWindow.md#m-centeronplayer) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [IsShowPlayerOn](../libraries/ZoneMapWindow.md#m-isshowplayeron) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [SetDisplayMode](../libraries/ZoneMapWindow.md#m-setdisplaymode) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [SetPlayerArrowSprite](../libraries/ZoneMapWindow.md#m-setplayerarrowsprite) | 1 |  |

## Window events used in its forms

`ButtonCheck` (3), `ButtonUncheck` (3), `ButtonSignal` (2), `WindowClosed` (2), `MouseButtonDown` (1), `MouseMove` (1), `MouseButtonUp` (1)
