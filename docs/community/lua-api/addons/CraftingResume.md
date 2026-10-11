# CraftingResume

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Router for opening crafts: decides whether a crafting/engraving station interaction resumes an in-progress craft, opens the schematic list, or starts the circuit vs coordinate crafting UI; also offers Abandon.

*Files:* `CraftingResume.lua`, `CraftingResume.xml`, `toc.xml` · 193 lines of Lua

## Server-driven state it needs

- InvokeCraftingWindow (crafting station interaction) and TradeskillEngravingStationOpen events
- GetCurrentCraft (nSchematicId, arSlotTypes) persisted server-side across window closes
- GetTradeskillInfo(...).bIsCoordinateCrafting / bIsCircuitBoardCrafting

## Notable logic

- Ignores all opens while the player unit IsCasting().
- InvokeCraftingWindow: if a current craft exists -> GenericEvent_CraftFromPL(current id), else AlwaysShowTradeskills (opens Tradeskills schematic list).
- TradeskillEngravingStationOpen: current craft -> resume; else closes crafting windows and fires GenericEvent_CraftingResume_OpenEngraving (Runecrafting).
- GenericEvent_CraftFromPL(id): if a different craft is in progress shows a popup with Finish Old (only enabled at a crafting station) or Abandon; else HelperStartCraft.
- Abandon button uses an ActionConfirmButton with GameLib.CodeEnumConfirmButtonType.CraftingAbandon (client performs the abandon; NF ClientCraftingAbandon (inferred)), then fires GenericEvent_BotchCraft and Event_CancelMasterCraftsman.
- HelperStartCraft fires GenericEvent_StartCraftingGrid for coordinate tradeskills or GenericEvent_StartCircuitCraft for circuit tradeskills.
- A current craft with arSlotTypes (runecrafting reroll) routes to the engraving UI.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [GenericEvent_CraftFromPL](../events/G.md#ev-genericevent-craftfrompl) | addon (Lua generic event) |  |
| [GenericEvent_InterfaceMenu_OpenEngraving](../events/G.md#ev-genericevent-interfacemenu-openengraving) | unknown |  |
| [InvokeCraftingWindow](../events/I.md#ev-invokecraftingwindow) | client-internal |  |
| [TradeskillEngravingStationOpen](../events/T.md#ev-tradeskillengravingstationopen) | client (NPC interaction) | NPC interaction: EngravingStation open |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[AlwaysShowTradeskills](../events/A.md#ev-alwaysshowtradeskills), [GenericEvent_BotchCraft](../events/G.md#ev-genericevent-botchcraft), [GenericEvent_CraftFromPL](../events/G.md#ev-genericevent-craftfrompl), [GenericEvent_CraftingResume_CloseCraftingWindows](../events/G.md#ev-genericevent-craftingresume-closecraftingwindows), [GenericEvent_CraftingResume_CloseEngraving](../events/G.md#ev-genericevent-craftingresume-closeengraving), [GenericEvent_CraftingResume_OpenEngraving](../events/G.md#ev-genericevent-craftingresume-openengraving), [GenericEvent_LootChannelMessage](../events/G.md#ev-genericevent-lootchannelmessage), [GenericEvent_StartCircuitCraft](../events/G.md#ev-genericevent-startcircuitcraft), [GenericEvent_StartCraftingGrid](../events/G.md#ev-genericevent-startcraftinggrid), [GenericEvent_StopCircuitCraft](../events/G.md#ev-genericevent-stopcircuitcraft), [GenericEvent_StopCraftingGrid](../events/G.md#ev-genericevent-stopcraftinggrid), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 5 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetCurrentCraft](../libraries/CraftingLib.md#fn-getcurrentcraft) | 3 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetSchematicInfo](../libraries/CraftingLib.md#fn-getschematicinfo) | 2 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetTradeskillInfo](../libraries/CraftingLib.md#fn-gettradeskillinfo) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 3 |  |
| [Global](../libraries/Global.md) | [Event_CancelMasterCraftsman](../libraries/Global.md#fn-event-cancelmastercraftsman) | 2 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 16 |  |
| [Global](../libraries/Global.md) | [Event_ShowTutorial](../libraries/Global.md#fn-event-showtutorial) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 2 |  |
| [Unit](../libraries/Unit.md) | [IsCasting](../libraries/Unit.md#m-iscasting) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 4 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 13 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 4 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 1 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (2), `CraftingBotched` (1), `WindowClosed` (1)
