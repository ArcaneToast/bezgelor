# LevelUpUnlocks

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Level-up / path-level-up reminder pop-ups and a permanent 'what unlocks at level N' browser with replay.

*Files:* `LevelUpUnlocks.lua`, `LevelUpUnlocks.xml`, `toc.xml` · 474 lines of Lua

## Server-driven state it needs

- GameLib.GetPendingLevelUpUnlocks(), GetUnlocksForLevel(level, GameLib.LevelUpUnlockSystem.Level|Path), PlayerPathLib.GetPathLevel, GameLib.GetPlayerLevel
- Events: PlayerLevelChange, PathLevelUp

## Notable logic

- Clicking an unlock fires its tAction.strEvent (the LevelUpUnlock_* events other addons listen to) and calls GameLib.MarkLevelUpUnlockViewed(id, true).
- Replay uses GameLib.ReplayLevelUp(level). Reminders auto-hide on a timer and are suppressed in tutorial zones.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [PathLevelUp](../events/P.md#ev-pathlevelup) | traced (direct) | ServerPathUpdateXP |
| [PlayerLevelChange](../events/P.md#ev-playerlevelchange) | traced (direct) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [ToggleLevelUpUnlockWindow](../events/T.md#ev-togglelevelupunlockwindow) | client-internal |  |
| [ToggleLevelUpUnlocks](../events/T.md#ev-togglelevelupunlocks) | unknown |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 11 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 7 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 2 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 2 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetCurrentZoneMap](../libraries/GameLib.md#fn-getcurrentzonemap) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetInputActionNameByEnum](../libraries/GameLib.md#fn-getinputactionnamebyenum) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetKeyBindingByEnum](../libraries/GameLib.md#fn-getkeybindingbyenum) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPendingLevelUpUnlocks](../libraries/GameLib.md#fn-getpendinglevelupunlocks) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerLevel](../libraries/GameLib.md#fn-getplayerlevel) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetUnlocksForLevel](../libraries/GameLib.md#fn-getunlocksforlevel) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [IsTutorialZone](../libraries/GameLib.md#fn-istutorialzone) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [MarkLevelUpUnlockViewed](../libraries/GameLib.md#fn-marklevelupunlockviewed) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [ReplayLevelUp](../libraries/GameLib.md#fn-replaylevelup) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 8 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 4 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPathLevel](../libraries/PlayerPathLib.md#fn-getpathlevel) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 5 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 3 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 4 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 52 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 3 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 9 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 3 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 7 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 5 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 7 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 4 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 5 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (10), `WindowClosed` (2), `ButtonCheck` (2), `MouseEnter` (1), `MouseExit` (1)
