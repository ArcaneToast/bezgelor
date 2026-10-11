# CraftingSummaryScreen

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Post-craft cast bar and result panel (success/fail, tradeskill XP gained, returned materials, discovery hints, achievement progress, newly learned schematics) with Recraft/OK.

*Files:* `CraftingSummaryScreen.lua`, `CraftingSummaryScreen.xml`, `toc.xml` · 318 lines of Lua

## Server-driven state it needs

- CraftingSchematicComplete(idSchematic, bPass, nEarnedXP, arMaterialReturnedIds, idSchematicCrafted, idItemCrafted)
- CraftingDiscoveryHotCold, CraftingSchematicLearned, TradeskillAchievementUpdate, TradeSkillFloater, CraftingInterrupted
- GetTradeskillInfo nXp / nXpForNextTier for the XP bar; materials nOwned for Recraft enable

## Notable logic

- GenericEvent_StartCraftCastBar starts a client-side cast bar animation (progress rate 1/2.5) and pre-creates a hidden summary form; the result panel appears only when CraftingSchematicComplete arrives.
- CraftingSchematicComplete with idItemCrafted == 0 is ignored entirely (the cast bar stays up).
- Pass shows the override preview item (modded output) or schematic itemOutput; fail shows a red failure title. Uses idSchematicCrafted (may be a sub-schematic) for display.
- XP bar shown only when nEarnedXP > 0, computed as tTradeskillInfo.nXp + nEarnedXP (so nXp is expected to be the pre-craft value when the event fires).
- Returned materials are listed from arMaterialReturnedIds via Item.GetDataFromId.
- CraftingInterrupted destroys the cast bar, posts CoordCrafting_MovementInterrupt and closes.
- 1s self-rescheduling timer enables Recraft only if at a crafting station and materials suffice; Recraft re-routes via GenericEvent_CraftFromPL (or AlwaysShowTradeskills for bIsAutoCraft).

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [CraftingDiscoveryHotCold](../events/C.md#ev-craftingdiscoveryhotcold) | traced (direct) | ServerCraftingFinish |
| [CraftingInterrupted](../events/C.md#ev-craftinginterrupted) | traced (direct) | ServerSpellInterrupted1, ServerSpellInterrupted2 |
| [CraftingSchematicComplete](../events/C.md#ev-craftingschematiccomplete) | traced (indirect) | ServerCraftingFinish |
| [CraftingSchematicLearned](../events/C.md#ev-craftingschematiclearned) | client-internal |  |
| [GenericEvent_ClearCraftSummary](../events/G.md#ev-genericevent-clearcraftsummary) | addon (Lua generic event) |  |
| [GenericEvent_CraftSummaryMsg](../events/G.md#ev-genericevent-craftsummarymsg) | addon (Lua generic event) |  |
| [GenericEvent_StartCraftCastBar](../events/G.md#ev-genericevent-startcraftcastbar) | addon (Lua generic event) |  |
| [TradeSkillFloater](../events/T.md#ev-tradeskillfloater) | client-internal |  |
| [TradeskillAchievementUpdate](../events/T.md#ev-tradeskillachievementupdate) | traced (direct) | ServerAchievementInit, ServerAchievementUpdate |

## Events it fires (Event_FireGenericEvent)

[AlwaysShowTradeskills](../events/A.md#ev-alwaysshowtradeskills), [GenericEvent_CraftFromPL](../events/G.md#ev-genericevent-craftfrompl), [GenericEvent_CraftingSummaryIsFinished](../events/G.md#ev-genericevent-craftingsummaryisfinished), [GenericEvent_CraftingSummary_Closed](../events/G.md#ev-genericevent-craftingsummary-closed), [GenericEvent_LootChannelMessage](../events/G.md#ev-genericevent-lootchannelmessage)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 19 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 9 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 3 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetCurrentCraft](../libraries/CraftingLib.md#fn-getcurrentcraft) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetSchematicInfo](../libraries/CraftingLib.md#fn-getschematicinfo) | 5 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetTradeskillInfo](../libraries/CraftingLib.md#fn-gettradeskillinfo) | 2 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [IsAtCraftingStation](../libraries/CraftingLib.md#fn-isatcraftingstation) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 7 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 11 |  |
| [Item](../libraries/Item.md) | [GetDataFromId](../libraries/Item.md#fn-getdatafromid) | 1 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [EnableGlow](../libraries/ProgressBar.md#m-enableglow) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 2 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 2 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 4 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 25 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 2 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 4 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 6 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 2 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 4 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (3)
