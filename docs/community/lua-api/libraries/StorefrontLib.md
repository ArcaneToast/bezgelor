# StorefrontLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* DevOnly, Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 48 | 0 | 0 | 8 | 188 | 27 |

## Functions

[GetCategoryTree](#fn-getcategorytree) · [GetOffersForCategory](#fn-getoffersforcategory) · [GetCampaigns](#fn-getcampaigns) · [GetOfferInfo](#fn-getofferinfo) · [GetBalance](#fn-getbalance) · [PurchaseOffer](#fn-purchaseoffer) · [PurchaseInstantEvent](#fn-purchaseinstantevent) · [UseInstantEvent](#fn-useinstantevent) · [IsLinkValid](#fn-islinkvalid) · [OpenLink](#fn-openlink) · [TestStuff](#fn-teststuff) · [BannerClicked](#fn-bannerclicked) · [CategoryClicked](#fn-categoryclicked) · [CompleteOrderVirtualCurrencyPackage](#fn-completeordervirtualcurrencypackage) · [GetBannerById](#fn-getbannerbyid) · [GetBanners](#fn-getbanners) · [GetFeaturedCategoryId](#fn-getfeaturedcategoryid) · [GetIsPTR](#fn-getisptr) · [GetLinkInfo](#fn-getlinkinfo) · [GetMannequins](#fn-getmannequins) · [GetOfferGroupInfo](#fn-getoffergroupinfo) · [GetOfferGroupsForCategory](#fn-getoffergroupsforcategory) · [GetOfferGroupsForSearchStr](#fn-getoffergroupsforsearchstr) · [GetPetFlairUnlockedFromItem](#fn-getpetflairunlockedfromitem) · [GetProtobucksOffers](#fn-getprotobucksoffers) · [GetPurchaseHistory](#fn-getpurchasehistory) · [GetRealCurrency](#fn-getrealcurrency) · [GetStoreDisplayInfo](#fn-getstoredisplayinfo) · [GetStoreTutorialOffer](#fn-getstoretutorialoffer) · [GetVirtualCurrencyPackages](#fn-getvirtualcurrencypackages) · [IsSteam](#fn-issteam) · [IsStoreCatalogDirty](#fn-isstorecatalogdirty) · [IsStoreReady](#fn-isstoreready) · [MarkStoreUiUpdateMessageSeen](#fn-markstoreuiupdatemessageseen) · [OpenBannerBrowserLink](#fn-openbannerbrowserlink) · [OpenStoreFromBannerLink](#fn-openstorefrombannerlink) · [PurchaseVirtualCurrencyPackage](#fn-purchasevirtualcurrencypackage) · [RedirectToAccountSettings](#fn-redirecttoaccountsettings) · [RedirectToLegalLink](#fn-redirecttolegallink) · [RedirectToSignatureOffer](#fn-redirecttosignatureoffer) · [RedirectToSteamNCoinPurchase](#fn-redirecttosteamncoinpurchase) · [RequestBanners](#fn-requestbanners) · [RequestCatalog](#fn-requestcatalog) · [RequestHistory](#fn-requesthistory) · [ShouldShowStoreUiUpdateMessage](#fn-shouldshowstoreuiupdatemessage) · [StoreSearched](#fn-storesearched) · [TopupClosed](#fn-topupclosed) · [TopupOpen](#fn-topupopen)

## Related global events

The client documents most events in a single global namespace. These are associated with StorefrontLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [CloseStore](../events/C.md#ev-closestore) | *(not in the client docs)* | addon (Lua generic event) |  |
| [EscapeKeyPressed_Gacha](../events/E.md#ev-escapekeypressed-gacha) |  | client-internal |  |
| [HideGachaUI](../events/H.md#ev-hidegachaui) |  | client-internal |  |
| [HidePremiumPage](../events/H.md#ev-hidepremiumpage) | *(not in the client docs)* | addon (Lua generic event) |  |
| [OpenSignature](../events/O.md#ev-opensignature) |  | client-internal |  |
| [OpenStore](../events/O.md#ev-openstore) |  | client-internal |  |
| [OpenStoreFromBanner](../events/O.md#ev-openstorefrombanner) | *(not in the client docs)* | client-internal |  |
| [OpenStoreLinkCategory](../events/O.md#ev-openstorelinkcategory) |  | client-internal |  |
| [OpenStoreLinkSingle](../events/O.md#ev-openstorelinksingle) |  | client-internal |  |
| [PremiumSystemUpdate](../events/P.md#ev-premiumsystemupdate) | *(not in the client docs)* | unknown |  |
| [PremiumTierChanged](../events/P.md#ev-premiumtierchanged) | *(not in the client docs)* | client-internal |  |
| [ShowGachaUI](../events/S.md#ev-showgachaui) |  | client-internal |  |
| [ShowPremiumPage](../events/S.md#ev-showpremiumpage) | *(not in the client docs)* | addon (Lua generic event) |  |
| [StoreBannersReady](../events/S.md#ev-storebannersready) | *(not in the client docs)* | client-internal |  |
| [StoreCatalogReady](../events/S.md#ev-storecatalogready) |  | traced (direct) | ServerStoreFinalise |
| [StoreCatalogUpdated](../events/S.md#ev-storecatalogupdated) |  | traced (direct) | Msg_0x989 |
| [StoreClosed](../events/S.md#ev-storeclosed) |  | traced (indirect) | ServerChangeWorld, ServerForceKick, ServerLogout |
| [StoreCompleteOrderVirtualCurrencyPackageResult](../events/S.md#ev-storecompleteordervirtualcurrencypackageresult) | *(not in the client docs)* | traced (direct) | Msg_0x990 |
| [StoreError](../events/S.md#ev-storeerror) |  | traced (direct) | Msg_0x98A |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) |  | traced (direct) | ServerStoreFinalise |
| [StorePurchaseHistoryReady](../events/S.md#ev-storepurchasehistoryready) |  | traced (direct) | Msg_0x98E |
| [StorePurchaseOfferResult](../events/S.md#ev-storepurchaseofferresult) |  | client-internal |  |
| [StorePurchaseVirtualCurrencyPackageResult](../events/S.md#ev-storepurchasevirtualcurrencypackageresult) |  | traced (direct) | Msg_0x991 |
| [StoreRealCurrencyPurchaseHistoryReady](../events/S.md#ev-storerealcurrencypurchasehistoryready) |  | unknown |  |

## Function reference

<a id="fn-getcategorytree"></a>
### GetCategoryTree

`StorefrontLib.GetCategoryTree()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (2).

<a id="fn-getoffersforcategory"></a>
### GetOffersForCategory

`StorefrontLib.GetOffersForCategory()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcampaigns"></a>
### GetCampaigns

`StorefrontLib.GetCampaigns()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getofferinfo"></a>
### GetOfferInfo

`StorefrontLib.GetOfferInfo()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 7 call sites in 2 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (5), [PreGame/Microstore](../addons/PreGame-Microstore.md) (2).

<a id="fn-getbalance"></a>
### GetBalance

`StorefrontLib.GetBalance()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 14 call sites in 2 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (8), [PreGame/Microstore](../addons/PreGame-Microstore.md) (6).

<a id="fn-purchaseoffer"></a>
### PurchaseOffer

`StorefrontLib.PurchaseOffer()`

*Docs flags:* Deprecated, Incomplete

*Client binary trace:* sends `ClientStorefrontPurchaseCharacter` (0x82A); fires [StoreError](../events/S.md#ev-storeerror).

*Used by shipped addons:* 4 call sites in 2 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (3), [PreGame/Microstore](../addons/PreGame-Microstore.md) (1).

<a id="fn-purchaseinstantevent"></a>
### PurchaseInstantEvent

`StorefrontLib.PurchaseInstantEvent()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-useinstantevent"></a>
### UseInstantEvent

`StorefrontLib.UseInstantEvent()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-islinkvalid"></a>
### IsLinkValid

`StorefrontLib.IsLinkValid()`

*Docs flags:* Incomplete

*Used by shipped addons:* 41 call sites in 25 addons: [WelcomeWindow](../addons/WelcomeWindow.md) (5), [RealmBankViewer](../addons/RealmBankViewer.md) (4), [Costumes](../addons/Costumes.md) (3), [Character](../addons/Character.md) (2), [GuildRegistration](../addons/GuildRegistration.md) (2), [Inventory](../addons/Inventory.md) (2), [MarketplaceAuction](../addons/MarketplaceAuction.md) (2), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (2), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (2), [PrimalMatrix](../addons/PrimalMatrix.md) (2), [BankViewer](../addons/BankViewer.md) (1), [Challenges](../addons/Challenges.md) (1) …and 13 more.

<a id="fn-openlink"></a>
### OpenLink

`StorefrontLib.OpenLink()`

*Docs flags:* Incomplete

*Client binary trace:* fires [OpenSignature](../events/O.md#ev-opensignature).

*Used by shipped addons:* 45 call sites in 23 addons: [Housing](../addons/Housing.md) (12), [WelcomeWindow](../addons/WelcomeWindow.md) (4), [Costumes](../addons/Costumes.md) (3), [Character](../addons/Character.md) (2), [GuildRegistration](../addons/GuildRegistration.md) (2), [MarketplaceAuction](../addons/MarketplaceAuction.md) (2), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (2), [MatchMaker](../addons/MatchMaker.md) (2), [RealmBankViewer](../addons/RealmBankViewer.md) (2), [BankViewer](../addons/BankViewer.md) (1), [Challenges](../addons/Challenges.md) (1), [CharacterCustomization](../addons/CharacterCustomization.md) (1) …and 11 more.

<a id="fn-teststuff"></a>
### TestStuff

`StorefrontLib.TestStuff()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-bannerclicked"></a>
### BannerClicked

`StorefrontLib.BannerClicked()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-categoryclicked"></a>
### CategoryClicked

`StorefrontLib.CategoryClicked()`

*Docs flags:* Undocumented

*Used by shipped addons:* 5 call sites in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (5).

<a id="fn-completeordervirtualcurrencypackage"></a>
### CompleteOrderVirtualCurrencyPackage

`StorefrontLib.CompleteOrderVirtualCurrencyPackage()`

*Docs flags:* Undocumented

*Client binary trace:* sends `Msg_0x825` (0x825).

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-getbannerbyid"></a>
### GetBannerById

`StorefrontLib.GetBannerById()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-getbanners"></a>
### GetBanners

`StorefrontLib.GetBanners()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 2 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1), [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="fn-getfeaturedcategoryid"></a>
### GetFeaturedCategoryId

`StorefrontLib.GetFeaturedCategoryId()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (2).

<a id="fn-getisptr"></a>
### GetIsPTR

`StorefrontLib.GetIsPTR()`

*Docs flags:* Undocumented

*Used by shipped addons:* 7 call sites in 2 addons: [PreGame/Microstore](../addons/PreGame-Microstore.md) (4), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (3).

<a id="fn-getlinkinfo"></a>
### GetLinkInfo

`StorefrontLib.GetLinkInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1).

<a id="fn-getmannequins"></a>
### GetMannequins

`StorefrontLib.GetMannequins()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 2 addons: [PreGame/Microstore](../addons/PreGame-Microstore.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-getoffergroupinfo"></a>
### GetOfferGroupInfo

`StorefrontLib.GetOfferGroupInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* 5 call sites in 2 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (4), [PreGame/Microstore](../addons/PreGame-Microstore.md) (1).

<a id="fn-getoffergroupsforcategory"></a>
### GetOfferGroupsForCategory

`StorefrontLib.GetOfferGroupsForCategory()`

*Docs flags:* Undocumented

*Used by shipped addons:* 3 call sites in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (3).

<a id="fn-getoffergroupsforsearchstr"></a>
### GetOfferGroupsForSearchStr

`StorefrontLib.GetOfferGroupsForSearchStr()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-getpetflairunlockedfromitem"></a>
### GetPetFlairUnlockedFromItem

`StorefrontLib.GetPetFlairUnlockedFromItem()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-getprotobucksoffers"></a>
### GetProtobucksOffers

`StorefrontLib.GetProtobucksOffers()`

*Docs flags:* Undocumented

*Used by shipped addons:* 6 call sites in 2 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (5), [PreGame/Microstore](../addons/PreGame-Microstore.md) (1).

<a id="fn-getpurchasehistory"></a>
### GetPurchaseHistory

`StorefrontLib.GetPurchaseHistory()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-getrealcurrency"></a>
### GetRealCurrency

`StorefrontLib.GetRealCurrency()`

*Docs flags:* Undocumented

*Used by shipped addons:* 3 call sites in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (3).

<a id="fn-getstoredisplayinfo"></a>
### GetStoreDisplayInfo

`StorefrontLib.GetStoreDisplayInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* 5 call sites in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (5).

<a id="fn-getstoretutorialoffer"></a>
### GetStoreTutorialOffer

`StorefrontLib.GetStoreTutorialOffer()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-getvirtualcurrencypackages"></a>
### GetVirtualCurrencyPackages

`StorefrontLib.GetVirtualCurrencyPackages()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 2 addons: [PreGame/Microstore](../addons/PreGame-Microstore.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-issteam"></a>
### IsSteam

`StorefrontLib.IsSteam()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 2 addons: [PreGame/Microstore](../addons/PreGame-Microstore.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-isstorecatalogdirty"></a>
### IsStoreCatalogDirty

`StorefrontLib.IsStoreCatalogDirty()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-isstoreready"></a>
### IsStoreReady

`StorefrontLib.IsStoreReady()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 2 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1), [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="fn-markstoreuiupdatemessageseen"></a>
### MarkStoreUiUpdateMessageSeen

`StorefrontLib.MarkStoreUiUpdateMessageSeen()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-openbannerbrowserlink"></a>
### OpenBannerBrowserLink

`StorefrontLib.OpenBannerBrowserLink()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (2).

<a id="fn-openstorefrombannerlink"></a>
### OpenStoreFromBannerLink

`StorefrontLib.OpenStoreFromBannerLink()`

*Docs flags:* Undocumented

*Client binary trace:* fires [OpenStoreFromBanner](../events/O.md#ev-openstorefrombanner).

*Used by shipped addons:* 1 call site in 1 addon: [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="fn-purchasevirtualcurrencypackage"></a>
### PurchaseVirtualCurrencyPackage

`StorefrontLib.PurchaseVirtualCurrencyPackage()`

*Docs flags:* Undocumented

*Client binary trace:* sends `Msg_0x82C` (0x82C).

*Used by shipped addons:* 2 call sites in 2 addons: [PreGame/Microstore](../addons/PreGame-Microstore.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-redirecttoaccountsettings"></a>
### RedirectToAccountSettings

`StorefrontLib.RedirectToAccountSettings()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 2 addons: [PreGame/Microstore](../addons/PreGame-Microstore.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-redirecttolegallink"></a>
### RedirectToLegalLink

`StorefrontLib.RedirectToLegalLink()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-redirecttosignatureoffer"></a>
### RedirectToSignatureOffer

`StorefrontLib.RedirectToSignatureOffer()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-redirecttosteamncoinpurchase"></a>
### RedirectToSteamNCoinPurchase

`StorefrontLib.RedirectToSteamNCoinPurchase()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 2 addons: [PreGame/Microstore](../addons/PreGame-Microstore.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-requestbanners"></a>
### RequestBanners

`StorefrontLib.RequestBanners()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-requestcatalog"></a>
### RequestCatalog

`StorefrontLib.RequestCatalog()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientStorefrontRequestCatalog` (0x82D).

*Used by shipped addons:* 2 call sites in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (2).

<a id="fn-requesthistory"></a>
### RequestHistory

`StorefrontLib.RequestHistory()`

*Docs flags:* Undocumented

*Client binary trace:* sends `Msg_0x82E` (0x82E).

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-shouldshowstoreuiupdatemessage"></a>
### ShouldShowStoreUiUpdateMessage

`StorefrontLib.ShouldShowStoreUiUpdateMessage()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-storesearched"></a>
### StoreSearched

`StorefrontLib.StoreSearched()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-topupclosed"></a>
### TopupClosed

`StorefrontLib.TopupClosed()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="fn-topupopen"></a>
### TopupOpen

`StorefrontLib.TopupOpen()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for StorefrontLib or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`BannerClicked`](#fn-bannerclicked), [`CategoryClicked`](#fn-categoryclicked), [`CompleteOrderVirtualCurrencyPackage`](#fn-completeordervirtualcurrencypackage), [`GetBannerById`](#fn-getbannerbyid), [`GetBanners`](#fn-getbanners), [`GetFeaturedCategoryId`](#fn-getfeaturedcategoryid), [`GetIsPTR`](#fn-getisptr), [`GetLinkInfo`](#fn-getlinkinfo), [`GetMannequins`](#fn-getmannequins), [`GetOfferGroupInfo`](#fn-getoffergroupinfo), [`GetOfferGroupsForCategory`](#fn-getoffergroupsforcategory), [`GetOfferGroupsForSearchStr`](#fn-getoffergroupsforsearchstr), [`GetPetFlairUnlockedFromItem`](#fn-getpetflairunlockedfromitem), [`GetProtobucksOffers`](#fn-getprotobucksoffers), [`GetPurchaseHistory`](#fn-getpurchasehistory), [`GetRealCurrency`](#fn-getrealcurrency), [`GetStoreDisplayInfo`](#fn-getstoredisplayinfo), [`GetStoreTutorialOffer`](#fn-getstoretutorialoffer), [`GetVirtualCurrencyPackages`](#fn-getvirtualcurrencypackages), [`IsSteam`](#fn-issteam), [`IsStoreCatalogDirty`](#fn-isstorecatalogdirty), [`IsStoreReady`](#fn-isstoreready), [`MarkStoreUiUpdateMessageSeen`](#fn-markstoreuiupdatemessageseen), [`OpenBannerBrowserLink`](#fn-openbannerbrowserlink), [`OpenStoreFromBannerLink`](#fn-openstorefrombannerlink), [`PurchaseVirtualCurrencyPackage`](#fn-purchasevirtualcurrencypackage), [`RedirectToAccountSettings`](#fn-redirecttoaccountsettings), [`RedirectToLegalLink`](#fn-redirecttolegallink), [`RedirectToSignatureOffer`](#fn-redirecttosignatureoffer), [`RedirectToSteamNCoinPurchase`](#fn-redirecttosteamncoinpurchase), [`RequestBanners`](#fn-requestbanners), [`RequestCatalog`](#fn-requestcatalog), [`RequestHistory`](#fn-requesthistory), [`ShouldShowStoreUiUpdateMessage`](#fn-shouldshowstoreuiupdatemessage), [`StoreSearched`](#fn-storesearched), [`TopupClosed`](#fn-topupclosed), [`TopupOpen`](#fn-topupopen)

## Enumerations

- **StorefrontLib.CodeEnumStoreLink**: `Signature`
- **StorefrontLib.CodeEnumClaimItemState**: `CanClaim`, `CharacterMaxed`, `AccountMaxed`
- **StorefrontLib.CodeEnumStoreDisplayInfoDisplayType**: `None`, `Creature`, `Decor`, `Mannequin`, `Mount`
- **StorefrontLib.BannerLocation**: `RotatingBanner`, `UpperRightBanner`, `LowerRightBanner`
- **StorefrontLib.BannerPageType**: `Product`, `SearchTerm`, `Category`, `BrowserLink`, `OfferGroup`, `Signature`
- **StorefrontLib.CodeEnumRealCurrency**: `USD`, `GBP`, `EUR`
- **StorefrontLib.CodeEnumStoreDisplayFlag**: `New`, `Recommended`, `Popular`, `LimitedTime`
- **StorefrontLib.CodeEnumStoreError**: `CatalogUnavailable`, `StoreDisabled`, `InvalidOffer`, `InvalidPrice`, `GenericFail`, `PurchasePending`

## Constants

`knOffersPerPage`
