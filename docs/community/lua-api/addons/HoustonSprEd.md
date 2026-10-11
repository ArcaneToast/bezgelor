# HoustonSprEd

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Sprite editor used by Carbine's Houston addon IDE (toc ExternalTool=1); it is not part of the in-game UI.

*Files:* `HoustonSprEd.lua`, `SprEdForms.xml`, `SprEdMenu.xml`, `SprEdSprites.xml`, `SprEdWindowTemplates.xml`, `toc.xml` · 245 lines of Lua

## Notable logic

- Not needed for server emulation

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [NextFrame](../events/N.md#ev-nextframe) | client-internal |  |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [BeginDragDrop](../libraries/Apollo.md#fn-begindragdrop) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 1 |  |
| [TreeControl](../libraries/TreeControl.md) | [GetNodeText](../libraries/TreeControl.md#m-getnodetext) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 17 |  |
| [Window](../libraries/Window.md) | [GetRect](../libraries/Window.md#m-getrect) | 9 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 4 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 2 |  |

## Window events used in its forms

`WindowMove` (5), `WindowShow` (2), `EditBoxChanged` (1), `GridSelChange` (1), `ButtonSignal` (1), `MouseButtonUp` (1)
