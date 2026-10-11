# Vendor

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

NPC vendor window with Buy, Sell, Buyback and Repair tabs, stock limits, alt currencies, restocking-fee warning, guild repair and auto-sell-junk option.

*Files:* `Vendor.lua`, `Vendor.xml`, `toc.xml` · 1627 lines of Lua

## Server-driven state it needs

- InvokeVendorWindow(unitVendor), VendorItemsUpdated, BuybackItemsUpdated, CloseVendorWindow
- unitVendor:GetVendorItems / GetVendorGroups (idUnique, nStockCount, bFutureStock, bMeetsPreq, nStackSize, tPriceInfo with eCurrencyType1/eAltType1/nAmount1/itemExchange1/eAccountCurrencyType1), GetBuybackItems, GetRepairableItems; IsRepairVendor
- GameLib.GetRepairAllCost, player currencies, guild bank repair funds
- ItemAdded/ItemRemoved (Item.CodeEnumItemUpdateReason Vendor/Buyback), GenericError (Vendor_* codes), ItemDurabilityUpdate, UpdateInventory

## Notable logic

- Interaction 0x31 Vendor is opened by a server reply (client does not self-fire); the server answers with ServerVendorItemsUpdated (0x90b), which fires InvokeVendorWindow (traced). data.xml says VendorItemsUpdated also fires on open and on limited-stock changes.
- If auto-sell-junk is enabled, SellJunkToVendor() (traced to opcode 0x167) is called on every open.
- Buy: BuyItemFromVendor(idUnique, nAmount) -> ClientVendorPurchase (traced); disabled if too expensive, bFutureStock or not bMeetsPreq; quantity capped by nStockCount and affordability.
- Sell: SellItemToVendorById(idItem, nAmount) -> ClientSellItemToVendor (traced); Buyback: BuybackItemFromVendor(id) -> ClientBuybackItemFromVendor (traced).
- Repair: RepairItemVendor(idLocation) / RepairAllItemsVendor(); guild repair via Guild:RepairItemVendor / RepairAllItemsVendor (RepairAllItemsVendor and both guild calls -> opcode 0x14c, traced; RepairItemVendor not traced).
- Feedback is event driven: ItemAdded/ItemRemoved with Vendor/Buyback reasons show success, GenericError Vendor_* codes show failure, ItemDurabilityUpdate increase shows Vendor_RepairsComplete.
- Items with HasRestockingFee() require a second click (first click shows Vendor_RestockAlert).
- Window close calls Event_CancelVending; Buyback/Sell/Repair tabs auto-disable when their lists are empty.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [BuybackItemsUpdated](../events/B.md#ev-buybackitemsupdated) | traced (direct) | ServerBuybackItemUpdated, ServerBuybackItems, ServerBuybackItemRemoved |
| [CloseVendorWindow](../events/C.md#ev-closevendorwindow) | client (NPC interaction) | NPC interaction: Vendor close |
| [GenericError](../events/G.md#ev-genericerror) | traced (direct) | ServerGenericError, Msg_0x110, ServerHousingResult |
| [GuildBankWithdraw](../events/G.md#ev-guildbankwithdraw) | traced (direct) | ServerGuildBankWithdraw |
| [GuildChange](../events/G.md#ev-guildchange) | traced (direct) | ServerGuildRemove, ServerGuildJoin, ServerGuildInit |
| [GuildWarCoinsChanged](../events/G.md#ev-guildwarcoinschanged) | traced (direct) | ServerGuildInfluenceAndMoney |
| [InvokeVendorWindow](../events/I.md#ev-invokevendorwindow) | traced (direct) | ServerVendorItemsUpdated |
| [ItemAdded](../events/I.md#ev-itemadded) | traced (indirect) | ServerItemAdd, ServerItemStackCountUpdate |
| [ItemDurabilityUpdate](../events/I.md#ev-itemdurabilityupdate) | traced (direct) | Msg_0x1A7 |
| [ItemRemoved](../events/I.md#ev-itemremoved) | traced (indirect) | ServerItemDelete, ServerItemStackCountUpdate, ServerItemAdd |
| [PlayerCurrencyChanged](../events/P.md#ev-playercurrencychanged) | unknown |  |
| [UpdateInventory](../events/U.md#ev-updateinventory) | unknown |  |
| [VendorItemsUpdated](../events/V.md#ev-vendoritemsupdated) | inferred from naming | ServerVendorItemsUpdated |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_ContextMenuItem](../events/G.md#ev-genericevent-contextmenuitem), [GenericEvent_LootChannelMessage](../events/G.md#ev-genericevent-lootchannelmessage), [VendorInvokedWindow](../events/V.md#ev-vendorinvokedwindow), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister), [WindowManagementRemove](../events/W.md#ev-windowmanagementremove)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 38 |  |
| [Apollo](../libraries/Apollo.md) | [IsAltKeyDown](../libraries/Apollo.md#fn-isaltkeydown) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [IsControlKeyDown](../libraries/Apollo.md#fn-iscontrolkeydown) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [IsShiftKeyDown](../libraries/Apollo.md#fn-isshiftkeydown) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 14 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 45 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 12 |  |
| [CashWindow](../libraries/CashWindow.md) | [SetMoneySystem](../libraries/CashWindow.md#m-setmoneysystem) | 6 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostume](../libraries/CostumeWindow.md#m-setcostume) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetModelSequence](../libraries/CostumeWindow.md#m-setmodelsequence) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 7 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetRepairAllCost](../libraries/GameLib.md#fn-getrepairallcost) | 4 |  |
| [Global](../libraries/Global.md) | [BuyItemFromVendor](../libraries/Global.md#fn-buyitemfromvendor) | 1 |  |
| [Global](../libraries/Global.md) | [BuybackItemFromVendor](../libraries/Global.md#fn-buybackitemfromvendor) | 1 |  |
| [Global](../libraries/Global.md) | [Event_CancelVending](../libraries/Global.md#fn-event-cancelvending) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 6 |  |
| [Global](../libraries/Global.md) | [IsRepairVendor](../libraries/Global.md#fn-isrepairvendor) | 4 |  |
| [Global](../libraries/Global.md) | [RepairAllItemsVendor](../libraries/Global.md#fn-repairallitemsvendor) | 1 |  |
| [Global](../libraries/Global.md) | [RepairItemVendor](../libraries/Global.md#fn-repairitemvendor) | 1 |  |
| [Global](../libraries/Global.md) | [SellItemToVendorById](../libraries/Global.md#fn-sellitemtovendorbyid) | 1 |  |
| [Global](../libraries/Global.md) | [SellJunkToVendor](../libraries/Global.md#fn-selljunktovendor) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 15 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetGuilds](../libraries/GuildLib.md#fn-getguilds) | 1 |  |
| [Item](../libraries/Item.md) | [CanEquip](../libraries/Item.md#fn-canequip) | 1 |  |
| [Item](../libraries/Item.md) | [GetBackpackCount](../libraries/Item.md#fn-getbackpackcount) | 4 |  |
| [Item](../libraries/Item.md) | [GetBuyPrice](../libraries/Item.md#fn-getbuyprice) | 2 |  |
| [Item](../libraries/Item.md) | [GetDetailedInfo](../libraries/Item.md#fn-getdetailedinfo) | 1 |  |
| [Item](../libraries/Item.md) | [GetDurability](../libraries/Item.md#fn-getdurability) | 1 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetInventoryId](../libraries/Item.md#fn-getinventoryid) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemCategory](../libraries/Item.md#fn-getitemcategory) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemId](../libraries/Item.md#fn-getitemid) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 3 |  |
| [Item](../libraries/Item.md) | [GetItemType](../libraries/Item.md#fn-getitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetRepairCost](../libraries/Item.md#fn-getrepaircost) | 1 |  |
| [Item](../libraries/Item.md) | [GetSellPrice](../libraries/Item.md#fn-getsellprice) | 5 |  |
| [Item](../libraries/Item.md) | [GetStackCount](../libraries/Item.md#fn-getstackcount) | 1 |  |
| [Item](../libraries/Item.md) | [HasRestockingFee](../libraries/Item.md#fn-hasrestockingfee) | 1 |  |
| [Item](../libraries/Item.md) | [IsEquippable](../libraries/Item.md#fn-isequippable) | 1 |  |
| [Money](../libraries/Money.md) | [GetAccountCurrencyType](../libraries/Money.md#m-getaccountcurrencytype) | 1 |  |
| [Money](../libraries/Money.md) | [GetAltType](../libraries/Money.md#m-getalttype) | 2 |  |
| [Money](../libraries/Money.md) | [GetMoneyString](../libraries/Money.md#m-getmoneystring) | 2 |  |
| [Money](../libraries/Money.md) | [GetMoneyType](../libraries/Money.md#m-getmoneytype) | 3 |  |
| [Money](../libraries/Money.md) | [Multiply](../libraries/Money.md#m-multiply) | 5 |  |
| [Money](../libraries/Money.md) | [new](../libraries/Money.md#fn-new) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 5 |  |
| [Spell](../libraries/Spell.md) | [GetTradeskillRequirements](../libraries/Spell.md#m-gettradeskillrequirements) | 1 |  |
| [Spinner](../libraries/Spinner.md) | [GetMin](../libraries/Spinner.md#m-getmin) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSpellTooltipForm](../libraries/Tooltip.md#fn-getspelltooltipform) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetBuybackItems](../libraries/Unit.md#m-getbuybackitems) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetInventoryItems](../libraries/Unit.md#m-getinventoryitems) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetRepairableItems](../libraries/Unit.md#m-getrepairableitems) | 4 |  |
| [Unit](../libraries/Unit.md) | [GetVendorGroups](../libraries/Unit.md#m-getvendorgroups) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetVendorItems](../libraries/Unit.md#m-getvendoritems) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 7 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 2 |  |
| [Window](../libraries/Window.md) | [ContainsMouse](../libraries/Window.md#m-containsmouse) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 5 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 12 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 167 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 6 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 4 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 34 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 6 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 5 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 3 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsEnabled](../libraries/Window.md#m-isenabled) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 8 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 10 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 2 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 5 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 8 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 3 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 16 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 3 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 2 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 4 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 28 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 2 |  |

## Window events used in its forms

`ButtonCheck` (8), `ButtonSignal` (5), `ButtonUncheck` (4), `GenerateTooltip` (2), `WindowClosed` (1), `SpinnerChanged` (1), `MouseButtonDown` (1)
