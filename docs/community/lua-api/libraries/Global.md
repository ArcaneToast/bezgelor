# Global

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* global

Global functions available to every addon, and the global event namespace.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 124 | 0 | 0 | 0 | 2531 | 138 |

## Functions

[Event_FireGenericEvent](#fn-event-firegenericevent) · [Event_ToggleQuestLog](#fn-event-togglequestlog) · [Event_ToggleCodex](#fn-event-togglecodex) · [Event_ShowQuestLog](#fn-event-showquestlog) · [Event_HideQuestLog](#fn-event-hidequestlog) · [Event_ToggleAchievementWindow](#fn-event-toggleachievementwindow) · [Event_CloseVendorWindow](#fn-event-closevendorwindow) · [Event_CancelVending](#fn-event-cancelvending) · [Event_CancelTaxiVendor](#fn-event-canceltaxivendor) · [Event_CancelConverting](#fn-event-cancelconverting) · [Event_CancelExperimentation](#fn-event-cancelexperimentation) · [Event_CloseTradeskillTrainerWindow](#fn-event-closetradeskilltrainerwindow) · [Event_CancelTradeskillTraining](#fn-event-canceltradeskilltraining) · [Event_CloseCraftingWindow](#fn-event-closecraftingwindow) · [Event_CancelCrafting](#fn-event-cancelcrafting) · [Event_CloseBankWindow](#fn-event-closebankwindow) · [Event_CancelBanking](#fn-event-cancelbanking) · [Event_ToggleMailWindow](#fn-event-togglemailwindow) · [Event_ShowTutorial](#fn-event-showtutorial) · [Event_CancelEngravingStation](#fn-event-cancelengravingstation) · [Event_CancelSettlerHub](#fn-event-cancelsettlerhub) · [Event_CancelTraining](#fn-event-canceltraining) · [Event_CancelHousingMannequin](#fn-event-cancelhousingmannequin) · [Event_CancelCommodities](#fn-event-cancelcommodities) · [Event_CancelAuctionhouse](#fn-event-cancelauctionhouse) · [Event_CancelDyeWindow](#fn-event-canceldyewindow) · [Event_CancelGuildRegistration](#fn-event-cancelguildregistration) · [Event_CancelGuildBank](#fn-event-cancelguildbank) · [Event_CancelWarpartyBank](#fn-event-cancelwarpartybank) · [Event_CancelMail](#fn-event-cancelmail) · [Event_CancelCityDirections](#fn-event-cancelcitydirections) · [Print](#fn-print) · [InvokeOptionsScreen](#fn-invokeoptionsscreen) · [GetUnit](#fn-getunit) · [GetMouseOverUnit](#fn-getmouseoverunit) · [BuyItemFromVendor](#fn-buyitemfromvendor) · [SellItemToVendor](#fn-sellitemtovendor) · [SellItemToVendorById](#fn-sellitemtovendorbyid) · [BuybackItemFromVendor](#fn-buybackitemfromvendor) · [IsRepairVendor](#fn-isrepairvendor) · [RepairItemVendor](#fn-repairitemvendor) · [RepairAllItemsVendor](#fn-repairallitemsvendor) · [IsRechargeVendor](#fn-isrechargevendor) · [RechargeItemVendor](#fn-rechargeitemvendor) · [Chat_PostDatachronMsg](#fn-chat-postdatachronmsg) · [IsGameValid](#fn-isgamevalid) · [IsInVehicle](#fn-isinvehicle) · [IsActionBarSetVisible](#fn-isactionbarsetvisible) · [IsDemo](#fn-isdemo) · [GetDemoType](#fn-getdemotype) · [IsInGame](#fn-isingame) · [Camp](#fn-camp) · [ExitNow](#fn-exitnow) · [CancelExit](#fn-cancelexit) · [ReportError](#fn-reporterror) · [ShowInventory](#fn-showinventory) · [ToggleInventory](#fn-toggleinventory) · [GetItemInfo](#fn-getiteminfo) · [ToggleTradeSkillsInventory](#fn-toggletradeskillsinventory) · [ToggleAbilitiesWindow](#fn-toggleabilitieswindow) · [ToggleCharacterWindow](#fn-togglecharacterwindow) · [GetAbilitiesWindow](#fn-getabilitieswindow) · [GetCharacterWindow](#fn-getcharacterwindow) · [GetQuestItemCount](#fn-getquestitemcount) · [NextQuestItem](#fn-nextquestitem) · [PreviousQuestItem](#fn-previousquestitem) · [GetQuestItem](#fn-getquestitem) · [SetQuestItem](#fn-setquestitem) · [GetXp](#fn-getxp) · [GetXpToCurrentLevel](#fn-getxptocurrentlevel) · [GetXpToNextLevel](#fn-getxptonextlevel) · [GetXpPercentToNextLevel](#fn-getxppercenttonextlevel) · [GetRestXp](#fn-getrestxp) · [GetRestXpKillCreaturePool](#fn-getrestxpkillcreaturepool) · [GetElderPoints](#fn-getelderpoints) · [GetPeriodicElderPoints](#fn-getperiodicelderpoints) · [ExitGame](#fn-exitgame) · [GetCurrentSubZoneName](#fn-getcurrentsubzonename) · [GetCurrentZoneName](#fn-getcurrentzonename) · [GetConColor](#fn-getconcolor) · [RequestReloadUI](#fn-requestreloadui) · [GetDemoTimeRemaining](#fn-getdemotimeremaining) · [GetResolutionCount](#fn-getresolutioncount) · [GetNthResolution](#fn-getnthresolution) · [String_GetString](#fn-string-getstring) · [String_GetWeaselString](#fn-string-getweaselstring) · [Interaction_Result](#fn-interaction-result) · [GetGameString](#fn-getgamestring) · [GetGameInt](#fn-getgameint) · [GetGameFloat](#fn-getgamefloat) · [Creature_GetName](#fn-creature-getname) · [PlayerTicketDialog_Report](#fn-playerticketdialog-report) · [PlayerTicket_GetSubtype](#fn-playerticket-getsubtype) · [PlayerTicket_GetErrorTypeList](#fn-playerticket-geterrortypelist) · [GetDeathPenalty](#fn-getdeathpenalty) · [GetWakeHereTime](#fn-getwakeheretime) · [GetForceRezTime](#fn-getforcereztime) · [GetRezIsDead](#fn-getrezisdead) · [GetRezCost](#fn-getrezcost) · [GetRezOptionWakeHere](#fn-getrezoptionwakehere) · [GetRezOptionHolocrypt](#fn-getrezoptionholocrypt) · [GetRezOptionExitInstance](#fn-getrezoptionexitinstance) · [GetRezOptionAcceptCasterRez](#fn-getrezoptionacceptcasterrez) · [Pet_GetValidStances](#fn-pet-getvalidstances) · [Pet_GetStance](#fn-pet-getstance) · [Pet_SetStance](#fn-pet-setstance) · [Cinematics_Play](#fn-cinematics-play) · [Cinematics_Cancel](#fn-cinematics-cancel) · [GetMapTrackedUnitData](#fn-getmaptrackedunitdata) · [Event_CancelCREDDExchange](#fn-event-cancelcreddexchange) · [GetResourceCooldownPercent](#fn-getresourcecooldownpercent) · [Event_CancelContractBoard](#fn-event-cancelcontractboard) · [Event_CancelEldanForge](#fn-event-canceleldanforge) · [Event_CancelBarber](#fn-event-cancelbarber) · [Event_CancelMasterCraftsman](#fn-event-cancelmastercraftsman) · [SellJunkToVendor](#fn-selljunktovendor) · [CloseStore](#fn-closestore) · [Event_CancelCommunityRegistration](#fn-event-cancelcommunityregistration) · [Event_CancelRealmBanking](#fn-event-cancelrealmbanking) · [Event_CloseRealmBankWindow](#fn-event-closerealmbankwindow) · [IsStoreOpen](#fn-isstoreopen) · [OpenAccountInventory](#fn-openaccountinventory) · [OpenFortunes](#fn-openfortunes) · [OpenInventory](#fn-openinventory)

## Related global events

The client documents most events in a single global namespace. These are associated with Global by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [AccountInventoryWindowShow](../events/A.md#ev-accountinventorywindowshow) |  | client-internal |  |
| [CloseCraftingWindow](../events/C.md#ev-closecraftingwindow) | Fired when the UI explicity calls the Event_CloseCraftingWindow() function. | client-internal |  |
| [CloseTradeskillTrainerWindow](../events/C.md#ev-closetradeskilltrainerwindow) | Fired if the player interacts with another unit while interacting with a tradeskill trainer. It's also fired when the Event_CloseTradeskill… | client (NPC interaction) | NPC interaction TradeskillTrainer close |
| [CloseVendorWindow](../events/C.md#ev-closevendorwindow) | Fired when the player interacts with another unit while the Vendor UI is up, moves out of range of a vendor while the Vendor UI is open, or… | client (NPC interaction) | NPC interaction Vendor close |
| [HideBank](../events/H.md#ev-hidebank) | Fires whenever the player is interacting with a Bank NPC and either interacts with another unit or moves too far from the NPC. | client (NPC interaction) | NPC interaction Bank close |
| [HideQuestLog](../events/H.md#ev-hidequestlog) | Fires in response to the Event_HideQuestLog() function that can be called from Lua. | client-internal |  |
| [HideRealmBank](../events/H.md#ev-hiderealmbank) | *(not in the client docs)* | client (NPC interaction) | NPC interaction SharedRealmBank close |
| [ShowInventory](../events/S.md#ev-showinventory) | Fires in response to the ShowInventory() function. | client-internal |  |
| [ShowQuestLog](../events/S.md#ev-showquestlog) | Fires when the UI calls the Event_ShowQuestLoc() function. | client-internal |  |
| [StoreClosed](../events/S.md#ev-storeclosed) |  | traced (indirect) | ServerChangeWorld, ServerForceKick, ServerLogout |
| [ToggleAchievementWindow](../events/T.md#ev-toggleachievementwindow) | Fires whenever the player presses the keybinding tied to the achievements window or the Event_ToggleAchievementWindow() function is called… | client-internal |  |
| [ToggleCodex](../events/T.md#ev-togglecodex) | Fires whenever the player presses the keybind tied to the Codex menu or called Event_ToggleCodex() from the UI. This event is only fired fo… | client-internal |  |
| [ToggleMailWindow](../events/T.md#ev-togglemailwindow) | Fires whenever the player presses the key bound to Mail. This event is only handled by the player who pressed the key. | client-internal |  |
| [ToggleQuestLog](../events/T.md#ev-togglequestlog) | Fires whenever the UI calls the Event_ToggleQuestLog() function or the player presses the key bound to the quest log. This is only sent to… | client-internal |  |

## Function reference

<a id="fn-event-firegenericevent"></a>
### Event_FireGenericEvent

`Event_FireGenericEvent(strEventName)`

Fires an event for other addons to handle.

| Parameter | Type | Description |
|---|---|---|
| `strEventName` | String | The event that you want to fire. |

*Remarks:* This will fire any custom event, making it easy to pass information between addons on the same machine. Any additional parameters passed in to the function will be passed along in the function handler.

*Used by shipped addons:* 828 call sites in 118 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (39), [WelcomeWindow](../addons/WelcomeWindow.md) (32), [Housing](../addons/Housing.md) (30), [SocialPanel](../addons/SocialPanel.md) (25), [Datachron](../addons/Datachron.md) (23), [OptionsInterface](../addons/OptionsInterface.md) (21), [Tradeskills](../addons/Tradeskills.md) (21), [ZoneMap](../addons/ZoneMap.md) (17), [CraftingResume](../addons/CraftingResume.md) (16), [MatchMaker](../addons/MatchMaker.md) (16), [ProgressLog](../addons/ProgressLog.md) (15), [ChatLog](../addons/ChatLog.md) (14) …and 106 more.

<a id="fn-event-togglequestlog"></a>
### Event_ToggleQuestLog

`Event_ToggleQuestLog()`

Fires the ToggleQuestLog event.

*Client binary trace:* fires [ToggleQuestLog](../events/T.md#ev-togglequestlog).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-event-togglecodex"></a>
### Event_ToggleCodex

`Event_ToggleCodex()`

Fires the ToggleCodex event.

*Client binary trace:* fires [ToggleCodex](../events/T.md#ev-togglecodex).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-event-showquestlog"></a>
### Event_ShowQuestLog

`Event_ShowQuestLog(idQuest)`

Fires the ShowQuestLog event.

| Parameter | Type | Description |
|---|---|---|
| `idQuest` | Integer | The id number of the quest that the Quest Log should open to. |

*Client binary trace:* fires [ShowQuestLog](../events/S.md#ev-showquestlog).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-event-hidequestlog"></a>
### Event_HideQuestLog

`Event_HideQuestLog()`

Fires the HideQuestLog event.

*Client binary trace:* fires [HideQuestLog](../events/H.md#ev-hidequestlog).

*Used by shipped addons:* 1 call site in 1 addon: [Datachron](../addons/Datachron.md) (1).

<a id="fn-event-toggleachievementwindow"></a>
### Event_ToggleAchievementWindow

`Event_ToggleAchievementWindow()`

Fires the ToggleAchievementWindow event.

*Client binary trace:* fires [ToggleAchievementWindow](../events/T.md#ev-toggleachievementwindow).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-event-closevendorwindow"></a>
### Event_CloseVendorWindow

`Event_CloseVendorWindow()`

Fires the CloseVendorWindow event.

*Client binary trace:* fires [CloseVendorWindow](../events/C.md#ev-closevendorwindow).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-event-cancelvending"></a>
### Event_CancelVending

`Event_CancelVending()`

If the player's current interact target is a Vendor NPC, this function deselects it and fires the CloseVendorWindow event.

*Used by shipped addons:* 1 call site in 1 addon: [Vendor](../addons/Vendor.md) (1).

<a id="fn-event-canceltaxivendor"></a>
### Event_CancelTaxiVendor

`Event_CancelTaxiVendor()`

If the player's current interact target is a Taxi NPC, this function deselects it and fires the TaxiWindowClose event.

*Used by shipped addons:* 2 call sites in 1 addon: [TaxiMap](../addons/TaxiMap.md) (2).

<a id="fn-event-cancelconverting"></a>
### Event_CancelConverting

`Event_CancelConverting()`

If the player's current interact target is a resource conversion NPC, this function deselects it and fires the ResourceConversionClose event.

*Used by shipped addons:* 1 call site in 1 addon: [ResourceConversion](../addons/ResourceConversion.md) (1).

<a id="fn-event-cancelexperimentation"></a>
### Event_CancelExperimentation

`Event_CancelExperimentation()`

*Docs flags:* NotStandard

If the player's current interact target is a Scientist Experimentation mission, this clears it.

*Remarks:* Currently, this only changes things on the back end. This function will not cancel the Experimentation mission and has no event tied to it.

*Developer note (from the docs):* If there is no event tied to it and it does not cancel the mission, what's the point?

*Used by shipped addons:* 1 call site in 1 addon: [PathScientistContent](../addons/PathScientistContent.md) (1).

<a id="fn-event-closetradeskilltrainerwindow"></a>
### Event_CloseTradeskillTrainerWindow

`Event_CloseTradeskillTrainerWindow()`

*Docs flags:* NotStandard

Calls the CloseTradeskillTrainerWindow event and clears the player's interact target if it is a tradeskill trainer (which will call CloseTradeskillTrainerWindow a second time).

*Remarks:* This differs from the Event_CancelTradeskillTraining function in that it is guarenteed to call CloseTradeskillTrainerWindow, even if the player isn't targeting a tradeskill trainer. Because of this, Event_CancelTradeskillTraining is a safer function to use.

*Developer note (from the docs):* Why do we have this? It seems less safe than Event_CancelTradeskillTraining.

*Client binary trace:* fires [CloseTradeskillTrainerWindow](../events/C.md#ev-closetradeskilltrainerwindow).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-event-canceltradeskilltraining"></a>
### Event_CancelTradeskillTraining

`Event_CancelTradeskillTraining()`

If the player's current interact target is a Tradeskill Trainer NPC, this function deselects it and fires the CloseTradeskillTrainer event.

*Used by shipped addons:* 1 call site in 1 addon: [TradeskillTrainer](../addons/TradeskillTrainer.md) (1).

<a id="fn-event-closecraftingwindow"></a>
### Event_CloseCraftingWindow

`Event_CloseCraftingWindow()`

Calls the CloseCraftingWindow event.

*Client binary trace:* fires [CloseCraftingWindow](../events/C.md#ev-closecraftingwindow).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-event-cancelcrafting"></a>
### Event_CancelCrafting

`Event_CancelCrafting()`

If the player's current interact target is a crafting station, this function deselects it and fires the CraftingStationClose event.

*Used by shipped addons:* 1 call site in 1 addon: [Crafting](../addons/Crafting.md) (1).

<a id="fn-event-closebankwindow"></a>
### Event_CloseBankWindow

`Event_CloseBankWindow()`

Fires the BankWindowClose event.

*Client binary trace:* fires [HideBank](../events/H.md#ev-hidebank).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-event-cancelbanking"></a>
### Event_CancelBanking

`Event_CancelBanking()`

If the player's current interact target is a player bank, this function deselects it and fires the BankWindowClose event.

*Used by shipped addons:* 1 call site in 1 addon: [BankViewer](../addons/BankViewer.md) (1).

<a id="fn-event-togglemailwindow"></a>
### Event_ToggleMailWindow

`Event_ToggleMailWindow()`

Fires the ToggleMailWindow event.

*Client binary trace:* fires [ToggleMailWindow](../events/T.md#ev-togglemailwindow).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-event-showtutorial"></a>
### Event_ShowTutorial

`Event_ShowTutorial(idTutorial, bInstant, wndAnchor, nRelativePostion1, nRelativePosition2, nSpacing)`

*Docs flags:* NotTested

Fires the ShowTutorial event.

| Parameter | Type | Description |
|---|---|---|
| `idTutorial` | Integer | The id number of the tutorial that should be shown. |
| `bInstant` | Boolean | Determines whether the tutorial should appear instantly or fade in. |
| `wndAnchor` | Window | The window that the tutorial is anchored to. This variable is optional. |
| `nRelativePostion1` | Integer | The tutorial's position in relation to the window it is attached to. This only needs to be included if wndAnchor is set. |
| `nRelativePosition2` | Integer | tutorial's position in relation to the window it is anchored to. This only needs to be included if wndAnchor is set. |
| `nSpacing` | Integer | The amount of spacing between the tutorial and the window it is anchored to. This only needs to be included if wndAnchor is set. |

*Developer note (from the docs):* Need to test everything from wndAnchor on down since we dont use it anywhere.

*Used by shipped addons:* 36 call sites in 14 addons: [PrimalMatrix](../addons/PrimalMatrix.md) (8), [Crafting](../addons/Crafting.md) (7), [Abilities](../addons/Abilities.md) (6), [Inventory](../addons/Inventory.md) (4), [LoreWindow](../addons/LoreWindow.md) (2), [AbilityAMPs](../addons/AbilityAMPs.md) (1), [Challenges](../addons/Challenges.md) (1), [Character](../addons/Character.md) (1), [CraftingGrid](../addons/CraftingGrid.md) (1), [CraftingResume](../addons/CraftingResume.md) (1), [Mail](../addons/Mail.md) (1), [MarketplaceCREDD](../addons/MarketplaceCREDD.md) (1) …and 2 more.

<a id="fn-event-cancelengravingstation"></a>
### Event_CancelEngravingStation

`Event_CancelEngravingStation()`

If the player's current interact target is an engraving station, this function deselects it and fires the TradeskillEngravingStationClose event.

*Used by shipped addons:* 1 call site in 1 addon: [Runecrafting](../addons/Runecrafting.md) (1).

<a id="fn-event-cancelsettlerhub"></a>
### Event_CancelSettlerHub

`Event_CancelSettlerHub()`

If the player's current interact target is a Settler Hub, this function deselects it and fires the SettlerHubClose event.

*Used by shipped addons:* 2 call sites in 1 addon: [BuildMap](../addons/BuildMap.md) (2).

<a id="fn-event-canceltraining"></a>
### Event_CancelTraining

`Event_CancelTraining()`

*Docs flags:* Deprecated

If the player's current interact target is a Ability Trainer NPC, this function deselects it and fires the AbilitiesWindowClose event.

*Remarks:* Since Ability Trainers are no longer in game, this function does nothing.

*Used by shipped addons:* 1 call site in 1 addon: [AbilityVendor](../addons/AbilityVendor.md) (1).

<a id="fn-event-cancelhousingmannequin"></a>
### Event_CancelHousingMannequin

`Event_CancelHousingMannequin()`

If the player's current interact target is a Mannequin NPC, this function deselects it and fires the MannequinWindowClose event.

*Used by shipped addons:* 1 call site in 1 addon: [Costumes](../addons/Costumes.md) (1).

<a id="fn-event-cancelcommodities"></a>
### Event_CancelCommodities

`Event_CancelCommodities()`

If the player's current interact target is a Commodities Exchange NPC, this function deselects it and fires the MarketplaceWindowClose event.

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1).

<a id="fn-event-cancelauctionhouse"></a>
### Event_CancelAuctionhouse

`Event_CancelAuctionhouse()`

If the player's current interact target is an Auctioneer, this function deselects it and fires the AuctionWindowClose event.

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceAuction](../addons/MarketplaceAuction.md) (1).

<a id="fn-event-canceldyewindow"></a>
### Event_CancelDyeWindow

`Event_CancelDyeWindow()`

If the player's current interact target is a Stylist NPC, this function deselects it and fires the DyeWindowClose event.

*Used by shipped addons:* 1 call site in 1 addon: [CharacterCustomization](../addons/CharacterCustomization.md) (1).

<a id="fn-event-cancelguildregistration"></a>
### Event_CancelGuildRegistration

`Event_CancelGuildRegistration()`

If the player's current interact target is a Guild Registrar NPC, this function deselects it and fires the GuildRegistrarClose event.

*Used by shipped addons:* 2 call sites in 2 addons: [GuildDesigner](../addons/GuildDesigner.md) (1), [GuildRegistration](../addons/GuildRegistration.md) (1).

<a id="fn-event-cancelguildbank"></a>
### Event_CancelGuildBank

`Event_CancelGuildBank()`

If the player's current interact target is a Guild Bank NPC, this function deselects it and fires the GuildBankerClose event.

*Used by shipped addons:* 2 call sites in 1 addon: [GuildBank](../addons/GuildBank.md) (2).

<a id="fn-event-cancelwarpartybank"></a>
### Event_CancelWarpartyBank

`Event_CancelWarpartyBank()`

If the player's current interact target is a Warparty Bank, this function deselects it and fires the WarPartyBankerClose event.

*Used by shipped addons:* 3 call sites in 2 addons: [GuildBank](../addons/GuildBank.md) (2), [WarpartyBank](../addons/WarpartyBank.md) (1).

<a id="fn-event-cancelmail"></a>
### Event_CancelMail

`Event_CancelMail()`

If the player's current interact target is a Mailbox NPC, this function deselects it and fires the MailBoxDeactivate event.

*Used by shipped addons:* 1 call site in 1 addon: [Mail](../addons/Mail.md) (1).

<a id="fn-event-cancelcitydirections"></a>
### Event_CancelCityDirections

`Event_CancelCityDirections()`

If the player's current interact target is a capital city guard, this function deselects it and fires the CityDirectionsClose event.

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="fn-print"></a>
### Print

`Print(strOutput)`

Sends text to the System chat channel. This text will only be shown on the client that calls this function

| Parameter | Type | Description |
|---|---|---|
| `strOutput` | String | The string that is output to the System channel. |

*Used by shipped addons:* 6 call sites in 6 addons: [Achievements](../addons/Achievements.md) (1), [ErrorDialog](../addons/ErrorDialog.md) (1), [Keybinding](../addons/Keybinding.md) (1), [LootNotificationWindow](../addons/LootNotificationWindow.md) (1), [MessageManager](../addons/MessageManager.md) (1), `Houston/LuaTemplate.lua` (1).

<a id="fn-invokeoptionsscreen"></a>
### InvokeOptionsScreen

`InvokeOptionsScreen()`

Opens the Options UI.

*Used by shipped addons:* 4 call sites in 1 addon: [InterfaceMenuList](../addons/InterfaceMenuList.md) (4).

<a id="fn-getunit"></a>
### GetUnit

`GetUnit(idUnit) → Unit`

Returns the unit with the specified unit id.

| Parameter | Type | Description |
|---|---|---|
| `idUnit` | Integer | The unit's id number. |

**Returns** *Unit* — The unit that the id belongs to.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmouseoverunit"></a>
### GetMouseOverUnit

`GetMouseOverUnit() → Unit`

Returns the unit that the player's mouse is hovering over.

**Returns** *Unit* — The unit that the player's mouse is hovering over. If there is no unit there, this returns nil.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-buyitemfromvendor"></a>
### BuyItemFromVendor

`BuyItemFromVendor(idUnique, nQuantity)`

Purchases the specified item from the vendor if the player can afford it.

| Parameter | Type | Description |
|---|---|---|
| `idUnique` | Integer | The item's unique id number. |
| `nQuantity` | Integer | How many of the specified item the player wishes to buy. |

*Used by shipped addons:* 1 call site in 1 addon: [Vendor](../addons/Vendor.md) (1).

<a id="fn-sellitemtovendor"></a>
### SellItemToVendor

`SellItemToVendor(nInventoryLocation, nQuantity)`

Sells the item at the specified inventory location to the vendor. If the player is not interacting with a vendor, this function will do nothing.

| Parameter | Type | Description |
|---|---|---|
| `nInventoryLocation` | Integer | The index where the item can be found within the player's inventory. |
| `nQuantity` | Integer | The number of items to sell to the vendor. |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-sellitemtovendorbyid"></a>
### SellItemToVendorById

`SellItemToVendorById(idItem, nQuantity)`

Sells the specified item to the vendor. If the player is not interacting with a vendor, this function will do nothing.

| Parameter | Type | Description |
|---|---|---|
| `idItem` | Integer | The unique ID of the item being sold. |
| `nQuantity` | Integer | The number of items being sold. |

*Used by shipped addons:* 1 call site in 1 addon: [Vendor](../addons/Vendor.md) (1).

<a id="fn-buybackitemfromvendor"></a>
### BuybackItemFromVendor

`BuybackItemFromVendor(idItem)`

Performs a buyback on an item that was recently sold to a vendor. This function will only work if the player is within range of a vendor.

| Parameter | Type | Description |
|---|---|---|
| `idItem` | Integer | The unique ID of the item that is being bought back from the vendor. |

*Used by shipped addons:* 1 call site in 1 addon: [Vendor](../addons/Vendor.md) (1).

<a id="fn-isrepairvendor"></a>
### IsRepairVendor

`IsRepairVendor(unitVendor) → Boolean`

Checks if the vendor allows the player to repair.

| Parameter | Type | Description |
|---|---|---|
| `unitVendor` | Unit | The vendor that the player is checking. |

**Returns** *Boolean* — Whether or not the vendor allows players to repair.

*Developer note (from the docs):* This probably isn't necessary, but maybe it's worth having?

*Used by shipped addons:* 4 call sites in 1 addon: [Vendor](../addons/Vendor.md) (4).

<a id="fn-repairitemvendor"></a>
### RepairItemVendor

`RepairItemVendor(nInventoryLocation)`

Repairs the item in the specified inventory slot.

| Parameter | Type | Description |
|---|---|---|
| `nInventoryLocation` | Integer | The index where the item can be found in the player's inventory. |

*Used by shipped addons:* 1 call site in 1 addon: [Vendor](../addons/Vendor.md) (1).

<a id="fn-repairallitemsvendor"></a>
### RepairAllItemsVendor

`RepairAllItemsVendor()`

Repairs all of the player's damaged items using thier own currency. If the player is not at a vendor that can repair items, this function will do nothing.

*Used by shipped addons:* 1 call site in 1 addon: [Vendor](../addons/Vendor.md) (1).

<a id="fn-isrechargevendor"></a>
### IsRechargeVendor

`IsRechargeVendor() → Boolean`

*Docs flags:* Deprecated, NotStandard

This function returns false. The concept of recharge vendors was cut before the game launched.

**Returns** *Boolean* — False.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-rechargeitemvendor"></a>
### RechargeItemVendor

`RechargeItemVendor()`

*Docs flags:* Deprecated, NotStandard

Calls a function that does nothing.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-chat-postdatachronmsg"></a>
### Chat_PostDatachronMsg

`Chat_PostDatachronMsg(idCreature, strText)`

Posts a chat message on the Datachron chat channel from the specified unit.

| Parameter | Type | Description |
|---|---|---|
| `idCreature` | Integer | the id number of the NPC that spoke the message. |
| `strText` | String | The text that was said by the NPC |

*Used by shipped addons:* 1 call site in 1 addon: [Datachron](../addons/Datachron.md) (1).

<a id="fn-isgamevalid"></a>
### IsGameValid

`IsGameValid() → Boolean`

Returns whether or not the game is running.

**Returns** *Boolean*

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isinvehicle"></a>
### IsInVehicle

`IsInVehicle() → Boolean`

*Docs flags:* Deprecated, NotStandard

Checks if the player is in a vehicle or not.

**Returns** *Boolean* — Whether the player is in a vehicle or not.

*Developer note (from the docs):* This seems unnecessary since we have Unit:IsInVehicle()

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isactionbarsetvisible"></a>
### IsActionBarSetVisible

`IsActionBarSetVisible(nBar) → Boolean`

Checks whether or not the specified ActionBarShortcut bar is active.

| Parameter | Type | Description |
|---|---|---|
| `nBar` | Integer | The ActionBarShortuct bar that the function is checking. |

**Returns** *Boolean* — Whether the bar is shown or not.

*Used by shipped addons:* 2 call sites in 2 addons: [ActionBarShortcut](../addons/ActionBarShortcut.md) (1), [ClassResources](../addons/ClassResources.md) (1).

<a id="fn-isdemo"></a>
### IsDemo

`IsDemo() → Boolean`

Returns whether the player is playing a demo version of the game.

**Returns** *Boolean*

*Used by shipped addons:* 8 call sites in 2 addons: [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (5), [TargetFrame](../addons/TargetFrame.md) (3).

<a id="fn-getdemotype"></a>
### GetDemoType

`GetDemoType() → Integer`

*Docs flags:* Deprecated

Returns the type of demo is running.

**Returns** *Integer* — The type of demo that is currently running.

*Developer note (from the docs):* This should not be exposed to addon devs. There is no enum for this.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isingame"></a>
### IsInGame

`IsInGame() → Boolean`

*Docs flags:* NotStandard

Checks if the current player is in the game or not.

**Returns** *Boolean* — Whether the current player is in the game or not.

*Developer note (from the docs):* Is this really necessary?

*Used by shipped addons:* 5 call sites in 1 addon: [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (5).

<a id="fn-camp"></a>
### Camp

`Camp()`

Causes the player to return to character select.

*Used by shipped addons:* 3 call sites in 2 addons: [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (2), [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="fn-exitnow"></a>
### ExitNow

`ExitNow()`

If the Exit Game process has already started, this function will force the client to shut down.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-cancelexit"></a>
### CancelExit

`CancelExit()`

Stops the player's logout timer and cancels the request to leave the game.

*Used by shipped addons:* 1 call site in 1 addon: [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="fn-reporterror"></a>
### ReportError

`ReportError()`

Fires the InvokeErrorDialog event.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-showinventory"></a>
### ShowInventory

`ShowInventory(bShow)`

Fires the ShowInventory event with the specified value.

| Parameter | Type | Description |
|---|---|---|
| `bShow` | Boolean | Whether the player's inventory should be shown or hidden. |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-toggleinventory"></a>
### ToggleInventory

`ToggleInventory()`

Fires the ToggleInventory event.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getiteminfo"></a>
### GetItemInfo

`GetItemInfo(nInventoryIdx) → Table`

*Docs flags:* NotStandard

Returns information about the item at a specified inventory index.

| Parameter | Type | Description |
|---|---|---|
| `nInventoryIdx` | Integer | The inventory slot where the item is found. |

**Returns** *Table* — A table containing information about the item found at the specified inventory index.
  - `itemId` *Integer* — The item's unique id.
  - `name` *String* — The name of the item.
  - `icon` *String* — The file name of the item's icon.
  - `StackCount` *Integer* — The number of items that are in the stack at the specified location.
  - `InventoryIndex` *Integer* — The location in the player's inventory where the item can be found. Yes, this is the same number that was passed in to the function.

*Developer note (from the docs):* Why is this a thing? We should have a more informative function in a library. Why pass the inventory index that you passed in right back to the user?

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-toggletradeskillsinventory"></a>
### ToggleTradeSkillsInventory

`ToggleTradeSkillsInventory()`

Fires the ToggleTradeSkillsInventory event.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-toggleabilitieswindow"></a>
### ToggleAbilitiesWindow

`ToggleAbilitiesWindow()`

Fires the ToggleAbilitiesWindow event.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-togglecharacterwindow"></a>
### ToggleCharacterWindow

`ToggleCharacterWindow()`

Fires the ToggleCharacterWindow event.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getabilitieswindow"></a>
### GetAbilitiesWindow

`GetAbilitiesWindow()`

*Docs flags:* Deprecated, NotStandard

*Developer note (from the docs):* There is no code here!

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcharacterwindow"></a>
### GetCharacterWindow

`GetCharacterWindow()`

*Docs flags:* Deprecated, NotStandard

*Developer note (from the docs):* No code here!

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getquestitemcount"></a>
### GetQuestItemCount

`GetQuestItemCount() → Integer`

Returns the number of quest items that the player has in their posession.

**Returns** *Integer*

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-nextquestitem"></a>
### NextQuestItem

`NextQuestItem()`

*Docs flags:* NotStandard

Cycles forward to the next quest item in the list.

*Developer note (from the docs):* Do we even use CQuestUiItemManager?

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-previousquestitem"></a>
### PreviousQuestItem

`PreviousQuestItem()`

*Docs flags:* NotStandard

Cycles to the previous item in the quest item list.

*Developer note (from the docs):* Do we even use CQuestUiItemManager?

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getquestitem"></a>
### GetQuestItem

`GetQuestItem(idQuest, nObjective) → Integer`

Returns the id of the quest item associated with the specified quest objective.

| Parameter | Type | Description |
|---|---|---|
| `idQuest` | Integer | The id number for the quest that is being polled. |
| `nObjective` | Integer | The quest objective number that is being polled. |

**Returns** *Integer* — The id number of the quest item that the specified objective requires.

*Developer note (from the docs):* Why is this a thing? Don't we have this functionality in another library?

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setquestitem"></a>
### SetQuestItem

`SetQuestItem(idItem)`

*Docs flags:* Deprecated, NotStandard

Picks a specific quest item from a the list.

| Parameter | Type | Description |
|---|---|---|
| `idItem` | Integer | The id of the quest item that was selected. |

*Developer note (from the docs):* Possibly depricated. I don't think we use quest items like this anymore.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getxp"></a>
### GetXp

`GetXp() → Integer`

Returns the amount of XP the player has earned.

**Returns** *Integer*

*Used by shipped addons:* 3 call sites in 1 addon: [XPBar](../addons/XPBar.md) (3).

<a id="fn-getxptocurrentlevel"></a>
### GetXpToCurrentLevel

`GetXpToCurrentLevel() → Integer`

The amount of XP required to reach the player's current level.

**Returns** *Integer*

*Used by shipped addons:* 2 call sites in 1 addon: [XPBar](../addons/XPBar.md) (2).

<a id="fn-getxptonextlevel"></a>
### GetXpToNextLevel

`GetXpToNextLevel()`

The amount of XP required for the player to reach the next level.

*Used by shipped addons:* 2 call sites in 1 addon: [XPBar](../addons/XPBar.md) (2).

<a id="fn-getxppercenttonextlevel"></a>
### GetXpPercentToNextLevel

`GetXpPercentToNextLevel() → Float`

Calculates the amount of XP the player needs to reach their next level, then returns the percentage of that XP that they have not yet earned.

**Returns** *Float*

*Remarks:* This does a basic calculation of (XPToNextLevel - XPToCurrentLevel) / (CurrentXP - XPToCurrentLevel)

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrestxp"></a>
### GetRestXp

`GetRestXp()`

*Docs flags:* NotStandard

Returns the amount of rest XP/EP the player has accumulated.

*Developer note (from the docs):* Don't we have a function in unit for this?

*Used by shipped addons:* 4 call sites in 1 addon: [XPBar](../addons/XPBar.md) (4).

<a id="fn-getrestxpkillcreaturepool"></a>
### GetRestXpKillCreaturePool

`GetRestXpKillCreaturePool() → Integer`

Returns the point where the player will run out of their rested XP/EP bonus given their current pool.

**Returns** *Integer* — The amount of bonus EP the player will get before their rest bonus runs out.

*Used by shipped addons:* 4 call sites in 1 addon: [XPBar](../addons/XPBar.md) (4).

<a id="fn-getelderpoints"></a>
### GetElderPoints

`GetElderPoints() → Integer`

Returns the number of elder points the player has.

**Returns** *Integer* — The number of elder points the player currently has.

*Used by shipped addons:* 1 call site in 1 addon: [XPBar](../addons/XPBar.md) (1).

<a id="fn-getperiodicelderpoints"></a>
### GetPeriodicElderPoints

`GetPeriodicElderPoints() → Integer`

Returns the number of elder points that the player has earned towards their daily maximum amount.

**Returns** *Integer*

*Used by shipped addons:* 2 call sites in 1 addon: [XPBar](../addons/XPBar.md) (2).

<a id="fn-exitgame"></a>
### ExitGame

`ExitGame()`

Attempts to start the process of leaving the game and shutting down the client.

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (1).

<a id="fn-getcurrentsubzonename"></a>
### GetCurrentSubZoneName

`GetCurrentSubZoneName() → String`

Returns the name for the sub-zone that the player is currently in.

**Returns** *String* — The name of the sub-zone that the player is in.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcurrentzonename"></a>
### GetCurrentZoneName

`GetCurrentZoneName() → String`

*Docs flags:* Deprecated, NotStandard

Returns the name for the sub-zone that the player is currently in.

**Returns** *String*

*Developer note (from the docs):* This is the exact same as GetCurrentSubZoneName?!? why expose it twice?

*Used by shipped addons:* 1 call site in 1 addon: [MiniMap](../addons/MiniMap.md) (1).

<a id="fn-getconcolor"></a>
### GetConColor

`GetConColor(nCompareLevel) → String`

Determines the color used for the level difference between a given level and the player's level.

| Parameter | Type | Description |
|---|---|---|
| `nCompareLevel` | Integer | The level that the player's level is compared to. |

**Returns** *String* — The color code representing the difference between the given level and the player's level.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-requestreloadui"></a>
### RequestReloadUI

`RequestReloadUI()`

Reloads the UI.

*Used by shipped addons:* 1 call site in 1 addon: [Macros](../addons/Macros.md) (1).

<a id="fn-getdemotimeremaining"></a>
### GetDemoTimeRemaining

`GetDemoTimeRemaining() → Float`

*Docs flags:* Deprecated

Returns the amount of time before a demo is over.

**Returns** *Float* — The amount of time remaining in the demo, in seconds.

*Developer note (from the docs):* This should not be shown to addon developers.

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (1).

<a id="fn-getresolutioncount"></a>
### GetResolutionCount

`GetResolutionCount() → Integer`

*Docs flags:* Deprecated, NotStandard

The number of resultions available using the GetNthResolution function.

**Returns** *Integer* — 3!

*Developer note (from the docs):* Seriously? WTF is this? Why are we returning a hardcoded value?

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getnthresolution"></a>
### GetNthResolution

`GetNthResolution(nIndex) → String`

*Docs flags:* Deprecated

Returns one of three resolutions that were used in early development.

| Parameter | Type | Description |
|---|---|---|
| `nIndex` | Integer | The index of the resolution that is being polled. |

**Returns** *String* — The resolution value at the specified index.

*Remarks:* This should not be used, as we have other ways of getting a more accurate look at the client's resolution.

*Developer note (from the docs):* If we're actually going to use this, we should expand it. Otherwise, cut it.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-string-getstring"></a>
### String_GetString

`String_GetString(idString)`

Returns a localized string using the specified string id.

| Parameter | Type | Description |
|---|---|---|
| `idString` | Integer | The id number for the string that this should return. |

*Developer note (from the docs):* This seems like a precursor to Apollo.GetString(). We should probably use one or the other.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-string-getweaselstring"></a>
### String_GetWeaselString

`String_GetWeaselString(idString, oParameter) → String`

Concatinates localized strings that contain tokens with other parameters.

| Parameter | Type | Description |
|---|---|---|
| `idString` | Integer | The id number of the base string. |
| `oParameter` | Any | The function can take in any number or type of parameter depending on what the string needs. Every variable after the idString needs to match the type and order that the string is expected. |

**Returns** *String* — The final string after the variables are added.

*Developer note (from the docs):* Needs more localization documentation

*Used by shipped addons:* 1547 call sites in 107 addons: [CombatLog](../addons/CombatLog.md) (175), [ToolTips](../addons/ToolTips.md) (118), [Character](../addons/Character.md) (76), [ChatLog](../addons/ChatLog.md) (65), [MatchMaker](../addons/MatchMaker.md) (64), [Housing](../addons/Housing.md) (61), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (58), [GroupFrame](../addons/GroupFrame.md) (47), [FloatText](../addons/FloatText.md) (36), [TargetFrame](../addons/TargetFrame.md) (31), [PlayerPath](../addons/PlayerPath.md) (27), [ZoneMap](../addons/ZoneMap.md) (26) …and 95 more.

<a id="fn-interaction-result"></a>
### Interaction_Result

`Interaction_Result()`

*Docs flags:* Deprecated

Depricated. Used to poll whether we passed or failed the interaction result

*Used by shipped addons:* 3 call sites in 1 addon: [NCCB](../addons/NCCB.md) (3).

<a id="fn-getgamestring"></a>
### GetGameString

`GetGameString(strVarName, strDefault) → String`

Searches for strings set up by the game client and returns the value for the specified string.

| Parameter | Type | Description |
|---|---|---|
| `strVarName` | String | The name of the variable that the function is attempting to get the value of. |
| `strDefault` | String | The default string that the function should return if the variable could not be found. This defaults to an empty string. |

**Returns** *String* — The value of the specified variable, or the default value if the variable could not be found.

*Remarks:* Currently, the only string that can be found here is ZoneName. This returns the name of the subzone that the player is in.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getgameint"></a>
### GetGameInt

`GetGameInt(strVarName, nDefault) → Integer`

Searches for integers set up by the game client and returns the value for the specified integer.

| Parameter | Type | Description |
|---|---|---|
| `strVarName` | String | The name of the variable that the function is attempting to get the value of. |
| `nDefault` | Integer | The default value that should be returned if the variable is not found. This defaults to 0. |

**Returns** *Integer* — The value of the specified variable, or the default value if the variable was not found.

*Remarks:* Currently, the only variable that works with this function is FrameCount, which displays the number of frames since the player logged in.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getgamefloat"></a>
### GetGameFloat

`GetGameFloat(strVarName, fDefault) → Float`

Searches for floats set up by the game client and returns the value for the specified float.

| Parameter | Type | Description |
|---|---|---|
| `strVarName` | String | The name of the float that was passed to the client. |
| `fDefault` | Float | The default value that will be returned if no variable is found. This value defaults to 0.0f if no value is passed in. |

**Returns** *Float* — The value of the specified variable, or the default if no variable is found.

*Remarks:* There are currently no values that are accessible via this function.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-creature-getname"></a>
### Creature_GetName

`Creature_GetName(idCreature) → String`

Returns the name of the creature with the specified ID.

| Parameter | Type | Description |
|---|---|---|
| `idCreature` | Integer | The creature's Id number. |

**Returns** *String* — The name of the creature with the given ID.

*Used by shipped addons:* 6 call sites in 3 addons: [Datachron](../addons/Datachron.md) (3), [CommDisplay](../addons/CommDisplay.md) (2), [PathExplorerContent](../addons/PathExplorerContent.md) (1).

<a id="fn-playerticketdialog-report"></a>
### PlayerTicketDialog_Report

`PlayerTicketDialog_Report()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-playerticket-getsubtype"></a>
### PlayerTicket_GetSubtype

`PlayerTicket_GetSubtype(idParentCategory) → Table[]`

Gets a list of all the subcategories under a specific player ticket category.

| Parameter | Type | Description |
|---|---|---|
| `idParentCategory` | Integer | The function will return all of the subcategories for the parent category with this id. |

**Returns** *Table[]* — An array of subcategory ids and names for the specified category.
  - `index` *Integer* — The ticket subcategory's id number.
  - `localizedText` *String* — The name of the subcategory.

*Used by shipped addons:* 1 call site in 1 addon: `PlayerTicket/PlayerTicket.lua` (1).

<a id="fn-playerticket-geterrortypelist"></a>
### PlayerTicket_GetErrorTypeList

`PlayerTicket_GetErrorTypeList() → Table[]`

*Docs flags:* NotStandard

Gets a list of categories for CS tickets, along with a localized name for the category.

**Returns** *Table[]* — An array of tables containing the category IDs and localized names.
  - `index` *Integer* — The category's id number.
  - `localizedText` *String* — The localized name of the category.

*Developer note (from the docs):* This should all be in a table somewhere. This seems like a terrible way to do this.

*Used by shipped addons:* 2 call sites in 1 addon: `PlayerTicket/PlayerTicket.lua` (2).

<a id="fn-getdeathpenalty"></a>
### GetDeathPenalty

`GetDeathPenalty() → Integer`

*Docs flags:* Deprecated

Returns the amount of time before the player can select a resurrection option.

**Returns** *Integer* — The amount of time before the player can resurrect, in milliseconds.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getwakeheretime"></a>
### GetWakeHereTime

`GetWakeHereTime() → Integer`

*Docs flags:* Deprecated

The amount of time remaining until the player can resurrect at their current location.

**Returns** *Integer* — The amount of time before the player can use the "Wake Here" resurrect option, in milliseconds.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getforcereztime"></a>
### GetForceRezTime

`GetForceRezTime() → Integer`

*Docs flags:* Deprecated

Returns the amount of time before the player is forced to resurrect.

**Returns** *Integer* — The amount of time before they are forced to resurrect, in millisenonds.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrezisdead"></a>
### GetRezIsDead

`GetRezIsDead() → Boolean`

*Docs flags:* Deprecated

Returns whether or not the player is dead.

**Returns** *Boolean*

*Developer note (from the docs):* This seems like it's replaced with the Unit:IsDead function.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrezcost"></a>
### GetRezCost

`GetRezCost() → Integer`

*Docs flags:* Deprecated

The amount of copper required for the "Rez Here" resurrection option.

**Returns** *Integer*

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrezoptionwakehere"></a>
### GetRezOptionWakeHere

`GetRezOptionWakeHere() → Boolean`

*Docs flags:* Deprecated

Returns whether the player has the option to resurrect at their current location or not.

**Returns** *Boolean*

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrezoptionholocrypt"></a>
### GetRezOptionHolocrypt

`GetRezOptionHolocrypt()`

*Docs flags:* Deprecated

Returns whether the player has the option to resurrect at the nearest holocrypt or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrezoptionexitinstance"></a>
### GetRezOptionExitInstance

`GetRezOptionExitInstance() → Boolean`

*Docs flags:* Deprecated

Returns whether the player has the option to resurrect outside the instance or not.

**Returns** *Boolean*

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrezoptionacceptcasterrez"></a>
### GetRezOptionAcceptCasterRez

`GetRezOptionAcceptCasterRez() → Boolean`

*Docs flags:* Deprecated

Returns whether the player was resurrected by another player or not.

**Returns** *Boolean*

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-pet-getvalidstances"></a>
### Pet_GetValidStances

`Pet_GetValidStances(idUnit) → Integer`

*Docs flags:* NotStandard

Checks the list of stances available for the specified pet.

| Parameter | Type | Description |
|---|---|---|
| `idUnit` | Integer | The id number of the pet that is being checked. |

**Returns** *Integer* — The bit flag for the stances that are available to the pet.

*Developer note (from the docs):* We have an enum for this. Why is this a thing? As far as I know, this is the only bit flag we're returning anywhere.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-pet-getstance"></a>
### Pet_GetStance

`Pet_GetStance(idUnit) → GameLib.CodeEnumPetStance`

Returns the specified pet's stance.

| Parameter | Type | Description |
|---|---|---|
| `idUnit` | Integer | The id number of the pet that is being checked. |

**Returns** *GameLib.CodeEnumPetStance* — The pet's current stance.

*Developer note (from the docs):* Shouldn't this be in unit? Also, it should be using enums instead of mapping it itself.

*Used by shipped addons:* 8 call sites in 1 addon: [ClassResources](../addons/ClassResources.md) (8).

<a id="fn-pet-setstance"></a>
### Pet_SetStance

`Pet_SetStance(idUnit, eStance)`

*Docs flags:* NotStandard

Sets the stance for a specified unit.

| Parameter | Type | Description |
|---|---|---|
| `idUnit` | Integer | The id number for the pet whose stance is being set. Setting this to 0 will set the stance for all of the player's pets. |
| `eStance` | GameLib.CodeEnumPetStance | The stance that the pet will be set to. |

*Developer note (from the docs):* Once again, WHY DO WE HAVE A STATIC MAP?!? WE HAVE AN ENUM FOR THIS!!! This should probably be in Unit.

*Used by shipped addons:* 1 call site in 1 addon: [ClassResources](../addons/ClassResources.md) (1).

<a id="fn-cinematics-play"></a>
### Cinematics_Play

`Cinematics_Play()`

Starts a cinematic.

*Used by shipped addons:* 1 call site in 1 addon: [Cinematics](../addons/Cinematics.md) (1).

<a id="fn-cinematics-cancel"></a>
### Cinematics_Cancel

`Cinematics_Cancel()`

*Docs flags:* NotTested

Cancels a cutscene while it is displayed.

*Developer note (from the docs):* Needs testing.

*Used by shipped addons:* 1 call site in 1 addon: [Cinematics](../addons/Cinematics.md) (1).

<a id="fn-getmaptrackedunitdata"></a>
### GetMapTrackedUnitData

`GetMapTrackedUnitData()`

*Docs flags:* Deprecated, NotTested

*Developer note (from the docs):* Still have no clue how to use tracked units.

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="fn-event-cancelcreddexchange"></a>
### Event_CancelCREDDExchange

`Event_CancelCREDDExchange()`

Forces the CREDD Exchange window to close.

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceCREDD](../addons/MarketplaceCREDD.md) (1).

<a id="fn-getresourcecooldownpercent"></a>
### GetResourceCooldownPercent

`GetResourceCooldownPercent()`

*Docs flags:* Deprecated

*Developer note (from the docs):* There's no code here! Why is it still in code?

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-event-cancelcontractboard"></a>
### Event_CancelContractBoard

`Event_CancelContractBoard()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Contracts](../addons/Contracts.md) (1).

<a id="fn-event-canceleldanforge"></a>
### Event_CancelEldanForge

`Event_CancelEldanForge()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-event-cancelbarber"></a>
### Event_CancelBarber

`Event_CancelBarber()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-event-cancelmastercraftsman"></a>
### Event_CancelMasterCraftsman

`Event_CancelMasterCraftsman()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 3 addons: [Crafting](../addons/Crafting.md) (2), [CraftingResume](../addons/CraftingResume.md) (2), [MasterCraftsman](../addons/MasterCraftsman.md) (1).

<a id="fn-selljunktovendor"></a>
### SellJunkToVendor

`SellJunkToVendor()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Vendor](../addons/Vendor.md) (2).

<a id="fn-closestore"></a>
### CloseStore

`CloseStore()`

*Docs flags:* Undocumented

*Client binary trace:* fires [StoreClosed](../events/S.md#ev-storeclosed).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-event-cancelcommunityregistration"></a>
### Event_CancelCommunityRegistration

`Event_CancelCommunityRegistration()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-event-cancelrealmbanking"></a>
### Event_CancelRealmBanking

`Event_CancelRealmBanking()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-event-closerealmbankwindow"></a>
### Event_CloseRealmBankWindow

`Event_CloseRealmBankWindow()`

*Docs flags:* Undocumented

*Client binary trace:* fires [HideRealmBank](../events/H.md#ev-hiderealmbank).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isstoreopen"></a>
### IsStoreOpen

`IsStoreOpen()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-openaccountinventory"></a>
### OpenAccountInventory

`OpenAccountInventory()`

*Docs flags:* Undocumented

*Client binary trace:* fires [AccountInventoryWindowShow](../events/A.md#ev-accountinventorywindowshow), [StoreClosed](../events/S.md#ev-storeclosed).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-openfortunes"></a>
### OpenFortunes

`OpenFortunes()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientFortuneNotifyStorefront` (0x3D3) (2 calls deep), `ClientFortuneNotifyGame` (0x793) (2 calls deep); fires [StoreClosed](../events/S.md#ev-storeclosed).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-openinventory"></a>
### OpenInventory

`OpenInventory()`

*Docs flags:* Undocumented

*Client binary trace:* fires [ShowInventory](../events/S.md#ev-showinventory), [StoreClosed](../events/S.md#ev-storeclosed).

*Used by shipped addons:* not called by any shipped addon.

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for Global or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`CloseStore`](#fn-closestore), [`Event_CancelCommunityRegistration`](#fn-event-cancelcommunityregistration), [`Event_CancelRealmBanking`](#fn-event-cancelrealmbanking), [`Event_CloseRealmBankWindow`](#fn-event-closerealmbankwindow), [`IsStoreOpen`](#fn-isstoreopen), [`OpenAccountInventory`](#fn-openaccountinventory), [`OpenFortunes`](#fn-openfortunes), [`OpenInventory`](#fn-openinventory)
