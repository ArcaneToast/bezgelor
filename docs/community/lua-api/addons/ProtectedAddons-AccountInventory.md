# ProtectedAddons/AccountInventory

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Account inventory dialog hosted inside the store frame (ShowDialog "AccountInventory"). It lists account currencies, account-bound items and pending (escrow) item groups, including received gifts, and lets the player claim/bind, gift and redeem CREDD.

*Files:* `AccountInventory.lua`, `accountinventory.xml`, `toc.xml` · 1277 lines of Lua

## Server-driven state it needs

- AccountItemLib.GetAccountItems(): index, item or entitlement, cooldown, prereqId, canClaim
- AccountItemLib.GetPendingAccountItemGroups(): index, items[], canClaim, canGift, canReturn, giftReturnTimeRemaining (seconds), multiRedeem
- Account currencies (AccountItemLib.GetAccountCurrency for every CodeEnumAccountCurrency; CREDD, NameChange and RealmTransfer appear as list rows)
- Entitlements FraudCheck and TwoStepVerification; friends (FriendshipLib) for gifting
- Events: AccountPendingItemsUpdate, AccountInventoryUpdate, AccountCurrencyChanged, AccountOperationResults(eOperation, eResult), Character/AccountEntitlementUpdate, UpdateInventory

## Notable logic

- Refreshes on AccountPendingItemsUpdate, AccountInventoryUpdate and AccountCurrencyChanged. RefreshInventory is throttled by an Apollo timer (AccountInventory_RefreshInventory).
- Take/Bind button: for a pending group it calls AccountItemLib.ClaimPendingItemGroup(index) (ClientPendingAccountItemClaim per trace); for an account item it calls TakeAccountItem(index) (ClientAccountItemTake per trace). Neither path has a Lua-side confirm.
- Take is enabled only if the pending group has canClaim, or the account item has cooldown == 0 and a met prereq (unitPlayer:GetPrereqInfo(prereqId).bIsMet and canClaim).
- The Redeem CREDD button appears only on the CREDD currency row, and only while not AccountItemLib.IsRedeemCREDDInProgress(). RedeemCREDD() sends ClientCreddRedeem per trace.
- AccountOperationResults: posts a system-channel message mapped from CREDDExchangeLib.CodeEnumAccountOperationResult. On a successful CREDDRedeem it closes the window; on a successful TakeItem it waits for UpdateInventory before refreshing.
- Gifting a pending group calls GiftPendingItemGroupToCharacter(index, friendId) for character friends, else GiftPendingItemGroupToAccount (account friends). Requires the TwoStepVerification entitlement unless GameLib.GetGameMode() is China.
- Gift groups that have giftReturnTimeRemaining sort first. The visible ReturnGiftBtn is wired in XML to OnPendingGiftBtn; the Lua OnPendingReturnBtn calls an undefined RefreshInventoryGiftReturnConfirm and is dead code.
- Closing calls MarkAllInventoryItemsAsSeen and MarkAllPendingItemsAsSeen.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountCurrencyChanged](../events/A.md#ev-accountcurrencychanged) | unknown |  |
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [AccountInventoryUpdate](../events/A.md#ev-accountinventoryupdate) | unknown |  |
| [AccountOperationResults](../events/A.md#ev-accountoperationresults) | traced (direct) | ServerAccountOperationResult |
| [AccountPendingItemsUpdate](../events/A.md#ev-accountpendingitemsupdate) | traced (direct) | ServerPendingAccountItemAdd, ServerPendingAccountItemsAdd, ServerPendingAccountItemGroupRemove |
| [CharacterEntitlementUpdate](../events/C.md#ev-characterentitlementupdate) | traced (indirect) | ServerEntitlement, ServerPlayerCreate |
| [CloseDialog](../events/C.md#ev-closedialog) | addon (Lua generic event) |  |
| [FriendshipRemove](../events/F.md#ev-friendshipremove) | traced (direct) | ServerFriendshipRemove |
| [ShowDialog](../events/S.md#ev-showdialog) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[CloseDialog](../events/C.md#ev-closedialog), [GenericEvent_SystemChannelMessage](../events/G.md#ev-genericevent-systemchannelmessage)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [ClaimPendingItemGroup](../libraries/AccountItemLib.md#fn-claimpendingitemgroup) | 1 | ClientPendingAccountItemClaim |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountItems](../libraries/AccountItemLib.md#fn-getaccountitems) | 2 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetEntitlementCount](../libraries/AccountItemLib.md#fn-getentitlementcount) | 4 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPendingAccountItemGroups](../libraries/AccountItemLib.md#fn-getpendingaccountitemgroups) | 2 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GiftPendingItemGroupToAccount](../libraries/AccountItemLib.md#fn-giftpendingitemgrouptoaccount) | 1 | ClientAccountItemGiftToAccountFriend |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GiftPendingItemGroupToCharacter](../libraries/AccountItemLib.md#fn-giftpendingitemgrouptocharacter) | 1 | ClientAccountItemGiftByIdentity |
| [AccountItemLib](../libraries/AccountItemLib.md) | [IsRedeemCREDDInProgress](../libraries/AccountItemLib.md#fn-isredeemcreddinprogress) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [MarkAllInventoryItemsAsSeen](../libraries/AccountItemLib.md#fn-markallinventoryitemsasseen) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [MarkAllPendingItemsAsSeen](../libraries/AccountItemLib.md#fn-markallpendingitemsasseen) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [RedeemCREDD](../libraries/AccountItemLib.md#fn-redeemcredd) | 1 | ClientCreddRedeem |
| [AccountItemLib](../libraries/AccountItemLib.md) | [TakeAccountItem](../libraries/AccountItemLib.md#fn-takeaccountitem) | 1 | ClientAccountItemTake |
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 29 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 12 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 9 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 7 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Set](../libraries/ApolloTimer.md#m-set) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 3 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [ChangeArt](../libraries/Button.md#m-changeart) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 13 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 8 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetAccountList](../libraries/FriendshipLib.md#fn-getaccountlist) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetList](../libraries/FriendshipLib.md#fn-getlist) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetGameMode](../libraries/GameLib.md#fn-getgamemode) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 3 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 19 |  |
| [Item](../libraries/Item.md) | [GetItemCategory](../libraries/Item.md#fn-getitemcategory) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemFamily](../libraries/Item.md#fn-getitemfamily) | 2 |  |
| [Item](../libraries/Item.md) | [GetItemId](../libraries/Item.md#fn-getitemid) | 3 |  |
| [Item](../libraries/Item.md) | [GetItemType](../libraries/Item.md#fn-getitemtype) | 2 |  |
| [Money](../libraries/Money.md) | [GetDenomInfo](../libraries/Money.md#m-getdenominfo) | 1 |  |
| [Money](../libraries/Money.md) | [GetMoneyString](../libraries/Money.md#m-getmoneystring) | 6 |  |
| [Money](../libraries/Money.md) | [IsZero](../libraries/Money.md#m-iszero) | 1 |  |
| [Money](../libraries/Money.md) | [SetAccountCurrencyType](../libraries/Money.md#m-setaccountcurrencytype) | 1 |  |
| [Money](../libraries/Money.md) | [new](../libraries/Money.md#fn-new) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetPrereqInfo](../libraries/Unit.md#m-getprereqinfo) | 5 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 4 |  |
| [Window](../libraries/Window.md) | [ClearFocus](../libraries/Window.md#m-clearfocus) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 3 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 7 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 95 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 7 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 14 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 9 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 7 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 3 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 7 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [GetVScrollRange](../libraries/Window.md#m-getvscrollrange) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 4 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 10 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 3 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 6 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 16 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 9 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 17 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 12 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 8 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 58 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (12), `ButtonCheck` (12), `ButtonUncheck` (11), `EditBoxChanged` (1), `AccountPendingItemsGifted` (1), `AccountPendingItemsClaimed` (1), `AccountCREDDRedeemed` (1)
