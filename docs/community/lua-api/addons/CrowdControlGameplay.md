# CrowdControlGameplay

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Stun breakout minigame prompt telling the player which direction key to mash.

*Files:* `CrowdControlGameplay.lua`, `CrowdControlGameplay.xml`, `toc.xml` · 152 lines of Lua

## Server-driven state it needs

- ActivateCCStateStun(eChosenDirection), UpdateCCStateStun(fProgress), RemoveCCStateStun
- GameLib.GetCCStateStunTimeRemaining

## Notable logic

- StunVGPressed(bPushed) gives key-press feedback; the engine counts breakout progress, and Lua only displays it

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ActivateCCStateStun](../events/A.md#ev-activateccstatestun) | client-internal |  |
| [RemoveCCStateStun](../events/R.md#ev-removeccstatestun) | traced (indirect) | ServerEntityCCStateRemove |
| [StunVGPressed](../events/S.md#ev-stunvgpressed) | client-internal |  |
| [UpdateCCStateStun](../events/U.md#ev-updateccstatestun) | traced (indirect) | ServerEntityCCStateRemove |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 4 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 2 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [GetCCStateStunTimeRemaining](../libraries/GameLib.md#fn-getccstatestuntimeremaining) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetKeyBinding](../libraries/GameLib.md#fn-getkeybinding) | 4 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFloor](../libraries/ProgressBar.md#m-setfloor) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 3 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 4 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 25 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 6 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 4 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 6 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
