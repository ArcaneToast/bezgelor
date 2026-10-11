# PreGame/Login

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Login screen backdrop: 3D scene (map 1559), music, client version string, last realm messages and network status overlay.

*Files:* `Login.lua`, `Login.xml`, `toc.xml` · 132 lines of Lua

## Server-driven state it needs

- NetworkStatus(strStatus) shows connection progress (after a 2 s delay); LoginError(strError)
- PreGameLib.GetLastRealmMessages for the server message banner

## Notable logic

- Credentials are not entered here (the launcher handles auth); this addon is cosmetic plus status display

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [LoginError](../events/L.md#ev-loginerror) | client-internal |  |
| [NetworkStatus](../events/N.md#ev-networkstatus) | client-internal |  |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [GetLastRealmMessages](../libraries/PreGameLib.md#fn-getlastrealmmessages) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [GetTimeBasedSeed](../libraries/PreGameLib.md#fn-gettimebasedseed) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [GetVersionString](../libraries/PreGameLib.md#fn-getversionstring) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [SetMusic](../libraries/PreGameLib.md#fn-setmusic) | 1 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [Animate](../libraries/ScreenModelActor.md#m-animate) | 1 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [AttachCamera](../libraries/ScreenModelActor.md#m-attachcamera) | 1 |  |
| [ScreenModelManager](../libraries/ScreenModelManager.md) | [AddActorByFile](../libraries/ScreenModelManager.md#m-addactorbyfile) | 1 |  |
| [ScreenModelManager](../libraries/ScreenModelManager.md) | [SetCameraFoVNearFar](../libraries/ScreenModelManager.md#m-setcamerafovnearfar) | 1 |  |
| [ScreenModelManager](../libraries/ScreenModelManager.md) | [SetCameraPosition](../libraries/ScreenModelManager.md#m-setcameraposition) | 1 |  |
| [ScreenModelManager](../libraries/ScreenModelManager.md) | [SetMap](../libraries/ScreenModelManager.md#m-setmap) | 1 |  |
| [ScreenModelManager](../libraries/ScreenModelManager.md) | [SetMapTimeOfDay](../libraries/ScreenModelManager.md#m-setmaptimeofday) | 1 |  |
| [Vector3](../libraries/Vector3.md) | [New](../libraries/Vector3.md#fn-new) | 4 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 2 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 5 |  |
