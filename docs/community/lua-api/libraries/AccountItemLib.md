# AccountItemLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 49 | 0 | 0 | 6 | 205 | 40 |

## Functions

[GetPendingAccountSingleItems](#fn-getpendingaccountsingleitems) · [GetPendingAccountItemGroups](#fn-getpendingaccountitemgroups) · [GetAccountItems](#fn-getaccountitems) · [GetAccountEntitlements](#fn-getaccountentitlements) · [GetCharacterEntitlements](#fn-getcharacterentitlements) · [ClaimPendingSingleItem](#fn-claimpendingsingleitem) · [ClaimPendingItemGroup](#fn-claimpendingitemgroup) · [ReturnPendingSingleItem](#fn-returnpendingsingleitem) · [ReturnPendingItemGroup](#fn-returnpendingitemgroup) · [TakeAccountItem](#fn-takeaccountitem) · [GiftPendingItemToCharacter](#fn-giftpendingitemtocharacter) · [GiftPendingItemGroupToCharacter](#fn-giftpendingitemgrouptocharacter) · [GiftPendingItemToAccount](#fn-giftpendingitemtoaccount) · [GiftPendingItemGroupToAccount](#fn-giftpendingitemgrouptoaccount) · [RedeemCoupon](#fn-redeemcoupon) · [GetInstantEventCount](#fn-getinstanteventcount) · [GetAccountCurrency](#fn-getaccountcurrency) · [GetEntitlementCount](#fn-getentitlementcount) · [GetAccountEntitlement](#fn-getaccountentitlement) · [GetCharacterEntitlement](#fn-getcharacterentitlement) · [GetMaxEntitlementCount](#fn-getmaxentitlementcount) · [GetLoginDays](#fn-getlogindays) · [GetDailyLoginRewardsAvailable](#fn-getdailyloginrewardsavailable) · [GetDailyLoginRewards](#fn-getdailyloginrewards) · [RequestDailyLoginRewards](#fn-requestdailyloginrewards) · [MarkAllInventoryItemsAsSeen](#fn-markallinventoryitemsasseen) · [MarkAllPendingItemsAsSeen](#fn-markallpendingitemsasseen) · [GetAlternativeCurrency](#fn-getalternativecurrency) · [GetCharacterNames](#fn-getcharacternames) · [GetEntitlementInfo](#fn-getentitlementinfo) · [GetExternalCurrency](#fn-getexternalcurrency) · [GetPlayerRewardProperties](#fn-getplayerrewardproperties) · [GetPlayerRewardProperty](#fn-getplayerrewardproperty) · [GetPlayerRewardPropertyValue](#fn-getplayerrewardpropertyvalue) · [GetPremiumCurrency](#fn-getpremiumcurrency) · [GetPremiumLockboxKeyInfo](#fn-getpremiumlockboxkeyinfo) · [GetPremiumSystem](#fn-getpremiumsystem) · [GetPremiumTier](#fn-getpremiumtier) · [GetPremiumTierMax](#fn-getpremiumtiermax) · [GetRewardPropertyName](#fn-getrewardpropertyname) · [GetStaticRewardPropertiesForTier](#fn-getstaticrewardpropertiesfortier) · [GetStaticRewardPropertyForTier](#fn-getstaticrewardpropertyfortier) · [GetStaticRewardPropertyValueForTier](#fn-getstaticrewardpropertyvaluefortier) · [GetTrustedIPList](#fn-gettrustediplist) · [IsRedeemCREDDInProgress](#fn-isredeemcreddinprogress) · [RedeemCREDD](#fn-redeemcredd) · [RequestPremiumLockboxKey](#fn-requestpremiumlockboxkey) · [RequestTrustedIPList](#fn-requesttrustediplist) · [RevokeTrustedIP](#fn-revoketrustedip)

## Related global events

The client documents most events in a single global namespace. These are associated with AccountItemLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [AccountCREDDRedeemed](../events/A.md#ev-accountcreddredeemed) |  | unknown |  |
| [AccountCurrencyChanged](../events/A.md#ev-accountcurrencychanged) |  | unknown |  |
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | Fires when a change is made to the current account's entitlements. | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement … |
| [AccountInventoryUpdate](../events/A.md#ev-accountinventoryupdate) | Fires when the Account Inventory for the current account has changed. | unknown |  |
| [AccountInventoryWindowShow](../events/A.md#ev-accountinventorywindowshow) |  | client-internal |  |
| [AccountItemUpdate](../events/A.md#ev-accountitemupdate) | *(not in the client docs)* | traced (direct) | ServerAccountItemInProgressUpdate, ServerAccountItems, ServerAccountItemAdd … |
| [AccountOperationResults](../events/A.md#ev-accountoperationresults) |  | traced (direct) | ServerAccountOperationResult |
| [AccountPendingItemTook](../events/A.md#ev-accountpendingitemtook) |  | unknown |  |
| [AccountPendingItemsClaimed](../events/A.md#ev-accountpendingitemsclaimed) |  | unknown |  |
| [AccountPendingItemsGifted](../events/A.md#ev-accountpendingitemsgifted) |  | unknown |  |
| [AccountPendingItemsReturned](../events/A.md#ev-accountpendingitemsreturned) |  | unknown |  |
| [AccountPendingItemsUpdate](../events/A.md#ev-accountpendingitemsupdate) | Fires when items are added or removed from the pending list for the player's account inventory. | traced (direct) | ServerPendingAccountItemAdd, ServerPendingAccountItemsAdd, ServerPendingAccountItemGroupRemove |
| [AccountPrivilegeRestrictionUpdate](../events/A.md#ev-accountprivilegerestrictionupdate) |  | traced (direct) | ServerAccountPrivilegeRestrictionUpdate |
| [AccountSupportTicketResult](../events/A.md#ev-accountsupportticketresult) | Informs the player if the ticket that they submitted successfully made it to the server or not. | traced (direct) | ServerSupportTicketResult |
| [CREDDRedeemResult](../events/C.md#ev-creddredeemresult) |  | traced (direct) | ServerCreddRedeemResult |
| [CharacterEntitlementUpdate](../events/C.md#ev-characterentitlementupdate) |  | traced (indirect) | ServerEntitlement, ServerPlayerCreate |
| [ChatAccountTellFailed](../events/C.md#ev-chataccounttellfailed) | Fires whenever the player tries to send an account whisper to an invalid player. | client-internal |  |
| [CloseAllOpenAccountWindows](../events/C.md#ev-closeallopenaccountwindows) | *(not in the client docs)* | addon (Lua generic event) |  |
| [EventGeneric_ConfirmRemoveAccountFriend](../events/E.md#ev-eventgeneric-confirmremoveaccountfriend) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Event_EngageAccountWhisper](../events/E.md#ev-event-engageaccountwhisper) | *(not in the client docs)* | addon (Lua generic event) |  |
| [FriendshipAccountCharacterLevelUpdate](../events/F.md#ev-friendshipaccountcharacterlevelupdate) | Fires whenever an account friend's character gains a level. | traced (direct) | ServerFriendshipAccountCharacterLevelUpdate |
| [FriendshipAccountDataUpdate](../events/F.md#ev-friendshipaccountdataupdate) | Fires whenever an account friend's nickname, presence, public note, or online/offline status changes. | traced (direct) | ServerFriendshipAccountUpdate, ServerFriendshipAccountRemovedCharacter, ServerFriendshipAccountDisplayNameUpdate … |
| [FriendshipAccountFriendRemoved](../events/F.md#ev-friendshipaccountfriendremoved) | Fires whenever one person on either side of an account friendship removes the other as an account friend. | traced (direct) | ServerFriendshipAccountRemoved |
| [FriendshipAccountFriendsRecieved](../events/F.md#ev-friendshipaccountfriendsrecieved) | Fires whenever a player accepts an account friend invite that was sent to them, when another player accepts an account friend invite that t… | client-internal |  |
| [FriendshipAccountInviteRemoved](../events/F.md#ev-friendshipaccountinviteremoved) | Fires whenever the player declines an account friend invite from another player. | traced (direct) | ServerFriendshipAccountInviteRemove |
| [FriendshipAccountInvitesRecieved](../events/F.md#ev-friendshipaccountinvitesrecieved) | Fired whenever the player receives an account friend invite from another player or when the player logs in. | client-internal |  |
| [FriendshipAccountPersonalStatusUpdate](../events/F.md#ev-friendshipaccountpersonalstatusupdate) | Fires if an account friend logs on or off, updates their presence, or updates their public note. | traced (direct) | ServerFriendshipIgnoreStrangersState, ServerFriendshipAccountDisplayNameUpdate, ServerFriendshipAccountPersonalStatus … |
| [GenericEvent_ServiceTokenPrompt](../events/G.md#ev-genericevent-servicetokenprompt) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_ToggleAccountInventory](../events/G.md#ev-genericevent-toggleaccountinventory) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ServiceTokenCastResult](../events/S.md#ev-servicetokencastresult) |  | unknown |  |
| [ServiceTokenClosed_CharacterCustomization](../events/S.md#ev-servicetokenclosed-charactercustomization) | *(not in the client docs)* | unknown |  |
| [ServiceTokenClosed_Community](../events/S.md#ev-servicetokenclosed-community) | *(not in the client docs)* | unknown |  |
| [ServiceTokenClosed_Costumes](../events/S.md#ev-servicetokenclosed-costumes) | *(not in the client docs)* | unknown |  |
| [ServiceTokenClosed_PlayerPath](../events/S.md#ev-servicetokenclosed-playerpath) | *(not in the client docs)* | unknown |  |
| [ServiceTokenClosed_RenameCommunity](../events/S.md#ev-servicetokenclosed-renamecommunity) | *(not in the client docs)* | unknown |  |
| [ServiceTokenClosed_RuneCrafting](../events/S.md#ev-servicetokenclosed-runecrafting) | *(not in the client docs)* | unknown |  |
| [SpellCastWithServiceToken](../events/S.md#ev-spellcastwithservicetoken) |  | traced (indirect) | ServerSpellCastResult |
| [ToggleAccountInventoryWindow](../events/T.md#ev-toggleaccountinventorywindow) |  | client-internal |  |
| [WakeHereServiceTokenCompleted](../events/W.md#ev-wakehereservicetokencompleted) |  | unknown |  |
| [WalletUpdate](../events/W.md#ev-walletupdate) | Fires whenever the wallet tied to a player's account updates. The wallet is used to purchase microtransaction items. | traced (direct) | ServerWalletUpdate |

## Function reference

<a id="fn-getpendingaccountsingleitems"></a>
### GetPendingAccountSingleItems

`AccountItemLib.GetPendingAccountSingleItems()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getpendingaccountitemgroups"></a>
### GetPendingAccountItemGroups

`AccountItemLib.GetPendingAccountItemGroups()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 4 addons: [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (2), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (2), [AccountInventory](../addons/AccountInventory.md) (1), [MarketplaceCREDD](../addons/MarketplaceCREDD.md) (1).

<a id="fn-getaccountitems"></a>
### GetAccountItems

`AccountItemLib.GetAccountItems()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (2), [AccountInventory](../addons/AccountInventory.md) (1).

<a id="fn-getaccountentitlements"></a>
### GetAccountEntitlements

`AccountItemLib.GetAccountEntitlements()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Character](../addons/Character.md) (1).

<a id="fn-getcharacterentitlements"></a>
### GetCharacterEntitlements

`AccountItemLib.GetCharacterEntitlements()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Character](../addons/Character.md) (1).

<a id="fn-claimpendingsingleitem"></a>
### ClaimPendingSingleItem

`AccountItemLib.ClaimPendingSingleItem()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-claimpendingitemgroup"></a>
### ClaimPendingItemGroup

`AccountItemLib.ClaimPendingItemGroup()`

*Docs flags:* Deprecated, Incomplete

*Client binary trace:* sends `ClientPendingAccountItemClaim` (0x233).

*Used by shipped addons:* 4 call sites in 2 addons: [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (3), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1).

<a id="fn-returnpendingsingleitem"></a>
### ReturnPendingSingleItem

`AccountItemLib.ReturnPendingSingleItem()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-returnpendingitemgroup"></a>
### ReturnPendingItemGroup

`AccountItemLib.ReturnPendingItemGroup()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-takeaccountitem"></a>
### TakeAccountItem

`AccountItemLib.TakeAccountItem()`

*Docs flags:* Deprecated, Incomplete

*Client binary trace:* sends `ClientAccountItemTake` (0x839).

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1).

<a id="fn-giftpendingitemtocharacter"></a>
### GiftPendingItemToCharacter

`AccountItemLib.GiftPendingItemToCharacter()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-giftpendingitemgrouptocharacter"></a>
### GiftPendingItemGroupToCharacter

`AccountItemLib.GiftPendingItemGroupToCharacter()`

*Docs flags:* Deprecated, Incomplete

*Client binary trace:* sends `ClientAccountItemGiftByIdentity` (0x3F2).

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1).

<a id="fn-giftpendingitemtoaccount"></a>
### GiftPendingItemToAccount

`AccountItemLib.GiftPendingItemToAccount()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-giftpendingitemgrouptoaccount"></a>
### GiftPendingItemGroupToAccount

`AccountItemLib.GiftPendingItemGroupToAccount()`

*Docs flags:* Deprecated, Incomplete

*Client binary trace:* sends `ClientAccountItemGiftToAccountFriend` (0x3F1).

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1).

<a id="fn-redeemcoupon"></a>
### RedeemCoupon

`AccountItemLib.RedeemCoupon()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getinstanteventcount"></a>
### GetInstantEventCount

`AccountItemLib.GetInstantEventCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getaccountcurrency"></a>
### GetAccountCurrency

`AccountItemLib.GetAccountCurrency()`

*Docs flags:* Incomplete

*Used by shipped addons:* 41 call sites in 21 addons: [PrimalMatrix](../addons/PrimalMatrix.md) (6), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (5), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (3), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (3), [Runecrafting](../addons/Runecrafting.md) (3), [Vendor](../addons/Vendor.md) (3), [ChatLog](../addons/ChatLog.md) (2), [InterfaceMenuList](../addons/InterfaceMenuList.md) (2), [ServiceTokenConfirmation](../addons/ServiceTokenConfirmation.md) (2), [CharacterCustomization](../addons/CharacterCustomization.md) (1), [Costumes](../addons/Costumes.md) (1), [Death](../addons/Death.md) (1) …and 9 more.

<a id="fn-getentitlementcount"></a>
### GetEntitlementCount

`AccountItemLib.GetEntitlementCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* 21 call sites in 13 addons: [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (4), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (3), [Costumes](../addons/Costumes.md) (2), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (2), [RealmBankViewer](../addons/RealmBankViewer.md) (2), [AccountInventory](../addons/AccountInventory.md) (1), [Challenges](../addons/Challenges.md) (1), [Character](../addons/Character.md) (1), [CraftingGrid](../addons/CraftingGrid.md) (1), [MarketplaceAuction](../addons/MarketplaceAuction.md) (1), [MarketplaceCREDD](../addons/MarketplaceCREDD.md) (1), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1) …and 1 more.

<a id="fn-getaccountentitlement"></a>
### GetAccountEntitlement

`AccountItemLib.GetAccountEntitlement()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1).

<a id="fn-getcharacterentitlement"></a>
### GetCharacterEntitlement

`AccountItemLib.GetCharacterEntitlement()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmaxentitlementcount"></a>
### GetMaxEntitlementCount

`AccountItemLib.GetMaxEntitlementCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 3 addons: [Costumes](../addons/Costumes.md) (1), [MarketplaceAuction](../addons/MarketplaceAuction.md) (1), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1).

<a id="fn-getlogindays"></a>
### GetLoginDays

`AccountItemLib.GetLoginDays()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="fn-getdailyloginrewardsavailable"></a>
### GetDailyLoginRewardsAvailable

`AccountItemLib.GetDailyLoginRewardsAvailable()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [WelcomeWindow](../addons/WelcomeWindow.md) (2).

<a id="fn-getdailyloginrewards"></a>
### GetDailyLoginRewards

`AccountItemLib.GetDailyLoginRewards()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [WelcomeWindow](../addons/WelcomeWindow.md) (2).

<a id="fn-requestdailyloginrewards"></a>
### RequestDailyLoginRewards

`AccountItemLib.RequestDailyLoginRewards()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientDailyLoginRewardsRequest` (0x78F).

*Used by shipped addons:* 1 call site in 1 addon: [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="fn-markallinventoryitemsasseen"></a>
### MarkAllInventoryItemsAsSeen

`AccountItemLib.MarkAllInventoryItemsAsSeen()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1).

<a id="fn-markallpendingitemsasseen"></a>
### MarkAllPendingItemsAsSeen

`AccountItemLib.MarkAllPendingItemsAsSeen()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1).

<a id="fn-getalternativecurrency"></a>
### GetAlternativeCurrency

`AccountItemLib.GetAlternativeCurrency()`

*Docs flags:* Undocumented

*Used by shipped addons:* 10 call sites in 3 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (5), [PreGame/Microstore](../addons/PreGame-Microstore.md) (3), [XPBar](../addons/XPBar.md) (2).

<a id="fn-getcharacternames"></a>
### GetCharacterNames

`AccountItemLib.GetCharacterNames()`

*Docs flags:* Undocumented

*Used by shipped addons:* 3 call sites in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (3).

<a id="fn-getentitlementinfo"></a>
### GetEntitlementInfo

`AccountItemLib.GetEntitlementInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 2 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1), [RealmBankViewer](../addons/RealmBankViewer.md) (1).

<a id="fn-getexternalcurrency"></a>
### GetExternalCurrency

`AccountItemLib.GetExternalCurrency()`

*Docs flags:* Undocumented

*Used by shipped addons:* 6 call sites in 2 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (5), [PreGame/Microstore](../addons/PreGame-Microstore.md) (1).

<a id="fn-getplayerrewardproperties"></a>
### GetPlayerRewardProperties

`AccountItemLib.GetPlayerRewardProperties()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getplayerrewardproperty"></a>
### GetPlayerRewardProperty

`AccountItemLib.GetPlayerRewardProperty()`

*Docs flags:* Undocumented

*Used by shipped addons:* 12 call sites in 7 addons: [MarketplaceAuction](../addons/MarketplaceAuction.md) (4), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (3), [Character](../addons/Character.md) (1), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [Mail](../addons/Mail.md) (1), [MarketplaceListings](../addons/MarketplaceListings.md) (1), [Trading](../addons/Trading.md) (1).

<a id="fn-getplayerrewardpropertyvalue"></a>
### GetPlayerRewardPropertyValue

`AccountItemLib.GetPlayerRewardPropertyValue()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getpremiumcurrency"></a>
### GetPremiumCurrency

`AccountItemLib.GetPremiumCurrency()`

*Docs flags:* Undocumented

*Used by shipped addons:* 19 call sites in 3 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (11), [ChatLog](../addons/ChatLog.md) (4), [PreGame/Microstore](../addons/PreGame-Microstore.md) (4).

<a id="fn-getpremiumlockboxkeyinfo"></a>
### GetPremiumLockboxKeyInfo

`AccountItemLib.GetPremiumLockboxKeyInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 1 addon: [WelcomeWindow](../addons/WelcomeWindow.md) (2).

<a id="fn-getpremiumsystem"></a>
### GetPremiumSystem

`AccountItemLib.GetPremiumSystem()`

*Docs flags:* Undocumented

*Used by shipped addons:* 19 call sites in 18 addons: [Mail](../addons/Mail.md) (2), [Challenges](../addons/Challenges.md) (1), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [Crafting](../addons/Crafting.md) (1), [CraftingGrid](../addons/CraftingGrid.md) (1), [GuildBank](../addons/GuildBank.md) (1), [GuildRegistration](../addons/GuildRegistration.md) (1), [Inventory](../addons/Inventory.md) (1), [MarketplaceAuction](../addons/MarketplaceAuction.md) (1), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [MatchMaker](../addons/MatchMaker.md) (1), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1) …and 6 more.

<a id="fn-getpremiumtier"></a>
### GetPremiumTier

`AccountItemLib.GetPremiumTier()`

*Docs flags:* Undocumented

*Used by shipped addons:* 11 call sites in 8 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (3), [WelcomeWindow](../addons/WelcomeWindow.md) (2), [Inventory](../addons/Inventory.md) (1), [MarketplaceAuction](../addons/MarketplaceAuction.md) (1), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1), [SupplySatchel](../addons/SupplySatchel.md) (1), [XPBar](../addons/XPBar.md) (1).

<a id="fn-getpremiumtiermax"></a>
### GetPremiumTierMax

`AccountItemLib.GetPremiumTierMax()`

*Docs flags:* Undocumented

*Used by shipped addons:* 5 call sites in 3 addons: [MarketplaceAuction](../addons/MarketplaceAuction.md) (2), [XPBar](../addons/XPBar.md) (2), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1).

<a id="fn-getrewardpropertyname"></a>
### GetRewardPropertyName

`AccountItemLib.GetRewardPropertyName()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 1 addon: [PrimalMatrix](../addons/PrimalMatrix.md) (2).

<a id="fn-getstaticrewardpropertiesfortier"></a>
### GetStaticRewardPropertiesForTier

`AccountItemLib.GetStaticRewardPropertiesForTier()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getstaticrewardpropertyfortier"></a>
### GetStaticRewardPropertyForTier

`AccountItemLib.GetStaticRewardPropertyForTier()`

*Docs flags:* Undocumented

*Used by shipped addons:* 11 call sites in 4 addons: [MarketplaceAuction](../addons/MarketplaceAuction.md) (4), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (4), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (2), [MarketplaceListings](../addons/MarketplaceListings.md) (1).

<a id="fn-getstaticrewardpropertyvaluefortier"></a>
### GetStaticRewardPropertyValueForTier

`AccountItemLib.GetStaticRewardPropertyValueForTier()`

*Docs flags:* Undocumented

*Used by shipped addons:* 3 call sites in 1 addon: [WelcomeWindow](../addons/WelcomeWindow.md) (3).

<a id="fn-gettrustediplist"></a>
### GetTrustedIPList

`AccountItemLib.GetTrustedIPList()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (1).

<a id="fn-isredeemcreddinprogress"></a>
### IsRedeemCREDDInProgress

`AccountItemLib.IsRedeemCREDDInProgress()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1).

<a id="fn-redeemcredd"></a>
### RedeemCREDD

`AccountItemLib.RedeemCREDD()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientCreddRedeem` (0x770).

*Used by shipped addons:* 2 call sites in 2 addons: [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (1), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1).

<a id="fn-requestpremiumlockboxkey"></a>
### RequestPremiumLockboxKey

`AccountItemLib.RequestPremiumLockboxKey()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientPremiumLockboxKeyRequest` (0x79E).

*Used by shipped addons:* 1 call site in 1 addon: [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="fn-requesttrustediplist"></a>
### RequestTrustedIPList

`AccountItemLib.RequestTrustedIPList()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (1).

<a id="fn-revoketrustedip"></a>
### RevokeTrustedIP

`AccountItemLib.RevokeTrustedIP()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 1 addon: [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (2).

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for AccountItemLib or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetAlternativeCurrency`](#fn-getalternativecurrency), [`GetCharacterNames`](#fn-getcharacternames), [`GetEntitlementInfo`](#fn-getentitlementinfo), [`GetExternalCurrency`](#fn-getexternalcurrency), [`GetPlayerRewardProperties`](#fn-getplayerrewardproperties), [`GetPlayerRewardProperty`](#fn-getplayerrewardproperty), [`GetPlayerRewardPropertyValue`](#fn-getplayerrewardpropertyvalue), [`GetPremiumCurrency`](#fn-getpremiumcurrency), [`GetPremiumLockboxKeyInfo`](#fn-getpremiumlockboxkeyinfo), [`GetPremiumSystem`](#fn-getpremiumsystem), [`GetPremiumTier`](#fn-getpremiumtier), [`GetPremiumTierMax`](#fn-getpremiumtiermax), [`GetRewardPropertyName`](#fn-getrewardpropertyname), [`GetStaticRewardPropertiesForTier`](#fn-getstaticrewardpropertiesfortier), [`GetStaticRewardPropertyForTier`](#fn-getstaticrewardpropertyfortier), [`GetStaticRewardPropertyValueForTier`](#fn-getstaticrewardpropertyvaluefortier), [`GetTrustedIPList`](#fn-gettrustediplist), [`IsRedeemCREDDInProgress`](#fn-isredeemcreddinprogress), [`RedeemCREDD`](#fn-redeemcredd), [`RequestPremiumLockboxKey`](#fn-requestpremiumlockboxkey), [`RequestTrustedIPList`](#fn-requesttrustediplist), [`RevokeTrustedIP`](#fn-revoketrustedip)

## Enumerations

- **AccountItemLib.CodeEnumAccountCurrency**: `None`, `CREDD`, `RealmTransfer`, `NameChange`, `Essence`, `MysticShiny`, `Omnibits`, `NCoins`, `Loyalty`, `ServiceToken`
- **AccountItemLib.CodeEnumAccountOperationResult**: `Ok`, `GenericFail`, `DBError`, `MTXError`, `InvalidOffer`, `InvalidPrice`, `NotEnoughCurrency`, `NeedTransaction`, `InvalidAccountItem`, `InvalidPendingItem`, `InvalidInventoryItem`, `NoConnection`, `NoCharacter`, `AlreadyClaimed`, `MaxEntitlementCount`, `NoRegift`, `NoGifting`, `InvalidFriend`, `InvalidCoupon`, `CannotReturn`, `Prereq`, `CREDDExchangeNotLoaded`, `NoCREDD`, `NoMatchingOrder`, `InvalidCREDDOrder`, `Cooldown`, `MissingEntitlement`, `AlreadyClaimedMultiRedeem`
- **AccountItemLib.CodeEnumAccountOperation**: `MTXPurchase`, `ClaimPending`, `ReturnPending`, `TakeItem`, `GiftItem`, `RedeemCoupon`, `GetCREDDExchangeInfo`, `SellCREDD`, `BuyCREDD`, `CancelCREDDOrder`, `ExpireCREDDOrder`, `SellCREDDComplete`, `BuyCREDDComplete`, `CREDDRedeem`, `RequestDailyLoginRewards`
- **AccountItemLib.CodeEnumEntitlement**: `BaseCharacterProgressionCaps`, `BaseCharacterSlots`, `BaseCurrencyCaps`, `EconomyParticipation`, `GuildsAccess`, `FullSocialParticipation`, `CREDDUsage`, `InGameCSAccess`, `CostumeSlots`, `Signature`, `Free`, `ExtraAuctions`, `ExtraCommodity`, `ExtraBankSlots`, `FullGuildsAccess`, `WakeHereCooldownReduction`, `TwoStepVerification`, `LoyaltyBonusCoordinateCraftingRadius`, `ExtraCommodityOrders`, `ExtraDecorSlots`, `AdditionalCostumeUnlocks`, `LoyaltyExtraCommodityOrders`, `LoyaltyExtraAuctions`, `LoyaltyChallengeBonus`, `LoyaltyRestXpBonus`
- **AccountItemLib.CodeEnumDailyLoginRewardType**: `AccountItem`
- **AccountItemLib.CodeEnumDailyLoginRewardTier**: `Normal`, `Milestone`
