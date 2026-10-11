# Cinematics

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Prompt asking whether to play a cinematic.

*Files:* `Cinematics.lua`, `Cinematics.xml`, `toc.xml` · 84 lines of Lua

## Server-driven state it needs

- CinematicsNotify(msg, param) and CinematicsCancel(param); NexusForever's ServerCinematicNotify is the counterpart

## Notable logic

- Calls the global functions Cinematics_Play(param) or Cinematics_Cancel(param); a cancel only hides the prompt if param matches

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [CinematicsCancel](../events/C.md#ev-cinematicscancel) | unknown |  |
| [CinematicsNotify](../events/C.md#ev-cinematicsnotify) | traced (direct) | ServerCinematicNotify |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 2 |  |
| [Global](../libraries/Global.md) | [Cinematics_Cancel](../libraries/Global.md#fn-cinematics-cancel) | 1 |  |
| [Global](../libraries/Global.md) | [Cinematics_Play](../libraries/Global.md#fn-cinematics-play) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 5 |  |

## Window events used in its forms

`ButtonSignal` (2)
