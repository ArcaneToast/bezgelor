# NCCB

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Legacy non-combat cast bar timing minigame (positive, negative or bouncing progress with sweet-spot boxes).

*Files:* `NonCombatCastBar.lua`, `NonCombatCastBar.xml`, `NonCombatCastBarSprites.xml`, `toc.xml` · 450 lines of Lua

## Server-driven state it needs

- Interaction(text, bartype, speed, sweetspot, width1, width2)

## Notable logic

- Reports the outcome through the global function Interaction_Result(win); probably a prototype system

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [Interaction](../events/I.md#ev-interaction) | inferred from naming | ServerInteractionChange |
| [NextFrame](../events/N.md#ev-nextframe) | client-internal |  |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [LoadSprites](../libraries/Apollo.md#fn-loadsprites) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [RemoveEventHandler](../libraries/Apollo.md#fn-removeeventhandler) | 5 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [GetGameTime](../libraries/GameLib.md#fn-getgametime) | 12 |  |
| [Global](../libraries/Global.md) | [Interaction_Result](../libraries/Global.md#fn-interaction-result) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [EnableGlow](../libraries/ProgressBar.md#m-enableglow) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetBarColor](../libraries/ProgressBar.md#m-setbarcolor) | 4 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetTickLocations](../libraries/ProgressBar.md#m-setticklocations) | 4 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 28 |  |
| [Window](../libraries/Window.md) | [GetRect](../libraries/Window.md#m-getrect) | 5 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 10 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 6 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 42 |  |

## Window events used in its forms

`ButtonSignal` (4), `ButtonDown` (2)
