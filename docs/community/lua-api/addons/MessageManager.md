# MessageManager

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Central queue and scheduler for text floaters, so overlapping messages of the same type and location do not collide.

*Files:* `MessageManager.lua`, `toc.xml` · 483 lines of Lua

## Notable logic

- Listens for Float_RequestShowTextFloater(eMessageType, tParams, tContent) and drives CombatFloater.ShowTextFloater and HideTextFloater; /hidetext is a test command

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [Float_RequestShowTextFloater](../events/F.md#ev-float-requestshowtextfloater) | addon (Lua generic event) |  |
| [MessageFinished](../events/M.md#ev-messagefinished) | client-internal |  |
| [NextFrame](../events/N.md#ev-nextframe) | client-internal |  |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterSlashCommand](../libraries/Apollo.md#fn-registerslashcommand) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RemoveEventHandler](../libraries/Apollo.md#fn-removeeventhandler) | 1 |  |
| [CombatFloater](../libraries/CombatFloater.md) | [HideTextFloater](../libraries/CombatFloater.md#fn-hidetextfloater) | 1 |  |
| [CombatFloater](../libraries/CombatFloater.md) | [ShowTextFloater](../libraries/CombatFloater.md#fn-showtextfloater) | 1 |  |
| [Global](../libraries/Global.md) | [Print](../libraries/Global.md#fn-print) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 3 |  |
| [Window](../libraries/Window.md) | [Reposition](../libraries/Window.md#m-reposition) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 2 |  |
