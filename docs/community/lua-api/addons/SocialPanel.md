# SocialPanel

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

The Social window frame: splash page and tabs for Contacts (FriendsList), Neighbors, Community, Guild and up to 5 Circles. It lazily initializes the sub-addons.

*Files:* `SocialPanel.lua`, `SocialPanel.xml`, `toc.xml` · 453 lines of Lua

## Server-driven state it needs

- GuildLib.GetGuilds() supplies the circles (GuildType_Circle) and the community (GuildType_Community). GuildChange, GuildName and HousingBasicsUpdated redraw it.
- HousingLib.IsResidenceOwner() gates the Neighbors tab; non-owners get a disabled button
- GuildLib.CanCreate(GuildType_Circle) and the premium tier gate the 'add circle' slot. Free players get one circle slot and the others show as locked.

## Notable logic

- It fires GenericEvent_Initialize* and Destroy* for Friends, Neighbors, Guild, Circles and Communities as tabs change. Each sub-addon creates its window inside the frame passed to it.
- If circles exist but GuildLib:IsLoading() is true, the splash screen retries on a RetryLoadingSocialPanel timer.
- Friend-invite badges are recomputed on Friendship(Account)InvitesRecieved/InviteRemoved and EventGeneric_FriendInviteSeen.
- Entry points: ToggleSocialWindow, ToggleGuild, InvokeFriendsList, InvokeNeighborsList and the GenericEvent_Open*Panel events.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [EventGeneric_FriendInviteSeen](../events/E.md#ev-eventgeneric-friendinviteseen) | addon (Lua generic event) |  |
| [EventGeneric_OpenSocialPanel](../events/E.md#ev-eventgeneric-opensocialpanel) | addon (Lua generic event) |  |
| [FriendshipAccountDataUpdate](../events/F.md#ev-friendshipaccountdataupdate) | traced (direct) | ServerFriendshipAccountUpdate, ServerFriendshipAccountRemovedCharacter, ServerFriendshipAccountDisplayNameUpdate |
| [FriendshipAccountFriendRemoved](../events/F.md#ev-friendshipaccountfriendremoved) | traced (direct) | ServerFriendshipAccountRemoved |
| [FriendshipAccountInviteRemoved](../events/F.md#ev-friendshipaccountinviteremoved) | traced (direct) | ServerFriendshipAccountInviteRemove |
| [FriendshipAccountInvitesRecieved](../events/F.md#ev-friendshipaccountinvitesrecieved) | client-internal |  |
| [FriendshipInviteRemoved](../events/F.md#ev-friendshipinviteremoved) | traced (direct) | ServerFriendshipInviteRemove |
| [FriendshipInvitesRecieved](../events/F.md#ev-friendshipinvitesrecieved) | client-internal |  |
| [FriendshipRemove](../events/F.md#ev-friendshipremove) | traced (direct) | ServerFriendshipRemove |
| [FriendshipUpdateOnline](../events/F.md#ev-friendshipupdateonline) | client-internal |  |
| [GenericEvent_OpenFriendsPanel](../events/G.md#ev-genericevent-openfriendspanel) | unknown |  |
| [GenericEvent_OpenGuildPanel](../events/G.md#ev-genericevent-openguildpanel) | unknown |  |
| [GenericEvent_OpenNeighborsPanel](../events/G.md#ev-genericevent-openneighborspanel) | unknown |  |
| [GuildChange](../events/G.md#ev-guildchange) | traced (direct) | ServerGuildRemove, ServerGuildJoin, ServerGuildInit |
| [GuildName](../events/G.md#ev-guildname) | traced (direct) | ServerGuildRename |
| [HousingBasicsUpdated](../events/H.md#ev-housingbasicsupdated) | traced (direct) | ServerHousingBasics |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [InvokeFriendsList](../events/I.md#ev-invokefriendslist) | client-internal |  |
| [InvokeNeighborsList](../events/I.md#ev-invokeneighborslist) | unknown |  |
| [PremiumTierChanged](../events/P.md#ev-premiumtierchanged) | client-internal |  |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [ToggleGuild](../events/T.md#ev-toggleguild) | client-internal |  |
| [ToggleSocialWindow](../events/T.md#ev-togglesocialwindow) | client-internal |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[EventGeneric_OpenCircleRegistrationPanel](../events/E.md#ev-eventgeneric-opencircleregistrationpanel), [GenericEvent_DestroyCircles](../events/G.md#ev-genericevent-destroycircles), [GenericEvent_DestroyCommunities](../events/G.md#ev-genericevent-destroycommunities), [GenericEvent_DestroyFriends](../events/G.md#ev-genericevent-destroyfriends), [GenericEvent_DestroyGuild](../events/G.md#ev-genericevent-destroyguild), [GenericEvent_DestroyNeighbors](../events/G.md#ev-genericevent-destroyneighbors), [GenericEvent_InitializeCircles](../events/G.md#ev-genericevent-initializecircles), [GenericEvent_InitializeCommunities](../events/G.md#ev-genericevent-initializecommunities), [GenericEvent_InitializeFriends](../events/G.md#ev-genericevent-initializefriends), [GenericEvent_InitializeGuild](../events/G.md#ev-genericevent-initializeguild), [GenericEvent_InitializeNeighbors](../events/G.md#ev-genericevent-initializeneighbors), [InterfaceMenuList_AlertAddOn](../events/I.md#ev-interfacemenulist-alertaddon), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [SocialWindowHasBeenClosed](../events/S.md#ev-socialwindowhasbeenclosed), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumSystem](../libraries/AccountItemLib.md#fn-getpremiumsystem) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 11 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 25 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 4 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetAccountInviteList](../libraries/FriendshipLib.md#fn-getaccountinvitelist) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetAccountList](../libraries/FriendshipLib.md#fn-getaccountlist) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetInviteList](../libraries/FriendshipLib.md#fn-getinvitelist) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetList](../libraries/FriendshipLib.md#fn-getlist) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 25 |  |
| [Global](../libraries/Global.md) | [Event_ShowTutorial](../libraries/Global.md#fn-event-showtutorial) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 3 |  |
| [GuildLib](../libraries/GuildLib.md) | [CanCreate](../libraries/GuildLib.md#fn-cancreate) | 3 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetGuilds](../libraries/GuildLib.md#fn-getguilds) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [IsResidenceOwner](../libraries/HousingLib.md#fn-isresidenceowner) | 2 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSignatureTooltipForm](../libraries/Tooltip.md#fn-getsignaturetooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 2 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 4 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 31 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 3 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 2 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 3 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 1 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 2 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 7 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 15 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (7), `ButtonUncheck` (7), `ButtonSignal` (2), `WindowClosed` (1)
