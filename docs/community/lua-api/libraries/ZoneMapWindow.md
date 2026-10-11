# ZoneMapWindow

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* window control; inherits Window

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 69 | 76 | 2 | 1 | 156 | 4 |

## Functions

[BuyItemFromVendor](#fn-buyitemfromvendor) · [BuybackItemFromVendor](#fn-buybackitemfromvendor) · [Camp](#fn-camp) · [CancelExit](#fn-cancelexit) · [Chat_PostDatachronMsg](#fn-chat-postdatachronmsg) · [Cinematics_Cancel](#fn-cinematics-cancel) · [Cinematics_Play](#fn-cinematics-play) · [ConfirmCamp](#fn-confirmcamp) · [Creature_GetName](#fn-creature-getname) · [ExitGame](#fn-exitgame) · [ExitNow](#fn-exitnow) · [GetAbilitiesWindow](#fn-getabilitieswindow) · [GetCharacterWindow](#fn-getcharacterwindow) · [GetConColor](#fn-getconcolor) · [GetCurrentSubZoneName](#fn-getcurrentsubzonename) · [GetCurrentZoneName](#fn-getcurrentzonename) · [GetDemoTimeRemaining](#fn-getdemotimeremaining) · [GetDemoType](#fn-getdemotype) · [GetElderPoints](#fn-getelderpoints) · [GetItemInfo](#fn-getiteminfo) · [GetMapTrackedUnitData](#fn-getmaptrackedunitdata) · [GetMouseOverUnit](#fn-getmouseoverunit) · [GetNthResolution](#fn-getnthresolution) · [GetPeriodicElderPoints](#fn-getperiodicelderpoints) · [GetQuestItem](#fn-getquestitem) · [GetQuestItemCount](#fn-getquestitemcount) · [GetResolutionCount](#fn-getresolutioncount) · [GetResourceCooldownPercent](#fn-getresourcecooldownpercent) · [GetRestXp](#fn-getrestxp) · [GetRestXpKillCreaturePool](#fn-getrestxpkillcreaturepool) · [GetUnit](#fn-getunit) · [GetXp](#fn-getxp) · [GetXpPercentToNextLevel](#fn-getxppercenttonextlevel) · [GetXpToCurrentLevel](#fn-getxptocurrentlevel) · [GetXpToNextLevel](#fn-getxptonextlevel) · [Interaction_Result](#fn-interaction-result) · [InvokeOptionsScreen](#fn-invokeoptionsscreen) · [IsActionBarSetVisible](#fn-isactionbarsetvisible) · [IsDemo](#fn-isdemo) · [IsGameValid](#fn-isgamevalid) · [IsInGame](#fn-isingame) · [IsInVehicle](#fn-isinvehicle) · [IsRechargeVendor](#fn-isrechargevendor) · [IsRepairVendor](#fn-isrepairvendor) · [NextQuestItem](#fn-nextquestitem) · [Pet_GetStance](#fn-pet-getstance) · [Pet_GetValidStances](#fn-pet-getvalidstances) · [Pet_SetStance](#fn-pet-setstance) · [PlayerTicket_GetErrorTypeList](#fn-playerticket-geterrortypelist) · [PlayerTicket_GetSubtype](#fn-playerticket-getsubtype) · [PreviousQuestItem](#fn-previousquestitem) · [Print](#fn-print) · [RechargeItemVendor](#fn-rechargeitemvendor) · [RepairAllItemsVendor](#fn-repairallitemsvendor) · [RepairItemVendor](#fn-repairitemvendor) · [ReportError](#fn-reporterror) · [RequestReloadUI](#fn-requestreloadui) · [SellItemToVendor](#fn-sellitemtovendor) · [SellItemToVendorById](#fn-sellitemtovendorbyid) · [SellJunkToVendor](#fn-selljunktovendor) · [SetActionData](#fn-setactiondata) · [SetQuestItem](#fn-setquestitem) · [ShowInventory](#fn-showinventory) · [String_GetString](#fn-string-getstring) · [String_GetWeaselString](#fn-string-getweaselstring) · [ToggleAbilitiesWindow](#fn-toggleabilitieswindow) · [ToggleCharacterWindow](#fn-togglecharacterwindow) · [ToggleInventory](#fn-toggleinventory) · [ToggleTradeSkillsInventory](#fn-toggletradeskillsinventory)

## Methods

[IsShowLabelsOn](#m-isshowlabelson) · [SetZone](#m-setzone) · [IsZoneReady](#m-iszoneready) · [ShowLabels](#m-showlabels) · [GetZoneInfo](#m-getzoneinfo) · [GetNecessaryHexCount](#m-getnecessaryhexcount) · [GetRevealedHexCount](#m-getrevealedhexcount) · [GetObjectsAt](#m-getobjectsat) · [RemoveAllObjects](#m-removeallobjects) · [GetContinents](#m-getcontinents) · [GetContinentInfo](#m-getcontinentinfo) · [GetDisplayMode](#m-getdisplaymode) · [GetHexAtPoint](#m-gethexatpoint) · [AddObject](#m-addobject) · [RemoveObject](#m-removeobject) · [RemoveUnit](#m-removeunit) · [AddUnit](#m-addunit) · [SetDisplayMode](#m-setdisplaymode) · [SetPlayerArrowSprite](#m-setplayerarrowsprite) · [GetWorldLocAtPoint](#m-getworldlocatpoint) · [GetCurrentContinentIndex](#m-getcurrentcontinentindex) · [RemoveAllRegions](#m-removeallregions) · [SetGhostWindow](#m-setghostwindow) · [SetActiveHexSprite](#m-setactivehexsprite) · [SetInactiveHexSprite](#m-setinactivehexsprite) · [SetActiveHexEdgeSprite](#m-setactivehexedgesprite) · [SetInactiveHexEdgeSprite](#m-setinactivehexedgesprite) · [SetLabelBackerSprite](#m-setlabelbackersprite) · [SetLabelTextColor](#m-setlabeltextcolor) · [AddLine](#m-addline) · [RemoveLine](#m-removeline) · [GetLineInfo](#m-getlineinfo) · [RemoveAllLines](#m-removealllines) · [SetLineColor](#m-setlinecolor) · [GetLinesAt](#m-getlinesat) · [GetAllLines](#m-getalllines) · [GetRegionsAt](#m-getregionsat) · [IsShowPlayerOn](#m-isshowplayeron) · [CenterOnPlayer](#m-centeronplayer) · [ShowPlayer](#m-showplayer) · [GetAllSubZoneInfo](#m-getallsubzoneinfo) · [GetAllZoneInfo](#m-getallzoneinfo) · [CanZoomZone](#m-canzoomzone) · [SetMinDisplayMode](#m-setmindisplaymode) · [SetMaxDisplayMode](#m-setmaxdisplaymode) · [SetObjectRadius](#m-setobjectradius) · [GetObjectRadius](#m-getobjectradius) · [AddRegion](#m-addregion) · [GetHexGroupHexes](#m-gethexgrouphexes) · [RemoveRegionByType](#m-removeregionbytype) · [RemoveRegionByUserData](#m-removeregionbyuserdata) · [CreateOverlayType](#m-createoverlaytype) · [GetContinentZoneInfo](#m-getcontinentzoneinfo) · [GetAllNemesisRegionInfo](#m-getallnemesisregioninfo) · [GetNemesisRegionInfo](#m-getnemesisregioninfo) · [HideObjectsByType](#m-hideobjectsbytype) · [ShowObjectsByType](#m-showobjectsbytype) · [SetObjectsVisibility](#m-setobjectsvisibility) · [AddObjectByWorldLocId](#m-addobjectbyworldlocid) · [RemoveObjectsByType](#m-removeobjectsbytype) · [RemoveObjectsByUserData](#m-removeobjectsbyuserdata) · [ShowRegionsByUserData](#m-showregionsbyuserdata) · [HideRegionsByUserData](#m-hideregionsbyuserdata) · [ShowRegionsByType](#m-showregionsbytype) · [HideRegionsByType](#m-hideregionsbytype) · [HighlightRegionsByUserData](#m-highlightregionsbyuserdata) · [UnhighlightRegionsByUserData](#m-unhighlightregionsbyuserdata) · [HighlightRegionsByType](#m-highlightregionsbytype) · [UnhighlightRegionsByType](#m-unhighlightregionsbytype) · [HideObjectsByUserData](#m-hideobjectsbyuserdata) · [ShowObjectsByUserData](#m-showobjectsbyuserdata) · [SetOverlayTypeInfo](#m-setoverlaytypeinfo) · [IsShowingGhostWindow](#m-isshowingghostwindow) · [ShowLevelBandLabels](#m-showlevelbandlabels) · [GetLevelBandRegionInfo](#m-getlevelbandregioninfo) · [TogglePOIs](#m-togglepois)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Events fired by this window control

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [ZoneMapWindowModeChange](../events/Z.md#ev-zonemapwindowmodechange) |  | client-internal |  |
| [ZoneMapWindowChange](../events/Z.md#ev-zonemapwindowchange) |  | client-internal |  |

## Related global events

The client documents most events in a single global namespace. These are associated with ZoneMapWindow by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [OpenOptions](../events/O.md#ev-openoptions) |  | client-internal |  |
| [ShowInventory](../events/S.md#ev-showinventory) | Fires in response to the ShowInventory() function. | client-internal |  |
| [ToggleAbilitiesWindow](../events/T.md#ev-toggleabilitieswindow) | Fires whenever the player presses the key bound to toggle the Limited Action Set Builder. This is only fired for the player who pressed the… | client (NPC interaction) | NPC interaction Trainer open |
| [ToggleErrorDialog](../events/T.md#ev-toggleerrordialog) | Fires whenever a Lua error occurs. This is only received by the client that the error occurred on. | client-internal |  |
| [ToggleInventory](../events/T.md#ev-toggleinventory) | Fires whenever the player presses the key bound to the Inventory. This is only received by the player who pressed the key. | client-internal |  |
| [ToggleTradeSkillsInventory](../events/T.md#ev-toggletradeskillsinventory) | Fires whenever the ToggleTradeSkillsInventory() function is called from the UI. This is only sent to the player whose UI called the functio… | client-internal |  |
| [TriggerDemoOptions](../events/T.md#ev-triggerdemooptions) |  | client-internal |  |
| [ZoneMapPlayerIndicatorUpdated](../events/Z.md#ev-zonemapplayerindicatorupdated) | Fires whenever a player is added or removed from the Zone Map. | client-internal |  |

## Function reference

<a id="fn-buyitemfromvendor"></a>
### BuyItemFromVendor

`ZoneMapWindow.BuyItemFromVendor()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientVendorPurchase` (0x0BE).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-buybackitemfromvendor"></a>
### BuybackItemFromVendor

`ZoneMapWindow.BuybackItemFromVendor()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientBuybackItemFromVendor` (0x0BB).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-camp"></a>
### Camp

`ZoneMapWindow.Camp()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-cancelexit"></a>
### CancelExit

`ZoneMapWindow.CancelExit()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-chat-postdatachronmsg"></a>
### Chat_PostDatachronMsg

`ZoneMapWindow.Chat_PostDatachronMsg()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-cinematics-cancel"></a>
### Cinematics_Cancel

`ZoneMapWindow.Cinematics_Cancel()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-cinematics-play"></a>
### Cinematics_Play

`ZoneMapWindow.Cinematics_Play()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientCinematicState` (0x720).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-confirmcamp"></a>
### ConfirmCamp

`ZoneMapWindow.ConfirmCamp()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-creature-getname"></a>
### Creature_GetName

`ZoneMapWindow.Creature_GetName()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-exitgame"></a>
### ExitGame

`ZoneMapWindow.ExitGame()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-exitnow"></a>
### ExitNow

`ZoneMapWindow.ExitNow()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getabilitieswindow"></a>
### GetAbilitiesWindow

`ZoneMapWindow.GetAbilitiesWindow()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcharacterwindow"></a>
### GetCharacterWindow

`ZoneMapWindow.GetCharacterWindow()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getconcolor"></a>
### GetConColor

`ZoneMapWindow.GetConColor()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcurrentsubzonename"></a>
### GetCurrentSubZoneName

`ZoneMapWindow.GetCurrentSubZoneName()`

*Docs flags:* Undocumented

*Client binary trace:* deeper shared call paths (3–4 calls, often conditional or unrelated side effects) also reach `ClientPlayerInfoRequest` (0x597).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcurrentzonename"></a>
### GetCurrentZoneName

`ZoneMapWindow.GetCurrentZoneName()`

*Docs flags:* Undocumented

*Client binary trace:* deeper shared call paths (3–4 calls, often conditional or unrelated side effects) also reach `ClientPlayerInfoRequest` (0x597).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getdemotimeremaining"></a>
### GetDemoTimeRemaining

`ZoneMapWindow.GetDemoTimeRemaining()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getdemotype"></a>
### GetDemoType

`ZoneMapWindow.GetDemoType()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getelderpoints"></a>
### GetElderPoints

`ZoneMapWindow.GetElderPoints()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getiteminfo"></a>
### GetItemInfo

`ZoneMapWindow.GetItemInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmaptrackedunitdata"></a>
### GetMapTrackedUnitData

`ZoneMapWindow.GetMapTrackedUnitData()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmouseoverunit"></a>
### GetMouseOverUnit

`ZoneMapWindow.GetMouseOverUnit()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getnthresolution"></a>
### GetNthResolution

`ZoneMapWindow.GetNthResolution()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getperiodicelderpoints"></a>
### GetPeriodicElderPoints

`ZoneMapWindow.GetPeriodicElderPoints()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getquestitem"></a>
### GetQuestItem

`ZoneMapWindow.GetQuestItem()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getquestitemcount"></a>
### GetQuestItemCount

`ZoneMapWindow.GetQuestItemCount()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getresolutioncount"></a>
### GetResolutionCount

`ZoneMapWindow.GetResolutionCount()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getresourcecooldownpercent"></a>
### GetResourceCooldownPercent

`ZoneMapWindow.GetResourceCooldownPercent()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrestxp"></a>
### GetRestXp

`ZoneMapWindow.GetRestXp()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrestxpkillcreaturepool"></a>
### GetRestXpKillCreaturePool

`ZoneMapWindow.GetRestXpKillCreaturePool()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getunit"></a>
### GetUnit

`ZoneMapWindow.GetUnit()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getxp"></a>
### GetXp

`ZoneMapWindow.GetXp()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getxppercenttonextlevel"></a>
### GetXpPercentToNextLevel

`ZoneMapWindow.GetXpPercentToNextLevel()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getxptocurrentlevel"></a>
### GetXpToCurrentLevel

`ZoneMapWindow.GetXpToCurrentLevel()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getxptonextlevel"></a>
### GetXpToNextLevel

`ZoneMapWindow.GetXpToNextLevel()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-interaction-result"></a>
### Interaction_Result

`ZoneMapWindow.Interaction_Result()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-invokeoptionsscreen"></a>
### InvokeOptionsScreen

`ZoneMapWindow.InvokeOptionsScreen()`

*Docs flags:* Undocumented

*Client binary trace:* fires [TriggerDemoOptions](../events/T.md#ev-triggerdemooptions), [OpenOptions](../events/O.md#ev-openoptions).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isactionbarsetvisible"></a>
### IsActionBarSetVisible

`ZoneMapWindow.IsActionBarSetVisible()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isdemo"></a>
### IsDemo

`ZoneMapWindow.IsDemo()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isgamevalid"></a>
### IsGameValid

`ZoneMapWindow.IsGameValid()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isingame"></a>
### IsInGame

`ZoneMapWindow.IsInGame()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isinvehicle"></a>
### IsInVehicle

`ZoneMapWindow.IsInVehicle()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isrechargevendor"></a>
### IsRechargeVendor

`ZoneMapWindow.IsRechargeVendor()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isrepairvendor"></a>
### IsRepairVendor

`ZoneMapWindow.IsRepairVendor()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-nextquestitem"></a>
### NextQuestItem

`ZoneMapWindow.NextQuestItem()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-pet-getstance"></a>
### Pet_GetStance

`ZoneMapWindow.Pet_GetStance()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-pet-getvalidstances"></a>
### Pet_GetValidStances

`ZoneMapWindow.Pet_GetValidStances()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-pet-setstance"></a>
### Pet_SetStance

`ZoneMapWindow.Pet_SetStance()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientPetSetStance` (0x68E).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-playerticket-geterrortypelist"></a>
### PlayerTicket_GetErrorTypeList

`ZoneMapWindow.PlayerTicket_GetErrorTypeList()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-playerticket-getsubtype"></a>
### PlayerTicket_GetSubtype

`ZoneMapWindow.PlayerTicket_GetSubtype()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-previousquestitem"></a>
### PreviousQuestItem

`ZoneMapWindow.PreviousQuestItem()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-print"></a>
### Print

`ZoneMapWindow.Print()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-rechargeitemvendor"></a>
### RechargeItemVendor

`ZoneMapWindow.RechargeItemVendor()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-repairallitemsvendor"></a>
### RepairAllItemsVendor

`ZoneMapWindow.RepairAllItemsVendor()`

*Docs flags:* Undocumented

*Client binary trace:* sends `Msg_0x14C` (0x14C).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-repairitemvendor"></a>
### RepairItemVendor

`ZoneMapWindow.RepairItemVendor()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-reporterror"></a>
### ReportError

`ZoneMapWindow.ReportError()`

*Docs flags:* Undocumented

*Client binary trace:* fires [ToggleErrorDialog](../events/T.md#ev-toggleerrordialog).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-requestreloadui"></a>
### RequestReloadUI

`ZoneMapWindow.RequestReloadUI()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-sellitemtovendor"></a>
### SellItemToVendor

`ZoneMapWindow.SellItemToVendor()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientSellItemToVendor` (0x166), `Msg_0x0D7` (0x0D7) (2 calls deep).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-sellitemtovendorbyid"></a>
### SellItemToVendorById

`ZoneMapWindow.SellItemToVendorById()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientSellItemToVendor` (0x166), `Msg_0x0D7` (0x0D7) (2 calls deep).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-selljunktovendor"></a>
### SellJunkToVendor

`ZoneMapWindow.SellJunkToVendor()`

*Docs flags:* Undocumented

*Client binary trace:* sends `Msg_0x167` (0x167).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setactiondata"></a>
### SetActionData

`ZoneMapWindow.SetActionData()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setquestitem"></a>
### SetQuestItem

`ZoneMapWindow.SetQuestItem()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-showinventory"></a>
### ShowInventory

`ZoneMapWindow.ShowInventory()`

*Docs flags:* Undocumented

*Client binary trace:* fires [ShowInventory](../events/S.md#ev-showinventory).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-string-getstring"></a>
### String_GetString

`ZoneMapWindow.String_GetString()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-string-getweaselstring"></a>
### String_GetWeaselString

`ZoneMapWindow.String_GetWeaselString()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-toggleabilitieswindow"></a>
### ToggleAbilitiesWindow

`ZoneMapWindow.ToggleAbilitiesWindow()`

*Docs flags:* Undocumented

*Client binary trace:* fires [ToggleAbilitiesWindow](../events/T.md#ev-toggleabilitieswindow).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-togglecharacterwindow"></a>
### ToggleCharacterWindow

`ZoneMapWindow.ToggleCharacterWindow()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-toggleinventory"></a>
### ToggleInventory

`ZoneMapWindow.ToggleInventory()`

*Docs flags:* Undocumented

*Client binary trace:* fires [ToggleInventory](../events/T.md#ev-toggleinventory).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-toggletradeskillsinventory"></a>
### ToggleTradeSkillsInventory

`ZoneMapWindow.ToggleTradeSkillsInventory()`

*Docs flags:* Undocumented

*Client binary trace:* fires [ToggleTradeSkillsInventory](../events/T.md#ev-toggletradeskillsinventory).

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-isshowlabelson"></a>
### IsShowLabelsOn

`ZoneMapWindow:IsShowLabelsOn()`

*Docs flags:* Incomplete

Does a lua_pushboolean if labels are on.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setzone"></a>
### SetZone

`ZoneMapWindow:SetZone(nZone)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nZone` | Integer |  |

*Client binary trace:* fires [ZoneMapPlayerIndicatorUpdated](../events/Z.md#ev-zonemapplayerindicatorupdated).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-iszoneready"></a>
### IsZoneReady

`ZoneMapWindow:IsZoneReady()`

*Docs flags:* Incomplete

Does a lua_pushboolean if the caller's zone is ready.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-showlabels"></a>
### ShowLabels

`ZoneMapWindow:ShowLabels(bShowLabels)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `bShowLabels` | Boolean |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getzoneinfo"></a>
### GetZoneInfo

`ZoneMapWindow:GetZoneInfo(nZone)`

*Docs flags:* Incomplete

Does a lua_newtable with the zone corresponding to nZone with its Name, Index, North, South, East, and West.

| Parameter | Type | Description |
|---|---|---|
| `nZone` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getnecessaryhexcount"></a>
### GetNecessaryHexCount

`ZoneMapWindow:GetNecessaryHexCount()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the caller's m_nCurrentNecessary.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getrevealedhexcount"></a>
### GetRevealedHexCount

`ZoneMapWindow:GetRevealedHexCount()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the caller's m_nCurrentRevealed.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getobjectsat"></a>
### GetObjectsAt

`ZoneMapWindow:GetObjectsAt(nPointX, nPointY)`

*Docs flags:* Incomplete

Returns the results of PushRegionsAt nPointX and nPointY.

| Parameter | Type | Description |
|---|---|---|
| `nPointX` | Integer |  |
| `nPointY` | Integer |  |

*Used by shipped addons:* 4 call sites in 2 addons: [TaxiMap](../addons/TaxiMap.md) (2), [ZoneMap](../addons/ZoneMap.md) (2).

<a id="m-removeallobjects"></a>
### RemoveAllObjects

`ZoneMapWindow:RemoveAllObjects()`

*Docs flags:* Incomplete

Runs the caller's RemoveAllRegionsByType method on MapOverlay_UserDefined.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcontinents"></a>
### GetContinents

`ZoneMapWindow:GetContinents() → String[]`

*Docs flags:* Incomplete

return an array of continents

**Returns** *String[]*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcontinentinfo"></a>
### GetContinentInfo

`ZoneMapWindow:GetContinentInfo(strContinent) → Table`

*Docs flags:* Incomplete

return information (including a list of zones) of the continent referred to by strContinent

| Parameter | Type | Description |
|---|---|---|
| `strContinent` | String | The name of the continent |

**Returns** *Table*
  - `Name` *String* — The name of the continent
  - `arZones` *ZoneInfo[]* 

*Used by shipped addons:* 4 call sites in 2 addons: [ZoneMap](../addons/ZoneMap.md) (3), [TaxiMap](../addons/TaxiMap.md) (1).

<a id="m-getdisplaymode"></a>
### GetDisplayMode

`ZoneMapWindow:GetDisplayMode() → EDisplayMode`

*Docs flags:* Incomplete

return the current display mode (1=Panning, 2=Scaled, 3=Continent)

**Returns** *EDisplayMode*

*Used by shipped addons:* 12 call sites in 1 addon: [ZoneMap](../addons/ZoneMap.md) (12).

<a id="m-gethexatpoint"></a>
### GetHexAtPoint

`ZoneMapWindow:GetHexAtPoint(x, y) → Table`

*Docs flags:* Incomplete

return the location of the hex in the given a point in the Window

| Parameter | Type | Description |
|---|---|---|
| `x` | Integer | X position in the window |
| `y` | Integer | Y position in the window |

**Returns** *Table* — x, y values for which hex is located at the specified point

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-addobject"></a>
### AddObject

`ZoneMapWindow:AddObject(tWorldLoc, strName, tInfo, tFlags)`

*Docs flags:* Incomplete

works like MiniMapWindow:AddObject, returns an id to the object

| Parameter | Type | Description |
|---|---|---|
| `tWorldLoc` | WorldLocTable | World location to add the object |
| `strName` | String | Name of the object |
| `tInfo` | Table |  |
| `tFlags` | Table |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-removeobject"></a>
### RemoveObject

`ZoneMapWindow:RemoveObject(idObject)`

*Docs flags:* Incomplete

will remove the object that matches the idObject (including a unit)

| Parameter | Type | Description |
|---|---|---|
| `idObject` | Integer | ID of the object |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-removeunit"></a>
### RemoveUnit

`ZoneMapWindow:RemoveUnit(idUnit)`

*Docs flags:* Incomplete

remove the unit that matches the idUnit (could be redundant since you can store the idObject and use that to remove the unit)

| Parameter | Type | Description |
|---|---|---|
| `idUnit` | Integer | ID of the unit to be removed |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-addunit"></a>
### AddUnit

`ZoneMapWindow:AddUnit(unitId, tInfo, tFlags) → Integer`

*Docs flags:* Incomplete

works like MiniMapWindow::AddUnit, returns an id to the object (which is different than the unitId)

| Parameter | Type | Description |
|---|---|---|
| `unitId` | Integer |  |
| `tInfo` | Table |  |
| `tFlags` | Table |  |

**Returns** *Integer* — id to the object (which is different than the unitId)

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setdisplaymode"></a>
### SetDisplayMode

`ZoneMapWindow:SetDisplayMode(eMode)`

*Docs flags:* Incomplete

set the display mode to eMode (1=Panning, 2=Scaled, 3=Continent)

| Parameter | Type | Description |
|---|---|---|
| `eMode` | EDisplayMode | The display mode to be changed to |

*Client binary trace:* fires [ZoneMapPlayerIndicatorUpdated](../events/Z.md#ev-zonemapplayerindicatorupdated).

*Used by shipped addons:* 24 call sites in 3 addons: [ZoneMap](../addons/ZoneMap.md) (18), [TaxiMap](../addons/TaxiMap.md) (5), [BuildMap](../addons/BuildMap.md) (1).

<a id="m-setplayerarrowsprite"></a>
### SetPlayerArrowSprite

`ZoneMapWindow:SetPlayerArrowSprite(strSpriteName)`

*Docs flags:* Incomplete

Sets the sprite used for representing the player on the map

| Parameter | Type | Description |
|---|---|---|
| `strSpriteName` | String | The name of the sprite to be used |

*Used by shipped addons:* 2 call sites in 2 addons: [BuildMap](../addons/BuildMap.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-getworldlocatpoint"></a>
### GetWorldLocAtPoint

`ZoneMapWindow:GetWorldLocAtPoint(x, y) → WorldLocTable`

*Docs flags:* Incomplete

return a table with x,y,z values for the world location at the point(x,y). The y-component will be set to 0.0 and the z-component represents the North/South axis.

| Parameter | Type | Description |
|---|---|---|
| `x` | Integer | X position of a point in the window |
| `y` | Integer | Y position of a point in the window |

**Returns** *WorldLocTable* — The world location in x,y, z. The y-component will be set to 0.0 and the z-component represents the North/South axis.

*Used by shipped addons:* 2 call sites in 1 addon: [ZoneMap](../addons/ZoneMap.md) (2).

<a id="m-getcurrentcontinentindex"></a>
### GetCurrentContinentIndex

`ZoneMapWindow:GetCurrentContinentIndex()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-removeallregions"></a>
### RemoveAllRegions

`ZoneMapWindow:RemoveAllRegions()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setghostwindow"></a>
### SetGhostWindow

`ZoneMapWindow:SetGhostWindow()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 1 addon: [ZoneMap](../addons/ZoneMap.md) (5).

<a id="m-setactivehexsprite"></a>
### SetActiveHexSprite

`ZoneMapWindow:SetActiveHexSprite()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-setinactivehexsprite"></a>
### SetInactiveHexSprite

`ZoneMapWindow:SetInactiveHexSprite()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-setactivehexedgesprite"></a>
### SetActiveHexEdgeSprite

`ZoneMapWindow:SetActiveHexEdgeSprite()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-setinactivehexedgesprite"></a>
### SetInactiveHexEdgeSprite

`ZoneMapWindow:SetInactiveHexEdgeSprite()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-setlabelbackersprite"></a>
### SetLabelBackerSprite

`ZoneMapWindow:SetLabelBackerSprite()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setlabeltextcolor"></a>
### SetLabelTextColor

`ZoneMapWindow:SetLabelTextColor()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-addline"></a>
### AddLine

`ZoneMapWindow:AddLine()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-removeline"></a>
### RemoveLine

`ZoneMapWindow:RemoveLine()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getlineinfo"></a>
### GetLineInfo

`ZoneMapWindow:GetLineInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-removealllines"></a>
### RemoveAllLines

`ZoneMapWindow:RemoveAllLines()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setlinecolor"></a>
### SetLineColor

`ZoneMapWindow:SetLineColor()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getlinesat"></a>
### GetLinesAt

`ZoneMapWindow:GetLinesAt()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getalllines"></a>
### GetAllLines

`ZoneMapWindow:GetAllLines()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getregionsat"></a>
### GetRegionsAt

`ZoneMapWindow:GetRegionsAt()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-isshowplayeron"></a>
### IsShowPlayerOn

`ZoneMapWindow:IsShowPlayerOn()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [BuildMap](../addons/BuildMap.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-centeronplayer"></a>
### CenterOnPlayer

`ZoneMapWindow:CenterOnPlayer()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [BuildMap](../addons/BuildMap.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-showplayer"></a>
### ShowPlayer

`ZoneMapWindow:ShowPlayer()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getallsubzoneinfo"></a>
### GetAllSubZoneInfo

`ZoneMapWindow:GetAllSubZoneInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [TaxiMap](../addons/TaxiMap.md) (2), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-getallzoneinfo"></a>
### GetAllZoneInfo

`ZoneMapWindow:GetAllZoneInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-canzoomzone"></a>
### CanZoomZone

`ZoneMapWindow:CanZoomZone()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [ZoneMap](../addons/ZoneMap.md) (3).

<a id="m-setmindisplaymode"></a>
### SetMinDisplayMode

`ZoneMapWindow:SetMinDisplayMode()`

*Docs flags:* Incomplete

*Used by shipped addons:* 11 call sites in 2 addons: [ZoneMap](../addons/ZoneMap.md) (10), [TaxiMap](../addons/TaxiMap.md) (1).

<a id="m-setmaxdisplaymode"></a>
### SetMaxDisplayMode

`ZoneMapWindow:SetMaxDisplayMode()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [TaxiMap](../addons/TaxiMap.md) (1).

<a id="m-setobjectradius"></a>
### SetObjectRadius

`ZoneMapWindow:SetObjectRadius()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-getobjectradius"></a>
### GetObjectRadius

`ZoneMapWindow:GetObjectRadius()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-addregion"></a>
### AddRegion

`ZoneMapWindow:AddRegion()`

*Docs flags:* Incomplete

*Used by shipped addons:* 9 call sites in 1 addon: [ZoneMap](../addons/ZoneMap.md) (9).

<a id="m-gethexgrouphexes"></a>
### GetHexGroupHexes

`ZoneMapWindow:GetHexGroupHexes()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [ZoneMap](../addons/ZoneMap.md) (2).

<a id="m-removeregionbytype"></a>
### RemoveRegionByType

`ZoneMapWindow:RemoveRegionByType()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 1 addon: [ZoneMap](../addons/ZoneMap.md) (6).

<a id="m-removeregionbyuserdata"></a>
### RemoveRegionByUserData

`ZoneMapWindow:RemoveRegionByUserData()`

*Docs flags:* Incomplete

*Used by shipped addons:* 7 call sites in 1 addon: [ZoneMap](../addons/ZoneMap.md) (7).

<a id="m-createoverlaytype"></a>
### CreateOverlayType

`ZoneMapWindow:CreateOverlayType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcontinentzoneinfo"></a>
### GetContinentZoneInfo

`ZoneMapWindow:GetContinentZoneInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [ZoneMap](../addons/ZoneMap.md) (2), [TaxiMap](../addons/TaxiMap.md) (1).

<a id="m-getallnemesisregioninfo"></a>
### GetAllNemesisRegionInfo

`ZoneMapWindow:GetAllNemesisRegionInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-getnemesisregioninfo"></a>
### GetNemesisRegionInfo

`ZoneMapWindow:GetNemesisRegionInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [ZoneMap](../addons/ZoneMap.md) (3).

<a id="m-hideobjectsbytype"></a>
### HideObjectsByType

`ZoneMapWindow:HideObjectsByType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-showobjectsbytype"></a>
### ShowObjectsByType

`ZoneMapWindow:ShowObjectsByType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setobjectsvisibility"></a>
### SetObjectsVisibility

`ZoneMapWindow:SetObjectsVisibility()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 1 addon: [ZoneMap](../addons/ZoneMap.md) (5).

<a id="m-addobjectbyworldlocid"></a>
### AddObjectByWorldLocId

`ZoneMapWindow:AddObjectByWorldLocId()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-removeobjectsbytype"></a>
### RemoveObjectsByType

`ZoneMapWindow:RemoveObjectsByType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-removeobjectsbyuserdata"></a>
### RemoveObjectsByUserData

`ZoneMapWindow:RemoveObjectsByUserData()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-showregionsbyuserdata"></a>
### ShowRegionsByUserData

`ZoneMapWindow:ShowRegionsByUserData()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-hideregionsbyuserdata"></a>
### HideRegionsByUserData

`ZoneMapWindow:HideRegionsByUserData()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-showregionsbytype"></a>
### ShowRegionsByType

`ZoneMapWindow:ShowRegionsByType()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 1 addon: [ZoneMap](../addons/ZoneMap.md) (5).

<a id="m-hideregionsbytype"></a>
### HideRegionsByType

`ZoneMapWindow:HideRegionsByType()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 1 addon: [ZoneMap](../addons/ZoneMap.md) (5).

<a id="m-highlightregionsbyuserdata"></a>
### HighlightRegionsByUserData

`ZoneMapWindow:HighlightRegionsByUserData()`

*Docs flags:* Incomplete

*Used by shipped addons:* 8 call sites in 2 addons: [ZoneMap](../addons/ZoneMap.md) (7), [PathTracker](../addons/PathTracker.md) (1).

<a id="m-unhighlightregionsbyuserdata"></a>
### UnhighlightRegionsByUserData

`ZoneMapWindow:UnhighlightRegionsByUserData()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 2 addons: [ZoneMap](../addons/ZoneMap.md) (5), [PathTracker](../addons/PathTracker.md) (1).

<a id="m-highlightregionsbytype"></a>
### HighlightRegionsByType

`ZoneMapWindow:HighlightRegionsByType()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [ZoneMap](../addons/ZoneMap.md) (2).

<a id="m-unhighlightregionsbytype"></a>
### UnhighlightRegionsByType

`ZoneMapWindow:UnhighlightRegionsByType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-hideobjectsbyuserdata"></a>
### HideObjectsByUserData

`ZoneMapWindow:HideObjectsByUserData()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-showobjectsbyuserdata"></a>
### ShowObjectsByUserData

`ZoneMapWindow:ShowObjectsByUserData()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setoverlaytypeinfo"></a>
### SetOverlayTypeInfo

`ZoneMapWindow:SetOverlayTypeInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [ZoneMap](../addons/ZoneMap.md) (4).

<a id="m-isshowingghostwindow"></a>
### IsShowingGhostWindow

`ZoneMapWindow:IsShowingGhostWindow()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-showlevelbandlabels"></a>
### ShowLevelBandLabels

`ZoneMapWindow:ShowLevelBandLabels()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [ZoneMap](../addons/ZoneMap.md) (2).

<a id="m-getlevelbandregioninfo"></a>
### GetLevelBandRegionInfo

`ZoneMapWindow:GetLevelBandRegionInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-togglepois"></a>
### TogglePOIs

`ZoneMapWindow:TogglePOIs()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [TaxiMap](../addons/TaxiMap.md) (1).

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-zonemapwindowmodechange"></a>
### ZoneMapWindowModeChange


[Full entry →](../events/Z.md#ev-zonemapwindowmodechange)

<a id="ev-zonemapwindowchange"></a>
### ZoneMapWindowChange


[Full entry →](../events/Z.md#ev-zonemapwindowchange)

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for ZoneMapWindow or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`BuyItemFromVendor`](#fn-buyitemfromvendor), [`BuybackItemFromVendor`](#fn-buybackitemfromvendor), [`Camp`](#fn-camp), [`CancelExit`](#fn-cancelexit), [`Chat_PostDatachronMsg`](#fn-chat-postdatachronmsg), [`Cinematics_Cancel`](#fn-cinematics-cancel), [`Cinematics_Play`](#fn-cinematics-play), [`ConfirmCamp`](#fn-confirmcamp), [`Creature_GetName`](#fn-creature-getname), [`ExitGame`](#fn-exitgame), [`ExitNow`](#fn-exitnow), [`GetAbilitiesWindow`](#fn-getabilitieswindow), [`GetCharacterWindow`](#fn-getcharacterwindow), [`GetConColor`](#fn-getconcolor), [`GetCurrentSubZoneName`](#fn-getcurrentsubzonename), [`GetCurrentZoneName`](#fn-getcurrentzonename), [`GetDemoTimeRemaining`](#fn-getdemotimeremaining), [`GetDemoType`](#fn-getdemotype), [`GetElderPoints`](#fn-getelderpoints), [`GetItemInfo`](#fn-getiteminfo), [`GetMapTrackedUnitData`](#fn-getmaptrackedunitdata), [`GetMouseOverUnit`](#fn-getmouseoverunit), [`GetNthResolution`](#fn-getnthresolution), [`GetPeriodicElderPoints`](#fn-getperiodicelderpoints), [`GetQuestItem`](#fn-getquestitem), [`GetQuestItemCount`](#fn-getquestitemcount), [`GetResolutionCount`](#fn-getresolutioncount), [`GetResourceCooldownPercent`](#fn-getresourcecooldownpercent), [`GetRestXp`](#fn-getrestxp), [`GetRestXpKillCreaturePool`](#fn-getrestxpkillcreaturepool), [`GetUnit`](#fn-getunit), [`GetXp`](#fn-getxp), [`GetXpPercentToNextLevel`](#fn-getxppercenttonextlevel), [`GetXpToCurrentLevel`](#fn-getxptocurrentlevel), [`GetXpToNextLevel`](#fn-getxptonextlevel), [`Interaction_Result`](#fn-interaction-result), [`InvokeOptionsScreen`](#fn-invokeoptionsscreen), [`IsActionBarSetVisible`](#fn-isactionbarsetvisible), [`IsDemo`](#fn-isdemo), [`IsGameValid`](#fn-isgamevalid), [`IsInGame`](#fn-isingame), [`IsInVehicle`](#fn-isinvehicle), [`IsRechargeVendor`](#fn-isrechargevendor), [`IsRepairVendor`](#fn-isrepairvendor), [`NextQuestItem`](#fn-nextquestitem), [`Pet_GetStance`](#fn-pet-getstance), [`Pet_GetValidStances`](#fn-pet-getvalidstances), [`Pet_SetStance`](#fn-pet-setstance), [`PlayerTicket_GetErrorTypeList`](#fn-playerticket-geterrortypelist), [`PlayerTicket_GetSubtype`](#fn-playerticket-getsubtype), [`PreviousQuestItem`](#fn-previousquestitem), [`Print`](#fn-print), [`RechargeItemVendor`](#fn-rechargeitemvendor), [`RepairAllItemsVendor`](#fn-repairallitemsvendor), [`RepairItemVendor`](#fn-repairitemvendor), [`ReportError`](#fn-reporterror), [`RequestReloadUI`](#fn-requestreloadui), [`SellItemToVendor`](#fn-sellitemtovendor), [`SellItemToVendorById`](#fn-sellitemtovendorbyid), [`SellJunkToVendor`](#fn-selljunktovendor), [`SetActionData`](#fn-setactiondata), [`SetQuestItem`](#fn-setquestitem), [`ShowInventory`](#fn-showinventory), [`String_GetString`](#fn-string-getstring), [`String_GetWeaselString`](#fn-string-getweaselstring), [`ToggleAbilitiesWindow`](#fn-toggleabilitieswindow), [`ToggleCharacterWindow`](#fn-togglecharacterwindow), [`ToggleInventory`](#fn-toggleinventory), [`ToggleTradeSkillsInventory`](#fn-toggletradeskillsinventory)

## Enumerations

- **ZoneMapWindow.CodeEnumDisplayMode**: `SuperPanning`, `Panning`, `Scaled`, `Continent`, `World`, `SolarSystem`
