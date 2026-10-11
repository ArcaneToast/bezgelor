# Tutorial

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Tutorial pop-ups and anchored callouts (TutorialPrompts) and the /tutorials browser (TutorialMenu).

*Files:* `TutorialMenu.lua`, `TutorialMenu.xml`, `TutorialPrompts.lua`, `TutorialPrompts.xml`, `toc.xml` · 1333 lines of Lua

## Server-driven state it needs

- ShowTutorial(nTutorialId, bInstantPopUp, strPopupText, eAnchor, bForce) and ForceTutorial; NexusForever's ServerTutorial is the counterpart
- GameLib.GetPendingTutorials at load; GetTutorial, GetTutorialLayouts and GetAllTutorials

## Notable logic

- Viewed tutorials are marked with GameLib.MarkTutorialViewed(id, true), which the server persists; GameLib.ResetTutorials resets them
- Callouts anchor to other addons' windows through Tutorial_RequestUIAnchor and Tutorial_ShowCallout

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ActivateCCStateStun](../events/A.md#ev-activateccstatestun) | client-internal |  |
| [ForceTutorial](../events/F.md#ev-forcetutorial) | addon (Lua generic event) |  |
| [GenericEvent_OpenTutorialMenu](../events/G.md#ev-genericevent-opentutorialmenu) | addon (Lua generic event) |  |
| [HideAllTutorials](../events/H.md#ev-hidealltutorials) | inferred from naming | ServerTutorial |
| [OptionsUpdated_ShowTutorials](../events/O.md#ev-optionsupdated-showtutorials) | addon (Lua generic event) |  |
| [RemoveCCStateStun](../events/R.md#ev-removeccstatestun) | traced (indirect) | ServerEntityCCStateRemove |
| [ShowTutorial](../events/S.md#ev-showtutorial) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [TutorialPlaybackEnded](../events/T.md#ev-tutorialplaybackended) | inferred from naming | ServerTutorial |
| [Tutorial_HideCallout](../events/T.md#ev-tutorial-hidecallout) | addon (Lua generic event) |  |
| [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout) | addon (Lua generic event) |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[ForceTutorial](../events/F.md#ev-forcetutorial), [GenericEvent_OpenTutorialMenu](../events/G.md#ev-genericevent-opentutorialmenu), [GenericEvent_SystemChannelMessage](../events/G.md#ev-genericevent-systemchannelmessage), [OptionsUpdated_ShowTutorials](../events/O.md#ev-optionsupdated-showtutorials), [Tutorial_CalloutClosed](../events/T.md#ev-tutorial-calloutclosed), [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister), [WindowManagementRemove](../events/W.md#ev-windowmanagementremove)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 46 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 8 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 11 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterSlashCommand](../libraries/Apollo.md#fn-registerslashcommand) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [StringToLower](../libraries/Apollo.md#fn-stringtolower) | 2 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 4 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 2 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 11 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 12 |  |
| [EditBox](../libraries/EditBox.md) | [SetMaxTextLength](../libraries/EditBox.md#m-setmaxtextlength) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetAllTutorials](../libraries/GameLib.md#fn-getalltutorials) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPendingTutorials](../libraries/GameLib.md#fn-getpendingtutorials) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetTutorial](../libraries/GameLib.md#fn-gettutorial) | 6 |  |
| [GameLib](../libraries/GameLib.md) | [GetTutorialAnchorInfo](../libraries/GameLib.md#fn-gettutorialanchorinfo) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetTutorialLayouts](../libraries/GameLib.md#fn-gettutoriallayouts) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetTutorialVisibilityFlags](../libraries/GameLib.md#fn-gettutorialvisibilityflags) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetTutorialsForCategory](../libraries/GameLib.md#fn-gettutorialsforcategory) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [HasTutorialSound](../libraries/GameLib.md#fn-hastutorialsound) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [IsTutorialCategoryVisible](../libraries/GameLib.md#fn-istutorialcategoryvisible) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [IsTutorialNoPageAlert](../libraries/GameLib.md#fn-istutorialnopagealert) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [MarkTutorialViewed](../libraries/GameLib.md#fn-marktutorialviewed) | 6 |  |
| [GameLib](../libraries/GameLib.md) | [PlayTutorialSound](../libraries/GameLib.md#fn-playtutorialsound) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [ResetTutorials](../libraries/GameLib.md#fn-resettutorials) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [StopTutorialSound](../libraries/GameLib.md#fn-stoptutorialsound) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [ToggleTutorialVisibilityFlags](../libraries/GameLib.md#fn-toggletutorialvisibilityflags) | 4 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 12 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 4 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 3 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 4 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 2 |  |
| [TutorialLib](../libraries/TutorialLib.md) | [AlignPos](../libraries/TutorialLib.md#fn-alignpos) | 1 |  |
| [TutorialLib](../libraries/TutorialLib.md) | [GetPos](../libraries/TutorialLib.md#fn-getpos) | 1 |  |
| [TutorialLib](../libraries/TutorialLib.md) | [PosCompareHoriz](../libraries/TutorialLib.md#fn-poscomparehoriz) | 1 |  |
| [TutorialLib](../libraries/TutorialLib.md) | [PosCompareVert](../libraries/TutorialLib.md#fn-poscomparevert) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 2 |  |
| [Window](../libraries/Window.md) | [ClearFocus](../libraries/Window.md#m-clearfocus) | 7 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 10 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 4 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 5 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 6 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 159 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 30 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 7 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 4 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 4 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 1 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 4 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 3 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 3 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 2 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 3 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 7 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 21 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 5 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 16 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 4 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 53 |  |
| [Window](../libraries/Window.md) | [TransitionMove](../libraries/Window.md#m-transitionmove) | 3 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 5 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 2 |  |

## Window events used in its forms

`ButtonSignal` (25), `ButtonCheck` (14), `ButtonUncheck` (13), `WindowTransitionComplete` (8), `WindowClosed` (6), `WindowMove` (4), `MouseEnter` (3), `MouseExit` (3), `ButtonDown` (2), `EditBoxChanged` (1), `EditBoxEscape` (1)
