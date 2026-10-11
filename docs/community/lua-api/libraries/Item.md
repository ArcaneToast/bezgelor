# Item

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `item`

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 92 | 93 | 0 | 10 | 753 | 53 |

## Functions

[GetDataFromId](#fn-getdatafromid) · [GetItemFromInventoryLoc](#fn-getitemfrominventoryloc) · [GetVirtualItems](#fn-getvirtualitems) · [GetPropertyName](#fn-getpropertyname) · [isInstance](#fn-isinstance) · [isData](#fn-isdata) · [isGlyphData](#fn-isglyphdata) · [isModdableData](#fn-ismoddabledata) · [CanMoveToSupplySatchel](#fn-canmovetosupplysatchel) · [GetSetBonuses](#fn-getsetbonuses) · [CanAutoSalvage](#fn-canautosalvage) · [GetBackpackCount](#fn-getbackpackcount) · [GetRequiredRace](#fn-getrequiredrace) · [GetWeaponDamageMin](#fn-getweapondamagemin) · [GetDurationRemaining](#fn-getdurationremaining) · [GetMaxDurability](#fn-getmaxdurability) · [GetHousingDecorInfoId](#fn-gethousingdecorinfoid) · [GetBuyPrice](#fn-getbuyprice) · [GetGlyphBonus](#fn-getglyphbonus) · [GetItemType](#fn-getitemtype) · [IsDestroyOnLogout](#fn-isdestroyonlogout) · [GetItemTypeName](#fn-getitemtypename) · [GetDetailedInfo](#fn-getdetailedinfo) · [GetDurationTotal](#fn-getdurationtotal) · [GetPowerLevel](#fn-getpowerlevel) · [CanDelete](#fn-candelete) · [GetEmptySockets](#fn-getemptysockets) · [GetSellPrice](#fn-getsellprice) · [IsSoulbound](#fn-issoulbound) · [GetItemFamilyName](#fn-getitemfamilyname) · [GetReturnTimeRemaining](#fn-getreturntimeremaining) · [IsAuctionable](#fn-isauctionable) · [GetItemCategoryName](#fn-getitemcategoryname) · [GetGivenQuest](#fn-getgivenquest) · [GetChatLinkString](#fn-getchatlinkstring) · [GetBagSlots](#fn-getbagslots) · [GetRequiredLevel](#fn-getrequiredlevel) · [GetRequiredClass](#fn-getrequiredclass) · [GetItemQuality](#fn-getitemquality) · [CanEquip](#fn-canequip) · [CanSalvage](#fn-cansalvage) · [GetWeaponPower](#fn-getweaponpower) · [GetItemCategory](#fn-getitemcategory) · [MoveToSupplySatchel](#fn-movetosupplysatchel) · [GetActivateSpell](#fn-getactivatespell) · [GetName](#fn-getname) · [GetSlotName](#fn-getslotname) · [IsCommodity](#fn-iscommodity) · [GetInventoryId](#fn-getinventoryid) · [GetIcon](#fn-geticon) · [GetAdditiveInfo](#fn-getadditiveinfo) · [GetCharges](#fn-getcharges) · [CanTakeFromSupplySatchel](#fn-cantakefromsupplysatchel) · [GetEquippedItemForItemType](#fn-getequippeditemforitemtype) · [GetWeaponSpeed](#fn-getweaponspeed) · [GetItemPower](#fn-getitempower) · [TakeFromSupplySatchel](#fn-takefromsupplysatchel) · [GetWeaponDamageMax](#fn-getweapondamagemax) · [GetMicrochipInfo](#fn-getmicrochipinfo) · [IsDestroyOnZone](#fn-isdestroyonzone) · [PlayEquipSound](#fn-playequipsound) · [IsUnique](#fn-isunique) · [GetMaxCharges](#fn-getmaxcharges) · [GetAvailableDyeChannel](#fn-getavailabledyechannel) · [IsEquippable](#fn-isequippable) · [GetDurability](#fn-getdurability) · [GetRepairCost](#fn-getrepaircost) · [GetSlot](#fn-getslot) · [GetGlyphInfo](#fn-getglyphinfo) · [GetProcSpell](#fn-getprocspell) · [GetProficiencyInfo](#fn-getproficiencyinfo) · [GetEquippedCount](#fn-getequippedcount) · [GetGlobalCatalystInfo](#fn-getglobalcatalystinfo) · [HasRestockingFee](#fn-hasrestockingfee) · [GetArmor](#fn-getarmor) · [GetMaxStackCount](#fn-getmaxstackcount) · [GetItemFamily](#fn-getitemfamily) · [GetItemFlavor](#fn-getitemflavor) · [GetEquipSpell](#fn-getequipspell) · [GetItemId](#fn-getitemid) · [GetRequiredFaction](#fn-getrequiredfaction) · [GetStackCount](#fn-getstackcount) · [isRuneData](#fn-isrunedata) · [GetBankCount](#fn-getbankcount) · [GetRuneInfo](#fn-getruneinfo) · [GetTradeskillSchematicId](#fn-gettradeskillschematicid) · [CanCombineInEldanForge](#fn-cancombineineldanforge) · [IsAtEldanForge](#fn-isateldanforge) · [DoesSalvageRequireKey](#fn-doessalvagerequirekey) · [GetMaxSupplySatchelStackCount](#fn-getmaxsupplysatchelstackcount) · [GetUnlocks](#fn-getunlocks) · [IsAccountTradeable](#fn-isaccounttradeable)

## Methods

[GetEquippedItemForItemType](#m-getequippeditemforitemtype) · [GetProficiencyInfo](#m-getproficiencyinfo) · [GetItemType](#m-getitemtype) · [GetSlot](#m-getslot) · [GetSlotName](#m-getslotname) · [GetWeaponPower](#m-getweaponpower) · [CanEquip](#m-canequip) · [GetWeaponSpeed](#m-getweaponspeed) · [GetItemFlavor](#m-getitemflavor) · [GetItemQuality](#m-getitemquality) · [GetRequiredLevel](#m-getrequiredlevel) · [GetPowerLevel](#m-getpowerlevel) · [GetRequiredClass](#m-getrequiredclass) · [GetRequiredRace](#m-getrequiredrace) · [GetActivateSpell](#m-getactivatespell) · [GetEquipSpell](#m-getequipspell) · [GetMaxCharges](#m-getmaxcharges) · [GetCharges](#m-getcharges) · [GetMaxStackCount](#m-getmaxstackcount) · [GetStackCount](#m-getstackcount) · [GetSellPrice](#m-getsellprice) · [GetBuyPrice](#m-getbuyprice) · [GetIcon](#m-geticon) · [GetName](#m-getname) · [IsUnique](#m-isunique) · [GetGivenQuest](#m-getgivenquest) · [isData](#m-isdata) · [isInstance](#m-isinstance) · [GetBackpackCount](#m-getbackpackcount) · [GetEquippedCount](#m-getequippedcount) · [GetItemTypeName](#m-getitemtypename) · [GetItemFamily](#m-getitemfamily) · [GetItemFamilyName](#m-getitemfamilyname) · [GetItemCategory](#m-getitemcategory) · [GetItemCategoryName](#m-getitemcategoryname) · [GetWeaponDamageMin](#m-getweapondamagemin) · [GetWeaponDamageMax](#m-getweapondamagemax) · [CanSalvage](#m-cansalvage) · [GetProcSpell](#m-getprocspell) · [GetItemId](#m-getitemid) · [GetInventoryId](#m-getinventoryid) · [GetItemPower](#m-getitempower) · [GetArmor](#m-getarmor) · [GetMicrochipInfo](#m-getmicrochipinfo) · [CanAutoSalvage](#m-canautosalvage) · [CanMoveToSupplySatchel](#m-canmovetosupplysatchel) · [MoveToSupplySatchel](#m-movetosupplysatchel) · [CanTakeFromSupplySatchel](#m-cantakefromsupplysatchel) · [TakeFromSupplySatchel](#m-takefromsupplysatchel) · [GetAdditiveInfo](#m-getadditiveinfo) · [GetBagSlots](#m-getbagslots) · [GetMaxDurability](#m-getmaxdurability) · [GetDurability](#m-getdurability) · [GetRepairCost](#m-getrepaircost) · [GetSetBonuses](#m-getsetbonuses) · [GetEmptySockets](#m-getemptysockets) · [GetHousingDecorInfoId](#m-gethousingdecorinfoid) · [IsEquippable](#m-isequippable) · [IsCommodity](#m-iscommodity) · [IsAuctionable](#m-isauctionable) · [GetDurationTotal](#m-getdurationtotal) · [GetDurationRemaining](#m-getdurationremaining) · [IsDestroyOnLogout](#m-isdestroyonlogout) · [IsDestroyOnZone](#m-isdestroyonzone) · [isGlyphData](#m-isglyphdata) · [isModdableData](#m-ismoddabledata) · [GetSigils](#m-getsigils) · [GetDetailedInfo](#m-getdetailedinfo) · [IsSoulbound](#m-issoulbound) · [GetChatLinkString](#m-getchatlinkstring) · [GetGlobalCatalystInfo](#m-getglobalcatalystinfo) · [GetGlyphInfo](#m-getglyphinfo) · [PlayEquipSound](#m-playequipsound) · [GetAvailableDyeChannel](#m-getavailabledyechannel) · [GetGlyphBonus](#m-getglyphbonus) · [GetReturnTimeRemaining](#m-getreturntimeremaining) · [HasRestockingFee](#m-hasrestockingfee) · [CanDelete](#m-candelete) · [GetRequiredFaction](#m-getrequiredfaction) · [__eq](#m-eq) · [__gc](#m-gc) · [GetTradeskillSchematicId](#m-gettradeskillschematicid) · [isRuneData](#m-isrunedata) · [GetRuneSlots](#m-getruneslots) · [GetRuneInfo](#m-getruneinfo) · [GetBankCount](#m-getbankcount) · [GetCostumeUnlockInfo](#m-getcostumeunlockinfo) · [GetEffectiveLevel](#m-geteffectivelevel) · [IsAlwaysTradeable](#m-isalwaystradeable) · [IsTradeableTo](#m-istradeableto) · [CodeEnumItem2Family](#m-codeenumitem2family) · [IsDeprecated](#m-isdeprecated) · [IsSalvagedLootSoulbound](#m-issalvagedlootsoulbound)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Function reference

<a id="fn-getdatafromid"></a>
### GetDataFromId

`Item.GetDataFromId()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 4 addons: [CharacterCustomization](../addons/CharacterCustomization.md) (1), [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md) (1), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [Warparty](../addons/Warparty.md) (1).

<a id="fn-getitemfrominventoryloc"></a>
### GetItemFromInventoryLoc

`Item.GetItemFromInventoryLoc()`

*Docs flags:* Incomplete

*Used by shipped addons:* 12 call sites in 6 addons: [Mail](../addons/Mail.md) (3), [Runecrafting](../addons/Runecrafting.md) (3), [Costumes](../addons/Costumes.md) (2), [Inventory](../addons/Inventory.md) (2), [GuildBank](../addons/GuildBank.md) (1), [Trading](../addons/Trading.md) (1).

<a id="fn-getvirtualitems"></a>
### GetVirtualItems

`Item.GetVirtualItems()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Inventory](../addons/Inventory.md) (1).

<a id="fn-getpropertyname"></a>
### GetPropertyName

`Item.GetPropertyName()`

*Docs flags:* Incomplete

*Used by shipped addons:* 43 call sites in 5 addons: [Character](../addons/Character.md) (33), [ToolTips](../addons/ToolTips.md) (4), [Crafting](../addons/Crafting.md) (3), [PrimalMatrix](../addons/PrimalMatrix.md) (2), [RuneSets](../addons/RuneSets.md) (1).

<a id="fn-isinstance"></a>
### isInstance

`Item.isInstance()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [Util](../addons/Util.md) (2), [MarketplaceAuction](../addons/MarketplaceAuction.md) (1).

<a id="fn-isdata"></a>
### isData

`Item.isData()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [Util](../addons/Util.md) (2), [Crafting](../addons/Crafting.md) (1).

<a id="fn-isglyphdata"></a>
### isGlyphData

`Item.isGlyphData()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-ismoddabledata"></a>
### isModdableData

`Item.isModdableData()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-canmovetosupplysatchel"></a>
### CanMoveToSupplySatchel

`Item.CanMoveToSupplySatchel()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [SupplySatchel](../addons/SupplySatchel.md) (2).

<a id="fn-getsetbonuses"></a>
### GetSetBonuses

`Item.GetSetBonuses()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [Runecrafting](../addons/Runecrafting.md) (2), [RuneSets](../addons/RuneSets.md) (1).

<a id="fn-canautosalvage"></a>
### CanAutoSalvage

`Item.CanAutoSalvage()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Inventory](../addons/Inventory.md) (2).

<a id="fn-getbackpackcount"></a>
### GetBackpackCount

`Item.GetBackpackCount()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 7 call sites in 4 addons: [Vendor](../addons/Vendor.md) (4), [BuildMap](../addons/BuildMap.md) (1), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [Tradeskills](../addons/Tradeskills.md) (1).

<a id="fn-getrequiredrace"></a>
### GetRequiredRace

`Item.GetRequiredRace()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getweapondamagemin"></a>
### GetWeaponDamageMin

`Item.GetWeaponDamageMin()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getdurationremaining"></a>
### GetDurationRemaining

`Item.GetDurationRemaining()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmaxdurability"></a>
### GetMaxDurability

`Item.GetMaxDurability()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [HUDAlerts](../addons/HUDAlerts.md) (2), [Character](../addons/Character.md) (1).

<a id="fn-gethousingdecorinfoid"></a>
### GetHousingDecorInfoId

`Item.GetHousingDecorInfoId()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ContextMenuItem](../addons/ContextMenuItem.md) (1).

<a id="fn-getbuyprice"></a>
### GetBuyPrice

`Item.GetBuyPrice()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 5 call sites in 2 addons: [CraftingGrid](../addons/CraftingGrid.md) (3), [Vendor](../addons/Vendor.md) (2).

<a id="fn-getglyphbonus"></a>
### GetGlyphBonus

`Item.GetGlyphBonus()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getitemtype"></a>
### GetItemType

`Item.GetItemType()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 8 call sites in 7 addons: [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (2), [ContextMenuItem](../addons/ContextMenuItem.md) (1), [Housing](../addons/Housing.md) (1), [Inventory](../addons/Inventory.md) (1), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="fn-isdestroyonlogout"></a>
### IsDestroyOnLogout

`Item.IsDestroyOnLogout()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getitemtypename"></a>
### GetItemTypeName

`Item.GetItemTypeName()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 8 call sites in 6 addons: [CombatLog](../addons/CombatLog.md) (2), [ToolTips](../addons/ToolTips.md) (2), [Inventory](../addons/Inventory.md) (1), [LootConfirm](../addons/LootConfirm.md) (1), [MasterCraftsman](../addons/MasterCraftsman.md) (1), [Runecrafting](../addons/Runecrafting.md) (1).

<a id="fn-getdetailedinfo"></a>
### GetDetailedInfo

`Item.GetDetailedInfo()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 6 call sites in 5 addons: [ToolTips](../addons/ToolTips.md) (2), [CraftingGrid](../addons/CraftingGrid.md) (1), [Runecrafting](../addons/Runecrafting.md) (1), [Util](../addons/Util.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="fn-getdurationtotal"></a>
### GetDurationTotal

`Item.GetDurationTotal()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getpowerlevel"></a>
### GetPowerLevel

`Item.GetPowerLevel()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 3 call sites in 3 addons: [Crafting](../addons/Crafting.md) (1), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [Runecrafting](../addons/Runecrafting.md) (1).

<a id="fn-candelete"></a>
### CanDelete

`Item.CanDelete()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Inventory](../addons/Inventory.md) (1).

<a id="fn-getemptysockets"></a>
### GetEmptySockets

`Item.GetEmptySockets()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getsellprice"></a>
### GetSellPrice

`Item.GetSellPrice()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 10 call sites in 3 addons: [Vendor](../addons/Vendor.md) (5), [MarketplaceAuction](../addons/MarketplaceAuction.md) (3), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (2).

<a id="fn-issoulbound"></a>
### IsSoulbound

`Item.IsSoulbound()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [Runecrafting](../addons/Runecrafting.md) (1).

<a id="fn-getitemfamilyname"></a>
### GetItemFamilyName

`Item.GetItemFamilyName()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getreturntimeremaining"></a>
### GetReturnTimeRemaining

`Item.GetReturnTimeRemaining()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isauctionable"></a>
### IsAuctionable

`Item.IsAuctionable()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [MarketplaceAuction](../addons/MarketplaceAuction.md) (3).

<a id="fn-getitemcategoryname"></a>
### GetItemCategoryName

`Item.GetItemCategoryName()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 12 call sites in 5 addons: [Dialog](../addons/Dialog.md) (4), [BankViewer](../addons/BankViewer.md) (2), [Inventory](../addons/Inventory.md) (2), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (2), [RealmBankViewer](../addons/RealmBankViewer.md) (2).

<a id="fn-getgivenquest"></a>
### GetGivenQuest

`Item.GetGivenQuest()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [LootNotificationWindow](../addons/LootNotificationWindow.md) (1).

<a id="fn-getchatlinkstring"></a>
### GetChatLinkString

`Item.GetChatLinkString()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getbagslots"></a>
### GetBagSlots

`Item.GetBagSlots()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [BankViewer](../addons/BankViewer.md) (2), [Inventory](../addons/Inventory.md) (1).

<a id="fn-getrequiredlevel"></a>
### GetRequiredLevel

`Item.GetRequiredLevel()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrequiredclass"></a>
### GetRequiredClass

`Item.GetRequiredClass()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Costumes](../addons/Costumes.md) (1).

<a id="fn-getitemquality"></a>
### GetItemQuality

`Item.GetItemQuality()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 44 call sites in 23 addons: [Inventory](../addons/Inventory.md) (7), [MasterCraftsman](../addons/MasterCraftsman.md) (5), [Costumes](../addons/Costumes.md) (3), [Vendor](../addons/Vendor.md) (3), [BankViewer](../addons/BankViewer.md) (2), [CraftingGrid](../addons/CraftingGrid.md) (2), [Dialog](../addons/Dialog.md) (2), [GuildBank](../addons/GuildBank.md) (2), [LootNotificationWindow](../addons/LootNotificationWindow.md) (2), [MasterLoot](../addons/MasterLoot.md) (2), [RealmBankViewer](../addons/RealmBankViewer.md) (2), [ChatLog](../addons/ChatLog.md) (1) …and 11 more.

<a id="fn-canequip"></a>
### CanEquip

`Item.CanEquip()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 17 call sites in 10 addons: [Contracts](../addons/Contracts.md) (5), [Challenges](../addons/Challenges.md) (2), [Dialog](../addons/Dialog.md) (2), [ToolTips](../addons/ToolTips.md) (2), [CommDisplay](../addons/CommDisplay.md) (1), [Inventory](../addons/Inventory.md) (1), [LootConfirm](../addons/LootConfirm.md) (1), [MasterCraftsman](../addons/MasterCraftsman.md) (1), [QuestLog](../addons/QuestLog.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="fn-cansalvage"></a>
### CanSalvage

`Item.CanSalvage()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Inventory](../addons/Inventory.md) (3).

<a id="fn-getweaponpower"></a>
### GetWeaponPower

`Item.GetWeaponPower()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getitemcategory"></a>
### GetItemCategory

`Item.GetItemCategory()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 8 call sites in 5 addons: [Costumes](../addons/Costumes.md) (3), [ActionBarFrame](../addons/ActionBarFrame.md) (2), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="fn-movetosupplysatchel"></a>
### MoveToSupplySatchel

`Item.MoveToSupplySatchel()`

*Docs flags:* Deprecated, Incomplete

*Client binary trace:* sends `ClientItemMoveToSupplySatchel` (0x12A).

*Used by shipped addons:* 1 call site in 1 addon: [SupplySatchel](../addons/SupplySatchel.md) (1).

<a id="fn-getactivatespell"></a>
### GetActivateSpell

`Item.GetActivateSpell()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getname"></a>
### GetName

`Item.GetName()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getslotname"></a>
### GetSlotName

`Item.GetSlotName()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Character](../addons/Character.md) (2).

<a id="fn-iscommodity"></a>
### IsCommodity

`Item.IsCommodity()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1).

<a id="fn-getinventoryid"></a>
### GetInventoryId

`Item.GetInventoryId()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 8 call sites in 4 addons: [Costumes](../addons/Costumes.md) (3), [Inventory](../addons/Inventory.md) (3), [ContextMenuItem](../addons/ContextMenuItem.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="fn-geticon"></a>
### GetIcon

`Item.GetIcon()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getadditiveinfo"></a>
### GetAdditiveInfo

`Item.GetAdditiveInfo()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [CraftingGrid](../addons/CraftingGrid.md) (2).

<a id="fn-getcharges"></a>
### GetCharges

`Item.GetCharges()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-cantakefromsupplysatchel"></a>
### CanTakeFromSupplySatchel

`Item.CanTakeFromSupplySatchel()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [LootNotificationWindow](../addons/LootNotificationWindow.md) (1).

<a id="fn-getequippeditemforitemtype"></a>
### GetEquippedItemForItemType

`Item.GetEquippedItemForItemType()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 44 call sites in 34 addons: [Tradeskills](../addons/Tradeskills.md) (3), [ActionBarShortcut](../addons/ActionBarShortcut.md) (2), [CommDisplay](../addons/CommDisplay.md) (2), [Dialog](../addons/Dialog.md) (2), [Inventory](../addons/Inventory.md) (2), [LootNotificationWindow](../addons/LootNotificationWindow.md) (2), [MarketplaceListings](../addons/MarketplaceListings.md) (2), [ToolTips](../addons/ToolTips.md) (2), [WelcomeWindow](../addons/WelcomeWindow.md) (2), [BankViewer](../addons/BankViewer.md) (1), [BuildMap](../addons/BuildMap.md) (1), [Challenges](../addons/Challenges.md) (1) …and 22 more.

<a id="fn-getweaponspeed"></a>
### GetWeaponSpeed

`Item.GetWeaponSpeed()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getitempower"></a>
### GetItemPower

`Item.GetItemPower()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-takefromsupplysatchel"></a>
### TakeFromSupplySatchel

`Item.TakeFromSupplySatchel()`

*Docs flags:* Deprecated, Incomplete

*Client binary trace:* sends `ClientItemMoveFromSupplySatchel` (0x184).

*Used by shipped addons:* 1 call site in 1 addon: [SupplySatchel](../addons/SupplySatchel.md) (1).

<a id="fn-getweapondamagemax"></a>
### GetWeaponDamageMax

`Item.GetWeaponDamageMax()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmicrochipinfo"></a>
### GetMicrochipInfo

`Item.GetMicrochipInfo()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isdestroyonzone"></a>
### IsDestroyOnZone

`Item.IsDestroyOnZone()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-playequipsound"></a>
### PlayEquipSound

`Item.PlayEquipSound()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Inventory](../addons/Inventory.md) (2).

<a id="fn-isunique"></a>
### IsUnique

`Item.IsUnique()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmaxcharges"></a>
### GetMaxCharges

`Item.GetMaxCharges()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getavailabledyechannel"></a>
### GetAvailableDyeChannel

`Item.GetAvailableDyeChannel()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Costumes](../addons/Costumes.md) (2).

<a id="fn-isequippable"></a>
### IsEquippable

`Item.IsEquippable()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 18 call sites in 11 addons: [Contracts](../addons/Contracts.md) (5), [Challenges](../addons/Challenges.md) (2), [Inventory](../addons/Inventory.md) (2), [ToolTips](../addons/ToolTips.md) (2), [CommDisplay](../addons/CommDisplay.md) (1), [Dialog](../addons/Dialog.md) (1), [LootConfirm](../addons/LootConfirm.md) (1), [MasterCraftsman](../addons/MasterCraftsman.md) (1), [QuestLog](../addons/QuestLog.md) (1), [Runecrafting](../addons/Runecrafting.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="fn-getdurability"></a>
### GetDurability

`Item.GetDurability()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 4 call sites in 3 addons: [Character](../addons/Character.md) (2), [HUDAlerts](../addons/HUDAlerts.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="fn-getrepaircost"></a>
### GetRepairCost

`Item.GetRepairCost()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Vendor](../addons/Vendor.md) (1).

<a id="fn-getslot"></a>
### GetSlot

`Item.GetSlot()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 10 call sites in 5 addons: [Costumes](../addons/Costumes.md) (4), [Character](../addons/Character.md) (2), [ContextMenuItem](../addons/ContextMenuItem.md) (2), [ActionBarFrame](../addons/ActionBarFrame.md) (1), [CharacterCustomization](../addons/CharacterCustomization.md) (1).

<a id="fn-getglyphinfo"></a>
### GetGlyphInfo

`Item.GetGlyphInfo()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getprocspell"></a>
### GetProcSpell

`Item.GetProcSpell()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getproficiencyinfo"></a>
### GetProficiencyInfo

`Item.GetProficiencyInfo()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getequippedcount"></a>
### GetEquippedCount

`Item.GetEquippedCount()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getglobalcatalystinfo"></a>
### GetGlobalCatalystInfo

`Item.GetGlobalCatalystInfo()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [CraftingGrid](../addons/CraftingGrid.md) (1).

<a id="fn-hasrestockingfee"></a>
### HasRestockingFee

`Item.HasRestockingFee()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Vendor](../addons/Vendor.md) (1).

<a id="fn-getarmor"></a>
### GetArmor

`Item.GetArmor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmaxstackcount"></a>
### GetMaxStackCount

`Item.GetMaxStackCount()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getitemfamily"></a>
### GetItemFamily

`Item.GetItemFamily()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 8 call sites in 6 addons: [Costumes](../addons/Costumes.md) (2), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (2), [Character](../addons/Character.md) (1), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [PreGame/Microstore](../addons/PreGame-Microstore.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-getitemflavor"></a>
### GetItemFlavor

`Item.GetItemFlavor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [CraftingGrid](../addons/CraftingGrid.md) (2).

<a id="fn-getequipspell"></a>
### GetEquipSpell

`Item.GetEquipSpell()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getitemid"></a>
### GetItemId

`Item.GetItemId()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 41 call sites in 13 addons: [ActionBarFrame](../addons/ActionBarFrame.md) (9), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (7), [Costumes](../addons/Costumes.md) (5), [MarketplaceAuction](../addons/MarketplaceAuction.md) (4), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (3), [Crafting](../addons/Crafting.md) (2), [CraftingGrid](../addons/CraftingGrid.md) (2), [ResourceConversion](../addons/ResourceConversion.md) (2), [Runecrafting](../addons/Runecrafting.md) (2), [SupplySatchel](../addons/SupplySatchel.md) (2), [AccountInventory](../addons/AccountInventory.md) (1), [Vendor](../addons/Vendor.md) (1) …and 1 more.

<a id="fn-getrequiredfaction"></a>
### GetRequiredFaction

`Item.GetRequiredFaction()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getstackcount"></a>
### GetStackCount

`Item.GetStackCount()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 21 call sites in 13 addons: [ActionBarFrame](../addons/ActionBarFrame.md) (4), [MasterLoot](../addons/MasterLoot.md) (3), [ContextMenuItem](../addons/ContextMenuItem.md) (2), [GuildBank](../addons/GuildBank.md) (2), [Tradeskills](../addons/Tradeskills.md) (2), [Crafting](../addons/Crafting.md) (1), [Inventory](../addons/Inventory.md) (1), [Mail](../addons/Mail.md) (1), [MarketplaceAuction](../addons/MarketplaceAuction.md) (1), [NeedVsGreed](../addons/NeedVsGreed.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1), [Vendor](../addons/Vendor.md) (1) …and 1 more.

<a id="fn-isrunedata"></a>
### isRuneData

`Item.isRuneData()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getbankcount"></a>
### GetBankCount

`Item.GetBankCount()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getruneinfo"></a>
### GetRuneInfo

`Item.GetRuneInfo()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gettradeskillschematicid"></a>
### GetTradeskillSchematicId

`Item.GetTradeskillSchematicId()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-cancombineineldanforge"></a>
### CanCombineInEldanForge

`Item.CanCombineInEldanForge()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isateldanforge"></a>
### IsAtEldanForge

`Item.IsAtEldanForge()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-doessalvagerequirekey"></a>
### DoesSalvageRequireKey

`Item.DoesSalvageRequireKey()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmaxsupplysatchelstackcount"></a>
### GetMaxSupplySatchelStackCount

`Item.GetMaxSupplySatchelStackCount()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getunlocks"></a>
### GetUnlocks

`Item.GetUnlocks()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isaccounttradeable"></a>
### IsAccountTradeable

`Item.IsAccountTradeable()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getequippeditemforitemtype"></a>
### GetEquippedItemForItemType

`Item:GetEquippedItemForItemType()`

*Docs flags:* Incomplete

Returns a new item that is a copy of the equipped item at a type specified by itemData, or nil if null.

*Used by shipped addons:* 44 call sites in 34 addons: [Tradeskills](../addons/Tradeskills.md) (3), [ActionBarShortcut](../addons/ActionBarShortcut.md) (2), [CommDisplay](../addons/CommDisplay.md) (2), [Dialog](../addons/Dialog.md) (2), [Inventory](../addons/Inventory.md) (2), [LootNotificationWindow](../addons/LootNotificationWindow.md) (2), [MarketplaceListings](../addons/MarketplaceListings.md) (2), [ToolTips](../addons/ToolTips.md) (2), [WelcomeWindow](../addons/WelcomeWindow.md) (2), [BankViewer](../addons/BankViewer.md) (1), [BuildMap](../addons/BuildMap.md) (1), [Challenges](../addons/Challenges.md) (1) …and 22 more.

<a id="m-getproficiencyinfo"></a>
### GetProficiencyInfo

`Item:GetProficiencyInfo()`

*Docs flags:* Incomplete

Does a lua_newtable with id, has, and name specified by itemData, or nil if null.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getitemtype"></a>
### GetItemType

`Item:GetItemType()`

*Docs flags:* Incomplete

Does a lua_pushinteger of item2Type specified by itemData, or nil if null.

*Used by shipped addons:* 8 call sites in 7 addons: [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (2), [ContextMenuItem](../addons/ContextMenuItem.md) (1), [Housing](../addons/Housing.md) (1), [Inventory](../addons/Inventory.md) (1), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="m-getslot"></a>
### GetSlot

`Item:GetSlot()`

*Docs flags:* Incomplete

Does a lua_pushinteger of slotId specified by itemData, or nil if null.

*Used by shipped addons:* 10 call sites in 5 addons: [Costumes](../addons/Costumes.md) (4), [Character](../addons/Character.md) (2), [ContextMenuItem](../addons/ContextMenuItem.md) (2), [ActionBarFrame](../addons/ActionBarFrame.md) (1), [CharacterCustomization](../addons/CharacterCustomization.md) (1).

<a id="m-getslotname"></a>
### GetSlotName

`Item:GetSlotName()`

*Docs flags:* Incomplete

Does a lua_pushwstring of the slot name specified by itemData, or nil if null.

*Used by shipped addons:* 2 call sites in 1 addon: [Character](../addons/Character.md) (2).

<a id="m-getweaponpower"></a>
### GetWeaponPower

`Item:GetWeaponPower()`

*Docs flags:* Deprecated, Incomplete

Does a lua_pushnumber of weapon power specified by itemData, or 0.0f if null.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-canequip"></a>
### CanEquip

`Item:CanEquip(itemId)`

*Docs flags:* Incomplete

Does a lua_pushboolean if itemId can be equipped. uses as library

| Parameter | Type | Description |
|---|---|---|
| `itemId` | TItem2Id |  |

*Used by shipped addons:* 17 call sites in 10 addons: [Contracts](../addons/Contracts.md) (5), [Challenges](../addons/Challenges.md) (2), [Dialog](../addons/Dialog.md) (2), [ToolTips](../addons/ToolTips.md) (2), [CommDisplay](../addons/CommDisplay.md) (1), [Inventory](../addons/Inventory.md) (1), [LootConfirm](../addons/LootConfirm.md) (1), [MasterCraftsman](../addons/MasterCraftsman.md) (1), [QuestLog](../addons/QuestLog.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="m-getweaponspeed"></a>
### GetWeaponSpeed

`Item:GetWeaponSpeed()`

*Docs flags:* Deprecated, Incomplete

Does a lua_pushnumber of weapon speed specified by itemData, or 0.0f if null.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getitemflavor"></a>
### GetItemFlavor

`Item:GetItemFlavor()`

*Docs flags:* Incomplete

Does a lua_pushwstring of the localized tooltip specified by itemData, or nil if null.

*Used by shipped addons:* 2 call sites in 1 addon: [CraftingGrid](../addons/CraftingGrid.md) (2).

<a id="m-getitemquality"></a>
### GetItemQuality

`Item:GetItemQuality()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the item quality specified by itemData, or nil if null.

*Used by shipped addons:* 44 call sites in 23 addons: [Inventory](../addons/Inventory.md) (7), [MasterCraftsman](../addons/MasterCraftsman.md) (5), [Costumes](../addons/Costumes.md) (3), [Vendor](../addons/Vendor.md) (3), [BankViewer](../addons/BankViewer.md) (2), [CraftingGrid](../addons/CraftingGrid.md) (2), [Dialog](../addons/Dialog.md) (2), [GuildBank](../addons/GuildBank.md) (2), [LootNotificationWindow](../addons/LootNotificationWindow.md) (2), [MasterLoot](../addons/MasterLoot.md) (2), [RealmBankViewer](../addons/RealmBankViewer.md) (2), [ChatLog](../addons/ChatLog.md) (1) …and 11 more.

<a id="m-getrequiredlevel"></a>
### GetRequiredLevel

`Item:GetRequiredLevel()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the item level specified by itemData, or nil if null.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getpowerlevel"></a>
### GetPowerLevel

`Item:GetPowerLevel()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the item power level specified by itemData, or nil if null.

*Used by shipped addons:* 3 call sites in 3 addons: [Crafting](../addons/Crafting.md) (1), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [Runecrafting](../addons/Runecrafting.md) (1).

<a id="m-getrequiredclass"></a>
### GetRequiredClass

`Item:GetRequiredClass()`

*Docs flags:* Incomplete

Does a lua_newtable of the required classes specified by itemData, or nil if null.

*Used by shipped addons:* 1 call site in 1 addon: [Costumes](../addons/Costumes.md) (1).

<a id="m-getrequiredrace"></a>
### GetRequiredRace

`Item:GetRequiredRace()`

*Docs flags:* Incomplete

Does a lua_newtable of the required races specified by itemData, or nil if null.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getactivatespell"></a>
### GetActivateSpell

`Item:GetActivateSpell()`

*Docs flags:* Deprecated, Incomplete

Currently has no implementation

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getequipspell"></a>
### GetEquipSpell

`Item:GetEquipSpell()`

*Docs flags:* Deprecated, Incomplete

Currently has no implementation

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmaxcharges"></a>
### GetMaxCharges

`Item:GetMaxCharges()`

*Docs flags:* Incomplete

Does a lua_pushinteger of batteryChargeMax specified by itemData, or nil if null.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcharges"></a>
### GetCharges

`Item:GetCharges()`

*Docs flags:* Incomplete

Does a lua_pushinteger of GetBatteryCharge specified by itemData, or nil if null.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmaxstackcount"></a>
### GetMaxStackCount

`Item:GetMaxStackCount()`

*Docs flags:* Incomplete

Does a lua_pushinteger of maxStackCount specified by itemData, or nil if null.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getstackcount"></a>
### GetStackCount

`Item:GetStackCount(itemInstance)`

*Docs flags:* Incomplete

Does a lua_pushinteger of GetStackCount specified by itemData, or nil if null.

| Parameter | Type | Description |
|---|---|---|
| `itemInstance` | LuaItemInstance |  |

*Used by shipped addons:* 21 call sites in 13 addons: [ActionBarFrame](../addons/ActionBarFrame.md) (4), [MasterLoot](../addons/MasterLoot.md) (3), [ContextMenuItem](../addons/ContextMenuItem.md) (2), [GuildBank](../addons/GuildBank.md) (2), [Tradeskills](../addons/Tradeskills.md) (2), [Crafting](../addons/Crafting.md) (1), [Inventory](../addons/Inventory.md) (1), [Mail](../addons/Mail.md) (1), [MarketplaceAuction](../addons/MarketplaceAuction.md) (1), [NeedVsGreed](../addons/NeedVsGreed.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1), [Vendor](../addons/Vendor.md) (1) …and 1 more.

<a id="m-getsellprice"></a>
### GetSellPrice

`Item:GetSellPrice()`

*Docs flags:* Incomplete

Returns the success of a new LuaGameTypes_Money with SellToVendorPrice specified by itemData, or nil if null.

*Used by shipped addons:* 10 call sites in 3 addons: [Vendor](../addons/Vendor.md) (5), [MarketplaceAuction](../addons/MarketplaceAuction.md) (3), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (2).

<a id="m-getbuyprice"></a>
### GetBuyPrice

`Item:GetBuyPrice()`

*Docs flags:* Incomplete

Returns the success of a new LuaGameTypes_Money with BuyFromVendorPrice specified by itemData, or nil if null.

*Used by shipped addons:* 5 call sites in 2 addons: [CraftingGrid](../addons/CraftingGrid.md) (3), [Vendor](../addons/Vendor.md) (2).

<a id="m-geticon"></a>
### GetIcon

`Item:GetIcon()`

*Docs flags:* Incomplete

Does a lua_pushwstring of buttonIcon specified by itemData, or empty string if null.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getname"></a>
### GetName

`Item:GetName()`

*Docs flags:* Incomplete

Does a lua_pushwstring of the localized string id name specified by itemData, or empty string if null.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isunique"></a>
### IsUnique

`Item:IsUnique()`

*Docs flags:* Incomplete

Does a lua_pushboolean of the item bind flag specified by itemData, or nil if null.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getgivenquest"></a>
### GetGivenQuest

`Item:GetGivenQuest()`

*Docs flags:* Incomplete

Does a LuaGameTypes_Quest::New of the quest specified by itemData, or nil if null.

*Used by shipped addons:* 1 call site in 1 addon: [LootNotificationWindow](../addons/LootNotificationWindow.md) (1).

<a id="m-isdata"></a>
### isData

`Item:isData()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [Util](../addons/Util.md) (2), [Crafting](../addons/Crafting.md) (1).

<a id="m-isinstance"></a>
### isInstance

`Item:isInstance()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [Util](../addons/Util.md) (2), [MarketplaceAuction](../addons/MarketplaceAuction.md) (1).

<a id="m-getbackpackcount"></a>
### GetBackpackCount

`Item:GetBackpackCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* 7 call sites in 4 addons: [Vendor](../addons/Vendor.md) (4), [BuildMap](../addons/BuildMap.md) (1), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [Tradeskills](../addons/Tradeskills.md) (1).

<a id="m-getequippedcount"></a>
### GetEquippedCount

`Item:GetEquippedCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getitemtypename"></a>
### GetItemTypeName

`Item:GetItemTypeName()`

*Docs flags:* Incomplete

*Used by shipped addons:* 8 call sites in 6 addons: [CombatLog](../addons/CombatLog.md) (2), [ToolTips](../addons/ToolTips.md) (2), [Inventory](../addons/Inventory.md) (1), [LootConfirm](../addons/LootConfirm.md) (1), [MasterCraftsman](../addons/MasterCraftsman.md) (1), [Runecrafting](../addons/Runecrafting.md) (1).

<a id="m-getitemfamily"></a>
### GetItemFamily

`Item:GetItemFamily()`

*Docs flags:* Incomplete

*Used by shipped addons:* 8 call sites in 6 addons: [Costumes](../addons/Costumes.md) (2), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (2), [Character](../addons/Character.md) (1), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [PreGame/Microstore](../addons/PreGame-Microstore.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="m-getitemfamilyname"></a>
### GetItemFamilyName

`Item:GetItemFamilyName()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getitemcategory"></a>
### GetItemCategory

`Item:GetItemCategory()`

*Docs flags:* Incomplete

*Used by shipped addons:* 8 call sites in 5 addons: [Costumes](../addons/Costumes.md) (3), [ActionBarFrame](../addons/ActionBarFrame.md) (2), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="m-getitemcategoryname"></a>
### GetItemCategoryName

`Item:GetItemCategoryName()`

*Docs flags:* Incomplete

*Used by shipped addons:* 12 call sites in 5 addons: [Dialog](../addons/Dialog.md) (4), [BankViewer](../addons/BankViewer.md) (2), [Inventory](../addons/Inventory.md) (2), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (2), [RealmBankViewer](../addons/RealmBankViewer.md) (2).

<a id="m-getweapondamagemin"></a>
### GetWeaponDamageMin

`Item:GetWeaponDamageMin()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getweapondamagemax"></a>
### GetWeaponDamageMax

`Item:GetWeaponDamageMax()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-cansalvage"></a>
### CanSalvage

`Item:CanSalvage()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Inventory](../addons/Inventory.md) (3).

<a id="m-getprocspell"></a>
### GetProcSpell

`Item:GetProcSpell()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getitemid"></a>
### GetItemId

`Item:GetItemId()`

*Docs flags:* Incomplete

*Used by shipped addons:* 41 call sites in 13 addons: [ActionBarFrame](../addons/ActionBarFrame.md) (9), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (7), [Costumes](../addons/Costumes.md) (5), [MarketplaceAuction](../addons/MarketplaceAuction.md) (4), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (3), [Crafting](../addons/Crafting.md) (2), [CraftingGrid](../addons/CraftingGrid.md) (2), [ResourceConversion](../addons/ResourceConversion.md) (2), [Runecrafting](../addons/Runecrafting.md) (2), [SupplySatchel](../addons/SupplySatchel.md) (2), [AccountInventory](../addons/AccountInventory.md) (1), [Vendor](../addons/Vendor.md) (1) …and 1 more.

<a id="m-getinventoryid"></a>
### GetInventoryId

`Item:GetInventoryId()`

*Docs flags:* Incomplete

*Used by shipped addons:* 8 call sites in 4 addons: [Costumes](../addons/Costumes.md) (3), [Inventory](../addons/Inventory.md) (3), [ContextMenuItem](../addons/ContextMenuItem.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="m-getitempower"></a>
### GetItemPower

`Item:GetItemPower()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getarmor"></a>
### GetArmor

`Item:GetArmor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmicrochipinfo"></a>
### GetMicrochipInfo

`Item:GetMicrochipInfo()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-canautosalvage"></a>
### CanAutoSalvage

`Item:CanAutoSalvage()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Inventory](../addons/Inventory.md) (2).

<a id="m-canmovetosupplysatchel"></a>
### CanMoveToSupplySatchel

`Item:CanMoveToSupplySatchel()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [SupplySatchel](../addons/SupplySatchel.md) (2).

<a id="m-movetosupplysatchel"></a>
### MoveToSupplySatchel

`Item:MoveToSupplySatchel()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientItemMoveToSupplySatchel` (0x12A).

*Used by shipped addons:* 1 call site in 1 addon: [SupplySatchel](../addons/SupplySatchel.md) (1).

<a id="m-cantakefromsupplysatchel"></a>
### CanTakeFromSupplySatchel

`Item:CanTakeFromSupplySatchel()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [LootNotificationWindow](../addons/LootNotificationWindow.md) (1).

<a id="m-takefromsupplysatchel"></a>
### TakeFromSupplySatchel

`Item:TakeFromSupplySatchel()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientItemMoveFromSupplySatchel` (0x184).

*Used by shipped addons:* 1 call site in 1 addon: [SupplySatchel](../addons/SupplySatchel.md) (1).

<a id="m-getadditiveinfo"></a>
### GetAdditiveInfo

`Item:GetAdditiveInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [CraftingGrid](../addons/CraftingGrid.md) (2).

<a id="m-getbagslots"></a>
### GetBagSlots

`Item:GetBagSlots()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [BankViewer](../addons/BankViewer.md) (2), [Inventory](../addons/Inventory.md) (1).

<a id="m-getmaxdurability"></a>
### GetMaxDurability

`Item:GetMaxDurability()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [HUDAlerts](../addons/HUDAlerts.md) (2), [Character](../addons/Character.md) (1).

<a id="m-getdurability"></a>
### GetDurability

`Item:GetDurability()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 3 addons: [Character](../addons/Character.md) (2), [HUDAlerts](../addons/HUDAlerts.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="m-getrepaircost"></a>
### GetRepairCost

`Item:GetRepairCost()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Vendor](../addons/Vendor.md) (1).

<a id="m-getsetbonuses"></a>
### GetSetBonuses

`Item:GetSetBonuses()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [Runecrafting](../addons/Runecrafting.md) (2), [RuneSets](../addons/RuneSets.md) (1).

<a id="m-getemptysockets"></a>
### GetEmptySockets

`Item:GetEmptySockets()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gethousingdecorinfoid"></a>
### GetHousingDecorInfoId

`Item:GetHousingDecorInfoId()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ContextMenuItem](../addons/ContextMenuItem.md) (1).

<a id="m-isequippable"></a>
### IsEquippable

`Item:IsEquippable()`

*Docs flags:* Incomplete

*Used by shipped addons:* 18 call sites in 11 addons: [Contracts](../addons/Contracts.md) (5), [Challenges](../addons/Challenges.md) (2), [Inventory](../addons/Inventory.md) (2), [ToolTips](../addons/ToolTips.md) (2), [CommDisplay](../addons/CommDisplay.md) (1), [Dialog](../addons/Dialog.md) (1), [LootConfirm](../addons/LootConfirm.md) (1), [MasterCraftsman](../addons/MasterCraftsman.md) (1), [QuestLog](../addons/QuestLog.md) (1), [Runecrafting](../addons/Runecrafting.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="m-iscommodity"></a>
### IsCommodity

`Item:IsCommodity()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1).

<a id="m-isauctionable"></a>
### IsAuctionable

`Item:IsAuctionable()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [MarketplaceAuction](../addons/MarketplaceAuction.md) (3).

<a id="m-getdurationtotal"></a>
### GetDurationTotal

`Item:GetDurationTotal()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdurationremaining"></a>
### GetDurationRemaining

`Item:GetDurationRemaining()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isdestroyonlogout"></a>
### IsDestroyOnLogout

`Item:IsDestroyOnLogout()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isdestroyonzone"></a>
### IsDestroyOnZone

`Item:IsDestroyOnZone()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isglyphdata"></a>
### isGlyphData

`Item:isGlyphData()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-ismoddabledata"></a>
### isModdableData

`Item:isModdableData()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getsigils"></a>
### GetSigils

`Item:GetSigils()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdetailedinfo"></a>
### GetDetailedInfo

`Item:GetDetailedInfo(itemCompare, arFlags) → Table`

*Docs flags:* Incomplete

Returns a table of data for the given item. This information is generally used for building item tooltips.

| Parameter | Type | Description |
|---|---|---|
| `itemCompare` | Item | The item to compare with the primary item. |
| `arFlags` | Item.CodeEnumItemDetailedTooltip[] | If provided then the results are restricted to the identified groups of data. |

**Returns** *Table* — Detailed information of the provided items. If the information is not relevant for the item or does not match the flags that were passed in, it will not be part of the table that is returned.
  - `tPrimary` *Table* — Contains detailed info for the item that was passed in with the itemSource parameter.
  - `tCompare` *Table* — Contains detailed info for the item that was passed in with the itemCompare parameter.

*Remarks:* This function only returns information that is relevant for the item

*Used by shipped addons:* 6 call sites in 5 addons: [ToolTips](../addons/ToolTips.md) (2), [CraftingGrid](../addons/CraftingGrid.md) (1), [Runecrafting](../addons/Runecrafting.md) (1), [Util](../addons/Util.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="m-issoulbound"></a>
### IsSoulbound

`Item:IsSoulbound()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [Runecrafting](../addons/Runecrafting.md) (1).

<a id="m-getchatlinkstring"></a>
### GetChatLinkString

`Item:GetChatLinkString()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getglobalcatalystinfo"></a>
### GetGlobalCatalystInfo

`Item:GetGlobalCatalystInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [CraftingGrid](../addons/CraftingGrid.md) (1).

<a id="m-getglyphinfo"></a>
### GetGlyphInfo

`Item:GetGlyphInfo()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-playequipsound"></a>
### PlayEquipSound

`Item:PlayEquipSound()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Inventory](../addons/Inventory.md) (2).

<a id="m-getavailabledyechannel"></a>
### GetAvailableDyeChannel

`Item:GetAvailableDyeChannel()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Costumes](../addons/Costumes.md) (2).

<a id="m-getglyphbonus"></a>
### GetGlyphBonus

`Item:GetGlyphBonus()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getreturntimeremaining"></a>
### GetReturnTimeRemaining

`Item:GetReturnTimeRemaining()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-hasrestockingfee"></a>
### HasRestockingFee

`Item:HasRestockingFee()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Vendor](../addons/Vendor.md) (1).

<a id="m-candelete"></a>
### CanDelete

`Item:CanDelete()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Inventory](../addons/Inventory.md) (1).

<a id="m-getrequiredfaction"></a>
### GetRequiredFaction

`Item:GetRequiredFaction()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`Item:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`Item:__gc()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettradeskillschematicid"></a>
### GetTradeskillSchematicId

`Item:GetTradeskillSchematicId()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isrunedata"></a>
### isRuneData

`Item:isRuneData()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getruneslots"></a>
### GetRuneSlots

`Item:GetRuneSlots()`

*Docs flags:* Incomplete

*Used by shipped addons:* 8 call sites in 3 addons: [Runecrafting](../addons/Runecrafting.md) (5), [ToolTips](../addons/ToolTips.md) (2), [ContextMenuItem](../addons/ContextMenuItem.md) (1).

<a id="m-getruneinfo"></a>
### GetRuneInfo

`Item:GetRuneInfo()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbankcount"></a>
### GetBankCount

`Item:GetBankCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcostumeunlockinfo"></a>
### GetCostumeUnlockInfo

`Item:GetCostumeUnlockInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 11 call sites in 3 addons: [Costumes](../addons/Costumes.md) (9), [ContextMenuItem](../addons/ContextMenuItem.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="m-geteffectivelevel"></a>
### GetEffectiveLevel

`Item:GetEffectiveLevel()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isalwaystradeable"></a>
### IsAlwaysTradeable

`Item:IsAlwaysTradeable()`

*Docs flags:* Incomplete

*Used by shipped addons:* 9 call sites in 4 addons: [Mail](../addons/Mail.md) (5), [ToolTips](../addons/ToolTips.md) (2), [GuildBank](../addons/GuildBank.md) (1), [Trading](../addons/Trading.md) (1).

<a id="m-istradeableto"></a>
### IsTradeableTo

`Item:IsTradeableTo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Trading](../addons/Trading.md) (1).

<a id="m-codeenumitem2family"></a>
### CodeEnumItem2Family

`Item:CodeEnumItem2Family()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isdeprecated"></a>
### IsDeprecated

`Item:IsDeprecated()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Costumes](../addons/Costumes.md) (2).

<a id="m-issalvagedlootsoulbound"></a>
### IsSalvagedLootSoulbound

`Item:IsSalvagedLootSoulbound()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [ToolTips](../addons/ToolTips.md) (2).

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for Item or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`DoesSalvageRequireKey`](#fn-doessalvagerequirekey), [`GetMaxSupplySatchelStackCount`](#fn-getmaxsupplysatchelstackcount), [`GetUnlocks`](#fn-getunlocks), [`IsAccountTradeable`](#fn-isaccounttradeable)

## Enumerations

- **Item.CodeEnumItemType**: `ArmorArcaneChest`, `ArmorArcaneLegs`, `ArmorArcaneHead`, `ArmorArcaneShoulder`, `ArmorArcaneFeet`, `ArmorArcaneHands`, `ArmorArcaneBuckle`, `ArmorReflexChest`, `ArmorReflexLegs`, `ArmorReflexHead`, `ArmorReflexShoulder`, `ArmorReflexFeet`, `ArmorReflexHands`, `ArmorReflexBuckle`, `ArmorFocalChest`, `ArmorFocalLegs`, `ArmorFocalHead`, `ArmorFocalShoulder`, `ArmorFocalFeet`, `ArmorFocalHands`, `ArmorFocalBuckle`, `ArmorBattleChest`, `ArmorBattleLegs`, `ArmorBattleHead`, `ArmorBattleShoulder`, `ArmorBattleFeet`, `ArmorBattleHands`, `ArmorBattleBuckle`, `ArmorJewelryRing`, `ArmorJewelryFace`, `ArmorJewelryNeck`, `ArmorJewelryTrinket`, `ArmorMiscChest`, `ArmorMiscLegs`, `ArmorMiscHead`, `ArmorMiscShoulder`, `ArmorMiscFeet`, `ArmorMiscHands`, `ArmorMiscBuckle`, `ArmorMiscRing`, `ArmorMiscFace`, `ArmorMiscNeck`, `ArmorMiscTrinket`, `WeaponMHAxe`, `WeaponMHPistols`, `WeaponMHEnergy`, `WeaponMHCrook`, `WeaponMHFist`, `WeaponMHPlasmaGun`, `WeaponMHStave`, `WeaponMHSword`, `WeaponMHMace`, `WeaponOHShadowCrystal`, `WeaponOHBatteryPack`, `WeaponOHInstrument`, `WeaponOHBook`, `WeaponOHMindGem`, `WeaponOHWrench`, `WeaponOHSword`, `WeaponOHShotgun`, `WeaponOHRelic`, `BodySkin`, `BodyFace`, `BodyEye`, `BodyEar`, `BodyHair`, `BodyTatoo`, `BodyTail`, `BodyHand`, `BodyUnderwear`, `BodyFacialHair`, `Bag`, `Spellbook`, `ItemFood`, `ItemPotion`, `Spell`, `QuestItem`, `WeaponMHScythe`, `Spell_Temporary`, `WeaponOHMagicthingy`, `ItemBandage`, `BrokenWeapon`, `BrokenRanged`, `BrokenMagic`, `Seeds`, `CookingStaple`, `CookingMeat`, `CookingHerb`, `CookingVeggie`, `CookingSeasoning`, `MiningMineral`, `WildGrowth`, `HarvestingPlant`, `RelicAndLore`, `Power`, `MineralComponent`, `WildComponent`, `PowerComponent`, `RelicComponent`, `ArmsmasterSchematic`, `TechsmithSchematic`, `WeaponchanterSchematic`, `ArcaneWeaverSchematic`, `ApothecarySchematic`, `TinkererSchematic`, `CookingSchematic`, `ArtisanSchematic`, `AssayConsumable`, `RefiningConsumable`, `ClubSoldiers`, `DiamondMerchants`, `SpadeCraftspeople`, `HeartArtists`, `StarPoliticans`, `OmniWild`, `OmniMining`, `OmniRelics`, `OmniPower`, `AssayMinigame`, `RefiningMinigame`, `HousingAddon`, `ArmorEnchantment`, `WeaponEnchantment`, `TempBag`, `TaxiRoute`, `TempMount`, `RepItem`, `WeaponMHShockPaddles`, `WeaponMHClawsAttached`, `MountRight`, `HoverboardFront`, `HoverboardBack`, `HoverboardSides`, `HoverboardBottom`, `MountFront`, `MountBack`, `MountLeft`
- **Item.CodeEnumItemQuality**: `Average`, `Good`, `Excellent`, `Superb`, `Legendary`, `Inferior`, `Artifact`
- **Item.CodeEnumItemUpdateReason**: `StackSplit`, `ConsumeCharge`, `SpellReagent`, `Transform`, `Cheat`, `Salvage`, `Extract`, `Vendor`, `Quest`, `SpellEffect`, `Script`, `PathReward`, `ResourceConversion`, `Auction`, `MaterialBagConversion`, `Loot`, `Buyback`, `Crafting`, `NewCharacter`, `PublicEvent`, `Mail`, `PlayerRequested`, `GuildBank`, `Trade`, `HousingCrate`, `None`, `GM`, `Expired`, `Gadget`, `AltSpell`, `Challenge`, `SettlerImprovementConsumeResource`, `HousingContribution`, `HousingUpkeep`, `TradeskillAdditiveCost`, `TradeskillGlyph`, `UniqueCleanup`, `PathExplorerReward`, `CharacterRecustomization`, `LootForge`, `RewardTrack`, `MatchingReward`, `DyeCostume`, `PublicEventObjective`, `ItemDeprecation`, `MTXChest`
- **Item.CodeEnumMicrochipType**: `PowerSource`, `Stat`, `PowerUp`, `Special`, `Set`, `Omni`, `Resistor`, `Inductor`, `Capacitor`
- **Item.CodeEnumSigilType**: `Air`, `Fire`, `Water`, `Earth`, `Logic`, `Life`, `Fusion`, `Omni`
- **Item.CodeEnumItemDetailedTooltip**: `Basic`, `Spells`, `Economics`, `Sigils`, `Imbuements`, `Stats`, `Restrictions`, `Specifics`, `Runes`
- **Item.CodeEnumLootItemType**: `StaticItem`, `AltTable`, `Cash`, `Spell`, `CurrencyExchange`, `VirtualItem`, `AdventureSpell`, `AccountItem`, `AccountCurrency`
- **Item.CodeEnumRuneType**: `Air`, `Fire`, `Water`, `Earth`, `Logic`, `Life`, `Fusion`, `Omni`
- **Item.CodeEnumItem2Category**: `Weapon_Sword2H`, `Weapon_Paddles`, `Weapon_Pistols1H`, `Weapon_Psyblade`, `Weapon_Claws`, `Weapon_HeavyGun`, `FireRune`, `WaterRune`, `EarthRune`, `AirRune`, `LifeRune`, `LogicRune`, `FusionRune`, `PowerCore`
- **Item.CodeEnumItem2Family**: `Armor`, `Weapon`, `Container`, `Key`, `Furniture`, `Mount`, `Body`, `General`, `BrokenItem`, `Ornamental`, `Consumable`, `ChargedItem`, `Reagent`, `Schematic`, `HousingInterior`, `HousingExterior`, `HousingPlug`, `Special`, `Quest`, `Item`, `Costume`, `Crafting`, `Tool`, `Rune`
