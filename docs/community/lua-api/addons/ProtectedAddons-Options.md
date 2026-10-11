# ProtectedAddons/Options

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Protected system options screen (toc OptionsScreen=1): video, sound, controls and targeting console variables, the addon manager, camp and exit.

*Files:* `Options.lua`, `OptionsForms.xml`, `toc.xml` · 2836 lines of Lua

## Notable logic

- Mostly Apollo.SetConsoleVariable and ResetConsoleVariable (video.*, lod.*, sound.*, player.* and spell.* such as telegraph color set and visual suppression)
- The Camp button calls Camp() (logout to character select) and is enabled only when IsInGame(); ExitGame() quits
- Closes itself on EnteredCombat; the addon manager sets per machine/account/realm/character load settings

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [EnteredCombat](../events/E.md#ev-enteredcombat) | inferred from naming | ServerUnitEnteredCombat |
| [OpenOptions](../events/O.md#ev-openoptions) | client-internal |  |
| [SystemKeyDown](../events/S.md#ev-systemkeydown) | unknown |  |
| [TriggerDemoOptions](../events/T.md#ev-triggerdemooptions) | client-internal |  |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 1 |  |
| [AlienFxLib](../libraries/AlienFxLib.md) | [HasDevice](../libraries/AlienFxLib.md#fn-hasdevice) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [GetAPIVersion](../libraries/Apollo.md#fn-getapiversion) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetConsoleVariable](../libraries/Apollo.md#fn-getconsolevariable) | 93 |  |
| [Apollo](../libraries/Apollo.md) | [GetDisplaySize](../libraries/Apollo.md#fn-getdisplaysize) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 14 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 19 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [ResetConsoleVariable](../libraries/Apollo.md#fn-resetconsolevariable) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [SetConsoleVariable](../libraries/Apollo.md#fn-setconsolevariable) | 87 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 8 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StringToLower](../libraries/Apollo.md#fn-stringtolower) | 2 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 42 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 6 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 22 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 59 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 4 |  |
| [ColorPicker](../libraries/ColorPicker.md) | [SetColor](../libraries/ColorPicker.md#m-setcolor) | 2 |  |
| [EditBox](../libraries/EditBox.md) | [GetSel](../libraries/EditBox.md#m-getsel) | 1 |  |
| [EditBox](../libraries/EditBox.md) | [SetSel](../libraries/EditBox.md#m-setsel) | 1 |  |
| [Global](../libraries/Global.md) | [Camp](../libraries/Global.md#fn-camp) | 2 |  |
| [Global](../libraries/Global.md) | [ExitGame](../libraries/Global.md#fn-exitgame) | 1 |  |
| [Global](../libraries/Global.md) | [GetDemoTimeRemaining](../libraries/Global.md#fn-getdemotimeremaining) | 1 |  |
| [Global](../libraries/Global.md) | [IsDemo](../libraries/Global.md#fn-isdemo) | 5 |  |
| [Global](../libraries/Global.md) | [IsInGame](../libraries/Global.md#fn-isingame) | 5 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 4 |  |
| [GridWindow](../libraries/GridWindow.md) | [AddRow](../libraries/GridWindow.md#m-addrow) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCellData](../libraries/GridWindow.md#m-getcelldata) | 4 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetSortColumn](../libraries/GridWindow.md#m-getsortcolumn) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [IsSortAscending](../libraries/GridWindow.md#m-issortascending) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellImage](../libraries/GridWindow.md#m-setcellimage) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellImageColor](../libraries/GridWindow.md#m-setcellimagecolor) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellLuaData](../libraries/GridWindow.md#m-setcellluadata) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellSortText](../libraries/GridWindow.md#m-setcellsorttext) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellText](../libraries/GridWindow.md#m-setcelltext) | 13 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCurrentRow](../libraries/GridWindow.md#m-setcurrentrow) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetSortColumn](../libraries/GridWindow.md#m-setsortcolumn) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 3 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 15 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 7 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 43 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 318 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 5 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 4 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 24 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 4 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 92 |  |
| [Window](../libraries/Window.md) | [GetPos](../libraries/Window.md#m-getpos) | 2 |  |
| [Window](../libraries/Window.md) | [GetRadioSel](../libraries/Window.md#m-getradiosel) | 15 |  |
| [Window](../libraries/Window.md) | [GetRect](../libraries/Window.md#m-getrect) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 25 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 1 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 4 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 5 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 8 |  |
| [Window](../libraries/Window.md) | [SetBGOpacity](../libraries/Window.md#m-setbgopacity) | 4 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 19 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 2 |  |
| [Window](../libraries/Window.md) | [SetRadioSel](../libraries/Window.md#m-setradiosel) | 35 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 66 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 4 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 66 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 2 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (143), `ButtonUncheck` (81), `ButtonSignal` (57), `SliderBarChanged` (18), `EditBoxChanged` (7), `WindowClosed` (7), `EditBoxReturn` (4), `WindowKeyDown` (3), `GridSelChange` (2), `WindowKeyEscape` (1), `WindowShow` (1), `GridDoubleClick` (1), `MouseButtonDown` (1), `ColorChanged` (1), `MouseWheel` (1), `MouseButtonUp` (1), `ButtonUp` (1)
