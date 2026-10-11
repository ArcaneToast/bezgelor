# PreGame/RealmSelect

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Realm list with All/PvE/PvP/'my characters' filters, sorting, population and status, and message of the day.

*Files:* `RealmSelect.lua`, `RealmSelect.xml`, `toc.xml` · 508 lines of Lua

## Server-driven state it needs

- RealmListChanged; RealmSelectScreenLib.GetRealmList entries: nRealmId, strName, nPopulation (0-3 Low..Full), nRealmStatus (Up/Standby/Down/Offline), nRealmPVPType, nCount (characters), strLastPlayed
- RealmSelectScreenLib.GetRealmMessages and NetworkStatus

## Notable logic

- Clicking a realm calls SetCurrentRealm(id); SelectRealm() runs only after the ship animation (sequence 1109) finishes
- The 'my characters' filter is on by default if any realm has nCount > 0; the console variable login.realm preselects the last realm

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AnimationFinished](../events/A.md#ev-animationfinished) | client-internal |  |
| [NetworkStatus](../events/N.md#ev-networkstatus) | client-internal |  |
| [RealmBack](../events/R.md#ev-realmback) | client-internal |  |
| [RealmListChanged](../events/R.md#ev-realmlistchanged) | inferred from naming | ServerRealmList |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetConsoleVariable](../libraries/Apollo.md#fn-getconsolevariable) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 11 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 5 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 3 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 3 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 8 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [GetLastRealmMessages](../libraries/PreGameLib.md#fn-getlastrealmmessages) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [GetTimeBasedSeed](../libraries/PreGameLib.md#fn-gettimebasedseed) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [IsDemo](../libraries/PreGameLib.md#fn-isdemo) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [SetMusic](../libraries/PreGameLib.md#fn-setmusic) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [String_GetWeaselString](../libraries/PreGameLib.md#fn-string-getweaselstring) | 1 |  |
| [RealmSelectScreenLib](../libraries/RealmSelectScreenLib.md) | [ExitToCharacter](../libraries/RealmSelectScreenLib.md#fn-exittocharacter) | 1 |  |
| [RealmSelectScreenLib](../libraries/RealmSelectScreenLib.md) | [GetRealmList](../libraries/RealmSelectScreenLib.md#fn-getrealmlist) | 1 |  |
| [RealmSelectScreenLib](../libraries/RealmSelectScreenLib.md) | [GetRealmMessages](../libraries/RealmSelectScreenLib.md#fn-getrealmmessages) | 1 |  |
| [RealmSelectScreenLib](../libraries/RealmSelectScreenLib.md) | [SelectRealm](../libraries/RealmSelectScreenLib.md#fn-selectrealm) | 1 |  |
| [RealmSelectScreenLib](../libraries/RealmSelectScreenLib.md) | [SetCurrentRealm](../libraries/RealmSelectScreenLib.md#fn-setcurrentrealm) | 1 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [Animate](../libraries/ScreenModelActor.md#m-animate) | 2 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [AttachCamera](../libraries/ScreenModelActor.md#m-attachcamera) | 1 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [AttachToActor](../libraries/ScreenModelActor.md#m-attachtoactor) | 1 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [SetDefaultSequence](../libraries/ScreenModelActor.md#m-setdefaultsequence) | 1 |  |
| [ScreenModelManager](../libraries/ScreenModelManager.md) | [AddActorByFile](../libraries/ScreenModelManager.md#m-addactorbyfile) | 2 |  |
| [ScreenModelManager](../libraries/ScreenModelManager.md) | [SetCameraFoVNearFar](../libraries/ScreenModelManager.md#m-setcamerafovnearfar) | 1 |  |
| [ScreenModelManager](../libraries/ScreenModelManager.md) | [SetCameraPosition](../libraries/ScreenModelManager.md#m-setcameraposition) | 1 |  |
| [ScreenModelManager](../libraries/ScreenModelManager.md) | [SetMap](../libraries/ScreenModelManager.md#m-setmap) | 1 |  |
| [ScreenModelManager](../libraries/ScreenModelManager.md) | [SetMapTimeOfDay](../libraries/ScreenModelManager.md#m-setmaptimeofday) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 1 |  |
| [Vector3](../libraries/Vector3.md) | [New](../libraries/Vector3.md#fn-new) | 4 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 2 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 6 |  |
| [Window](../libraries/Window.md) | [EnsureChildVisible](../libraries/Window.md#m-ensurechildvisible) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 54 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 5 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 2 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 2 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 1 |  |
| [Window](../libraries/Window.md) | [SetRadioSelButton](../libraries/Window.md#m-setradioselbutton) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 7 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 8 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 16 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 2 |  |

## Window events used in its forms

`ButtonCheck` (10), `ButtonSignal` (4), `WindowKeyReturn` (1), `WindowKeyEscape` (1)
