# TradeskillTrainer

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Tradeskill trainer NPC window: learn a tradeskill, or swap one of the two active tradeskills (with cost and relearn cooldown).

*Files:* `TradeskillTrainer.lua`, `TradeskillTrainer.xml`, `toc.xml` · 230 lines of Lua

## Server-driven state it needs

- InvokeTradeskillTrainerWindow(unitTrainer) and unitTrainer:GetTrainerTradeskills() (eTradeskillId list)
- GetTradeskillInfo (bIsActive, bIsHobby, bIsHarvesting, strDescription, nRelearnCooldownDays), GetKnownTradeskills
- CraftingLib.GetRelearnCooldown, GetRelearnCost(id), GetCurrentCraft
- CloseTradeskillTrainerWindow

## Notable logic

- Interaction type 0x2b TradeskillTrainer: the client fires InvokeTradeskillTrainerWindow itself after ClientEntityInteract; ServerInteractionChange closes (fires CloseTradeskillTrainerWindow).
- knMaxTradeskills = 2: at max, an unknown tradeskill shows Swap buttons (one per active tradeskill) with GetRelearnCost and nRelearnCooldownDays warning.
- A non-zero GetRelearnCooldown blocks learning/swapping; the UI formats it as days (data.xml describes it as milliseconds).
- Hobby tradeskills are listed from GetKnownTradeskills (not the trainer list) with an informational message only; Farmer is excluded.
- A BotchCraft blocker covers the learn panel if a craft is in progress.
- Learn: CraftingLib.LearnTradeskill(id) -> ClientTradeskillLearn (traced); Swap: LearnTradeskill(id, idDropped). For non-harvesting skills it fires TradeskillLearnedFromTHOR locally, then closes immediately.
- Closing calls Event_CancelTradeskillTraining.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [CloseTradeskillTrainerWindow](../events/C.md#ev-closetradeskilltrainerwindow) | client (NPC interaction) | NPC interaction: TradeskillTrainer close |
| [InvokeTradeskillTrainerWindow](../events/I.md#ev-invoketradeskilltrainerwindow) | client (NPC interaction) | NPC interaction: TradeskillTrainer open |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[TradeskillLearnedFromTHOR](../events/T.md#ev-tradeskilllearnedfromthor), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 8 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 3 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 6 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 4 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetCurrentCraft](../libraries/CraftingLib.md#fn-getcurrentcraft) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetKnownTradeskills](../libraries/CraftingLib.md#fn-getknowntradeskills) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetRelearnCooldown](../libraries/CraftingLib.md#fn-getrelearncooldown) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetRelearnCost](../libraries/CraftingLib.md#fn-getrelearncost) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetTradeskillInfo](../libraries/CraftingLib.md#fn-gettradeskillinfo) | 6 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [LearnTradeskill](../libraries/CraftingLib.md#fn-learntradeskill) | 2 | ClientTradeskillLearn |
| [Global](../libraries/Global.md) | [Event_CancelTradeskillTraining](../libraries/Global.md#fn-event-canceltradeskilltraining) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 4 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 5 |  |
| [Unit](../libraries/Unit.md) | [GetTrainerTradeskills](../libraries/Unit.md#m-gettrainertradeskills) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 56 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 9 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 2 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 7 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 8 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 6 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 19 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (4), `ButtonCheck` (2), `WindowClosed` (1)
