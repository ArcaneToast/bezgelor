# Window

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* window control; instance prefix `wnd`

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 2 | 152 | 36 | 2 | 35236 | 157 |

## Functions

[is](#fn-is) · [GetFont](#fn-getfont)

## Methods

[BringChildToTop](#m-bringchildtotop) · [Close](#m-close) · [Contains](#m-contains) · [ContainsMouse](#m-containsmouse) · [Destroy](#m-destroy) · [DestroyChildren](#m-destroychildren) · [Enable](#m-enable) · [GetBGColor](#m-getbgcolor) · [GetData](#m-getdata) · [GetId](#m-getid) · [GetMouse](#m-getmouse) · [GetName](#m-getname) · [SetName](#m-setname) · [GetPos](#m-getpos) · [GetLocation](#m-getlocation) · [GetParent](#m-getparent) · [GetRadioSel](#m-getradiosel) · [GetRadioSelButton](#m-getradioselbutton) · [GetGlobalRadioSel](#m-getglobalradiosel) · [GetGlobalRadioSelButton](#m-getglobalradioselbutton) · [GetScale](#m-getscale) · [SetScale](#m-setscale) · [GetRotation](#m-getrotation) · [SetRotation](#m-setrotation) · [GetText](#m-gettext) · [IsEnabled](#m-isenabled) · [IsShown](#m-isshown) · [IsVisible](#m-isvisible) · [SetSizingMinimum](#m-setsizingminimum) · [SetSizingMaximum](#m-setsizingmaximum) · [MoveToLoc](#m-movetoloc) · [MoveToLocation](#m-movetolocation) · [SetTooltipDoc](#m-settooltipdoc) · [SetTooltipDocSecondary](#m-settooltipdocsecondary) · [LoadTooltipForm](#m-loadtooltipform) · [LoadTooltipFormSecondary](#m-loadtooltipformsecondary) · [TransitionMove](#m-transitionmove) · [TransitionMoveFrom](#m-transitionmovefrom) · [TransitionPulse](#m-transitionpulse) · [AttachAnim](#m-attachanim) · [DetachAnim](#m-detachanim) · [PlayAnim](#m-playanim) · [UnpauseAnim](#m-unpauseanim) · [PauseAnim](#m-pauseanim) · [IsAnimPlaying](#m-isanimplaying) · [GetAnimElapsedTime](#m-getanimelapsedtime) · [SetAnimElapsedTime](#m-setanimelapsedtime) · [SetAnimPlaybackRate](#m-setanimplaybackrate) · [SetBGColor](#m-setbgcolor) · [SetClientSprite](#m-setclientsprite) · [SetData](#m-setdata) · [WindowPointToClientPoint](#m-windowpointtoclientpoint) · [ClientPointToWindowPoint](#m-clientpointtowindowpoint) · [EnsureChildVisible](#m-ensurechildvisible) · [GetVScrollPos](#m-getvscrollpos) · [GetVScrollRange](#m-getvscrollrange) · [SetVScrollPos](#m-setvscrollpos) · [SetVScrollInfo](#m-setvscrollinfo) · [GetHScrollPos](#m-gethscrollpos) · [GetHScrollRange](#m-gethscrollrange) · [SetHScrollPos](#m-sethscrollpos) · [SetHScrollInfo](#m-sethscrollinfo) · [SetOpacity](#m-setopacity) · [GetOpacity](#m-getopacity) · [GetAnchorOffsets](#m-getanchoroffsets) · [SetAnchorOffsets](#m-setanchoroffsets) · [GetAnchorPoints](#m-getanchorpoints) · [SetAnchorPoints](#m-setanchorpoints) · [SetNamedAnchor](#m-setnamedanchor) · [ArrangeChildrenVert](#m-arrangechildrenvert) · [ArrangeChildrenHorz](#m-arrangechildrenhorz) · [ArrangeChildrenTiles](#m-arrangechildrentiles) · [SetFocus](#m-setfocus) · [ClearFocus](#m-clearfocus) · [SetSprite](#m-setsprite) · [SetSpriteRate](#m-setspriterate) · [SetSpriteProgress](#m-setspriteprogress) · [SetSpriteTime](#m-setspritetime) · [SetSpriteTargetDuration](#m-setspritetargetduration) · [GetSprite](#m-getsprite) · [SetStyle](#m-setstyle) · [AddStyle](#m-addstyle) · [RemoveStyle](#m-removestyle) · [SetStyleEx](#m-setstyleex) · [AddStyleEx](#m-addstyleex) · [RemoveStyleEx](#m-removestyleex) · [SetRadioSel](#m-setradiosel) · [SetRadioSelButton](#m-setradioselbutton) · [SetGlobalRadioSel](#m-setglobalradiosel) · [SetText](#m-settext) · [SetTextColor](#m-settextcolor) · [SetTextFlags](#m-settextflags) · [SetFont](#m-setfont) · [SetTooltip](#m-settooltip) · [SetTooltipToWindow](#m-settooltiptowindow) · [SetTooltipType](#m-settooltiptype) · [Show](#m-show) · [SetLoaded](#m-setloaded) · [Reposition](#m-reposition) · [ToFront](#m-tofront) · [SetSelfAnchor](#m-setselfanchor) · [GetWidth](#m-getwidth) · [GetHeight](#m-getheight) · [GetRect](#m-getrect) · [Move](#m-move) · [FindChild](#m-findchild) · [FindChildByUserData](#m-findchildbyuserdata) · [GetChildren](#m-getchildren) · [IsValid](#m-isvalid) · [RecalculateContentExtents](#m-recalculatecontentextents) · [GetFrame](#m-getframe) · [IsMouseTarget](#m-ismousetarget) · [IsChildOfMouseTarget](#m-ischildofmousetarget) · [IsParentOfMouseTarget](#m-isparentofmousetarget) · [AddPixie](#m-addpixie) · [UpdatePixie](#m-updatepixie) · [GetPixieInfo](#m-getpixieinfo) · [DestroyPixie](#m-destroypixie) · [DestroyAllPixies](#m-destroyallpixies) · [RestartPixieSprite](#m-restartpixiesprite) · [AddEventHandler](#m-addeventhandler) · [RemoveEventHandler](#m-removeeventhandler) · [GetTransLocation](#m-gettranslocation) · [SetTooltipForm](#m-settooltipform) · [SetTooltipFormSecondary](#m-settooltipformsecondary) · [HasTooltip](#m-hastooltip) · [HasTooltipSecondary](#m-hastooltipsecondary) · [SetBGOpacity](#m-setbgopacity) · [GetBGOpacity](#m-getbgopacity) · [SetNCOpacity](#m-setncopacity) · [GetNCOpacity](#m-getncopacity) · [SetTextRaw](#m-settextraw) · [SetWindowSubclass](#m-setwindowsubclass) · [GetWindowSubclass](#m-getwindowsubclass) · [SetCanResize](#m-setcanresize) · [Invoke](#m-invoke) · [GetClientRect](#m-getclientrect) · [GetOriginalLocation](#m-getoriginallocation) · [IsStyleOn](#m-isstyleon) · [IsStyleExOn](#m-isstyleexon) · [ResetSubclass](#m-resetsubclass) · [__gc](#m-gc) · [__eq](#m-eq) · [SendChildToBottom](#m-sendchildtobottom) · [GetTextColor](#m-gettextcolor) · [GetSizingMinimum](#m-getsizingminimum) · [GetSizingMaximum](#m-getsizingmaximum) · [MoveMethod](#m-movemethod) · [ClearInterrupt](#m-clearinterrupt) · [SetInterrupt](#m-setinterrupt) · [SetWindowTemplate](#m-setwindowtemplate) · [BringDescendantToTop](#m-bringdescendanttotop)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Events fired by this window control

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [AnimStarted](../events/A.md#ev-animstarted) |  | unknown |  |
| [AnimStopped](../events/A.md#ev-animstopped) |  | unknown |  |
| [AnimEnded](../events/A.md#ev-animended) |  | unknown |  |
| [MouseExit](../events/M.md#ev-mouseexit) |  | unknown |  |
| [MouseEnter](../events/M.md#ev-mouseenter) |  | unknown |  |
| [MouseButtonDown](../events/M.md#ev-mousebuttondown) |  | unknown |  |
| [MouseButtonUp](../events/M.md#ev-mousebuttonup) |  | unknown |  |
| [MouseMove](../events/M.md#ev-mousemove) |  | unknown |  |
| [MouseWheel](../events/M.md#ev-mousewheel) |  | unknown |  |
| [GenerateTooltip](../events/G.md#ev-generatetooltip) |  | unknown |  |
| [QueryBeginDragDrop](../events/Q.md#ev-querybegindragdrop) |  | unknown |  |
| [QueryDragDrop](../events/Q.md#ev-querydragdrop) |  | unknown |  |
| [QueryBeginClickStick](../events/Q.md#ev-querybeginclickstick) |  | unknown |  |
| [DragDrop](../events/D.md#ev-dragdrop) |  | unknown |  |
| [DragDropEnd](../events/D.md#ev-dragdropend) |  | unknown |  |
| [DragDropCancel](../events/D.md#ev-dragdropcancel) |  | unknown |  |
| [DragDropTargetNotify](../events/D.md#ev-dragdroptargetnotify) |  | unknown |  |
| [WindowLoad](../events/W.md#ev-windowload) |  | unknown |  |
| [WindowKeyDown](../events/W.md#ev-windowkeydown) |  | unknown |  |
| [WindowKeyReturn](../events/W.md#ev-windowkeyreturn) |  | unknown |  |
| [WindowKeyTab](../events/W.md#ev-windowkeytab) |  | unknown |  |
| [WindowKeyEscape](../events/W.md#ev-windowkeyescape) |  | unknown |  |
| [WindowToFront](../events/W.md#ev-windowtofront) |  | unknown |  |
| [WindowHide](../events/W.md#ev-windowhide) |  | unknown |  |
| [WindowShow](../events/W.md#ev-windowshow) |  | unknown |  |
| [WindowClosed](../events/W.md#ev-windowclosed) |  | unknown |  |
| [DragDropNothingCursor](../events/D.md#ev-dragdropnothingcursor) |  | unknown |  |
| [WindowMove](../events/W.md#ev-windowmove) | When a window is moved | unknown |  |
| [WindowSizeChanged](../events/W.md#ev-windowsizechanged) |  | unknown |  |
| [DragDropClear](../events/D.md#ev-dragdropclear) |  | unknown |  |
| [UDE](../events/U.md#ev-ude) |  | unknown |  |
| [QueryCursor](../events/Q.md#ev-querycursor) |  | unknown |  |
| [TopLevelWindowMove](../events/T.md#ev-toplevelwindowmove) |  | unknown |  |
| [WindowGainedFocus](../events/W.md#ev-windowgainedfocus) |  | unknown |  |
| [WindowLostFocus](../events/W.md#ev-windowlostfocus) |  | unknown |  |
| [WindowTransitionComplete](../events/W.md#ev-windowtransitioncomplete) |  | unknown |  |

## Function reference

<a id="fn-is"></a>
### is

`Window.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 3 addons: [PubliceventTracker](../addons/PubliceventTracker.md) (2), [Character](../addons/Character.md) (1), [PreGame/Character](../addons/PreGame-Character.md) (1).

<a id="fn-getfont"></a>
### GetFont

`Window.GetFont()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-bringchildtotop"></a>
### BringChildToTop

`Window:BringChildToTop(wndChild)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `wndChild` | Window |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-close"></a>
### Close

`Window:Close()`

*Docs flags:* Incomplete

Runs the caller's Close method.

*Used by shipped addons:* 364 call sites in 84 addons: [Housing](../addons/Housing.md) (31), [Mail](../addons/Mail.md) (19), [Death](../addons/Death.md) (18), [GroupFrame](../addons/GroupFrame.md) (17), [MatchMaker](../addons/MatchMaker.md) (15), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (15), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (15), [ArenaTeam](../addons/ArenaTeam.md) (13), [ChatLog](../addons/ChatLog.md) (11), [TaxiMap](../addons/TaxiMap.md) (11), [Tutorial](../addons/Tutorial.md) (10), [ErrorDialog](../addons/ErrorDialog.md) (9) …and 72 more.

<a id="m-contains"></a>
### Contains

`Window:Contains(nPosX, nPosY)`

*Docs flags:* Incomplete

Does a lua_pushboolean if the caller contains the point at iPosX and iPosY.

| Parameter | Type | Description |
|---|---|---|
| `nPosX` | Integer |  |
| `nPosY` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-containsmouse"></a>
### ContainsMouse

`Window:ContainsMouse()`

*Docs flags:* Incomplete

Does a lua_pushboolean if the caller contains the point at the current mouse location.

*Used by shipped addons:* 24 call sites in 12 addons: [PathTracker](../addons/PathTracker.md) (7), [Challenges](../addons/Challenges.md) (5), [GuildContentPerks](../addons/GuildContentPerks.md) (2), [Runecrafting](../addons/Runecrafting.md) (2), [ChatLog](../addons/ChatLog.md) (1), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [ContractTracker](../addons/ContractTracker.md) (1), [Crafting](../addons/Crafting.md) (1), [ObjectiveTracker](../addons/ObjectiveTracker.md) (1), [PreGame/Character](../addons/PreGame-Character.md) (1), [QuestTracker](../addons/QuestTracker.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="m-destroy"></a>
### Destroy

`Window:Destroy()`

*Docs flags:* Incomplete

Calls Destroy() on the caller.

*Used by shipped addons:* 460 call sites in 117 addons: [Housing](../addons/Housing.md) (22), [QuestTracker](../addons/QuestTracker.md) (21), [MatchMaker](../addons/MatchMaker.md) (18), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (16), [QuestLog](../addons/QuestLog.md) (14), [Challenges](../addons/Challenges.md) (13), [ContractTracker](../addons/ContractTracker.md) (11), [Tradeskills](../addons/Tradeskills.md) (11), [CraftingGrid](../addons/CraftingGrid.md) (10), [FriendsList](../addons/FriendsList.md) (9), [PubliceventTracker](../addons/PubliceventTracker.md) (8), [CSI](../addons/CSI.md) (7) …and 105 more.

<a id="m-destroychildren"></a>
### DestroyChildren

`Window:DestroyChildren()`

*Docs flags:* Incomplete

Calls Destroy() on the caller's children.

*Used by shipped addons:* 279 call sites in 91 addons: [MatchMaker](../addons/MatchMaker.md) (15), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (15), [Runecrafting](../addons/Runecrafting.md) (15), [Housing](../addons/Housing.md) (12), [Tradeskills](../addons/Tradeskills.md) (11), [QuestLog](../addons/QuestLog.md) (9), [WelcomeWindow](../addons/WelcomeWindow.md) (9), [CharacterCustomization](../addons/CharacterCustomization.md) (8), [CraftingGrid](../addons/CraftingGrid.md) (8), [Achievements](../addons/Achievements.md) (6), [ActionBarFrame](../addons/ActionBarFrame.md) (6), [Challenges](../addons/Challenges.md) (6) …and 79 more.

<a id="m-enable"></a>
### Enable

`Window:Enable(bEnable)`

*Docs flags:* Incomplete

Sets the caller's m_bEnabled boolean to bEnable.

| Parameter | Type | Description |
|---|---|---|
| `bEnable` | Boolean |  |

*Used by shipped addons:* 1137 call sites in 102 addons: [Housing](../addons/Housing.md) (199), `CombatFloaterConfig.lua` (74), [MatchMaker](../addons/MatchMaker.md) (44), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (43), [Mail](../addons/Mail.md) (30), [MarketplaceAuction](../addons/MarketplaceAuction.md) (29), [GuildBank](../addons/GuildBank.md) (28), [PreGame/Character](../addons/PreGame-Character.md) (26), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (25), [Runecrafting](../addons/Runecrafting.md) (25), [Costumes](../addons/Costumes.md) (24), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (21) …and 90 more.

<a id="m-getbgcolor"></a>
### GetBGColor

`Window:GetBGColor()`

*Docs flags:* Incomplete

Runs the caller's GetBGColor method in a CColor_new.

*Used by shipped addons:* 2 call sites in 2 addons: [PubliceventTracker](../addons/PubliceventTracker.md) (1), [QuestTracker](../addons/QuestTracker.md) (1).

<a id="m-getdata"></a>
### GetData

`Window:GetData()`

*Docs flags:* Incomplete

Does a lua_rawgeti on the caller's m_iLuaDataRefId.

*Used by shipped addons:* 1875 call sites in 127 addons: [FriendsList](../addons/FriendsList.md) (82), [GuildBank](../addons/GuildBank.md) (67), [PreGame/Character](../addons/PreGame-Character.md) (64), [ChatLog](../addons/ChatLog.md) (55), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (52), [MarketplaceAuction](../addons/MarketplaceAuction.md) (49), [Circles](../addons/Circles.md) (46), [Communities](../addons/Communities.md) (46), [MatchMaker](../addons/MatchMaker.md) (45), [Challenges](../addons/Challenges.md) (44), [Warparty](../addons/Warparty.md) (44), [GuildContentRoster](../addons/GuildContentRoster.md) (43) …and 115 more.

<a id="m-getid"></a>
### GetId

`Window:GetId()`

*Docs flags:* Incomplete

Does a lua_pushinteger on the caller's Id.

*Used by shipped addons:* 413 call sites in 40 addons: [Housing](../addons/Housing.md) (74), [QuestLog](../addons/QuestLog.md) (47), [QuestTracker](../addons/QuestTracker.md) (41), [ZoneMap](../addons/ZoneMap.md) (38), [Challenges](../addons/Challenges.md) (36), [PathTracker](../addons/PathTracker.md) (23), [MiniMap](../addons/MiniMap.md) (19), [Nameplates](../addons/Nameplates.md) (17), [ContractTracker](../addons/ContractTracker.md) (16), [Achievements](../addons/Achievements.md) (9), [Contracts](../addons/Contracts.md) (9), [MountCustomization](../addons/MountCustomization.md) (6) …and 28 more.

<a id="m-getmouse"></a>
### GetMouse

`Window:GetMouse()`

*Docs flags:* Incomplete

Does a lua_newtable with the x and y value of the mouse.

*Used by shipped addons:* 2 call sites in 2 addons: [PrimalMatrix](../addons/PrimalMatrix.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-getname"></a>
### GetName

`Window:GetName()`

*Docs flags:* Incomplete

Does a lua_pushwstring of the caller's name, sending "" if null.

*Used by shipped addons:* 481 call sites in 97 addons: [FriendsList](../addons/FriendsList.md) (28), [ChatLog](../addons/ChatLog.md) (22), [FloatText](../addons/FloatText.md) (17), [Housing](../addons/Housing.md) (17), [RewardIcons](../addons/RewardIcons.md) (15), [MarketplaceAuction](../addons/MarketplaceAuction.md) (14), [PubliceventTracker](../addons/PubliceventTracker.md) (13), [CombatLog](../addons/CombatLog.md) (12), [ZoneMap](../addons/ZoneMap.md) (12), [MatchMaker](../addons/MatchMaker.md) (11), [Costumes](../addons/Costumes.md) (10), [Achievements](../addons/Achievements.md) (9) …and 85 more.

<a id="m-setname"></a>
### SetName

`Window:SetName(strName)`

*Docs flags:* Incomplete

Sets the caller's name to sName.

| Parameter | Type | Description |
|---|---|---|
| `strName` | String |  |

*Used by shipped addons:* 34 call sites in 19 addons: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (5), [MarketplaceAuction](../addons/MarketplaceAuction.md) (4), [Character](../addons/Character.md) (3), [RaidFrameBase](../addons/RaidFrameBase.md) (3), [Challenges](../addons/Challenges.md) (2), [InterfaceMenuList](../addons/InterfaceMenuList.md) (2), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (2), [MasterLoot](../addons/MasterLoot.md) (2), [Achievements](../addons/Achievements.md) (1), [ContractTracker](../addons/ContractTracker.md) (1), [Costumes](../addons/Costumes.md) (1), [CraftingGrid](../addons/CraftingGrid.md) (1) …and 7 more.

<a id="m-getpos"></a>
### GetPos

`Window:GetPos()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the caller's min x and min y.

*Used by shipped addons:* 7 call sites in 4 addons: [AbilityAMPs](../addons/AbilityAMPs.md) (2), [OptionsInterface](../addons/OptionsInterface.md) (2), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (2), [ErrorDialog](../addons/ErrorDialog.md) (1).

<a id="m-getlocation"></a>
### GetLocation

`Window:GetLocation()`

*Docs flags:* Incomplete

Returns a new WindowLocation specified by the current window location.

*Used by shipped addons:* 61 call sites in 26 addons: [CSI](../addons/CSI.md) (6), [MasterLoot](../addons/MasterLoot.md) (6), [NeighborList](../addons/NeighborList.md) (5), [CraftingResume](../addons/CraftingResume.md) (4), [InstanceSettings](../addons/InstanceSettings.md) (4), [PathScientistContent](../addons/PathScientistContent.md) (4), [BuildMap](../addons/BuildMap.md) (3), [TargetFrame](../addons/TargetFrame.md) (3), [AbilityVendor](../addons/AbilityVendor.md) (2), [ErrorDialog](../addons/ErrorDialog.md) (2), [Inventory](../addons/Inventory.md) (2), [Mail](../addons/Mail.md) (2) …and 14 more.

<a id="m-getparent"></a>
### GetParent

`Window:GetParent()`

*Docs flags:* Incomplete

Returns the caller's parent, or does a lua_pushnil if null.

*Used by shipped addons:* 454 call sites in 59 addons: [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (92), [ChatLog](../addons/ChatLog.md) (60), [FriendsList](../addons/FriendsList.md) (35), [MatchMaker](../addons/MatchMaker.md) (28), [Character](../addons/Character.md) (14), [Keybinding](../addons/Keybinding.md) (12), [PathTracker](../addons/PathTracker.md) (12), [PreGame/Character](../addons/PreGame-Character.md) (11), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (10), [Runecrafting](../addons/Runecrafting.md) (10), [Circles](../addons/Circles.md) (9), [Communities](../addons/Communities.md) (9) …and 47 more.

<a id="m-getradiosel"></a>
### GetRadioSel

`Window:GetRadioSel(strRadio)`

*Docs flags:* Incomplete

Does a lua_pushinteger of the radio selection corresponding to sRadio.

| Parameter | Type | Description |
|---|---|---|
| `strRadio` | String |  |

*Used by shipped addons:* 65 call sites in 10 addons: [Housing](../addons/Housing.md) (38), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (15), [OptionsInterface](../addons/OptionsInterface.md) (4), [InstanceSettings](../addons/InstanceSettings.md) (2), [Character](../addons/Character.md) (1), [ChatLog](../addons/ChatLog.md) (1), [CustomerSurvey](../addons/CustomerSurvey.md) (1), [Guild](../addons/Guild.md) (1), [ProgressLog](../addons/ProgressLog.md) (1), [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="m-getradioselbutton"></a>
### GetRadioSelButton

`Window:GetRadioSelButton(strRadio)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `strRadio` | String |  |

*Used by shipped addons:* 8 call sites in 3 addons: [Leaderboards](../addons/Leaderboards.md) (4), [Housing](../addons/Housing.md) (3), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1).

<a id="m-getglobalradiosel"></a>
### GetGlobalRadioSel

`Window:GetGlobalRadioSel(strRadio)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `strRadio` | String |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getglobalradioselbutton"></a>
### GetGlobalRadioSelButton

`Window:GetGlobalRadioSelButton(strRadio)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `strRadio` | String |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getscale"></a>
### GetScale

`Window:GetScale()`

*Docs flags:* Incomplete

Does a lua_pushnumber of the caller's scale.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setscale"></a>
### SetScale

`Window:SetScale(fNewScale)`

*Docs flags:* Incomplete

Sets the caller's scale.

| Parameter | Type | Description |
|---|---|---|
| `fNewScale` | Float |  |

*Used by shipped addons:* 4 call sites in 2 addons: [Housing](../addons/Housing.md) (3), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="m-getrotation"></a>
### GetRotation

`Window:GetRotation()`

*Docs flags:* Incomplete

Does a lua_pushnumber of the caller's rotation after a RadiansToDegrees.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setrotation"></a>
### SetRotation

`Window:SetRotation(fNewRotation)`

*Docs flags:* Incomplete

Sets the caller's rotation to fNewRotation after a DegreesToRadians.

| Parameter | Type | Description |
|---|---|---|
| `fNewRotation` | Float |  |

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="m-gettext"></a>
### GetText

`Window:GetText()`

*Docs flags:* Incomplete

Does a lua_pushwstring of the caller's text.

*Used by shipped addons:* 355 call sites in 64 addons: [Housing](../addons/Housing.md) (36), [GuildRegistration](../addons/GuildRegistration.md) (28), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (25), [ChatLog](../addons/ChatLog.md) (19), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (18), [FriendsList](../addons/FriendsList.md) (15), [Tradeskills](../addons/Tradeskills.md) (13), [Mail](../addons/Mail.md) (9), [MarketplaceAuction](../addons/MarketplaceAuction.md) (9), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (9), [Challenges](../addons/Challenges.md) (8), [Dialog](../addons/Dialog.md) (8) …and 52 more.

<a id="m-isenabled"></a>
### IsEnabled

`Window:IsEnabled()`

*Docs flags:* Incomplete

Does a lua_pushboolean of the caller's enable boolean.

*Used by shipped addons:* 10 call sites in 8 addons: [Costumes](../addons/Costumes.md) (2), [WarpartyBank](../addons/WarpartyBank.md) (2), [Contracts](../addons/Contracts.md) (1), [GuildBank](../addons/GuildBank.md) (1), [Keybinding](../addons/Keybinding.md) (1), [Mail](../addons/Mail.md) (1), [MatchMaker](../addons/MatchMaker.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="m-isshown"></a>
### IsShown

`Window:IsShown()`

*Docs flags:* Incomplete

Does a lua_pushboolean of the caller's IsShown boolean.

*Used by shipped addons:* 458 call sites in 106 addons: [CSI](../addons/CSI.md) (23), [Housing](../addons/Housing.md) (23), [TargetFrame](../addons/TargetFrame.md) (23), [FriendsList](../addons/FriendsList.md) (21), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (19), [Challenges](../addons/Challenges.md) (13), [Nameplates](../addons/Nameplates.md) (12), [ToolTips](../addons/ToolTips.md) (11), [ChatLog](../addons/ChatLog.md) (9), [Circles](../addons/Circles.md) (9), [Communities](../addons/Communities.md) (9), [PathTracker](../addons/PathTracker.md) (8) …and 94 more.

<a id="m-isvisible"></a>
### IsVisible

`Window:IsVisible()`

*Docs flags:* Incomplete

Does a lua_pushboolean of the caller's IsVisible boolean.

*Used by shipped addons:* 140 call sites in 48 addons: [Housing](../addons/Housing.md) (35), [NCCB](../addons/NCCB.md) (10), [MatchTracker](../addons/MatchTracker.md) (7), [ZoneMap](../addons/ZoneMap.md) (7), [PathScientistContent](../addons/PathScientistContent.md) (6), [CSI](../addons/CSI.md) (4), [ChatLog](../addons/ChatLog.md) (4), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (4), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (4), [ActionBarShortcut](../addons/ActionBarShortcut.md) (3), [GalacticArchive](../addons/GalacticArchive.md) (3), [Mail](../addons/Mail.md) (3) …and 36 more.

<a id="m-setsizingminimum"></a>
### SetSizingMinimum

`Window:SetSizingMinimum(nWidth, nHeight)`

*Docs flags:* Incomplete

Sets the caller's sizing minimum to iWidth and iHeight.

| Parameter | Type | Description |
|---|---|---|
| `nWidth` | Integer |  |
| `nHeight` | Integer |  |

*Used by shipped addons:* 23 call sites in 20 addons: [Housing](../addons/Housing.md) (2), [Inventory](../addons/Inventory.md) (2), [RaidFrameBase](../addons/RaidFrameBase.md) (2), [BankViewer](../addons/BankViewer.md) (1), [BuildMap](../addons/BuildMap.md) (1), [ChatLog](../addons/ChatLog.md) (1), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [MarketplaceListings](../addons/MarketplaceListings.md) (1), [MasterLoot](../addons/MasterLoot.md) (1), [MatchMaker](../addons/MatchMaker.md) (1), [MiniMap](../addons/MiniMap.md) (1), [ObjectiveTracker](../addons/ObjectiveTracker.md) (1) …and 8 more.

<a id="m-setsizingmaximum"></a>
### SetSizingMaximum

`Window:SetSizingMaximum(nWidth, nHeight)`

*Docs flags:* Incomplete

Sets the caller's sizing maximum to iWidth and iHeight.

| Parameter | Type | Description |
|---|---|---|
| `nWidth` | Integer |  |
| `nHeight` | Integer |  |

*Used by shipped addons:* 14 call sites in 12 addons: [Housing](../addons/Housing.md) (2), [RaidFrameBase](../addons/RaidFrameBase.md) (2), [BuildMap](../addons/BuildMap.md) (1), [Inventory](../addons/Inventory.md) (1), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [MarketplaceListings](../addons/MarketplaceListings.md) (1), [MatchMaker](../addons/MatchMaker.md) (1), [MiniMap](../addons/MiniMap.md) (1), [OptionsInterface](../addons/OptionsInterface.md) (1), [PublicEventStats](../addons/PublicEventStats.md) (1), [RaidFrameLeaderOptions](../addons/RaidFrameLeaderOptions.md) (1), [RaidFrameMasterLoot](../addons/RaidFrameMasterLoot.md) (1).

<a id="m-movetoloc"></a>
### MoveToLoc

`Window:MoveToLoc()`

*Docs flags:* Incomplete

Should be deprecated

*Used by shipped addons:* not called by any shipped addon.

<a id="m-movetolocation"></a>
### MoveToLocation

`Window:MoveToLocation(wndLoc)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `wndLoc` | WindowLocation |  |

*Used by shipped addons:* 51 call sites in 32 addons: [OptionsInterface](../addons/OptionsInterface.md) (4), [CSI](../addons/CSI.md) (3), [Inventory](../addons/Inventory.md) (3), [Macros](../addons/Macros.md) (3), [PreGame/Credits](../addons/PreGame-Credits.md) (3), [ErrorDialog](../addons/ErrorDialog.md) (2), [InstanceSettings](../addons/InstanceSettings.md) (2), [Mail](../addons/Mail.md) (2), [MasterLoot](../addons/MasterLoot.md) (2), [NeighborList](../addons/NeighborList.md) (2), [PathScientistContent](../addons/PathScientistContent.md) (2), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (2) …and 20 more.

<a id="m-settooltipdoc"></a>
### SetTooltipDoc

`Window:SetTooltipDoc(pXml)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `pXml` | XmlDocumentRef |  |

*Used by shipped addons:* 78 call sites in 40 addons: [ActionBarFrame](../addons/ActionBarFrame.md) (6), [Dialog](../addons/Dialog.md) (4), [Housing](../addons/Housing.md) (4), [Mail](../addons/Mail.md) (4), [Tradeskills](../addons/Tradeskills.md) (4), [ActionBarShortcut](../addons/ActionBarShortcut.md) (3), [CommDisplay](../addons/CommDisplay.md) (3), [ContractTracker](../addons/ContractTracker.md) (3), [LootNotificationWindow](../addons/LootNotificationWindow.md) (3), [PubliceventTracker](../addons/PubliceventTracker.md) (3), [QuestTracker](../addons/QuestTracker.md) (3), [Trading](../addons/Trading.md) (3) …and 28 more.

<a id="m-settooltipdocsecondary"></a>
### SetTooltipDocSecondary

`Window:SetTooltipDocSecondary(pXml)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `pXml` | XmlDocumentRef |  |

*Used by shipped addons:* 4 call sites in 4 addons: [BuildMap](../addons/BuildMap.md) (1), [NeedVsGreed](../addons/NeedVsGreed.md) (1), [ResourceConversion](../addons/ResourceConversion.md) (1), [ToolTips](../addons/ToolTips.md) (1).

<a id="m-loadtooltipform"></a>
### LoadTooltipForm

`Window:LoadTooltipForm(strFile, strForm, tTable)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `strFile` | String |  |
| `strForm` | String |  |
| `tTable` | LuaTable | (Optional) |

*Used by shipped addons:* 15 call sites in 6 addons: [ToolTips](../addons/ToolTips.md) (7), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (3), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (2), [AbilityAMPs](../addons/AbilityAMPs.md) (1), [MarketplaceCREDD](../addons/MarketplaceCREDD.md) (1), [PrimalMatrix](../addons/PrimalMatrix.md) (1).

<a id="m-loadtooltipformsecondary"></a>
### LoadTooltipFormSecondary

`Window:LoadTooltipFormSecondary(strFile, strForm, tTable)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `strFile` | String |  |
| `strForm` | String |  |
| `tTable` | LuaTable | (Optional) |

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-transitionmove"></a>
### TransitionMove

`Window:TransitionMove(nMinX, nMinY, nOffX, nOffY, fRate, bContinuous)`

*Docs flags:* Incomplete

Calls a transition move with pLocBegin null and pLocEnd specified by dMinX, dMinY, dMinX+dOffX, dMinY+dOffY, fRate, and bContinuous.

| Parameter | Type | Description |
|---|---|---|
| `nMinX` | Double |  |
| `nMinY` | Double |  |
| `nOffX` | Double |  |
| `nOffY` | Double |  |
| `fRate` | Float |  |
| `bContinuous` | Boolean |  |

*Used by shipped addons:* 17 call sites in 8 addons: [PopupText](../addons/PopupText.md) (6), [PreGame/Credits](../addons/PreGame-Credits.md) (3), [Tutorial](../addons/Tutorial.md) (3), [Contracts](../addons/Contracts.md) (1), [CraftingGrid](../addons/CraftingGrid.md) (1), [DungeonMedals](../addons/DungeonMedals.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1), [Protogames](../addons/Protogames.md) (1).

<a id="m-transitionmovefrom"></a>
### TransitionMoveFrom

`Window:TransitionMoveFrom(nMinX, nMinY, nOffX, nOffY, fRate, bContinuous)`

*Docs flags:* Incomplete

Calls a transition move with pLocEnd null and pLocBegin specified by dMinX, dMinY, dMinX+dOffX, dMinY+dOffY, fRate, and bContinuous.

| Parameter | Type | Description |
|---|---|---|
| `nMinX` | Double |  |
| `nMinY` | Double |  |
| `nOffX` | Double |  |
| `nOffY` | Double |  |
| `fRate` | Float |  |
| `bContinuous` | Boolean |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-transitionpulse"></a>
### TransitionPulse

`Window:TransitionPulse(fScale, fRate, bContinuous)`

*Docs flags:* Deprecated, Incomplete

| Parameter | Type | Description |
|---|---|---|
| `fScale` | Float |  |
| `fRate` | Float |  |
| `bContinuous` | Boolean |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-attachanim"></a>
### AttachAnim

`Window:AttachAnim(strAnimDataId)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `strAnimDataId` | String |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-detachanim"></a>
### DetachAnim

`Window:DetachAnim()`

*Docs flags:* Incomplete

Runs the caller's release method on m_pAnimPlayer.

*Used by shipped addons:* 1 call site in 1 addon: [CommDisplay](../addons/CommDisplay.md) (1).

<a id="m-playanim"></a>
### PlayAnim

`Window:PlayAnim(fDelay)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `fDelay` | Float |  |

*Used by shipped addons:* 1 call site in 1 addon: [CommDisplay](../addons/CommDisplay.md) (1).

<a id="m-unpauseanim"></a>
### UnpauseAnim

`Window:UnpauseAnim()`

*Docs flags:* Incomplete

Runs the caller's unpause method on m_pAnimPlayer.

*Used by shipped addons:* 1 call site in 1 addon: [CommDisplay](../addons/CommDisplay.md) (1).

<a id="m-pauseanim"></a>
### PauseAnim

`Window:PauseAnim()`

*Docs flags:* Incomplete

Runs the caller's pause method on m_pAnimPlayer.

*Used by shipped addons:* 1 call site in 1 addon: [CommDisplay](../addons/CommDisplay.md) (1).

<a id="m-isanimplaying"></a>
### IsAnimPlaying

`Window:IsAnimPlaying()`

*Docs flags:* Incomplete

Does a lua_pushboolean of the caller's IsPlaying boolean.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getanimelapsedtime"></a>
### GetAnimElapsedTime

`Window:GetAnimElapsedTime()`

*Docs flags:* Incomplete

Does a lua_pushnumber of the caller's ElapsedTime.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setanimelapsedtime"></a>
### SetAnimElapsedTime

`Window:SetAnimElapsedTime(fTime)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `fTime` | Float |  |

*Used by shipped addons:* 1 call site in 1 addon: [CommDisplay](../addons/CommDisplay.md) (1).

<a id="m-setanimplaybackrate"></a>
### SetAnimPlaybackRate

`Window:SetAnimPlaybackRate(fRate)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `fRate` | Float |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setbgcolor"></a>
### SetBGColor

`Window:SetBGColor(clr)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `clr` | CColor |  |

*Used by shipped addons:* 137 call sites in 32 addons: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (12), [ZoneMap](../addons/ZoneMap.md) (12), [ChatLog](../addons/ChatLog.md) (9), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (9), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (8), [Housing](../addons/Housing.md) (7), [FriendsList](../addons/FriendsList.md) (6), [ClassResources](../addons/ClassResources.md) (5), [Death](../addons/Death.md) (5), [SupplySatchel](../addons/SupplySatchel.md) (5), [Costumes](../addons/Costumes.md) (4), [GuildBank](../addons/GuildBank.md) (4) …and 20 more.

<a id="m-setclientsprite"></a>
### SetClientSprite

`Window:SetClientSprite(wndB)`

*Docs flags:* Incomplete

Sets the caller's ClientSprite to wndB's ClientSprite.

| Parameter | Type | Description |
|---|---|---|
| `wndB` | Window |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setdata"></a>
### SetData

`Window:SetData(lData)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `lData` | LuaData |  |

*Used by shipped addons:* 1312 call sites in 132 addons: [PreGame/Character](../addons/PreGame-Character.md) (84), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (53), [MarketplaceAuction](../addons/MarketplaceAuction.md) (48), [MatchMaker](../addons/MatchMaker.md) (41), [Challenges](../addons/Challenges.md) (34), [GuildBank](../addons/GuildBank.md) (34), [ChatLog](../addons/ChatLog.md) (32), [ZoneMap](../addons/ZoneMap.md) (28), [Contracts](../addons/Contracts.md) (26), [Costumes](../addons/Costumes.md) (25), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (25), [Tradeskills](../addons/Tradeskills.md) (25) …and 120 more.

<a id="m-windowpointtoclientpoint"></a>
### WindowPointToClientPoint

`Window:WindowPointToClientPoint(nPosX, nPosY)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nPosX` | Integer |  |
| `nPosY` | Integer |  |

*Used by shipped addons:* 4 call sites in 2 addons: [TaxiMap](../addons/TaxiMap.md) (2), [ZoneMap](../addons/ZoneMap.md) (2).

<a id="m-clientpointtowindowpoint"></a>
### ClientPointToWindowPoint

`Window:ClientPointToWindowPoint(nPosX, nPosY)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nPosX` | Integer |  |
| `nPosY` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-ensurechildvisible"></a>
### EnsureChildVisible

`Window:EnsureChildVisible(wndChild)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `wndChild` | Window |  |

*Used by shipped addons:* 10 call sites in 10 addons: [Achievements](../addons/Achievements.md) (1), [Challenges](../addons/Challenges.md) (1), [Character](../addons/Character.md) (1), [Contracts](../addons/Contracts.md) (1), [Housing](../addons/Housing.md) (1), [Keybinding](../addons/Keybinding.md) (1), [Leaderboards](../addons/Leaderboards.md) (1), [PathScientistContent](../addons/PathScientistContent.md) (1), [PreGame/Character](../addons/PreGame-Character.md) (1), [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md) (1).

<a id="m-getvscrollpos"></a>
### GetVScrollPos

`Window:GetVScrollPos()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the caller's VScrollPos.

*Used by shipped addons:* 40 call sites in 28 addons: [ChatLog](../addons/ChatLog.md) (3), [PublicEventStats](../addons/PublicEventStats.md) (3), [Achievements](../addons/Achievements.md) (2), [Challenges](../addons/Challenges.md) (2), [Housing](../addons/Housing.md) (2), [MasterLoot](../addons/MasterLoot.md) (2), [PathScientistContent](../addons/PathScientistContent.md) (2), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (2), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (2), [Vendor](../addons/Vendor.md) (2), [Abilities](../addons/Abilities.md) (1), [AbilityAMPs](../addons/AbilityAMPs.md) (1) …and 16 more.

<a id="m-getvscrollrange"></a>
### GetVScrollRange

`Window:GetVScrollRange()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the caller's m_sbVert range.

*Used by shipped addons:* 8 call sites in 5 addons: [ChatLog](../addons/ChatLog.md) (3), [MatchMaker](../addons/MatchMaker.md) (2), [CharacterCustomization](../addons/CharacterCustomization.md) (1), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1), [PvPKillBoard](../addons/PvPKillBoard.md) (1).

<a id="m-setvscrollpos"></a>
### SetVScrollPos

`Window:SetVScrollPos(nNewPos)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nNewPos` | Integer |  |

*Used by shipped addons:* 100 call sites in 44 addons: [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (8), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (8), [Housing](../addons/Housing.md) (5), [GalacticArchive](../addons/GalacticArchive.md) (4), [LevelUpUnlocks](../addons/LevelUpUnlocks.md) (4), [SuggestedMenu](../addons/SuggestedMenu.md) (4), [Tradeskills](../addons/Tradeskills.md) (4), [Vendor](../addons/Vendor.md) (4), [Challenges](../addons/Challenges.md) (3), [PublicEventStats](../addons/PublicEventStats.md) (3), [QuestLog](../addons/QuestLog.md) (3), [WelcomeWindow](../addons/WelcomeWindow.md) (3) …and 32 more.

<a id="m-setvscrollinfo"></a>
### SetVScrollInfo

`Window:SetVScrollInfo(nRange, nPageSize, nMinInc)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nRange` | Integer |  |
| `nPageSize` | Integer |  |
| `nMinInc` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gethscrollpos"></a>
### GetHScrollPos

`Window:GetHScrollPos()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the caller's HScrollPos.

*Used by shipped addons:* 3 call sites in 2 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (2), [BuildMap](../addons/BuildMap.md) (1).

<a id="m-gethscrollrange"></a>
### GetHScrollRange

`Window:GetHScrollRange()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the caller's m_sbHorz range.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-sethscrollpos"></a>
### SetHScrollPos

`Window:SetHScrollPos(nNewPos)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nNewPos` | Integer |  |

*Used by shipped addons:* 4 call sites in 2 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (3), [BuildMap](../addons/BuildMap.md) (1).

<a id="m-sethscrollinfo"></a>
### SetHScrollInfo

`Window:SetHScrollInfo(nRange, nPageSize, nIncrement)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nRange` | Integer |  |
| `nPageSize` | Integer |  |
| `nIncrement` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setopacity"></a>
### SetOpacity

`Window:SetOpacity(fOpacity?, fRate?)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `fOpacity` | Float |  (default: `1.0`) |
| `fRate` | Float |  (default: `-1.0`) |

*Used by shipped addons:* 22 call sites in 7 addons: [ChatLog](../addons/ChatLog.md) (5), [WelcomeWindow](../addons/WelcomeWindow.md) (5), [GuildRegistration](../addons/GuildRegistration.md) (4), [PreGame/Character](../addons/PreGame-Character.md) (4), [ObjectiveTracker](../addons/ObjectiveTracker.md) (2), [ActionBarFrame](../addons/ActionBarFrame.md) (1), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="m-getopacity"></a>
### GetOpacity

`Window:GetOpacity()`

*Docs flags:* Incomplete

Does a lua.PushDouble of the caller's opacity.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getanchoroffsets"></a>
### GetAnchorOffsets

`Window:GetAnchorOffsets()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the Offset Anchor's Left, Top, Right, then Bottom.

*Used by shipped addons:* 530 call sites in 101 addons: [Housing](../addons/Housing.md) (37), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (36), [ToolTips](../addons/ToolTips.md) (35), [PreGame/Character](../addons/PreGame-Character.md) (18), [Tradeskills](../addons/Tradeskills.md) (17), [QuestLog](../addons/QuestLog.md) (16), [MatchMaker](../addons/MatchMaker.md) (13), [Challenges](../addons/Challenges.md) (11), [WelcomeWindow](../addons/WelcomeWindow.md) (11), [Crafting](../addons/Crafting.md) (10), [ZoneMap](../addons/ZoneMap.md) (10), [CraftingGrid](../addons/CraftingGrid.md) (9) …and 89 more.

<a id="m-setanchoroffsets"></a>
### SetAnchorOffsets

`Window:SetAnchorOffsets(nLeft, nTop, nRight, nBottom)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nLeft` | Integer |  |
| `nTop` | Integer |  |
| `nRight` | Integer |  |
| `nBottom` | Integer |  |

*Used by shipped addons:* 563 call sites in 98 addons: [MatchMaker](../addons/MatchMaker.md) (47), [ToolTips](../addons/ToolTips.md) (41), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (37), [Housing](../addons/Housing.md) (19), [Tradeskills](../addons/Tradeskills.md) (17), [Challenges](../addons/Challenges.md) (14), [PreGame/Character](../addons/PreGame-Character.md) (14), [QuestLog](../addons/QuestLog.md) (14), [CraftingGrid](../addons/CraftingGrid.md) (12), [QuestTracker](../addons/QuestTracker.md) (12), [RaidFrameBase](../addons/RaidFrameBase.md) (12), [WelcomeWindow](../addons/WelcomeWindow.md) (12) …and 86 more.

<a id="m-getanchorpoints"></a>
### GetAnchorPoints

`Window:GetAnchorPoints()`

*Docs flags:* Incomplete

Does a lua_pushnumber of the Anchor's Left, Top, Right, then Bottom.

*Used by shipped addons:* 15 call sites in 3 addons: [RaidFrameBase](../addons/RaidFrameBase.md) (13), [CraftingGrid](../addons/CraftingGrid.md) (1), [Leaderboards](../addons/Leaderboards.md) (1).

<a id="m-setanchorpoints"></a>
### SetAnchorPoints

`Window:SetAnchorPoints(nLeft, nTop, nRight, nBottom)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nLeft` | Integer |  |
| `nTop` | Integer |  |
| `nRight` | Integer |  |
| `nBottom` | Integer |  |

*Used by shipped addons:* 47 call sites in 8 addons: [MatchMaker](../addons/MatchMaker.md) (13), [RaidFrameBase](../addons/RaidFrameBase.md) (13), [Nameplates](../addons/Nameplates.md) (7), [GroupFrame](../addons/GroupFrame.md) (6), [CraftingGrid](../addons/CraftingGrid.md) (4), [WelcomeWindow](../addons/WelcomeWindow.md) (2), [Collectables](../addons/Collectables.md) (1), [Leaderboards](../addons/Leaderboards.md) (1).

<a id="m-setnamedanchor"></a>
### SetNamedAnchor

`Window:SetNamedAnchor(fPoint, nOffset, bOverwrite)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `fPoint` | Float |  |
| `nOffset` | Integer |  |
| `bOverwrite` | Boolean |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-arrangechildrenvert"></a>
### ArrangeChildrenVert

`Window:ArrangeChildrenVert(nOrigin)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nOrigin` | Integer |  |

*Used by shipped addons:* 421 call sites in 107 addons: [MatchMaker](../addons/MatchMaker.md) (25), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (25), [Housing](../addons/Housing.md) (16), [CharacterCustomization](../addons/CharacterCustomization.md) (12), [Runecrafting](../addons/Runecrafting.md) (11), [Challenges](../addons/Challenges.md) (10), [QuestLog](../addons/QuestLog.md) (10), [Tradeskills](../addons/Tradeskills.md) (10), [PlayerPath](../addons/PlayerPath.md) (9), [ZoneMap](../addons/ZoneMap.md) (9), [Achievements](../addons/Achievements.md) (8), [Character](../addons/Character.md) (8) …and 95 more.

<a id="m-arrangechildrenhorz"></a>
### ArrangeChildrenHorz

`Window:ArrangeChildrenHorz(nOrigin)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nOrigin` | Integer |  |

*Used by shipped addons:* 131 call sites in 53 addons: [HUDAlerts](../addons/HUDAlerts.md) (14), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (7), [WelcomeWindow](../addons/WelcomeWindow.md) (7), [MatchMaker](../addons/MatchMaker.md) (6), [ActionBarFrame](../addons/ActionBarFrame.md) (5), [Challenges](../addons/Challenges.md) (4), [Contracts](../addons/Contracts.md) (4), [FriendsList](../addons/FriendsList.md) (4), [CommDisplay](../addons/CommDisplay.md) (3), [GuildContentRoster](../addons/GuildContentRoster.md) (3), [Hazards](../addons/Hazards.md) (3), [Housing](../addons/Housing.md) (3) …and 41 more.

<a id="m-arrangechildrentiles"></a>
### ArrangeChildrenTiles

`Window:ArrangeChildrenTiles(nOrigin)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nOrigin` | Integer |  |

*Used by shipped addons:* 30 call sites in 20 addons: [CharacterCustomization](../addons/CharacterCustomization.md) (3), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (3), [Tradeskills](../addons/Tradeskills.md) (3), [Costumes](../addons/Costumes.md) (2), [GuildBank](../addons/GuildBank.md) (2), [Housing](../addons/Housing.md) (2), [WarpartyBank](../addons/WarpartyBank.md) (2), [Achievements](../addons/Achievements.md) (1), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [Contracts](../addons/Contracts.md) (1), [GalacticArchive](../addons/GalacticArchive.md) (1), [Leaderboards](../addons/Leaderboards.md) (1) …and 8 more.

<a id="m-setfocus"></a>
### SetFocus

`Window:SetFocus()`

*Docs flags:* Incomplete

Runs the caller's SetFocus method.

*Used by shipped addons:* 90 call sites in 31 addons: [ChatLog](../addons/ChatLog.md) (13), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (8), [MarketplaceAuction](../addons/MarketplaceAuction.md) (6), [Mail](../addons/Mail.md) (5), [PreGame/Character](../addons/PreGame-Character.md) (5), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (5), [FriendsList](../addons/FriendsList.md) (4), [ErrorDialog](../addons/ErrorDialog.md) (3), [InterfaceMenuList](../addons/InterfaceMenuList.md) (3), [Macros](../addons/Macros.md) (3), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (3), [Circles](../addons/Circles.md) (2) …and 19 more.

<a id="m-clearfocus"></a>
### ClearFocus

`Window:ClearFocus()`

*Docs flags:* Incomplete

Runs the caller's ClearFous method.

*Used by shipped addons:* 71 call sites in 10 addons: [Housing](../addons/Housing.md) (46), [Tutorial](../addons/Tutorial.md) (7), [Achievements](../addons/Achievements.md) (6), [GuildRegistration](../addons/GuildRegistration.md) (5), [Mail](../addons/Mail.md) (2), [ArenaTeam](../addons/ArenaTeam.md) (1), [Challenges](../addons/Challenges.md) (1), [MiniMap](../addons/MiniMap.md) (1), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1), [Warparty](../addons/Warparty.md) (1).

<a id="m-setsprite"></a>
### SetSprite

`Window:SetSprite(strSprite)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `strSprite` | String |  |

*Used by shipped addons:* 709 call sites in 98 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (56), [PreGame/Character](../addons/PreGame-Character.md) (44), [Contracts](../addons/Contracts.md) (35), [ClassResources](../addons/ClassResources.md) (28), [Mail](../addons/Mail.md) (21), [TargetFrame](../addons/TargetFrame.md) (20), [CraftingGrid](../addons/CraftingGrid.md) (19), [CommDisplay](../addons/CommDisplay.md) (17), [Housing](../addons/Housing.md) (16), [WelcomeWindow](../addons/WelcomeWindow.md) (16), [AdventureLevianBay](../addons/AdventureLevianBay.md) (14), [FloatText](../addons/FloatText.md) (14) …and 86 more.

<a id="m-setspriterate"></a>
### SetSpriteRate

`Window:SetSpriteRate(fTime)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `fTime` | Float |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setspriteprogress"></a>
### SetSpriteProgress

`Window:SetSpriteProgress(fTime)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `fTime` | Float |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setspritetime"></a>
### SetSpriteTime

`Window:SetSpriteTime(fTime)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `fTime` | Float |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setspritetargetduration"></a>
### SetSpriteTargetDuration

`Window:SetSpriteTargetDuration(fTime)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `fTime` | Float |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getsprite"></a>
### GetSprite

`Window:GetSprite()`

*Docs flags:* Incomplete

Does a lua_pushwstring of the SpriteInfo's name, or "" if it is null.

*Used by shipped addons:* 13 call sites in 7 addons: [Macros](../addons/Macros.md) (5), [GuildBank](../addons/GuildBank.md) (3), [MountCustomization](../addons/MountCustomization.md) (1), [NonCombatSpellbook](../addons/NonCombatSpellbook.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1), [SupplySatchel](../addons/SupplySatchel.md) (1), [VanityPets](../addons/VanityPets.md) (1).

<a id="m-setstyle"></a>
### SetStyle

`Window:SetStyle(strText, bOn)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `strText` | String |  |
| `bOn` | Boolean | (Optional, Default to GetStyleBit on strText) |

*Used by shipped addons:* 21 call sites in 7 addons: [OptionsInterface](../addons/OptionsInterface.md) (8), [ChatLog](../addons/ChatLog.md) (6), [ObjectiveTracker](../addons/ObjectiveTracker.md) (2), [RaidFrameBase](../addons/RaidFrameBase.md) (2), [LootNotificationWindow](../addons/LootNotificationWindow.md) (1), [MatchMaker](../addons/MatchMaker.md) (1), [SprintMeter](../addons/SprintMeter.md) (1).

<a id="m-addstyle"></a>
### AddStyle

`Window:AddStyle(strStyle)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `strStyle` | String |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-removestyle"></a>
### RemoveStyle

`Window:RemoveStyle(strStyle)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `strStyle` | String |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setstyleex"></a>
### SetStyleEx

`Window:SetStyleEx(strStyle)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `strStyle` | String |  |

*Used by shipped addons:* 13 call sites in 6 addons: [ClassResources](../addons/ClassResources.md) (7), [MarketplaceAuction](../addons/MarketplaceAuction.md) (2), [ChatLog](../addons/ChatLog.md) (1), [Sabotage](../addons/Sabotage.md) (1), [TargetFrame](../addons/TargetFrame.md) (1), [Warplots](../addons/Warplots.md) (1).

<a id="m-addstyleex"></a>
### AddStyleEx

`Window:AddStyleEx(strStyle)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `strStyle` | String |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-removestyleex"></a>
### RemoveStyleEx

`Window:RemoveStyleEx(strStyle)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `strStyle` | String |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setradiosel"></a>
### SetRadioSel

`Window:SetRadioSel(strRadio, nSelection?)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `strRadio` | String |  |
| `nSelection` | Integer |  (default: `0`) |

*Used by shipped addons:* 100 call sites in 10 addons: [Housing](../addons/Housing.md) (35), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (35), [InstanceSettings](../addons/InstanceSettings.md) (8), [ProgressLog](../addons/ProgressLog.md) (7), [Leaderboards](../addons/Leaderboards.md) (4), [OptionsInterface](../addons/OptionsInterface.md) (4), [Guild](../addons/Guild.md) (3), [Character](../addons/Character.md) (2), [ChatLog](../addons/ChatLog.md) (1), [CustomerSurvey](../addons/CustomerSurvey.md) (1).

<a id="m-setradioselbutton"></a>
### SetRadioSelButton

`Window:SetRadioSelButton(strRadio, bButton)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `strRadio` | String |  |
| `bButton` | Button |  |

*Used by shipped addons:* 9 call sites in 3 addons: [MatchMaker](../addons/MatchMaker.md) (5), [WelcomeWindow](../addons/WelcomeWindow.md) (3), [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md) (1).

<a id="m-setglobalradiosel"></a>
### SetGlobalRadioSel

`Window:SetGlobalRadioSel(strRadio)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `strRadio` | String |  |

*Used by shipped addons:* 6 call sites in 4 addons: [CharacterCustomization](../addons/CharacterCustomization.md) (2), [MarketplaceAuction](../addons/MarketplaceAuction.md) (2), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="m-settext"></a>
### SetText

`Window:SetText(strNewText)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `strNewText` | String |  |

*Used by shipped addons:* 2268 call sites in 140 addons: [Housing](../addons/Housing.md) (155), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (111), [MatchMaker](../addons/MatchMaker.md) (74), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (66), [PreGame/Character](../addons/PreGame-Character.md) (64), [ToolTips](../addons/ToolTips.md) (64), [Runecrafting](../addons/Runecrafting.md) (49), [MarketplaceAuction](../addons/MarketplaceAuction.md) (47), [PrimalMatrix](../addons/PrimalMatrix.md) (47), [FriendsList](../addons/FriendsList.md) (43), [GuildRegistration](../addons/GuildRegistration.md) (42), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (42) …and 128 more.

<a id="m-settextcolor"></a>
### SetTextColor

`Window:SetTextColor(clr)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `clr` | CColor |  |

*Used by shipped addons:* 555 call sites in 92 addons: [Housing](../addons/Housing.md) (62), [GuildContentPerks](../addons/GuildContentPerks.md) (34), [GroupFrame](../addons/GroupFrame.md) (20), [GuildRegistration](../addons/GuildRegistration.md) (19), [MarketplaceAuction](../addons/MarketplaceAuction.md) (16), [PreGame/Character](../addons/PreGame-Character.md) (16), [ZoneMap](../addons/ZoneMap.md) (16), [PrimalMatrix](../addons/PrimalMatrix.md) (15), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (14), [FriendsList](../addons/FriendsList.md) (13), [Runecrafting](../addons/Runecrafting.md) (12), [TargetFrame](../addons/TargetFrame.md) (12) …and 80 more.

<a id="m-settextflags"></a>
### SetTextFlags

`Window:SetTextFlags(strText, bOn)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `strText` | String |  |
| `bOn` | Boolean | (Optional, Skipped if strText does not yields a StyleBit) |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setfont"></a>
### SetFont

`Window:SetFont(strText)`

*Docs flags:* Incomplete

Sets the font by alias on the caller after running a UTF8ToUCS2 on strText.

| Parameter | Type | Description |
|---|---|---|
| `strText` | String |  |

*Used by shipped addons:* 10 call sites in 3 addons: [Housing](../addons/Housing.md) (6), [AbilityAMPs](../addons/AbilityAMPs.md) (2), [Dialog](../addons/Dialog.md) (2).

<a id="m-settooltip"></a>
### SetTooltip

`Window:SetTooltip(strTip)`

*Docs flags:* Incomplete

Sets the tooltip on the caller after running a UTF8ToUCS2 on strTip.

| Parameter | Type | Description |
|---|---|---|
| `strTip` | String |  |

*Used by shipped addons:* 445 call sites in 78 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (34), [MatchMaker](../addons/MatchMaker.md) (32), [Housing](../addons/Housing.md) (22), [QuestLog](../addons/QuestLog.md) (17), [TargetFrame](../addons/TargetFrame.md) (17), [Dialog](../addons/Dialog.md) (16), [PrimalMatrix](../addons/PrimalMatrix.md) (16), [Character](../addons/Character.md) (13), [Contracts](../addons/Contracts.md) (13), [PreGame/Character](../addons/PreGame-Character.md) (12), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (12), [CraftingGrid](../addons/CraftingGrid.md) (11) …and 66 more.

<a id="m-settooltiptowindow"></a>
### SetTooltipToWindow

`Window:SetTooltipToWindow(wndB)`

*Docs flags:* Incomplete

Sets the caller's tooltip doc and tooltip secondary doc to wndB's values.

| Parameter | Type | Description |
|---|---|---|
| `wndB` | Window |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-settooltiptype"></a>
### SetTooltipType

`Window:SetTooltipType(nType)`

*Docs flags:* Incomplete

Sets the tooltip type on the caller after casting nType to a ETooltipPositionType.

| Parameter | Type | Description |
|---|---|---|
| `nType` | ETooltipPositionType |  |

*Used by shipped addons:* 4 call sites in 3 addons: [ActionBarFrame](../addons/ActionBarFrame.md) (2), [PrimalMatrix](../addons/PrimalMatrix.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-show"></a>
### Show

`Window:Show(bShow, bImmediate)`

*Docs flags:* Incomplete

Runs the caller's show method with bShow and bImmediate.

| Parameter | Type | Description |
|---|---|---|
| `bShow` | Boolean |  |
| `bImmediate` | Boolean |  |

*Used by shipped addons:* 4394 call sites in 151 addons: [Housing](../addons/Housing.md) (448), [PreGame/Character](../addons/PreGame-Character.md) (264), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (166), [MatchMaker](../addons/MatchMaker.md) (145), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (91), [Warparty](../addons/Warparty.md) (76), [Contracts](../addons/Contracts.md) (75), [Challenges](../addons/Challenges.md) (71), [GuildContentPerks](../addons/GuildContentPerks.md) (68), [ClassResources](../addons/ClassResources.md) (66), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (66), [ToolTips](../addons/ToolTips.md) (65) …and 139 more.

<a id="m-setloaded"></a>
### SetLoaded

`Window:SetLoaded(bLoaded)`

*Docs flags:* Incomplete

Sets the caller's m_bLoaded boolean to bLoaded.

| Parameter | Type | Description |
|---|---|---|
| `bLoaded` | Boolean |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-reposition"></a>
### Reposition

`Window:Reposition()`

*Docs flags:* Incomplete

Runs the caller's Reposition method.

*Used by shipped addons:* 1 call site in 1 addon: [MessageManager](../addons/MessageManager.md) (1).

<a id="m-tofront"></a>
### ToFront

`Window:ToFront()`

*Docs flags:* Incomplete

Runs the caller's BringWindowToFront method.

*Used by shipped addons:* 66 call sites in 30 addons: [ClassResources](../addons/ClassResources.md) (6), [Housing](../addons/Housing.md) (6), [RewardIcons](../addons/RewardIcons.md) (6), [Guild](../addons/Guild.md) (5), [CraftingGrid](../addons/CraftingGrid.md) (3), [GroupFrame](../addons/GroupFrame.md) (3), [Macros](../addons/Macros.md) (3), [Mail](../addons/Mail.md) (3), [ZoneMap](../addons/ZoneMap.md) (3), [ArenaTeam](../addons/ArenaTeam.md) (2), [Dialog](../addons/Dialog.md) (2), [GuildContentPerks](../addons/GuildContentPerks.md) (2) …and 18 more.

<a id="m-setselfanchor"></a>
### SetSelfAnchor

`Window:SetSelfAnchor()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getwidth"></a>
### GetWidth

`Window:GetWidth() → Integer`

*Docs flags:* Incomplete

Return the width of the window

**Returns** *Integer* — The width of the window in pixels

*Used by shipped addons:* 110 call sites in 44 addons: [Crafting](../addons/Crafting.md) (11), [ToolTips](../addons/ToolTips.md) (8), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (7), [ActionBarFrame](../addons/ActionBarFrame.md) (6), [CraftingGrid](../addons/CraftingGrid.md) (6), [Challenges](../addons/Challenges.md) (4), [MatchMaker](../addons/MatchMaker.md) (4), [ObjectiveTracker](../addons/ObjectiveTracker.md) (4), [SupplySatchel](../addons/SupplySatchel.md) (4), [TargetFrame](../addons/TargetFrame.md) (4), [Tradeskills](../addons/Tradeskills.md) (4), [Tutorial](../addons/Tutorial.md) (4) …and 32 more.

<a id="m-getheight"></a>
### GetHeight

`Window:GetHeight() → Integer`

*Docs flags:* Incomplete

Return the height of the window

**Returns** *Integer* — The height of the window in pixels

*Used by shipped addons:* 417 call sites in 66 addons: [ToolTips](../addons/ToolTips.md) (36), [MatchMaker](../addons/MatchMaker.md) (34), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (26), [PreGame/Character](../addons/PreGame-Character.md) (23), [Challenges](../addons/Challenges.md) (18), [QuestLog](../addons/QuestLog.md) (17), [Housing](../addons/Housing.md) (15), [PathTracker](../addons/PathTracker.md) (13), [QuestTracker](../addons/QuestTracker.md) (13), [Crafting](../addons/Crafting.md) (12), [PubliceventTracker](../addons/PubliceventTracker.md) (12), [Achievements](../addons/Achievements.md) (11) …and 54 more.

<a id="m-getrect"></a>
### GetRect

`Window:GetRect()`

*Docs flags:* Incomplete

Get the rect of the window

*Used by shipped addons:* 45 call sites in 16 addons: [HoustonSprEd](../addons/HoustonSprEd.md) (9), [ClassResources](../addons/ClassResources.md) (6), [NCCB](../addons/NCCB.md) (5), [Keybinding](../addons/Keybinding.md) (4), [ObjectiveTracker](../addons/ObjectiveTracker.md) (4), [CSI](../addons/CSI.md) (3), [GuildContentPerks](../addons/GuildContentPerks.md) (3), [Housing](../addons/Housing.md) (2), [LootConfirm](../addons/LootConfirm.md) (2), [CastBar](../addons/CastBar.md) (1), [Inventory](../addons/Inventory.md) (1), [Mail](../addons/Mail.md) (1) …and 4 more.

<a id="m-move"></a>
### Move

`Window:Move(nLeft, nTop, nWidth, nHeight)`

*Docs flags:* Incomplete

Move and resize the window

| Parameter | Type | Description |
|---|---|---|
| `nLeft` | Integer |  |
| `nTop` | Integer |  |
| `nWidth` | Integer |  |
| `nHeight` | Integer |  |

*Used by shipped addons:* 34 call sites in 20 addons: [NCCB](../addons/NCCB.md) (6), [HoustonSprEd](../addons/HoustonSprEd.md) (4), [ToolTips](../addons/ToolTips.md) (3), [CSI](../addons/CSI.md) (2), [Challenges](../addons/Challenges.md) (2), [QuestTracker](../addons/QuestTracker.md) (2), [Tutorial](../addons/Tutorial.md) (2), [ContextMenuItem](../addons/ContextMenuItem.md) (1), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [Costumes](../addons/Costumes.md) (1), [GuildContentPerks](../addons/GuildContentPerks.md) (1), [Housing](../addons/Housing.md) (1) …and 8 more.

<a id="m-findchild"></a>
### FindChild

`Window:FindChild(strName) → Window`

Returns the child of this window that has the specified name.

| Parameter | Type | Description |
|---|---|---|
| `strName` | String | The name of the child window |

**Returns** *Window* — The child window with strName if found. Otherwise, this returns nil.

*Remarks:* This function will recursively search through all children of the window.

*Used by shipped addons:* 13618 call sites in 154 addons: [Housing](../addons/Housing.md) (973), [PreGame/Character](../addons/PreGame-Character.md) (691), [MatchMaker](../addons/MatchMaker.md) (399), [MarketplaceAuction](../addons/MarketplaceAuction.md) (381), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (377), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (318), [Tradeskills](../addons/Tradeskills.md) (308), [Challenges](../addons/Challenges.md) (247), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (233), [FriendsList](../addons/FriendsList.md) (232), [GuildContentPerks](../addons/GuildContentPerks.md) (226), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (223) …and 142 more.

<a id="m-findchildbyuserdata"></a>
### FindChildByUserData

`Window:FindChildByUserData()`

*Docs flags:* Incomplete

*Used by shipped addons:* 63 call sites in 26 addons: [MatchMaker](../addons/MatchMaker.md) (12), [Tradeskills](../addons/Tradeskills.md) (9), [LoreWindow](../addons/LoreWindow.md) (4), [Achievements](../addons/Achievements.md) (3), [Challenges](../addons/Challenges.md) (3), [Costumes](../addons/Costumes.md) (3), [ObjectiveTracker](../addons/ObjectiveTracker.md) (3), [WarpartyBank](../addons/WarpartyBank.md) (3), [PathScientistContent](../addons/PathScientistContent.md) (2), [PathSoldierContent](../addons/PathSoldierContent.md) (2), [PathTracker](../addons/PathTracker.md) (2), [PlayerPath](../addons/PlayerPath.md) (2) …and 14 more.

<a id="m-getchildren"></a>
### GetChildren

`Window:GetChildren()`

*Docs flags:* Incomplete

*Used by shipped addons:* 393 call sites in 84 addons: [PreGame/Character](../addons/PreGame-Character.md) (28), [Achievements](../addons/Achievements.md) (18), [FriendsList](../addons/FriendsList.md) (17), [QuestLog](../addons/QuestLog.md) (15), [Tradeskills](../addons/Tradeskills.md) (14), [Abilities](../addons/Abilities.md) (13), [Contracts](../addons/Contracts.md) (13), [Challenges](../addons/Challenges.md) (11), [Crafting](../addons/Crafting.md) (11), [MatchMaker](../addons/MatchMaker.md) (10), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (10), [CharacterCustomization](../addons/CharacterCustomization.md) (8) …and 72 more.

<a id="m-isvalid"></a>
### IsValid

`Window:IsValid()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1013 call sites in 126 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (43), [QuestTracker](../addons/QuestTracker.md) (40), [Challenges](../addons/Challenges.md) (35), [GuildBank](../addons/GuildBank.md) (28), [PathTracker](../addons/PathTracker.md) (27), [QuestLog](../addons/QuestLog.md) (27), [FriendsList](../addons/FriendsList.md) (23), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (23), [PubliceventTracker](../addons/PubliceventTracker.md) (23), [WelcomeWindow](../addons/WelcomeWindow.md) (20), [ZoneMap](../addons/ZoneMap.md) (20), [Warparty](../addons/Warparty.md) (19) …and 114 more.

<a id="m-recalculatecontentextents"></a>
### RecalculateContentExtents

`Window:RecalculateContentExtents()`

*Docs flags:* Incomplete

*Used by shipped addons:* 57 call sites in 33 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (6), [Housing](../addons/Housing.md) (5), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (3), [QuestLog](../addons/QuestLog.md) (3), [Tutorial](../addons/Tutorial.md) (3), [Achievements](../addons/Achievements.md) (2), [ChatLog](../addons/ChatLog.md) (2), [Costumes](../addons/Costumes.md) (2), [MountCustomization](../addons/MountCustomization.md) (2), [PreGame/Character](../addons/PreGame-Character.md) (2), [PreGame/Microstore](../addons/PreGame-Microstore.md) (2), [Runecrafting](../addons/Runecrafting.md) (2) …and 21 more.

<a id="m-getframe"></a>
### GetFrame

`Window:GetFrame()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-ismousetarget"></a>
### IsMouseTarget

`Window:IsMouseTarget()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Mail](../addons/Mail.md) (2).

<a id="m-ischildofmousetarget"></a>
### IsChildOfMouseTarget

`Window:IsChildOfMouseTarget()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isparentofmousetarget"></a>
### IsParentOfMouseTarget

`Window:IsParentOfMouseTarget()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-addpixie"></a>
### AddPixie

`Window:AddPixie(iLayer, bLine, bRestart, strText, strFont, flagsText, fWidth, strSprite, fRotation, loc, cr, crText) → Integer`

*Docs flags:* Incomplete, NotStandard

| Parameter | Type | Description |
|---|---|---|
| `iLayer` | Integer | The pixie layer that the picie should be created at |
| `bLine` | Boolean | Draws the pixie as a line |
| `bRestart` | Boolean |  |
| `strText` | String | The text to add to the pixie |
| `strFont` | String | The font to use for the pixie |
| `flagsText` | Table | The flags for the the text |
| `fWidth` | Float | The width of the pixie. This is only used if the pixie is drawn as a line. |
| `strSprite` | String | The name of the sprite used for the pixie. This is only used for pixies that aren't drawn as a line. |
| `fRotation` | Float | The number of degrees the pixie is rotated. This is only used for pixies that are not drawn as a line. |
| `loc` | Table | The boundaries of the pixie. This table contains the offsets and points for the boundary. Fields: `fPoints` Float; `nOffsets` Integer |
| `cr` | CColor | The color of the pixie |
| `crText` | CColor | The color of the text in the pixie |

**Returns** *Integer* — The pixie's ID number

*Developer note (from the docs):* Desperately needs coding standard fix

*Used by shipped addons:* 7 call sites in 4 addons: [AbilityAMPs](../addons/AbilityAMPs.md) (2), [CharacterCustomization](../addons/CharacterCustomization.md) (2), [CraftingGrid](../addons/CraftingGrid.md) (2), [Util](../addons/Util.md) (1).

<a id="m-updatepixie"></a>
### UpdatePixie

`Window:UpdatePixie()`

*Docs flags:* Incomplete

*Used by shipped addons:* 10 call sites in 3 addons: [Crafting](../addons/Crafting.md) (8), [PreGame/Character](../addons/PreGame-Character.md) (1), [Util](../addons/Util.md) (1).

<a id="m-getpixieinfo"></a>
### GetPixieInfo

`Window:GetPixieInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 9 call sites in 2 addons: [Crafting](../addons/Crafting.md) (8), [PreGame/Character](../addons/PreGame-Character.md) (1).

<a id="m-destroypixie"></a>
### DestroyPixie

`Window:DestroyPixie()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-destroyallpixies"></a>
### DestroyAllPixies

`Window:DestroyAllPixies()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-restartpixiesprite"></a>
### RestartPixieSprite

`Window:RestartPixieSprite()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-addeventhandler"></a>
### AddEventHandler

`Window:AddEventHandler()`

*Docs flags:* Incomplete

*Used by shipped addons:* 9 call sites in 5 addons: [Leaderboards](../addons/Leaderboards.md) (3), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (3), [Challenges](../addons/Challenges.md) (1), [Contracts](../addons/Contracts.md) (1), [Util](../addons/Util.md) (1).

<a id="m-removeeventhandler"></a>
### RemoveEventHandler

`Window:RemoveEventHandler()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 2 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (3), [MatchMaker](../addons/MatchMaker.md) (1).

<a id="m-gettranslocation"></a>
### GetTransLocation

`Window:GetTransLocation()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/Credits](../addons/PreGame-Credits.md) (1).

<a id="m-settooltipform"></a>
### SetTooltipForm

`Window:SetTooltipForm()`

*Docs flags:* Incomplete

*Used by shipped addons:* 11 call sites in 5 addons: [WelcomeWindow](../addons/WelcomeWindow.md) (4), [ToolTips](../addons/ToolTips.md) (3), [Costumes](../addons/Costumes.md) (2), [Abilities](../addons/Abilities.md) (1), [TaxiMap](../addons/TaxiMap.md) (1).

<a id="m-settooltipformsecondary"></a>
### SetTooltipFormSecondary

`Window:SetTooltipFormSecondary()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [ToolTips](../addons/ToolTips.md) (3).

<a id="m-hastooltip"></a>
### HasTooltip

`Window:HasTooltip()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-hastooltipsecondary"></a>
### HasTooltipSecondary

`Window:HasTooltipSecondary()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setbgopacity"></a>
### SetBGOpacity

`Window:SetBGOpacity()`

*Docs flags:* Incomplete

*Used by shipped addons:* 15 call sites in 4 addons: [ObjectiveTracker](../addons/ObjectiveTracker.md) (8), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (4), [ChatLog](../addons/ChatLog.md) (2), [CharacterCustomization](../addons/CharacterCustomization.md) (1).

<a id="m-getbgopacity"></a>
### GetBGOpacity

`Window:GetBGOpacity()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setncopacity"></a>
### SetNCOpacity

`Window:SetNCOpacity()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [ChatLog](../addons/ChatLog.md) (2).

<a id="m-getncopacity"></a>
### GetNCOpacity

`Window:GetNCOpacity()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-settextraw"></a>
### SetTextRaw

`Window:SetTextRaw()`

*Docs flags:* Incomplete

*Used by shipped addons:* 10 call sites in 6 addons: [MarketplaceAuction](../addons/MarketplaceAuction.md) (3), [MarketplaceListings](../addons/MarketplaceListings.md) (2), [ToolTips](../addons/ToolTips.md) (2), [MatchMaker](../addons/MatchMaker.md) (1), [Nameplates](../addons/Nameplates.md) (1), [ReportPlayer](../addons/ReportPlayer.md) (1).

<a id="m-setwindowsubclass"></a>
### SetWindowSubclass

`Window:SetWindowSubclass()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [SuggestedMenu](../addons/SuggestedMenu.md) (1), [Util](../addons/Util.md) (1).

<a id="m-getwindowsubclass"></a>
### GetWindowSubclass

`Window:GetWindowSubclass()`

*Docs flags:* Incomplete

*Used by shipped addons:* 54 call sites in 24 addons: [Mail](../addons/Mail.md) (7), [Contracts](../addons/Contracts.md) (5), [WelcomeWindow](../addons/WelcomeWindow.md) (5), [Costumes](../addons/Costumes.md) (4), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (4), [MatchMaker](../addons/MatchMaker.md) (3), [Trading](../addons/Trading.md) (3), [Challenges](../addons/Challenges.md) (2), [ChatLog](../addons/ChatLog.md) (2), [MarketplaceAuction](../addons/MarketplaceAuction.md) (2), [MasterLoot](../addons/MasterLoot.md) (2), [Runecrafting](../addons/Runecrafting.md) (2) …and 12 more.

<a id="m-setcanresize"></a>
### SetCanResize

`Window:SetCanResize()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-invoke"></a>
### Invoke

`Window:Invoke()`

*Docs flags:* Incomplete

*Used by shipped addons:* 228 call sites in 88 addons: [Housing](../addons/Housing.md) (27), [PreGame/Character](../addons/PreGame-Character.md) (10), [ProgressLog](../addons/ProgressLog.md) (8), [ArenaTeam](../addons/ArenaTeam.md) (7), [GroupFrame](../addons/GroupFrame.md) (7), [MatchMaker](../addons/MatchMaker.md) (7), [Inventory](../addons/Inventory.md) (6), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (6), [Tradeskills](../addons/Tradeskills.md) (6), [CSI](../addons/CSI.md) (5), [GuildRegistration](../addons/GuildRegistration.md) (5), [Mail](../addons/Mail.md) (5) …and 76 more.

<a id="m-getclientrect"></a>
### GetClientRect

`Window:GetClientRect()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [PreGame/Credits](../addons/PreGame-Credits.md) (3).

<a id="m-getoriginallocation"></a>
### GetOriginalLocation

`Window:GetOriginalLocation()`

*Docs flags:* Incomplete

*Used by shipped addons:* 97 call sites in 33 addons: [MatchMaker](../addons/MatchMaker.md) (22), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (10), [FloatText](../addons/FloatText.md) (5), [Achievements](../addons/Achievements.md) (4), [Runecrafting](../addons/Runecrafting.md) (4), [Tutorial](../addons/Tutorial.md) (4), [WelcomeWindow](../addons/WelcomeWindow.md) (4), [Challenges](../addons/Challenges.md) (3), [Character](../addons/Character.md) (3), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (3), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (3), [QuestTracker](../addons/QuestTracker.md) (3) …and 21 more.

<a id="m-isstyleon"></a>
### IsStyleOn

`Window:IsStyleOn()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 4 addons: [ObjectiveTracker](../addons/ObjectiveTracker.md) (2), [OptionsInterface](../addons/OptionsInterface.md) (2), [LootNotificationWindow](../addons/LootNotificationWindow.md) (1), [SprintMeter](../addons/SprintMeter.md) (1).

<a id="m-isstyleexon"></a>
### IsStyleExOn

`Window:IsStyleExOn()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-resetsubclass"></a>
### ResetSubclass

`Window:ResetSubclass()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`Window:__gc()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`Window:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-sendchildtobottom"></a>
### SendChildToBottom

`Window:SendChildToBottom()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ChatLog](../addons/ChatLog.md) (1).

<a id="m-gettextcolor"></a>
### GetTextColor

`Window:GetTextColor()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 5 addons: [QuestTracker](../addons/QuestTracker.md) (2), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [Dialog](../addons/Dialog.md) (1), [FloatText](../addons/FloatText.md) (1), [PubliceventTracker](../addons/PubliceventTracker.md) (1).

<a id="m-getsizingminimum"></a>
### GetSizingMinimum

`Window:GetSizingMinimum()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getsizingmaximum"></a>
### GetSizingMaximum

`Window:GetSizingMaximum()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [OptionsInterface](../addons/OptionsInterface.md) (1).

<a id="m-movemethod"></a>
### MoveMethod

`Window:MoveMethod()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-clearinterrupt"></a>
### ClearInterrupt

`Window:ClearInterrupt()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PublicEventVote](../addons/PublicEventVote.md) (1).

<a id="m-setinterrupt"></a>
### SetInterrupt

`Window:SetInterrupt()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setwindowtemplate"></a>
### SetWindowTemplate

`Window:SetWindowTemplate()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [MatchMaker](../addons/MatchMaker.md) (3).

<a id="m-bringdescendanttotop"></a>
### BringDescendantToTop

`Window:BringDescendantToTop(wndDescendant)`

Bring specified descendant window to top to ensure that it will be processed for window messages (e.g. mouse clicks) the earliest possible.

| Parameter | Type | Description |
|---|---|---|
| `wndDescendant` | Window | A descendant window under the current window to be brought to the top for window message processing |

*Remarks:* Unlike BringChildToTop, the descendant window does not need to be an immediate child of the current window. This function will iterate down to every children's window lists to find the specified descendant. If it is found, all its direct ancestors (parent, parent of parent, and so on) up to (but no…

*Used by shipped addons:* 2 call sites in 1 addon: [InstanceSettings](../addons/InstanceSettings.md) (2).

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-animstarted"></a>
### AnimStarted

- `strAnimDataId` *String* 

[Full entry →](../events/A.md#ev-animstarted)

<a id="ev-animstopped"></a>
### AnimStopped

- `strAnimDataId` *String* 

[Full entry →](../events/A.md#ev-animstopped)

<a id="ev-animended"></a>
### AnimEnded

- `strAnimDataId` *String* 

[Full entry →](../events/A.md#ev-animended)

<a id="ev-mouseexit"></a>
### MouseExit

- `x` *Integer* 
- `y` *Integer* 

[Full entry →](../events/M.md#ev-mouseexit)

<a id="ev-mouseenter"></a>
### MouseEnter

- `x` *Integer* 
- `y` *Integer* 

[Full entry →](../events/M.md#ev-mouseenter)

<a id="ev-mousebuttondown"></a>
### MouseButtonDown

- `eMouseButton` *EMouseButton* 
- `nLastRelativeMouseX` *Integer* 
- `nLastRelativeMouseY` *Integer* 
- `bDoubleClick` *Boolean* 
- `bStopPropagation` *Boolean* 

[Full entry →](../events/M.md#ev-mousebuttondown)

<a id="ev-mousebuttonup"></a>
### MouseButtonUp

- `eMouseButton` *EMouseButton* 
- `nLastRelativeMouseX` *Integer* 
- `nLastRelativeMouseY` *Integer* 

[Full entry →](../events/M.md#ev-mousebuttonup)

<a id="ev-mousemove"></a>
### MouseMove

- `nLastRelativeMouseX` *Integer* 
- `nLastRelativeMouseY` *Integer* 

[Full entry →](../events/M.md#ev-mousemove)

<a id="ev-mousewheel"></a>
### MouseWheel

- `nLastRelativeMouseX` *Integer* 
- `nLastRelativeMouseY` *Integer* 
- `fScrollAmount` *Float* 
- `bConsumeMouseWheel` *Boolean* 

[Full entry →](../events/M.md#ev-mousewheel)

<a id="ev-generatetooltip"></a>
### GenerateTooltip

- `eToolTipType` *EToolTipType* 
- `x` *Integer* 
- `y` *Integer* 

[Full entry →](../events/G.md#ev-generatetooltip)

<a id="ev-querybegindragdrop"></a>
### QueryBeginDragDrop

- `x` *Integer* 
- `y` *Integer* 
- `bDragDropStarted` *Boolean* 

[Full entry →](../events/Q.md#ev-querybegindragdrop)

<a id="ev-querydragdrop"></a>
### QueryDragDrop

- `x` *Integer* 
- `y` *Integer* 
- `wndSource` *Window* 
- `strType` *String* 
- `iData` *Integer* 
- `eResult` *EDragDropQueryResult* 

[Full entry →](../events/Q.md#ev-querydragdrop)

<a id="ev-querybeginclickstick"></a>
### QueryBeginClickStick

- `x` *Integer* 
- `y` *Integer* 
- `bClickStickStarted` *Boolean* 

[Full entry →](../events/Q.md#ev-querybeginclickstick)

<a id="ev-dragdrop"></a>
### DragDrop

- `x` *Integer* 
- `y` *Integer* 
- `wndSource` *Window* 
- `strType` *String* 
- `iData` *Integer* 
- `bDragDropHasBeenReset` *Boolean* 

[Full entry →](../events/D.md#ev-dragdrop)

<a id="ev-dragdropend"></a>
### DragDropEnd

- `strType` *String* 
- `iData` *Integer* 
- `bDragDropHasBeenReset` *Boolean* 

[Full entry →](../events/D.md#ev-dragdropend)

<a id="ev-dragdropcancel"></a>
### DragDropCancel

- `strType` *String* 
- `iData` *Integer* 
- `eReason` *EDragDropCancelReason* 
- `bDragDropHasBeenReset` *Boolean* 

[Full entry →](../events/D.md#ev-dragdropcancel)

<a id="ev-dragdroptargetnotify"></a>
### DragDropTargetNotify

- `bMe` *Boolean* 

[Full entry →](../events/D.md#ev-dragdroptargetnotify)

<a id="ev-windowload"></a>
### WindowLoad


[Full entry →](../events/W.md#ev-windowload)

<a id="ev-windowkeydown"></a>
### WindowKeyDown

- `strKeyName` *String* 
- `nScanCode` *Integer* 
- `nMetakeys` *Integer* 

[Full entry →](../events/W.md#ev-windowkeydown)

<a id="ev-windowkeyreturn"></a>
### WindowKeyReturn


[Full entry →](../events/W.md#ev-windowkeyreturn)

<a id="ev-windowkeytab"></a>
### WindowKeyTab


[Full entry →](../events/W.md#ev-windowkeytab)

<a id="ev-windowkeyescape"></a>
### WindowKeyEscape


[Full entry →](../events/W.md#ev-windowkeyescape)

<a id="ev-windowtofront"></a>
### WindowToFront

- `bOkToBringToFront` *Boolean* 

[Full entry →](../events/W.md#ev-windowtofront)

<a id="ev-windowhide"></a>
### WindowHide


[Full entry →](../events/W.md#ev-windowhide)

<a id="ev-windowshow"></a>
### WindowShow


[Full entry →](../events/W.md#ev-windowshow)

<a id="ev-windowclosed"></a>
### WindowClosed


[Full entry →](../events/W.md#ev-windowclosed)

<a id="ev-dragdropnothingcursor"></a>
### DragDropNothingCursor

- `strType` *String* 
- `iData` *Integer* 

[Full entry →](../events/D.md#ev-dragdropnothingcursor)

<a id="ev-windowmove"></a>
### WindowMove

When a window is moved

- `nOldLeft` *Integer* The left x position before the move
- `nOldTop` *Integer* The top y position before the move
- `nOldRight` *Integer* The right x position before the move
- `nOldBottom` *Integer* The bottome y position before the move

[Full entry →](../events/W.md#ev-windowmove)

<a id="ev-windowsizechanged"></a>
### WindowSizeChanged


[Full entry →](../events/W.md#ev-windowsizechanged)

<a id="ev-dragdropclear"></a>
### DragDropClear


[Full entry →](../events/D.md#ev-dragdropclear)

<a id="ev-ude"></a>
### UDE


[Full entry →](../events/U.md#ev-ude)

<a id="ev-querycursor"></a>
### QueryCursor


[Full entry →](../events/Q.md#ev-querycursor)

<a id="ev-toplevelwindowmove"></a>
### TopLevelWindowMove


[Full entry →](../events/T.md#ev-toplevelwindowmove)

<a id="ev-windowgainedfocus"></a>
### WindowGainedFocus

Fires when a window gains focus


[Full entry →](../events/W.md#ev-windowgainedfocus)

<a id="ev-windowlostfocus"></a>
### WindowLostFocus

Fires when a window lost focus


[Full entry →](../events/W.md#ev-windowlostfocus)

<a id="ev-windowtransitioncomplete"></a>
### WindowTransitionComplete


[Full entry →](../events/W.md#ev-windowtransitioncomplete)

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for Window or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetFont`](#fn-getfont)

## Enumerations

- **Window.CodeEnumArrangeOrigin**: `LeftOrTop`, `Middle`, `RightOrBottom`
- **Window.MoveMethod**: `Nothing`, `Simple`, `EaseInSine`, `EaseOutSine`, `EaseInOutSine`, `EaseInQuad`, `EaseOutQuad`, `EaseInOutQuad`, `EaseInCubic`, `EaseOutCubic`, `EaseInOutCubic`, `EaseInQuart`, `EaseOutQuart`, `EaseInOutQuart`, `EaseInQuint`, `EaseOutQuint`, `EaseInOutQuint`, `EaseInExpo`, `EaseOutExpo`, `EaseInOutExpo`, `EaseInCirc`, `EaseOutCirc`, `EaseInOutCirc`, `EaseInBack`, `EaseOutBack`, `EaseInOutBack`

## Constants

`Anchor_Left`, `Anchor_Top`, `Anchor_Right`, `Anchor_Bottom`, `TPT_OnCursor`, `TPT_NavText`, `TPT_UserDraw`, `TPT_DynamicFloater`
