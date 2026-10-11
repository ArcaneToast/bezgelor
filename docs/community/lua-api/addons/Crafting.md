# Crafting

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Circuit-board crafting window (equipment crafts): power core selection, per-socket property/charge choice, AP/SP slider, overcharge/fail-chance bars, and the final Craft button.

*Files:* `Crafting.lua`, `Crafting.xml`, `toc.xml` · 1096 lines of Lua

## Server-driven state it needs

- Schematic data via CraftingLib.GetSchematicInfo (arMaterials with nNeeded/nOwned, monMaxCraftingCost, bIsKnown, bIsOneUse, bIsUniversal, nParentSchematicId, itemOutput)
- Current craft state via CraftingLib.GetCurrentCraft(tSocketInfo): nSchematicId, arStats (eCraftingGroup per socket), tResult (nBudget, nFailCap, nFailChance, fCraftedBudget, bIsValidCraft, monCraftingCost, nUnbuffedFailCap, nFailChanceBuff), tSettings (nApSpSplitMaxDelta, nChargeMaxDelta), itemPowerCore
- Player inventory power cores (GetAvailablePowerCores), currency, and free bag slots
- CraftingUpdateCurrent after the craft attempt is started; CraftingInterrupted; CraftingStationClose

## Notable logic

- Opened only by GenericEvent_StartCircuitCraft(idSchematic) from CraftingResume/MasterCraftsman; a sub-schematic id is replaced by its nParentSchematicId.
- Registers CraftingUpdateCurrent/UpdateInventory/PlayerCurrencyChanged only while open; if GetCurrentCraft() already exists it calls InitCraftAttempt immediately (resume).
- Preview mode: PreviewStartCraftBtn calls CraftingLib.CraftItem(idSchematic) only if no current craft (or nSchematicId == 0); the sockets are drawn only when CraftingUpdateCurrent arrives.
- Client-side gating: not known and not one-use -> locked; materials nNeeded > nOwned or no power core (non-universal) -> NoMaterials blocker; credits < monMaxCraftingCost -> start disabled; no free bag slot -> Craft disabled.
- Must be at a crafting station (IsAtCraftingStation) or, for bIsUniversal schematics, at a Master Craftsman (IsAtMasterCraftsman); otherwise NoStation blocker hides all buttons.
- Power core/property/charge/AP-SP choices are held locally in tSocketInfo and previewed with GetCurrentCraft(tSocketInfo)/GetPreviewInfo; Craft enabled only when tResult.bIsValidCraft and bag space.
- Craft button: fires GenericEvent_ClearCraftSummary + GenericEvent_CraftSummaryMsg (materials list), then CraftingLib.CompleteCraft(tSocketInfo), then GenericEvent_StartCraftCastBar and shows PostCraftBlocker.
- CraftingStationClose -> Event_CancelCrafting + Event_CancelMasterCraftsman + close; P2PTradeInvite/P2PTradeWithTarget destroy the window if a craft is in progress.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [CraftingInterrupted](../events/C.md#ev-craftinginterrupted) | traced (direct) | ServerSpellInterrupted1, ServerSpellInterrupted2 |
| [CraftingStationClose](../events/C.md#ev-craftingstationclose) | client (NPC interaction) | NPC interaction: CraftingStation close |
| [CraftingUpdateCurrent](../events/C.md#ev-craftingupdatecurrent) | unknown |  |
| [GenericEvent_BotchCraft](../events/G.md#ev-genericevent-botchcraft) | addon (Lua generic event) |  |
| [GenericEvent_CraftingResume_CloseCraftingWindows](../events/G.md#ev-genericevent-craftingresume-closecraftingwindows) | addon (Lua generic event) |  |
| [GenericEvent_CraftingSummaryIsFinished](../events/G.md#ev-genericevent-craftingsummaryisfinished) | addon (Lua generic event) |  |
| [GenericEvent_CraftingSummary_Closed](../events/G.md#ev-genericevent-craftingsummary-closed) | addon (Lua generic event) |  |
| [GenericEvent_StartCircuitCraft](../events/G.md#ev-genericevent-startcircuitcraft) | addon (Lua generic event) |  |
| [GenericEvent_StopCircuitCraft](../events/G.md#ev-genericevent-stopcircuitcraft) | addon (Lua generic event) |  |
| [P2PTradeInvite](../events/P.md#ev-p2ptradeinvite) | traced (direct) | ServerP2PTradeInvite |
| [P2PTradeWithTarget](../events/P.md#ev-p2ptradewithtarget) | addon (Lua generic event) |  |
| [PlayerCurrencyChanged](../events/P.md#ev-playercurrencychanged) | unknown |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [UpdateInventory](../events/U.md#ev-updateinventory) | unknown |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[AlwaysShowTradeskills](../events/A.md#ev-alwaysshowtradeskills), [GenericEvent_ClearCraftSummary](../events/G.md#ev-genericevent-clearcraftsummary), [GenericEvent_CraftSummaryMsg](../events/G.md#ev-genericevent-craftsummarymsg), [GenericEvent_LootChannelMessage](../events/G.md#ev-genericevent-lootchannelmessage), [GenericEvent_StartCraftCastBar](../events/G.md#ev-genericevent-startcraftcastbar), [Tutorial_HideCallout](../events/T.md#ev-tutorial-hidecallout), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumSystem](../libraries/AccountItemLib.md#fn-getpremiumsystem) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 31 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 12 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 15 |  |
| [Apollo](../libraries/Apollo.md) | [RemoveEventHandler](../libraries/Apollo.md#fn-removeeventhandler) | 3 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [BagWindow](../libraries/BagWindow.md) | [GetTotalEmptyBagSlots](../libraries/BagWindow.md#m-gettotalemptybagslots) | 2 |  |
| [Button](../libraries/Button.md) | [ChangeArt](../libraries/Button.md#m-changeart) | 3 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 3 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [CompleteCraft](../libraries/CraftingLib.md#fn-completecraft) | 1 | ClientVehicleDisembark, ClientCraftingComplexCraft, ClientCraftingSimpleCraft, ClientEmote, ClientP2PTradingCancelTrade |
| [CraftingLib](../libraries/CraftingLib.md) | [CraftItem](../libraries/CraftingLib.md#fn-craftitem) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetAvailablePowerCores](../libraries/CraftingLib.md#fn-getavailablepowercores) | 2 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetAvailableProperties](../libraries/CraftingLib.md#fn-getavailableproperties) | 2 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetCurrentCraft](../libraries/CraftingLib.md#fn-getcurrentcraft) | 10 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetPreviewInfo](../libraries/CraftingLib.md#fn-getpreviewinfo) | 2 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetSchematicInfo](../libraries/CraftingLib.md#fn-getschematicinfo) | 5 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [IsAtCraftingStation](../libraries/CraftingLib.md#fn-isatcraftingstation) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [IsAtMasterCraftsman](../libraries/CraftingLib.md#fn-isatmastercraftsman) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [ShowTradeskillTutorial](../libraries/CraftingLib.md#fn-showtradeskilltutorial) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 2 |  |
| [Global](../libraries/Global.md) | [Event_CancelCrafting](../libraries/Global.md#fn-event-cancelcrafting) | 1 |  |
| [Global](../libraries/Global.md) | [Event_CancelMasterCraftsman](../libraries/Global.md#fn-event-cancelmastercraftsman) | 2 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 13 |  |
| [Global](../libraries/Global.md) | [Event_ShowTutorial](../libraries/Global.md#fn-event-showtutorial) | 7 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 7 |  |
| [Item](../libraries/Item.md) | [GetItemId](../libraries/Item.md#fn-getitemid) | 2 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 1 |  |
| [Item](../libraries/Item.md) | [GetPowerLevel](../libraries/Item.md#fn-getpowerlevel) | 1 |  |
| [Item](../libraries/Item.md) | [GetPropertyName](../libraries/Item.md#fn-getpropertyname) | 3 |  |
| [Item](../libraries/Item.md) | [GetStackCount](../libraries/Item.md#fn-getstackcount) | 1 |  |
| [Item](../libraries/Item.md) | [isData](../libraries/Item.md#fn-isdata) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFloor](../libraries/ProgressBar.md#m-setfloor) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 2 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 2 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [ContainsMouse](../libraries/Window.md#m-containsmouse) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 3 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 2 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 18 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 117 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 10 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 11 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 18 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 12 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 2 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 8 |  |
| [Window](../libraries/Window.md) | [GetPixieInfo](../libraries/Window.md#m-getpixieinfo) | 8 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 4 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 11 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 4 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 9 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 10 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 9 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 16 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 6 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 4 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 36 |  |
| [Window](../libraries/Window.md) | [UpdatePixie](../libraries/Window.md#m-updatepixie) | 8 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (8), `ButtonCheck` (4), `WindowClosed` (2), `EditBoxChanged` (2), `SliderBarChanged` (1), `ButtonUncheck` (1)
