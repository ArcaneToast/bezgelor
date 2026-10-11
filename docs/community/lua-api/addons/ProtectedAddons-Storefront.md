# ProtectedAddons/Storefront

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

The in-game cash shop (Storefront.lua) plus its modal sub-dialogs: AddFunds (buying NCoins and converting to Protobucks), History (purchase history), Loyalty (the loyalty reward-track bar in the header) and Signature (the premium/VIP tier page).

*Files:* `AddFunds.lua`, `AddFunds.xml`, `History.lua`, `History.xml`, `Loyalty.lua`, `Loyalty.xml`, `Signature.lua`, `Signature.xml`, `Storefront.lua`, `Storefront.xml`, `toc.xml` · 4890 lines of Lua

## Server-driven state it needs

- Store catalog: category tree (StorefrontLib.GetCategoryTree), offer groups per category or search, offer info per variant (StorefrontLib.GetOfferInfo), display info, mannequins, banners (StorefrontLib.GetBanners), featured category id, protobucks offers, virtual currency packages
- Account currency balances: StorefrontLib.GetBalance for AccountItemLib.GetPremiumCurrency() and GetAlternativeCurrency()
- Account entitlements: FraudCheck, TwoStepVerification, plus each offer's arRequiredEntitlements; premium tier and premium system (AccountItemLib.GetPremiumTier, GetPremiumSystem)
- Character names on the account (AccountItemLib.GetCharacterNames) and the friends list (FriendshipLib.GetList) for gifting
- Purchase history (StorefrontLib.GetPurchaseHistory) and the active Loyalty reward track (RewardTrackLib.GetActiveRewardTrackByType(Loyalty))
- Events: StoreCatalogReady, StoreCatalogUpdated, StoreError, StoreBannersReady, StorePurchaseOfferResult, AccountCurrencyChanged, Account/CharacterEntitlementUpdate, StorePurchaseVirtualCurrencyPackageResult, StoreCompleteOrderVirtualCurrencyPackageResult, StorePurchaseHistoryReady, RewardTrackUpdated/Active, PremiumTierChanged

## Notable logic

- OnOpenStore: if not StorefrontLib.IsStoreReady() or IsStoreCatalogDirty(), it shows a full-screen blocking spinner and calls StorefrontLib.RequestCatalog() (ClientStorefrontRequestCatalog per trace). The UI stays blocked until StoreCatalogReady arrives. Otherwise it calls RequestBanners() and shows the Featured page.
- BuildNavigation treats an empty GetCategoryTree() as StoreError CatalogUnavailable and shows an error prompt. Accepting the prompt re-runs OnOpenStore, so an empty catalog keeps the player in an error loop.
- StoreCatalogUpdated puts the blocker back up and re-requests the catalog if IsStoreOpen(). On StoreCatalogReady the UI rebuilds navigation and tries to restore the previously selected category; if that category is gone it shows a 'catalog updated' prompt.
- Offer purchases wait on Promise.WhenAll(StorePurchaseOfferResult, AccountCurrencyChanged). Success needs bSuccess=true AND a currency-changed event. A false result alone rejects the promise and shows the failure prompt.
- Client-side gating per offer: bCanPurchase; the FraudCheck entitlement count must be 0; per-item eClaimState (StorefrontLib.CodeEnumClaimItemState); bAlreadyOwnBoundMultiRedeem, bAlreadyOwnPendingMultiRedeem, bAccountUnlockAlreadyOwned; nRequiredTier > GetPremiumTier() hides the price section.
- Gift button requires: premium currency selected, tOfferInfo.bItemsAreGiftable, and TwoStepVerification entitlement > 0. Buying for an alt is sent as a gift with a character name and friend id 0.
- Timers: banner rotation every 10s, a 1s countdown for limited-time offers (tRealTimeCountdownWndRefs), and a 1s search debounce. History re-requests StorefrontLib.RequestHistory (0x82e per trace) the next time it is opened after any purchase, currency, catalog or error event.
- Loyalty.lua indexes arRewards[#arRewards].nCost without an empty check, so an active Loyalty track with zero rewards throws a Lua error. Signature page only checks GetPremiumTier() > 0 and redirects to the web (RedirectToSignatureOffer).

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountCurrencyChanged](../events/A.md#ev-accountcurrencychanged) | unknown |  |
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [AccountInventoryWindowShow](../events/A.md#ev-accountinventorywindowshow) | client-internal |  |
| [AddHeaderDisplay](../events/A.md#ev-addheaderdisplay) | addon (Lua generic event) |  |
| [CharacterEntitlementUpdate](../events/C.md#ev-characterentitlementupdate) | traced (indirect) | ServerEntitlement, ServerPlayerCreate |
| [CloseDialog](../events/C.md#ev-closedialog) | addon (Lua generic event) |  |
| [CloseNeedsFunds](../events/C.md#ev-closeneedsfunds) | addon (Lua generic event) |  |
| [HideFullDialog](../events/H.md#ev-hidefulldialog) | addon (Lua generic event) |  |
| [HidePremiumPage](../events/H.md#ev-hidepremiumpage) | addon (Lua generic event) |  |
| [OpenSignature](../events/O.md#ev-opensignature) | client-internal |  |
| [OpenStore](../events/O.md#ev-openstore) | client-internal |  |
| [OpenStoreFromBanner](../events/O.md#ev-openstorefrombanner) | client-internal |  |
| [OpenStoreLinkCategory](../events/O.md#ev-openstorelinkcategory) | client-internal |  |
| [OpenStoreLinkSingle](../events/O.md#ev-openstorelinksingle) | client-internal |  |
| [PremiumTierChanged](../events/P.md#ev-premiumtierchanged) | client-internal |  |
| [PurchaseConfirmed](../events/P.md#ev-purchaseconfirmed) | unknown |  |
| [RequestContinueOffer](../events/R.md#ev-requestcontinueoffer) | addon (Lua generic event) |  |
| [RequestContinueShopping](../events/R.md#ev-requestcontinueshopping) | unknown |  |
| [RequestFullDialogPrompt](../events/R.md#ev-requestfulldialogprompt) | addon (Lua generic event) |  |
| [RequestFullDialogSpinner](../events/R.md#ev-requestfulldialogspinner) | addon (Lua generic event) |  |
| [RequestHeaderDisplay](../events/R.md#ev-requestheaderdisplay) | addon (Lua generic event) |  |
| [RequestTopupDialog](../events/R.md#ev-requesttopupdialog) | addon (Lua generic event) |  |
| [RewardTrackActive](../events/R.md#ev-rewardtrackactive) | traced (direct) | ServerRewardTrackUpdate |
| [RewardTrackUpdated](../events/R.md#ev-rewardtrackupdated) | traced (indirect) | ServerRewardTrackUpdate |
| [ShowDialog](../events/S.md#ev-showdialog) | addon (Lua generic event) |  |
| [ShowNeedsFunds](../events/S.md#ev-showneedsfunds) | addon (Lua generic event) |  |
| [ShowPremiumPage](../events/S.md#ev-showpremiumpage) | addon (Lua generic event) |  |
| [StoreBannersReady](../events/S.md#ev-storebannersready) | client-internal |  |
| [StoreCatalogReady](../events/S.md#ev-storecatalogready) | traced (direct) | ServerStoreFinalise |
| [StoreCatalogUpdated](../events/S.md#ev-storecatalogupdated) | traced (direct) | Msg_0x989 |
| [StoreClosed](../events/S.md#ev-storeclosed) | traced (indirect) | ServerChangeWorld, ServerForceKick, ServerLogout |
| [StoreError](../events/S.md#ev-storeerror) | traced (direct) | Msg_0x98A |
| [StorePurchaseHistoryReady](../events/S.md#ev-storepurchasehistoryready) | traced (direct) | Msg_0x98E |
| [StorePurchaseOfferResult](../events/S.md#ev-storepurchaseofferresult) | client-internal |  |
| [StorePurchaseVirtualCurrencyPackageResult](../events/S.md#ev-storepurchasevirtualcurrencypackageresult) | traced (direct) | Msg_0x991 |
| [StoreRealCurrencyPurchaseHistoryReady](../events/S.md#ev-storerealcurrencypurchasehistoryready) | unknown |  |
| [SystemKeyDown](../events/S.md#ev-systemkeydown) | unknown |  |
| [UpdateHeaderDisplay](../events/U.md#ev-updateheaderdisplay) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[AddHeaderDisplay](../events/A.md#ev-addheaderdisplay), [CloseDialog](../events/C.md#ev-closedialog), [CloseNeedsFunds](../events/C.md#ev-closeneedsfunds), [HideFullDialog](../events/H.md#ev-hidefulldialog), [HidePremiumPage](../events/H.md#ev-hidepremiumpage), [RequestContinueOffer](../events/R.md#ev-requestcontinueoffer), [RequestConvertDialog](../events/R.md#ev-requestconvertdialog), [RequestFullDialogPrompt](../events/R.md#ev-requestfulldialogprompt), [RequestFullDialogSpinner](../events/R.md#ev-requestfulldialogspinner), [RequestHeaderDisplay](../events/R.md#ev-requestheaderdisplay), [RequestTopupDialog](../events/R.md#ev-requesttopupdialog), [ShowDialog](../events/S.md#ev-showdialog), [ShowNeedsFunds](../events/S.md#ev-showneedsfunds), [ShowPremiumPage](../events/S.md#ev-showpremiumpage), [UpdateHeaderDisplay](../events/U.md#ev-updateheaderdisplay)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 5 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAlternativeCurrency](../libraries/AccountItemLib.md#fn-getalternativecurrency) | 5 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetCharacterNames](../libraries/AccountItemLib.md#fn-getcharacternames) | 3 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetEntitlementCount](../libraries/AccountItemLib.md#fn-getentitlementcount) | 3 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetEntitlementInfo](../libraries/AccountItemLib.md#fn-getentitlementinfo) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetExternalCurrency](../libraries/AccountItemLib.md#fn-getexternalcurrency) | 5 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumCurrency](../libraries/AccountItemLib.md#fn-getpremiumcurrency) | 11 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumSystem](../libraries/AccountItemLib.md#fn-getpremiumsystem) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumTier](../libraries/AccountItemLib.md#fn-getpremiumtier) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 7 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 232 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 41 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 46 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 2 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 3 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 7 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Set](../libraries/ApolloTimer.md#m-set) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 4 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 15 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 3 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 6 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 36 |  |
| [CashWindow](../libraries/CashWindow.md) | [GetDisplayWidth](../libraries/CashWindow.md#m-getdisplaywidth) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetAttachment](../libraries/CostumeWindow.md#m-setattachment) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostume](../libraries/CostumeWindow.md#m-setcostume) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostumeToCreatureId](../libraries/CostumeWindow.md#m-setcostumetocreatureid) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 6 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetModelSequence](../libraries/CostumeWindow.md#m-setmodelsequence) | 6 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetSheathed](../libraries/CostumeWindow.md#m-setsheathed) | 5 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetToolEquipped](../libraries/CostumeWindow.md#m-settoolequipped) | 1 |  |
| [EditBox](../libraries/EditBox.md) | [GetSel](../libraries/EditBox.md#m-getsel) | 1 |  |
| [EditBox](../libraries/EditBox.md) | [SetSel](../libraries/EditBox.md#m-setsel) | 2 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetList](../libraries/FriendshipLib.md#fn-getlist) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCharacterName](../libraries/GameLib.md#fn-getplayercharactername) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 5 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 39 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 58 |  |
| [GridWindow](../libraries/GridWindow.md) | [AddRow](../libraries/GridWindow.md#m-addrow) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellDoc](../libraries/GridWindow.md#m-setcelldoc) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellSortText](../libraries/GridWindow.md#m-setcellsorttext) | 3 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellText](../libraries/GridWindow.md#m-setcelltext) | 3 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetSortColumn](../libraries/GridWindow.md#m-setsortcolumn) | 1 |  |
| [Item](../libraries/Item.md) | [GetCostumeUnlockInfo](../libraries/Item.md#m-getcostumeunlockinfo) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemFamily](../libraries/Item.md#fn-getitemfamily) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemType](../libraries/Item.md#fn-getitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetStackCount](../libraries/Item.md#fn-getstackcount) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 18 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 19 |  |
| [ModelWindow](../libraries/ModelWindow.md) | [SetDecorInfo](../libraries/ModelWindow.md#m-setdecorinfo) | 1 |  |
| [Money](../libraries/Money.md) | [AddToTooltip](../libraries/Money.md#m-addtotooltip) | 1 |  |
| [Money](../libraries/Money.md) | [GetAccountCurrencyType](../libraries/Money.md#m-getaccountcurrencytype) | 2 |  |
| [Money](../libraries/Money.md) | [GetDenomInfo](../libraries/Money.md#m-getdenominfo) | 4 |  |
| [Money](../libraries/Money.md) | [GetTypeString](../libraries/Money.md#m-gettypestring) | 1 |  |
| [Money](../libraries/Money.md) | [Multiply](../libraries/Money.md#m-multiply) | 1 |  |
| [Money](../libraries/Money.md) | [SetAccountCurrencyType](../libraries/Money.md#m-setaccountcurrencytype) | 5 |  |
| [Money](../libraries/Money.md) | [new](../libraries/Money.md#fn-new) | 5 |  |
| [PetCustomization](../libraries/PetCustomization.md) | [GetPreviewAttachSlot](../libraries/PetCustomization.md#m-getpreviewattachslot) | 1 |  |
| [PetFlair](../libraries/PetFlair.md) | [GetItemDisplay](../libraries/PetFlair.md#m-getitemdisplay) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [EnableGlow](../libraries/ProgressBar.md#m-enableglow) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 8 |  |
| [RewardTrack](../libraries/RewardTrack.md) | [GetAllRewards](../libraries/RewardTrack.md#m-getallrewards) | 3 |  |
| [RewardTrack](../libraries/RewardTrack.md) | [GetChild](../libraries/RewardTrack.md#m-getchild) | 2 |  |
| [RewardTrack](../libraries/RewardTrack.md) | [GetImageAssetPath](../libraries/RewardTrack.md#m-getimageassetpath) | 2 |  |
| [RewardTrack](../libraries/RewardTrack.md) | [GetRewardPointsEarned](../libraries/RewardTrack.md#m-getrewardpointsearned) | 4 |  |
| [RewardTrackLib](../libraries/RewardTrackLib.md) | [GetActiveRewardTrackByType](../libraries/RewardTrackLib.md#fn-getactiverewardtrackbytype) | 5 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 13 |  |
| [Spinner](../libraries/Spinner.md) | [GetMin](../libraries/Spinner.md#m-getmin) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [BannerClicked](../libraries/StorefrontLib.md#fn-bannerclicked) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [CategoryClicked](../libraries/StorefrontLib.md#fn-categoryclicked) | 5 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [CompleteOrderVirtualCurrencyPackage](../libraries/StorefrontLib.md#fn-completeordervirtualcurrencypackage) | 1 | Msg_0x825 |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetBalance](../libraries/StorefrontLib.md#fn-getbalance) | 8 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetBannerById](../libraries/StorefrontLib.md#fn-getbannerbyid) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetBanners](../libraries/StorefrontLib.md#fn-getbanners) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetCategoryTree](../libraries/StorefrontLib.md#fn-getcategorytree) | 2 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetFeaturedCategoryId](../libraries/StorefrontLib.md#fn-getfeaturedcategoryid) | 2 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetIsPTR](../libraries/StorefrontLib.md#fn-getisptr) | 3 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetMannequins](../libraries/StorefrontLib.md#fn-getmannequins) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetOfferGroupInfo](../libraries/StorefrontLib.md#fn-getoffergroupinfo) | 4 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetOfferGroupsForCategory](../libraries/StorefrontLib.md#fn-getoffergroupsforcategory) | 3 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetOfferGroupsForSearchStr](../libraries/StorefrontLib.md#fn-getoffergroupsforsearchstr) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetOfferInfo](../libraries/StorefrontLib.md#fn-getofferinfo) | 5 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetPetFlairUnlockedFromItem](../libraries/StorefrontLib.md#fn-getpetflairunlockedfromitem) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetProtobucksOffers](../libraries/StorefrontLib.md#fn-getprotobucksoffers) | 5 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetPurchaseHistory](../libraries/StorefrontLib.md#fn-getpurchasehistory) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetRealCurrency](../libraries/StorefrontLib.md#fn-getrealcurrency) | 3 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetStoreDisplayInfo](../libraries/StorefrontLib.md#fn-getstoredisplayinfo) | 5 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetStoreTutorialOffer](../libraries/StorefrontLib.md#fn-getstoretutorialoffer) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetVirtualCurrencyPackages](../libraries/StorefrontLib.md#fn-getvirtualcurrencypackages) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsSteam](../libraries/StorefrontLib.md#fn-issteam) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsStoreCatalogDirty](../libraries/StorefrontLib.md#fn-isstorecatalogdirty) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsStoreReady](../libraries/StorefrontLib.md#fn-isstoreready) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [MarkStoreUiUpdateMessageSeen](../libraries/StorefrontLib.md#fn-markstoreuiupdatemessageseen) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenBannerBrowserLink](../libraries/StorefrontLib.md#fn-openbannerbrowserlink) | 2 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [PurchaseOffer](../libraries/StorefrontLib.md#fn-purchaseoffer) | 3 | ClientStorefrontPurchaseCharacter |
| [StorefrontLib](../libraries/StorefrontLib.md) | [PurchaseVirtualCurrencyPackage](../libraries/StorefrontLib.md#fn-purchasevirtualcurrencypackage) | 1 | Msg_0x82C |
| [StorefrontLib](../libraries/StorefrontLib.md) | [RedirectToAccountSettings](../libraries/StorefrontLib.md#fn-redirecttoaccountsettings) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [RedirectToLegalLink](../libraries/StorefrontLib.md#fn-redirecttolegallink) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [RedirectToSignatureOffer](../libraries/StorefrontLib.md#fn-redirecttosignatureoffer) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [RedirectToSteamNCoinPurchase](../libraries/StorefrontLib.md#fn-redirecttosteamncoinpurchase) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [RequestBanners](../libraries/StorefrontLib.md#fn-requestbanners) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [RequestCatalog](../libraries/StorefrontLib.md#fn-requestcatalog) | 2 | ClientStorefrontRequestCatalog |
| [StorefrontLib](../libraries/StorefrontLib.md) | [RequestHistory](../libraries/StorefrontLib.md#fn-requesthistory) | 1 | Msg_0x82E |
| [StorefrontLib](../libraries/StorefrontLib.md) | [ShouldShowStoreUiUpdateMessage](../libraries/StorefrontLib.md#fn-shouldshowstoreuiupdatemessage) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [StoreSearched](../libraries/StorefrontLib.md#fn-storesearched) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [TopupClosed](../libraries/StorefrontLib.md#fn-topupclosed) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [TopupOpen](../libraries/StorefrontLib.md#fn-topupopen) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetClassId](../libraries/Unit.md#m-getclassid) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetGender](../libraries/Unit.md#m-getgender) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetRaceId](../libraries/Unit.md#m-getraceid) | 1 |  |
| [Window](../libraries/Window.md) | [AddEventHandler](../libraries/Window.md#m-addeventhandler) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 7 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 25 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 3 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 15 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 25 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 377 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 36 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 10 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 52 |  |
| [Window](../libraries/Window.md) | [GetHScrollPos](../libraries/Window.md#m-gethscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 26 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 6 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 3 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 10 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 10 |  |
| [Window](../libraries/Window.md) | [GetSprite](../libraries/Window.md#m-getsprite) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 9 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 7 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 4 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 19 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 43 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 2 |  |
| [Window](../libraries/Window.md) | [LoadTooltipForm](../libraries/Window.md#m-loadtooltipform) | 2 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 2 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 6 |  |
| [Window](../libraries/Window.md) | [RemoveEventHandler](../libraries/Window.md#m-removeeventhandler) | 3 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 37 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 9 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 53 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 8 |  |
| [Window](../libraries/Window.md) | [SetGlobalRadioSel](../libraries/Window.md#m-setglobalradiosel) | 1 |  |
| [Window](../libraries/Window.md) | [SetHScrollPos](../libraries/Window.md#m-sethscrollpos) | 3 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 56 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 111 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 14 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 34 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 8 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 166 |  |
| [Window](../libraries/Window.md) | [TransitionMove](../libraries/Window.md#m-transitionmove) | 1 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 8 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 5 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 5 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [ToString](../libraries/XmlDoc.md#m-tostring) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 1 |  |

## Window events used in its forms

`ButtonSignal` (50), `ButtonCheck` (27), `ButtonUncheck` (15), `EditBoxChanged` (3), `ButtonDown` (3), `GenerateTooltip` (2), `WindowGainedFocus` (1), `SliderBarChanged` (1), `MouseExit` (1)
