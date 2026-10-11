# Stuck

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

The /stuck window: recall to bind point, recall to house, or die and respawn, each with a cooldown.

*Files:* `Stuck.lua`, `Stuck.xml`, `toc.xml` · 135 lines of Lua

## Server-driven state it needs

- GameLib.GetStuckCooldowns()[action].fCooldownTime for RecallBind, RecallHouse and RecallDeath

## Notable logic

- Actions call GameLib.SupportStuck(GameLib.SupportStuckAction.*); the death option needs confirmation and is labelled free when off cooldown

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ToggleStuckWindow](../events/T.md#ev-togglestuckwindow) | client-internal |  |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterSlashCommand](../libraries/Apollo.md#fn-registerslashcommand) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetStuckCooldowns](../libraries/GameLib.md#fn-getstuckcooldowns) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [HasBindPoint](../libraries/GameLib.md#fn-hasbindpoint) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SupportStuck](../libraries/GameLib.md#fn-supportstuck) | 3 |  |
| [HousingLib](../libraries/HousingLib.md) | [IsResidenceOwner](../libraries/HousingLib.md#fn-isresidenceowner) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 3 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 13 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 4 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 5 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 5 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (7), `WindowClosed` (1)
