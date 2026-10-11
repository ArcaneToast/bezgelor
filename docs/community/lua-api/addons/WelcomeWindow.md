# WelcomeWindow

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Tabbed login splash with sub-addons: Overview, DailyRewards (login rewards and premium lockbox key), LiveEvents, StoreContent (store banners), SuggestedContent, and an ExitWindow/camp screen with signature upsell and customer surveys.

*Files:* `DailyRewards.lua`, `DailyRewards.xml`, `ExitWindow.lua`, `ExitWindow.xml`, `LiveEvents.lua`, `LiveEvents.xml`, `Overview.lua`, `Overview.xml`, `StoreContent.lua`, `StoreContent.xml`, `SuggestedContent.lua`, `SuggestedContent.xml`, `WelcomeWindow.lua`, `WelcomeWindow.xml`, `toc.xml` · 2363 lines of Lua

## Server-driven state it needs

- AccountItemLib.GetDailyLoginRewards, GetDailyLoginRewardsAvailable, GetLoginDays, GetPremiumLockboxKeyInfo (ePremiumKeyStatus)
- LiveEventsLib.GetBonusLiveEventList, ContentFinderLib.GetSuggestedContent, StorefrontLib banners (IsStoreReady/GetBanners), CustomerSurveyLib.GetPending, premium tier and static reward properties
- Events: DailyLoginUpdate(tLoginUpdate), AccountInventoryUpdate, PremiumTierChanged, BonusEventsChanged, StoreBannersReady, StoreLinksRefresh, NewCustomerSurveyRequest, PlayerCampStart/Cancel

## Notable logic

- Auto-opens on CharacterCreated (tab 1) unless already shown or the player is in a tutorial zone (GameLib.IsTutorialZone). If tabs have not registered yet, it defers with bRequestOpen.
- Claim button calls AccountItemLib.RequestDailyLoginRewards() (ClientDailyLoginRewardsRequest per trace). If no daily rewards remain but ePremiumKeyStatus == Available, it calls RequestPremiumLockboxKey() instead (ClientPremiumLockboxKeyRequest per trace).
- DailyLoginUpdate(tLoginUpdate) is the expected reply: it reads ePremiumKeyStatus, nRewardsAvailable and nLoginDaysTotal and re-reads the reward lists. It returns early if tLoginUpdate is nil.
- When the key status is OnCooldown, a 1s timer updates the lockbox countdown text.
- StoreContent rotates store banners and opens them via StorefrontLib.OpenStoreFromBannerLink(nStoreBannerId); it needs StorefrontLib.IsStoreReady().
- ExitWindow (camp/exit) polls GameLib.GetGameExitInfo every 0.5s and upsells Signature using AccountItemLib.GetStaticRewardPropertyValueForTier.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountInventoryUpdate](../events/A.md#ev-accountinventoryupdate) | unknown |  |
| [BonusEventsChanged](../events/B.md#ev-bonuseventschanged) | unknown |  |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [DailyLoginUpdate](../events/D.md#ev-dailyloginupdate) | traced (indirect) | ServerDailyLoginUpdate |
| [ExitWindow_RequestContent](../events/E.md#ev-exitwindow-requestcontent) | addon (Lua generic event) |  |
| [ExitWindow_RequestParent](../events/E.md#ev-exitwindow-requestparent) | addon (Lua generic event) |  |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [NewCustomerSurveyRequest](../events/N.md#ev-newcustomersurveyrequest) | traced (direct) | ServerCustomerSurveyRequest |
| [OverView_Loaded](../events/O.md#ev-overview-loaded) | addon (Lua generic event) |  |
| [OverView_RequestParent](../events/O.md#ev-overview-requestparent) | addon (Lua generic event) |  |
| [PlayerCampCancel](../events/P.md#ev-playercampcancel) | client-internal |  |
| [PlayerCampStart](../events/P.md#ev-playercampstart) | client-internal |  |
| [PlayerCurrencyChanged](../events/P.md#ev-playercurrencychanged) | unknown |  |
| [PlayerEnteredWorld](../events/P.md#ev-playerenteredworld) | traced (direct) | ServerPlayerEnteredWorld |
| [PlayerLevelChange](../events/P.md#ev-playerlevelchange) | traced (direct) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [PremiumTierChanged](../events/P.md#ev-premiumtierchanged) | client-internal |  |
| [StoreBannersReady](../events/S.md#ev-storebannersready) | client-internal |  |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [ToggleWelcomeWindow](../events/T.md#ev-togglewelcomewindow) | client-internal |  |
| [WelcomeWindow_Closed](../events/W.md#ev-welcomewindow-closed) | addon (Lua generic event) |  |
| [WelcomeWindow_EnableTab](../events/W.md#ev-welcomewindow-enabletab) | addon (Lua generic event) |  |
| [WelcomeWindow_Loaded](../events/W.md#ev-welcomewindow-loaded) | addon (Lua generic event) |  |
| [WelcomeWindow_Open](../events/W.md#ev-welcomewindow-open) | unknown |  |
| [WelcomeWindow_RequestParent](../events/W.md#ev-welcomewindow-requestparent) | addon (Lua generic event) |  |
| [WelcomeWindow_RequestTabChange](../events/W.md#ev-welcomewindow-requesttabchange) | addon (Lua generic event) |  |
| [WelcomeWindow_TabContent](../events/W.md#ev-welcomewindow-tabcontent) | addon (Lua generic event) |  |
| [WelcomeWindow_TabSelected](../events/W.md#ev-welcomewindow-tabselected) | addon (Lua generic event) |  |
| [WelcomeWindow_Toggle](../events/W.md#ev-welcomewindow-toggle) | unknown |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[ContentFinder_OpenMapToNavPoint](../events/C.md#ev-contentfinder-openmaptonavpoint), [ExitWindow_RequestContent](../events/E.md#ev-exitwindow-requestcontent), [ExitWindow_RequestParent](../events/E.md#ev-exitwindow-requestparent), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [OverView_Loaded](../events/O.md#ev-overview-loaded), [OverView_RequestParent](../events/O.md#ev-overview-requestparent), [ShowInventory](../events/S.md#ev-showinventory), [ShowNearestRapidTransportNode](../events/S.md#ev-shownearestrapidtransportnode), [SuggestedContent_ShowMatch](../events/S.md#ev-suggestedcontent-showmatch), [ToggleZoneMap](../events/T.md#ev-togglezonemap), [WelcomeWindow_Closed](../events/W.md#ev-welcomewindow-closed), [WelcomeWindow_EnableTab](../events/W.md#ev-welcomewindow-enabletab), [WelcomeWindow_Loaded](../events/W.md#ev-welcomewindow-loaded), [WelcomeWindow_RequestParent](../events/W.md#ev-welcomewindow-requestparent), [WelcomeWindow_RequestTabChange](../events/W.md#ev-welcomewindow-requesttabchange), [WelcomeWindow_TabContent](../events/W.md#ev-welcomewindow-tabcontent), [WelcomeWindow_TabSelected](../events/W.md#ev-welcomewindow-tabselected), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetDailyLoginRewards](../libraries/AccountItemLib.md#fn-getdailyloginrewards) | 2 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetDailyLoginRewardsAvailable](../libraries/AccountItemLib.md#fn-getdailyloginrewardsavailable) | 2 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetLoginDays](../libraries/AccountItemLib.md#fn-getlogindays) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumLockboxKeyInfo](../libraries/AccountItemLib.md#fn-getpremiumlockboxkeyinfo) | 2 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumTier](../libraries/AccountItemLib.md#fn-getpremiumtier) | 2 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetStaticRewardPropertyValueForTier](../libraries/AccountItemLib.md#fn-getstaticrewardpropertyvaluefortier) | 3 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [RequestDailyLoginRewards](../libraries/AccountItemLib.md#fn-requestdailyloginrewards) | 1 | ClientDailyLoginRewardsRequest |
| [AccountItemLib](../libraries/AccountItemLib.md) | [RequestPremiumLockboxKey](../libraries/AccountItemLib.md#fn-requestpremiumlockboxkey) | 1 | ClientPremiumLockboxKeyRequest |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 51 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 32 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 7 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 45 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterSlashCommand](../libraries/Apollo.md#fn-registerslashcommand) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RemoveEventHandler](../libraries/Apollo.md#fn-removeeventhandler) | 8 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 4 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Set](../libraries/ApolloTimer.md#m-set) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 13 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [ChangeArt](../libraries/Button.md#m-changeart) | 3 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 2 |  |
| [CashWindow](../libraries/CashWindow.md) | [SetMoneySystem](../libraries/CashWindow.md#m-setmoneysystem) | 1 |  |
| [ContentFinderLib](../libraries/ContentFinderLib.md) | [GetSuggestedContent](../libraries/ContentFinderLib.md#fn-getsuggestedcontent) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 5 |  |
| [CustomerSurveyLib](../libraries/CustomerSurveyLib.md) | [GetPending](../libraries/CustomerSurveyLib.md#fn-getpending) | 1 |  |
| [CustomerSurveyTypeLib](../libraries/CustomerSurveyTypeLib.md) | [GetQuestions](../libraries/CustomerSurveyTypeLib.md#m-getquestions) | 1 |  |
| [CustomerSurveyTypeLib](../libraries/CustomerSurveyTypeLib.md) | [SendResult](../libraries/CustomerSurveyTypeLib.md#m-sendresult) | 1 | ClientCustomerSurveySubmit |
| [CustomerSurveyTypeLib](../libraries/CustomerSurveyTypeLib.md) | [SetComment](../libraries/CustomerSurveyTypeLib.md#m-setcomment) | 1 |  |
| [CustomerSurveyTypeLib](../libraries/CustomerSurveyTypeLib.md) | [SetResults](../libraries/CustomerSurveyTypeLib.md#m-setresults) | 1 |  |
| [Episode](../libraries/Episode.md) | [GetHub](../libraries/Episode.md#m-gethub) | 1 |  |
| [Episode](../libraries/Episode.md) | [is](../libraries/Episode.md#fn-is) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetCurrentZoneMap](../libraries/GameLib.md#fn-getcurrentzonemap) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetGameExitInfo](../libraries/GameLib.md#fn-getgameexitinfo) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [GetNavPoint](../libraries/GameLib.md#fn-getnavpoint) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [IsTutorialZone](../libraries/GameLib.md#fn-istutorialzone) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SetNavPoint](../libraries/GameLib.md#fn-setnavpoint) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [ShowNavPointHintArrow](../libraries/GameLib.md#fn-shownavpointhintarrow) | 1 |  |
| [Global](../libraries/Global.md) | [Camp](../libraries/Global.md#fn-camp) | 1 |  |
| [Global](../libraries/Global.md) | [CancelExit](../libraries/Global.md#fn-cancelexit) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 32 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 19 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 2 |  |
| [LiveEvent](../libraries/LiveEvent.md) | [GetBackgroundSprite](../libraries/LiveEvent.md#m-getbackgroundsprite) | 1 |  |
| [LiveEvent](../libraries/LiveEvent.md) | [GetEarnedCurrencyTooltip](../libraries/LiveEvent.md#m-getearnedcurrencytooltip) | 1 |  |
| [LiveEvent](../libraries/LiveEvent.md) | [GetEarnedCurrencyType](../libraries/LiveEvent.md#m-getearnedcurrencytype) | 2 |  |
| [LiveEventsLib](../libraries/LiveEventsLib.md) | [GetBonusLiveEventList](../libraries/LiveEventsLib.md#fn-getbonusliveeventlist) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 3 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 8 |  |
| [Money](../libraries/Money.md) | [GetDenomInfo](../libraries/Money.md#m-getdenominfo) | 1 |  |
| [Money](../libraries/Money.md) | [GetMoneyString](../libraries/Money.md#m-getmoneystring) | 2 |  |
| [Money](../libraries/Money.md) | [GetTypeString](../libraries/Money.md#m-gettypestring) | 1 |  |
| [Money](../libraries/Money.md) | [new](../libraries/Money.md#fn-new) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetObjectives](../libraries/PublicEvent.md#m-getobjectives) | 1 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetShortDescription](../libraries/PublicEventObjective.md#m-getshortdescription) | 1 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetStatus](../libraries/PublicEventObjective.md#m-getstatus) | 1 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [IsHidden](../libraries/PublicEventObjective.md#m-ishidden) | 1 |  |
| [QuestHub](../libraries/QuestHub.md) | [GetSubZoneId](../libraries/QuestHub.md#m-getsubzoneid) | 1 |  |
| [QuestHub](../libraries/QuestHub.md) | [GetWorldZoneName](../libraries/QuestHub.md#m-getworldzonename) | 1 |  |
| [QuestHub](../libraries/QuestHub.md) | [is](../libraries/QuestHub.md#fn-is) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetBanners](../libraries/StorefrontLib.md#fn-getbanners) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 5 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsStoreReady](../libraries/StorefrontLib.md#fn-isstoreready) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 4 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenStoreFromBannerLink](../libraries/StorefrontLib.md#fn-openstorefrombannerlink) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetInfo](../libraries/Unit.md#m-getinfo) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 7 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 7 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 5 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 4 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 9 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 6 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 191 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 11 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 3 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 19 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 5 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 2 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 4 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 4 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 1 |  |
| [Window](../libraries/Window.md) | [GetRadioSel](../libraries/Window.md#m-getradiosel) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 1 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 5 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 2 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 6 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 20 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 2 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 12 |  |
| [Window](../libraries/Window.md) | [SetAnchorPoints](../libraries/Window.md#m-setanchorpoints) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 22 |  |
| [Window](../libraries/Window.md) | [SetOpacity](../libraries/Window.md#m-setopacity) | 5 |  |
| [Window](../libraries/Window.md) | [SetRadioSelButton](../libraries/Window.md#m-setradioselbutton) | 3 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 16 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 34 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 3 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 10 |  |
| [Window](../libraries/Window.md) | [SetTooltipForm](../libraries/Window.md#m-settooltipform) | 4 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 3 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 46 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 4 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 7 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 7 |  |

## Window events used in its forms

`ButtonSignal` (26), `ButtonCheck` (8), `GenerateTooltip` (4), `MouseEnter` (1), `WindowClosed` (1)
