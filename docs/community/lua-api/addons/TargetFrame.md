# TargetFrame

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Unit frames for the player, target, target-of-target and focus: health, shield, absorb, cast bar, buffs, PvP flag, scanbot.

*Files:* `TargetFrame.lua`, `TargetFrame.xml`, `TargetFrameMenu.xml`, `TargetFrameSprites.xml`, `TargetRewardPanel.xml`, `toc.xml` · 1840 lines of Lua

## Server-driven state it needs

- TargetUnitChanged and AlternateTargetUnitChanged; unit health, shield, cast and buff getters polled each frame

## Notable logic

- /focus calls player:SetAlternateTarget(currentTarget); the internal module is named UnitFrames
- Reward icons come from RewardIcons; the Scientist scanbot frame uses PlayerPathLib.ScientistGetScanBotUnit

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AlternateTargetUnitChanged](../events/A.md#ev-alternatetargetunitchanged) | client-internal |  |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [KeyBindingKeyChanged](../events/K.md#ev-keybindingkeychanged) | client-internal |  |
| [NextFrame](../events/N.md#ev-nextframe) | client-internal |  |
| [OptionsUpdated_UnitFramesUpdated](../events/O.md#ev-optionsupdated-unitframesupdated) | addon (Lua generic event) |  |
| [TargetUnitChanged](../events/T.md#ev-targetunitchanged) | client-internal |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_NewContextMenuPlayerDetailed](../events/G.md#ev-genericevent-newcontextmenuplayerdetailed), [ItemDropOnTarget](../events/I.md#ev-itemdropontarget), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetConsoleVariable](../libraries/Apollo.md#fn-getconsolevariable) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 84 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 9 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterSlashCommand](../libraries/Apollo.md#fn-registerslashcommand) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 17 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostume](../libraries/CostumeWindow.md#m-setcostume) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetKeyBinding](../libraries/GameLib.md#fn-getkeybinding) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerPets](../libraries/GameLib.md#fn-getplayerpets) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [GetPvpFlagInfo](../libraries/GameLib.md#fn-getpvpflaginfo) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetTargetUnit](../libraries/GameLib.md#fn-gettargetunit) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [IsPvpFlagged](../libraries/GameLib.md#fn-ispvpflagged) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SetTargetUnit](../libraries/GameLib.md#fn-settargetunit) | 3 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 11 |  |
| [Global](../libraries/Global.md) | [IsDemo](../libraries/Global.md#fn-isdemo) | 3 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 31 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [ScientistGetScanBotUnit](../libraries/PlayerPathLib.md#fn-scientistgetscanbotunit) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [ScientistHasScanBot](../libraries/PlayerPathLib.md#fn-scientisthasscanbot) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [EnableGlow](../libraries/ProgressBar.md#m-enableglow) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetClipPoints](../libraries/ProgressBar.md#m-setclippoints) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFloor](../libraries/ProgressBar.md#m-setfloor) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFullSprite](../libraries/ProgressBar.md#m-setfullsprite) | 8 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 11 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 14 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetBuffTooltipForm](../libraries/Tooltip.md#fn-getbufftooltipform) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetAbsorptionMax](../libraries/Unit.md#m-getabsorptionmax) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetAbsorptionValue](../libraries/Unit.md#m-getabsorptionvalue) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetAlternateTarget](../libraries/Unit.md#m-getalternatetarget) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetArchetype](../libraries/Unit.md#m-getarchetype) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetCCStateTimeRemaining](../libraries/Unit.md#m-getccstatetimeremaining) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetCastBarType](../libraries/Unit.md#m-getcastbartype) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetCastDuration](../libraries/Unit.md#m-getcastduration) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetCastElapsed](../libraries/Unit.md#m-getcastelapsed) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetCastName](../libraries/Unit.md#m-getcastname) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetClassId](../libraries/Unit.md#m-getclassid) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetClusterUnits](../libraries/Unit.md#m-getclusterunits) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetDispositionTo](../libraries/Unit.md#m-getdispositionto) | 4 |  |
| [Unit](../libraries/Unit.md) | [GetGroupValue](../libraries/Unit.md#m-getgroupvalue) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetHealth](../libraries/Unit.md#m-gethealth) | 9 |  |
| [Unit](../libraries/Unit.md) | [GetInterruptArmorMax](../libraries/Unit.md#m-getinterruptarmormax) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetInterruptArmorValue](../libraries/Unit.md#m-getinterruptarmorvalue) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetLevel](../libraries/Unit.md#m-getlevel) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetLevelDifferential](../libraries/Unit.md#m-getleveldifferential) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetMaxHealth](../libraries/Unit.md#m-getmaxhealth) | 5 |  |
| [Unit](../libraries/Unit.md) | [GetRank](../libraries/Unit.md#m-getrank) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetShieldCapacity](../libraries/Unit.md#m-getshieldcapacity) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetShieldCapacityMax](../libraries/Unit.md#m-getshieldcapacitymax) | 4 |  |
| [Unit](../libraries/Unit.md) | [GetTarget](../libraries/Unit.md#m-gettarget) | 6 |  |
| [Unit](../libraries/Unit.md) | [GetTargetMarker](../libraries/Unit.md#m-gettargetmarker) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetUnitMount](../libraries/Unit.md#m-getunitmount) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetUnitOwner](../libraries/Unit.md#m-getunitowner) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetVehicle](../libraries/Unit.md#m-getvehicle) | 3 |  |
| [Unit](../libraries/Unit.md) | [IsACharacter](../libraries/Unit.md#m-isacharacter) | 2 |  |
| [Unit](../libraries/Unit.md) | [IsCertainDeath](../libraries/Unit.md#m-iscertaindeath) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsDead](../libraries/Unit.md#m-isdead) | 5 |  |
| [Unit](../libraries/Unit.md) | [IsElite](../libraries/Unit.md#m-iselite) | 2 |  |
| [Unit](../libraries/Unit.md) | [IsInCCState](../libraries/Unit.md#m-isinccstate) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsInCombat](../libraries/Unit.md#m-isincombat) | 4 |  |
| [Unit](../libraries/Unit.md) | [IsInVehicle](../libraries/Unit.md#m-isinvehicle) | 4 |  |
| [Unit](../libraries/Unit.md) | [IsInYourGroup](../libraries/Unit.md#m-isinyourgroup) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsMounted](../libraries/Unit.md#m-ismounted) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsPvpFlagged](../libraries/Unit.md#m-ispvpflagged) | 5 |  |
| [Unit](../libraries/Unit.md) | [IsRare](../libraries/Unit.md#m-israre) | 2 |  |
| [Unit](../libraries/Unit.md) | [IsScaled](../libraries/Unit.md#m-isscaled) | 2 |  |
| [Unit](../libraries/Unit.md) | [IsSoftKill](../libraries/Unit.md#m-issoftkill) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsTagged](../libraries/Unit.md#m-istagged) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsTaggedByMe](../libraries/Unit.md#m-istaggedbyme) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsThePlayer](../libraries/Unit.md#m-istheplayer) | 3 |  |
| [Unit](../libraries/Unit.md) | [SetAlternateTarget](../libraries/Unit.md#m-setalternatetarget) | 1 |  |
| [Unit](../libraries/Unit.md) | [ShouldShowCastBar](../libraries/Unit.md#m-shouldshowcastbar) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 2 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 3 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 55 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 3 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 4 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 1 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 3 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 8 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 1 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 4 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 23 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 13 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 2 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 6 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 3 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 4 |  |
| [Window](../libraries/Window.md) | [SetOpacity](../libraries/Window.md#m-setopacity) | 1 |  |
| [Window](../libraries/Window.md) | [SetScale](../libraries/Window.md#m-setscale) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 20 |  |
| [Window](../libraries/Window.md) | [SetStyleEx](../libraries/Window.md#m-setstyleex) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 15 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 12 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 17 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 50 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`MouseButtonDown` (9), `GenerateTooltip` (4), `QueryDragDrop` (3), `DragDrop` (3), `MouseEnter` (2), `ButtonSignal` (2)
