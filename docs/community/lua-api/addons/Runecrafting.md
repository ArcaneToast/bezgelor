# Runecrafting

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Engraving station / runecrafting window: create runes from rune schematics (element and set tabs) and manage rune slots on equipment (install, add slot, reroll, clear/extract).

*Files:* `Runecrafting.lua`, `Runecrafting.xml`, `toc.xml` · 1337 lines of Lua

## Server-driven state it needs

- TradeskillEngravingStationOpen/Close; CraftingLib.IsAtEngravingStation
- Runecrafting schematic data: GetRuneSets, GetRunecraftingLevels, GetRunecraftingSchematicFilters, GetRuneSetSchematicFilters, GetRunecraftingSchematicList, GetRuneSetSchematicList, GetSchematicInfo
- Item rune data: item:GetRuneSlots() (nMaximum, arRuneSlots), CraftingLib.GetEngravingInfo(item) (tAddInfo, tRerollInfo, tClearInfo with monCost/monExtractGoldCost/monServiceTokenCost), GetValidRuneItems
- ItemModified, UpdateInventory, player level vs GameLib.GetLevelUpUnlock(Runecrafting), ServiceToken account currency

## Notable logic

- Creation tabs are disabled unless IsAtEngravingStation(); creation requires player level >= LevelUpUnlock.Runecrafting level.
- Rune creation: CraftingLib.CraftItem(nSchematicId) with no CompleteCraft; enabled only if materials, credits >= monMaxCraftingCost and an empty inventory slot; result shown by CraftingSummaryScreen.
- Equipment editing accepts drag-dropped bag items with GetRuneSlots().nMaximum > 0 (also via GenericEvent_RightClick_OpenEngraving).
- Install: CraftingLib.InstallRuneIntoSlot(itemSource, tListOfRunes) sends the full per-slot array of rune item ids (0 = empty) with the chosen slot replaced; ClientCraftingRuneInstall (traced).
- Add slot / reroll / clear(destroy or extract) are ActionConfirmButtons with CodeEnumConfirmButtonType.RuneSlotAdd / RuneSlotReroll / RuneSlotClear; NF ClientCraftingRuneSlotAdd/Reroll/Clear (inferred). Service-token variants go through GenericEvent_ServiceTokenPrompt.
- Costs are pre-checked client-side against credits and ServiceToken balance (buttons disabled if short).
- The UI refreshes only on ItemModified for the displayed item; it does not handle TradeSkillSigilResult (fired by ServerTradeskillSigilResult, CraftingLib.CodeEnumTradeskillResult).
- Close calls Event_CancelEngravingStation.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [DragDropSysBegin](../events/D.md#ev-dragdropsysbegin) | unknown |  |
| [DragDropSysEnd](../events/D.md#ev-dragdropsysend) | unknown |  |
| [GenericEvent_CraftingResume_CloseEngraving](../events/G.md#ev-genericevent-craftingresume-closeengraving) | addon (Lua generic event) |  |
| [GenericEvent_CraftingResume_OpenEngraving](../events/G.md#ev-genericevent-craftingresume-openengraving) | addon (Lua generic event) |  |
| [GenericEvent_CraftingSummary_Closed](../events/G.md#ev-genericevent-craftingsummary-closed) | addon (Lua generic event) |  |
| [GenericEvent_InterfaceMenu_ToggleEngraving](../events/G.md#ev-genericevent-interfacemenu-toggleengraving) | unknown |  |
| [GenericEvent_RightClick_OpenEngraving](../events/G.md#ev-genericevent-rightclick-openengraving) | addon (Lua generic event) |  |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [ItemModified](../events/I.md#ev-itemmodified) | traced (direct) | Msg_0x07E, Msg_0x56B, Msg_0x56D |
| [ServiceTokenClosed_RuneCrafting](../events/S.md#ev-servicetokenclosed-runecrafting) | unknown |  |
| [TradeskillEngravingStationClose](../events/T.md#ev-tradeskillengravingstationclose) | client (NPC interaction) | NPC interaction: EngravingStation close |
| [UpdateInventory](../events/U.md#ev-updateinventory) | unknown |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_ClearCraftSummary](../events/G.md#ev-genericevent-clearcraftsummary), [GenericEvent_CraftSummaryMsg](../events/G.md#ev-genericevent-craftsummarymsg), [GenericEvent_ServiceTokenPrompt](../events/G.md#ev-genericevent-servicetokenprompt), [GenericEvent_StartCraftCastBar](../events/G.md#ev-genericevent-startcraftcastbar), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 3 |  |
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 53 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 31 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 12 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 4 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 13 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 2 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [CraftItem](../libraries/CraftingLib.md#fn-craftitem) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetEngravingInfo](../libraries/CraftingLib.md#fn-getengravinginfo) | 3 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetRuneSetSchematicFilters](../libraries/CraftingLib.md#fn-getrunesetschematicfilters) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetRuneSetSchematicList](../libraries/CraftingLib.md#fn-getrunesetschematiclist) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetRuneSets](../libraries/CraftingLib.md#fn-getrunesets) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetRunecraftingLevels](../libraries/CraftingLib.md#fn-getrunecraftinglevels) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetRunecraftingSchematicFilters](../libraries/CraftingLib.md#fn-getrunecraftingschematicfilters) | 2 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetRunecraftingSchematicList](../libraries/CraftingLib.md#fn-getrunecraftingschematiclist) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetSchematicInfo](../libraries/CraftingLib.md#fn-getschematicinfo) | 2 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetValidRuneItems](../libraries/CraftingLib.md#fn-getvalidruneitems) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [InstallRuneIntoSlot](../libraries/CraftingLib.md#fn-installruneintoslot) | 1 | ClientCraftingRuneInstall |
| [CraftingLib](../libraries/CraftingLib.md) | [IsAtEngravingStation](../libraries/CraftingLib.md#fn-isatengravingstation) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetClassName](../libraries/GameLib.md#fn-getclassname) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetEmptyInventorySlots](../libraries/GameLib.md#fn-getemptyinventoryslots) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetLevelUpUnlock](../libraries/GameLib.md#fn-getlevelupunlock) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 5 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerLevel](../libraries/GameLib.md#fn-getplayerlevel) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [Global](../libraries/Global.md) | [Event_CancelEngravingStation](../libraries/Global.md#fn-event-cancelengravingstation) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 6 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 14 |  |
| [Item](../libraries/Item.md) | [GetDetailedInfo](../libraries/Item.md#fn-getdetailedinfo) | 1 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemFromInventoryLoc](../libraries/Item.md#fn-getitemfrominventoryloc) | 3 |  |
| [Item](../libraries/Item.md) | [GetItemId](../libraries/Item.md#fn-getitemid) | 2 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemTypeName](../libraries/Item.md#fn-getitemtypename) | 1 |  |
| [Item](../libraries/Item.md) | [GetPowerLevel](../libraries/Item.md#fn-getpowerlevel) | 1 |  |
| [Item](../libraries/Item.md) | [GetRuneSlots](../libraries/Item.md#m-getruneslots) | 5 |  |
| [Item](../libraries/Item.md) | [GetSetBonuses](../libraries/Item.md#fn-getsetbonuses) | 2 |  |
| [Item](../libraries/Item.md) | [IsEquippable](../libraries/Item.md#fn-isequippable) | 1 |  |
| [Item](../libraries/Item.md) | [IsSoulbound](../libraries/Item.md#fn-issoulbound) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 9 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetClassId](../libraries/Unit.md#m-getclassid) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 11 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 7 |  |
| [Window](../libraries/Window.md) | [ContainsMouse](../libraries/Window.md#m-containsmouse) | 2 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 3 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 15 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 25 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 152 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 3 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 21 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 6 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 4 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 4 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 10 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 8 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 2 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 6 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 2 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 7 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 22 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 8 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 49 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 12 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 2 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 33 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 4 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (17), `WindowClosed` (6), `ButtonSignal` (6), `DragDrop` (2), `QueryDragDrop` (2), `ButtonUncheck` (1), `RuneSlotAdded` (1), `RuneSlotCleared` (1), `RuneSlotRerolled` (1)
