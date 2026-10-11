# CraftingGrid

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Coordinate (hot/cold discovery) crafting window used by tradeskills with bIsCoordinateCrafting (e.g. Cooking, Architect, Augmentor): catalysts, additive shop, grid of sub-recipe circles and attempt markers.

*Files:* `CraftingGrid.lua`, `CraftingGrid.xml`, `toc.xml` · 1203 lines of Lua

## Server-driven state it needs

- GetSchematicInfo: fVectorX/fVectorY/fRadius, tSubRecipes (fVectorX/Y, fRadius, fDiscoveryDistanceMin, bIsKnown, bIsUndiscovered, itemOutput), nMaxAdditives, arMaterials, fBonusSignatureRadius, fBonusLoyaltyRadius
- GetCurrentCraft: nSchematicId, nSubSchematicId, nAdditiveCount, fVectorX, fVectorY
- GetTradeskillInfo(eTradeskillId).tAxisNames; GetAvailableAdditives (items with GetAdditiveInfo vectors and GetBuyPrice); GetAvailableCatalysts
- Events: CraftingUpdateCurrent, CraftingDiscoveryHotCold, CraftingSchematicLearned, CraftingInterrupted, UpdateInventory

## Notable logic

- Opened by GenericEvent_StartCraftingGrid(idSchematic); 1s repeating timer re-checks IsAtCraftingStation and shows a station blocker if out of range.
- Start: OnPreviewStartCraftBtn calls CraftingLib.CraftItem(idSchematic, itemCatalyst-or-nil) only when no current craft; choosing a catalyst forces a full window rebuild on the next CraftingUpdateCurrent.
- OnCraftingUpdateCurrent: if GetCurrentCraft() is nil (or catalyst rebuild flagged) the window is destroyed and re-opened, otherwise RedrawAll.
- Additive click calls CraftingLib.AddAdditive(item) and relies on CraftingUpdateCurrent to redraw; the marker position comes from GetCurrentCraft().fVectorX/Y.
- Additive list hidden when nAdditiveCount == nMaxAdditives; Craft button disabled when no empty bag slot; affordability coloring only (nPlayerMoneyInCopper > price).
- Craft: GenericEvent_ClearCraftSummary/CraftSummaryMsg, CraftingLib.CompleteCraft() (no args), cast bar, 3.25s timer before the post-craft mouse blocker is removed (also cleared by CraftingInterrupted).
- CraftingDiscoveryHotCold(eHotCold, eDirection) records the attempt marker (non-Success only); CraftingSchematicLearned rebuilds the grid and keeps the result overlay.
- Signature (Hybrid premium tier > 0) and loyalty entitlement LoyaltyBonusCoordinateCraftingRadius enlarge displayed radius bonuses.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [CharacterEntitlementUpdate](../events/C.md#ev-characterentitlementupdate) | traced (indirect) | ServerEntitlement, ServerPlayerCreate |
| [CraftingDiscoveryHotCold](../events/C.md#ev-craftingdiscoveryhotcold) | traced (direct) | ServerCraftingFinish |
| [CraftingInterrupted](../events/C.md#ev-craftinginterrupted) | traced (direct) | ServerSpellInterrupted1, ServerSpellInterrupted2 |
| [CraftingSchematicLearned](../events/C.md#ev-craftingschematiclearned) | client-internal |  |
| [CraftingUpdateCurrent](../events/C.md#ev-craftingupdatecurrent) | unknown |  |
| [GenericEvent_BotchCraft](../events/G.md#ev-genericevent-botchcraft) | addon (Lua generic event) |  |
| [GenericEvent_CraftingResume_CloseCraftingWindows](../events/G.md#ev-genericevent-craftingresume-closecraftingwindows) | addon (Lua generic event) |  |
| [GenericEvent_CraftingSummaryIsFinished](../events/G.md#ev-genericevent-craftingsummaryisfinished) | addon (Lua generic event) |  |
| [GenericEvent_StartCraftingGrid](../events/G.md#ev-genericevent-startcraftinggrid) | addon (Lua generic event) |  |
| [GenericEvent_StopCraftingGrid](../events/G.md#ev-genericevent-stopcraftinggrid) | addon (Lua generic event) |  |
| [P2PTradeInvite](../events/P.md#ev-p2ptradeinvite) | traced (direct) | ServerP2PTradeInvite |
| [P2PTradeWithTarget](../events/P.md#ev-p2ptradewithtarget) | addon (Lua generic event) |  |
| [PremiumTierChanged](../events/P.md#ev-premiumtierchanged) | client-internal |  |
| [UpdateInventory](../events/U.md#ev-updateinventory) | unknown |  |

## Events it fires (Event_FireGenericEvent)

[AlwaysShowTradeskills](../events/A.md#ev-alwaysshowtradeskills), [GenericEvent_ClearCraftSummary](../events/G.md#ev-genericevent-clearcraftsummary), [GenericEvent_CraftSummaryMsg](../events/G.md#ev-genericevent-craftsummarymsg), [GenericEvent_LootChannelMessage](../events/G.md#ev-genericevent-lootchannelmessage), [GenericEvent_OpenToSpecificTechTree](../events/G.md#ev-genericevent-opentospecifictechtree), [GenericEvent_StartCraftCastBar](../events/G.md#ev-genericevent-startcraftcastbar), [GenericEvent_StartCraftingGrid](../events/G.md#ev-genericevent-startcraftinggrid)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetEntitlementCount](../libraries/AccountItemLib.md#fn-getentitlementcount) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumSystem](../libraries/AccountItemLib.md#fn-getpremiumsystem) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 35 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 13 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 15 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 2 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 7 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 2 |  |
| [BagWindow](../libraries/BagWindow.md) | [GetTotalEmptyBagSlots](../libraries/BagWindow.md#m-gettotalemptybagslots) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 4 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 3 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [AddAdditive](../libraries/CraftingLib.md#fn-addadditive) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [CompleteCraft](../libraries/CraftingLib.md#fn-completecraft) | 1 | ClientVehicleDisembark, ClientCraftingComplexCraft, ClientCraftingSimpleCraft, ClientEmote, ClientP2PTradingCancelTrade |
| [CraftingLib](../libraries/CraftingLib.md) | [CraftItem](../libraries/CraftingLib.md#fn-craftitem) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetAvailableAdditives](../libraries/CraftingLib.md#fn-getavailableadditives) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetAvailableCatalysts](../libraries/CraftingLib.md#fn-getavailablecatalysts) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetCurrentCraft](../libraries/CraftingLib.md#fn-getcurrentcraft) | 9 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetSchematicInfo](../libraries/CraftingLib.md#fn-getschematicinfo) | 6 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetTradeskillInfo](../libraries/CraftingLib.md#fn-gettradeskillinfo) | 2 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [IsAtCraftingStation](../libraries/CraftingLib.md#fn-isatcraftingstation) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 7 |  |
| [Global](../libraries/Global.md) | [Event_ShowTutorial](../libraries/Global.md#fn-event-showtutorial) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 13 |  |
| [Item](../libraries/Item.md) | [GetAdditiveInfo](../libraries/Item.md#fn-getadditiveinfo) | 2 |  |
| [Item](../libraries/Item.md) | [GetBuyPrice](../libraries/Item.md#fn-getbuyprice) | 3 |  |
| [Item](../libraries/Item.md) | [GetDetailedInfo](../libraries/Item.md#fn-getdetailedinfo) | 1 |  |
| [Item](../libraries/Item.md) | [GetGlobalCatalystInfo](../libraries/Item.md#fn-getglobalcatalystinfo) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemFlavor](../libraries/Item.md#fn-getitemflavor) | 2 |  |
| [Item](../libraries/Item.md) | [GetItemId](../libraries/Item.md#fn-getitemid) | 2 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 3 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [AddPixie](../libraries/Window.md#m-addpixie) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 7 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 10 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 8 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 147 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 9 |  |
| [Window](../libraries/Window.md) | [GetAnchorPoints](../libraries/Window.md#m-getanchorpoints) | 1 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 7 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 19 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 8 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 9 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 6 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 16 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 12 |  |
| [Window](../libraries/Window.md) | [SetAnchorPoints](../libraries/Window.md#m-setanchorpoints) | 4 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 12 |  |
| [Window](../libraries/Window.md) | [SetName](../libraries/Window.md#m-setname) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 19 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 17 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 7 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 11 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 29 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 3 |  |
| [Window](../libraries/Window.md) | [TransitionMove](../libraries/Window.md#m-transitionmove) | 1 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (15), `MouseEnter` (10), `MouseExit` (10), `ButtonCheck` (2), `ButtonUncheck` (2), `MouseButtonUp` (2), `WindowClosed` (1)
