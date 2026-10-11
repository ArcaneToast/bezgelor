# PreGame/Credits

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Scrolling game credits on the front end.

*Files:* `Credits.lua`, `Credits.xml`, `toc.xml` · 243 lines of Lua

## Notable logic

- Text comes from PreGameLib.GetCredits; ShowCredits and HideCredits events, and any key skips

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [HideCredits](../events/H.md#ev-hidecredits) | client-internal |  |
| [KeyDown](../events/K.md#ev-keydown) | unknown |  |
| [ShowCredits](../events/S.md#ev-showcredits) | client-internal |  |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [AddAddonErrorText](../libraries/Apollo.md#fn-addaddonerrortext) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 4 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [GetCredits](../libraries/PreGameLib.md#fn-getcredits) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 6 |  |
| [Window](../libraries/Window.md) | [GetClientRect](../libraries/Window.md#m-getclientrect) | 3 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 3 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 2 |  |
| [Window](../libraries/Window.md) | [GetTransLocation](../libraries/Window.md#m-gettranslocation) | 1 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 3 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 3 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 9 |  |
| [Window](../libraries/Window.md) | [TransitionMove](../libraries/Window.md#m-transitionmove) | 3 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 6 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [IsLoaded](../libraries/XmlDoc.md#m-isloaded) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
