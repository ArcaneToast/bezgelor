# TaxiMap

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Taxi vendor flight map and Rapid Transport (teleport anywhere) map, plus the shuttle confirmation prompt.

*Files:* `TaxiMap.lua`, `TaxiMap.xml`, `toc.xml` · 948 lines of Lua

## Server-driven state it needs

- InvokeTaxiWindow(unitTaxi, bSettlerTaxi): unitTaxi:GetFlightPaths() nodes with idNode, strName, eType, bUnlocked, bOrigin, bTransportAllowed; a nil unitTaxi means Rapid Transport
- GameLib.GetRapidTransportDestinationsForWorld, GetRapidTransportCooldown, GetNearestRapidTransportNodeForWorldLocation; FlightPathUpdate
- InvokeShuttlePrompt(unitTaxi) with unitTaxi:GetTransferDestination()

## Notable logic

- A taxi purchase calls unitTaxi:PurchaseFlightPath(idNode) only if GetFlightPathToPoint finds a route; locked nodes show 'not unlocked'
- Rapid Transport uses the protected ActionConfirmButton type RapidTransport with the node id; shuttles call unitTaxi:TakeShuttle()

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [CloseVendorWindow](../events/C.md#ev-closevendorwindow) | client (NPC interaction) | NPC interaction: Vendor close |
| [FlightPathUpdate](../events/F.md#ev-flightpathupdate) | traced (direct) | ServerFlightPathUpdate |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [InterfaceMenu_InvokeTaxiWindow](../events/I.md#ev-interfacemenu-invoketaxiwindow) | unknown |  |
| [InvokeShuttlePrompt](../events/I.md#ev-invokeshuttleprompt) | client (NPC interaction) | NPC interaction: Shuttle open |
| [InvokeTaxiWindow](../events/I.md#ev-invoketaxiwindow) | client (NPC interaction) | NPC interaction: FlightPathNew open, FlightPath open |
| [ShowNearestRapidTransportNode](../events/S.md#ev-shownearestrapidtransportnode) | addon (Lua generic event) |  |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [SubZoneChanged](../events/S.md#ev-subzonechanged) | client-internal |  |
| [TaxiWindowClose](../events/T.md#ev-taxiwindowclose) | client (NPC interaction) | NPC interaction: FlightPathSettler close, FlightPathNew close |
| [UnitEnteredCombat](../events/U.md#ev-unitenteredcombat) | inferred from naming | ServerUnitEnteredCombat |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |
| [ZoneMapWindowModeChange](../events/Z.md#ev-zonemapwindowmodechange) | client-internal |  |

## Events it fires (Event_FireGenericEvent)

[InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister), [WindowManagementRemove](../events/W.md#ev-windowmanagementremove)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 1 |  |
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 43 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 14 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 3 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 2 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 11 |  |
| [GameLib](../libraries/GameLib.md) | [GetCurrentZoneMap](../libraries/GameLib.md#fn-getcurrentzonemap) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetNearestRapidTransportNodeForWorldLocation](../libraries/GameLib.md#fn-getnearestrapidtransportnodeforworldlocation) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerLevel](../libraries/GameLib.md#fn-getplayerlevel) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetRapidTransportCooldown](../libraries/GameLib.md#fn-getrapidtransportcooldown) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetRapidTransportDestinationsForWorld](../libraries/GameLib.md#fn-getrapidtransportdestinationsforworld) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [IsTutorialZone](../libraries/GameLib.md#fn-istutorialzone) | 1 |  |
| [Global](../libraries/Global.md) | [Event_CancelTaxiVendor](../libraries/Global.md#fn-event-canceltaxivendor) | 2 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 4 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 5 |  |
| [HousingLib](../libraries/HousingLib.md) | [IsHousingWorld](../libraries/HousingLib.md#fn-ishousingworld) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [Money](../libraries/Money.md) | [GetAccountCurrencyType](../libraries/Money.md#m-getaccountcurrencytype) | 2 |  |
| [Money](../libraries/Money.md) | [GetMoneyType](../libraries/Money.md#m-getmoneytype) | 2 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetFlightPathToPoint](../libraries/Unit.md#m-getflightpathtopoint) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetFlightPaths](../libraries/Unit.md#m-getflightpaths) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetTransferDestination](../libraries/Unit.md#m-gettransferdestination) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsInCombat](../libraries/Unit.md#m-isincombat) | 1 |  |
| [Unit](../libraries/Unit.md) | [PurchaseFlightPath](../libraries/Unit.md#m-purchaseflightpath) | 1 |  |
| [Unit](../libraries/Unit.md) | [TakeShuttle](../libraries/Unit.md#m-takeshuttle) | 1 | Msg_0x0FF |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 11 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 7 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 64 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 2 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 2 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 6 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 4 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 6 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 4 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 16 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 12 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 3 |  |
| [Window](../libraries/Window.md) | [SetTooltipForm](../libraries/Window.md#m-settooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 31 |  |
| [Window](../libraries/Window.md) | [WindowPointToClientPoint](../libraries/Window.md#m-windowpointtoclientpoint) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [GetAllSubZoneInfo](../libraries/ZoneMapWindow.md#m-getallsubzoneinfo) | 2 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [GetContinentInfo](../libraries/ZoneMapWindow.md#m-getcontinentinfo) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [GetContinentZoneInfo](../libraries/ZoneMapWindow.md#m-getcontinentzoneinfo) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [GetObjectsAt](../libraries/ZoneMapWindow.md#m-getobjectsat) | 2 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [SetDisplayMode](../libraries/ZoneMapWindow.md#m-setdisplaymode) | 5 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [SetMaxDisplayMode](../libraries/ZoneMapWindow.md#m-setmaxdisplaymode) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [SetMinDisplayMode](../libraries/ZoneMapWindow.md#m-setmindisplaymode) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [TogglePOIs](../libraries/ZoneMapWindow.md#m-togglepois) | 1 |  |

## Window events used in its forms

`ButtonSignal` (24), `MouseButtonDown` (2), `MouseButtonUp` (2), `WindowClosed` (2), `MouseMove` (1), `RapidTransportResult` (1)
