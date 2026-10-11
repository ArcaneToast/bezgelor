# StoryPanel

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Scripted story text panels in several styles (bubble, low, center, fullscreen, whiteout, urgent, blackout, informational).

*Files:* `StoryPanel.lua`, `StoryPanel.xml`, `toc.xml` · 205 lines of Lua

## Server-driven state it needs

- StoryPanelDialog_Show(eWindowType, tLines, nDisplayLength) and StoryPanelDialog_Hide; NexusForever's counterparts are ServerStoryPanelShow and ServerStoryPanelHide

## Notable logic

- An out-of-range eWindowType falls back to 1 (Default); the panel auto-hides after nDisplayLength seconds and on ChangeWorld

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [StoryPanelDialog_Hide](../events/S.md#ev-storypaneldialog-hide) | traced (direct) | ServerStoryPanelHide, ServerCinematicComplete, ServerCinematicCamera |
| [StoryPanelDialog_Show](../events/S.md#ev-storypaneldialog-show) | client-internal |  |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 8 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 3 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [BeginDoogie](../libraries/MLWindow.md#m-begindoogie) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 3 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 9 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 2 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 3 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 7 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`MouseButtonDown` (5), `MouseEnter` (5), `MouseExit` (5)
