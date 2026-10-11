# Housing

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

The housing edit suite: HousingDecorate (crate and vendor decor placement), HousingLandscape (plot plugs), HousingRemodel (exterior/interior/community remodel, property settings, rename, random-visit list, community plots), HousingList (placed-decor list), HousingDatachron (legacy datachron buttons), and DecorPreview/PlugPreview (model previews).

*Files:* `DecorPreview.lua`, `DecorPreview.xml`, `HousingDatachron.lua`, `HousingDatachron.xml`, `HousingDecorate.lua`, `HousingDecorate.xml`, `HousingLandscape.lua`, `HousingLandscape.xml`, `HousingList.lua`, `HousingList.xml`, `HousingRemodel.lua`, `HousingRemodel.xml`, `HousingSprites.xml`, `PlugPreview.lua`, `PlugPreview.xml`, `toc.xml` · 9206 lines of Lua

## Server-driven state it needs

- HousingPanelControlOpen(idPropertyInfo, idZone, bPlayerIsInside) is the master on-property signal that every module listens to (traced from ServerHousingOwnership, depth 2). HousingPanelControlClose is fired via ServerHousingOwnership (traced) and ServerChangeWorld (traced, depth 2).
- HousingLib.GetResidence() must be non-nil before HousingPanelControlOpen fires in a housing world. HousingDecorate:PrepUi calls GetResidence():IsWarplotResidence() without a nil check.
- ServerHousingResidences -> HousingPropertiesRecieved and ServerHousingPlots -> HousingPlotsRecieved (traced). Residence getters used include GetPropertyName, IsCommunityResidence, IsWarplotResidence, GetResidencePrivacyLevel, GetNeighborHarvestSplit/GardenSplit, GetNum/Max placed and owned decor counts, GetDecorCrateList and GetPlacedDecorList.
- HousingLib.GetPlot(i) returns plot objects (GetPlugItemId, GetPlugFacing, IsActive, IsBuilding, NeedsRepair, GetRepairCosts, CanBeRotated, GetPlugItemUpgrade). Plot 1 is the house plug; tPlot.isBuilding disables Remodel.
- The plug catalogue comes from HousingLib.GetVendorList() after RequestVendorList -> ClientHousingVendorList (traced). The reply ServerHousingVendorList -> HousingVendorListRecieved is traced.
- ServerHousingResult -> HousingResult(strName, eResult) (traced); every module uses it to reset previews and refresh. ServerHousingRandomResidenceList -> HousingRandomResidenceListRecieved (traced). ServerHousingCommunityRename -> CommunityRenameResult (traced).

## Notable logic

- Each module opens from generic HUD events (HousingButtonCrate, HousingButtonVendor, HousingButtonList, HousingButtonRemodel, HousingButtonLandscape) and closes the others when it opens. If bPlayerIsInside changes between panel opens, open windows close.
- HousingDecorate: GetDecorCatalogList (vendor) or GetResidence():GetDecorCrateList (crate). Previews come from PreviewVendorDecor / PreviewCrateDecor and are committed with decor:Place() (ClientHousingDecorUpdate, traced). Vendor buy-to-crate uses PurchaseDecorIntoCrate(idInfo). The UI checks client-side that the player can afford it, that placement is valid (ValidatePlacement) and that exterior placed count is within GetCurrentMaxPlacedDecorExterior().
- HousingDecorate refreshes on HousingMyResidenceDecorChanged(decor) and HousingResult. HousingResult_Mannequin_NotEmpty shows a dedicated warning. Dragging a bag item of type housing interior furniture or exterior accent calls AddItemToCrate (ClientHousingAddItemToCrate, traced). SendDecorToInventory is commented out.
- HousingLandscape calls RequestVendorList on load and again on each open. plot:PlacePlug(id, false) first; the client fires HousingConfirmReplace when a plug would be replaced, and the confirm calls PlacePlug(id, true). It also uses RemovePlug, RepairPlug and HousingLib.SetPlugRotation. The starter tent plug cannot be removed. Warplots show GetWarplotMaintenanceCost().
- HousingRemodel: the exterior tabs are enabled only when the matching GetRemodel*List is non-empty. Commit sends residence:ModifyResidenceDecor(roof, wallpaper, entry, door, sky, music, ground); community residences pass only sky/music/ground. Interior commits use PurchaseInteriorWallpaper(...).
- Property rename costs HousingLib.PropertyRenameCost in Renown and is free if the residence is unnamed. Names are validated with IsTextValid(HousingResidenceName). HousingNamePropertyOpen forces the rename popup.
- Random visit list: RequestRandomResidenceList / RequestRandomCommunityList fill rows {nId, strCharacterName or strCommunityLeader, strResidenceName}. Visiting uses RequestVisitPlayer(name), RequestRandomVisit(nId), RequestVisitCommunityByName or RequestRandomCommunityVisit (all ClientHousingVisit, traced). TeleportHome calls RequestTakeMeHome.
- Community settings popup: guild:RequestMembers() plus RequestCommunityPlacedResidencesList(), which waits for HousingCommunityPlacedResidencesListRecieved(tList). Plot reserve/revoke depends on GetReservedCommunityPlotIndex, CanReserveCommunityPlot, CanRevokeCommunityPlotReservations and tPlotInfo.strReservedBy. There are 5 plots. Community rename goes through GenericEvent_ServiceTokenPrompt with CodeEnumConfirmButtonType.RenameCommunity.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [CommunityRenameResult](../events/C.md#ev-communityrenameresult) | traced (direct) | ServerHousingCommunityRename |
| [Datachron_LoadHousingContent](../events/D.md#ev-datachron-loadhousingcontent) | unknown |  |
| [DecorPreviewClose](../events/D.md#ev-decorpreviewclose) | unknown |  |
| [DragDropSysBegin](../events/D.md#ev-dragdropsysbegin) | unknown |  |
| [DragDropSysEnd](../events/D.md#ev-dragdropsysend) | unknown |  |
| [GenericEvent_LoadDecorPreview](../events/G.md#ev-genericevent-loaddecorpreview) | addon (Lua generic event) |  |
| [GuildChange](../events/G.md#ev-guildchange) | traced (direct) | ServerGuildRemove, ServerGuildJoin, ServerGuildInit |
| [GuildMemberChange](../events/G.md#ev-guildmemberchange) | traced (direct) | ServerGuildMemberRemove, ServerGuildMemberChange |
| [GuildName](../events/G.md#ev-guildname) | traced (direct) | ServerGuildRename |
| [GuildRankChange](../events/G.md#ev-guildrankchange) | traced (direct) | ServerGuildRankChange |
| [GuildRoster](../events/G.md#ev-guildroster) | traced (indirect) | ServerGuildRoster |
| [HousingActivateDecorIcon](../events/H.md#ev-housingactivatedecoricon) | addon (Lua generic event) |  |
| [HousingBuildComplete](../events/H.md#ev-housingbuildcomplete) | client-internal |  |
| [HousingBuildStarted](../events/H.md#ev-housingbuildstarted) | traced (indirect) | ServerHousingBuildState |
| [HousingButtonCrate](../events/H.md#ev-housingbuttoncrate) | addon (Lua generic event) |  |
| [HousingButtonLandscape](../events/H.md#ev-housingbuttonlandscape) | unknown |  |
| [HousingButtonList](../events/H.md#ev-housingbuttonlist) | unknown |  |
| [HousingButtonRemodel](../events/H.md#ev-housingbuttonremodel) | unknown |  |
| [HousingButtonVendor](../events/H.md#ev-housingbuttonvendor) | unknown |  |
| [HousingCommunityPlacedResidencesListRecieved](../events/H.md#ev-housingcommunityplacedresidenceslistrecieved) | client-internal |  |
| [HousingConfirmReplace](../events/H.md#ev-housingconfirmreplace) | client-internal |  |
| [HousingDeactivateDecorIcon](../events/H.md#ev-housingdeactivatedecoricon) | addon (Lua generic event) |  |
| [HousingDestroyDecorControlOpen](../events/H.md#ev-housingdestroydecorcontrolopen) | unknown |  |
| [HousingDestroyDecorControlOpen2](../events/H.md#ev-housingdestroydecorcontrolopen2) | addon (Lua generic event) |  |
| [HousingEnterEditMode](../events/H.md#ev-housingentereditmode) | addon (Lua generic event) |  |
| [HousingExitEditMode](../events/H.md#ev-housingexiteditmode) | client-internal |  |
| [HousingFreePlaceControlClose](../events/H.md#ev-housingfreeplacecontrolclose) | addon (Lua generic event) |  |
| [HousingFreePlaceDecorCancelled](../events/H.md#ev-housingfreeplacedecorcancelled) | client-internal |  |
| [HousingFreePlaceDecorMoveBegin](../events/H.md#ev-housingfreeplacedecormovebegin) | client-internal |  |
| [HousingFreePlaceDecorMoveEnd](../events/H.md#ev-housingfreeplacedecormoveend) | client-internal |  |
| [HousingFreePlaceDecorMoving](../events/H.md#ev-housingfreeplacedecormoving) | client-internal |  |
| [HousingFreePlaceDecorPlaced](../events/H.md#ev-housingfreeplacedecorplaced) | client-internal |  |
| [HousingFreePlaceDecorQuery](../events/H.md#ev-housingfreeplacedecorquery) | client-internal |  |
| [HousingFreePlaceDecorSelected](../events/H.md#ev-housingfreeplacedecorselected) | client-internal |  |
| [HousingHookDecorPlaced](../events/H.md#ev-housinghookdecorplaced) | client-internal |  |
| [HousingMyResidenceDecorChanged](../events/H.md#ev-housingmyresidencedecorchanged) | client-internal |  |
| [HousingNamePropertyOpen](../events/H.md#ev-housingnamepropertyopen) | client-internal |  |
| [HousingPanelControlClose](../events/H.md#ev-housingpanelcontrolclose) | traced (direct) | ServerHousingOwnership, ServerChangeWorld, ServerHousingNeighbourUpdate |
| [HousingPanelControlOpen](../events/H.md#ev-housingpanelcontrolopen) | traced (indirect) | ServerHousingOwnership, ServerHousingNeighbourUpdate |
| [HousingPlotsRecieved](../events/H.md#ev-housingplotsrecieved) | traced (direct) | ServerHousingPlots |
| [HousingPropertiesRecieved](../events/H.md#ev-housingpropertiesrecieved) | traced (direct) | ServerHousingResidences |
| [HousingRandomCommunityListReceived](../events/H.md#ev-housingrandomcommunitylistreceived) | traced (direct) | ServerHousingRandomCommunityList |
| [HousingRandomResidenceListRecieved](../events/H.md#ev-housingrandomresidencelistrecieved) | traced (direct) | ServerHousingRandomResidenceList |
| [HousingResult](../events/H.md#ev-housingresult) | traced (direct) | ServerHousingResult |
| [HousingSelectHook](../events/H.md#ev-housingselecthook) | unknown |  |
| [HousingSelectIvalidHook](../events/H.md#ev-housingselectivalidhook) | unknown |  |
| [HousingStorageListRecieved](../events/H.md#ev-housingstoragelistrecieved) | unknown |  |
| [HousingVendorListRecieved](../events/H.md#ev-housingvendorlistrecieved) | traced (direct) | ServerHousingVendorList |
| [PlayerCurrencyChanged](../events/P.md#ev-playercurrencychanged) | unknown |  |
| [PlugPreviewClose](../events/P.md#ev-plugpreviewclose) | unknown |  |
| [PlugPreviewOpen](../events/P.md#ev-plugpreviewopen) | unknown |  |
| [ServiceTokenClosed_RenameCommunity](../events/S.md#ev-servicetokenclosed-renamecommunity) | unknown |  |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [UpdateInventory](../events/U.md#ev-updateinventory) | unknown |  |
| [UpdateRewardProperties](../events/U.md#ev-updaterewardproperties) | client-internal |  |
| [WarPartyBattleClose](../events/W.md#ev-warpartybattleclose) | traced (indirect) | ServerHousingOwnership, ServerHousingNeighbourUpdate |
| [WarPartyBattleOpen](../events/W.md#ev-warpartybattleopen) | unknown |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[DatachronDecorateBtn](../events/D.md#ev-datachrondecoratebtn), [DatachronHousingListBtn](../events/D.md#ev-datachronhousinglistbtn), [DatachronLandscapeBtn](../events/D.md#ev-datachronlandscapebtn), [DatachronOptionsBtn](../events/D.md#ev-datachronoptionsbtn), [DatachronRemodel2Btn](../events/D.md#ev-datachronremodel2btn), [DatachronRemodelBtn](../events/D.md#ev-datachronremodelbtn), [GenericEvent_RestoreDatachron](../events/G.md#ev-genericevent-restoredatachron), [GenericEvent_ServiceTokenPrompt](../events/G.md#ev-genericevent-servicetokenprompt), [HousingActivateDecorIcon](../events/H.md#ev-housingactivatedecoricon), [HousingDeactivateDecorIcon](../events/H.md#ev-housingdeactivatedecoricon), [HousingDestroyDecorControlOpen2](../events/H.md#ev-housingdestroydecorcontrolopen2), [HousingEnterEditMode](../events/H.md#ev-housingentereditmode), [HousingExitEditMode](../events/H.md#ev-housingexiteditmode), [HousingFreePlaceControlClose](../events/H.md#ev-housingfreeplacecontrolclose), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [ActionBarButton](../libraries/ActionBarButton.md) | [GetContent](../libraries/ActionBarButton.md#m-getcontent) | 1 |  |
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 7 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 9 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 167 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 38 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 7 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 101 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 9 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 9 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 10 |  |
| [Apollo](../libraries/Apollo.md) | [StringToLower](../libraries/Apollo.md#fn-stringtolower) | 2 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 8 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 38 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 56 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 18 |  |
| [CashWindow](../libraries/CashWindow.md) | [GetAMLDocForAmount](../libraries/CashWindow.md#m-getamldocforamount) | 6 |  |
| [CashWindow](../libraries/CashWindow.md) | [GetCurrency](../libraries/CashWindow.md#m-getcurrency) | 2 |  |
| [CashWindow](../libraries/CashWindow.md) | [GetDisplayWidth](../libraries/CashWindow.md#m-getdisplaywidth) | 1 |  |
| [CashWindow](../libraries/CashWindow.md) | [SetMoneySystem](../libraries/CashWindow.md#m-setmoneysystem) | 34 |  |
| [ColorPicker](../libraries/ColorPicker.md) | [SetColor](../libraries/ColorPicker.md#m-setcolor) | 4 |  |
| [Decor](../libraries/Decor.md) | [CancelTransform](../libraries/Decor.md#m-canceltransform) | 11 |  |
| [Decor](../libraries/Decor.md) | [Crate](../libraries/Decor.md#m-crate) | 3 | ClientHousingDecorUpdate |
| [Decor](../libraries/Decor.md) | [DestroyDecor](../libraries/Decor.md#m-destroydecor) | 1 | ClientHousingDecorUpdate |
| [Decor](../libraries/Decor.md) | [GetBuffSpell](../libraries/Decor.md#m-getbuffspell) | 4 |  |
| [Decor](../libraries/Decor.md) | [GetDecorIconInfo](../libraries/Decor.md#m-getdecoriconinfo) | 5 |  |
| [Decor](../libraries/Decor.md) | [GetDecorInfoId](../libraries/Decor.md#m-getdecorinfoid) | 2 |  |
| [Decor](../libraries/Decor.md) | [GetHookType](../libraries/Decor.md#m-gethooktype) | 1 |  |
| [Decor](../libraries/Decor.md) | [IsChair](../libraries/Decor.md#m-ischair) | 1 |  |
| [Decor](../libraries/Decor.md) | [IsChild](../libraries/Decor.md#m-ischild) | 1 |  |
| [Decor](../libraries/Decor.md) | [IsParent](../libraries/Decor.md#m-isparent) | 1 |  |
| [Decor](../libraries/Decor.md) | [IsPreview](../libraries/Decor.md#m-ispreview) | 4 |  |
| [Decor](../libraries/Decor.md) | [IsUsable](../libraries/Decor.md#m-isusable) | 1 |  |
| [Decor](../libraries/Decor.md) | [Link](../libraries/Decor.md#m-link) | 1 | ClientHousingDecorUpdate |
| [Decor](../libraries/Decor.md) | [Place](../libraries/Decor.md#m-place) | 7 | ClientHousingDecorUpdate |
| [Decor](../libraries/Decor.md) | [ResetOrientation](../libraries/Decor.md#m-resetorientation) | 1 |  |
| [Decor](../libraries/Decor.md) | [Rotate](../libraries/Decor.md#m-rotate) | 12 |  |
| [Decor](../libraries/Decor.md) | [Translate](../libraries/Decor.md#m-translate) | 12 |  |
| [Decor](../libraries/Decor.md) | [Unlink](../libraries/Decor.md#m-unlink) | 1 |  |
| [Decor](../libraries/Decor.md) | [UnlinkAllChildren](../libraries/Decor.md#m-unlinkallchildren) | 1 |  |
| [Decor](../libraries/Decor.md) | [ValidatePlacement](../libraries/Decor.md#m-validateplacement) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCharacterName](../libraries/GameLib.md#fn-getplayercharactername) | 7 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 31 |  |
| [GameLib](../libraries/GameLib.md) | [IsTextValid](../libraries/GameLib.md#fn-istextvalid) | 2 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 30 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 61 |  |
| [GridWindow](../libraries/GridWindow.md) | [AddRow](../libraries/GridWindow.md#m-addrow) | 6 |  |
| [GridWindow](../libraries/GridWindow.md) | [EnableRow](../libraries/GridWindow.md#m-enablerow) | 4 |  |
| [GridWindow](../libraries/GridWindow.md) | [EnsureCellVisible](../libraries/GridWindow.md#m-ensurecellvisible) | 4 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCellData](../libraries/GridWindow.md#m-getcelldata) | 22 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCurrentRow](../libraries/GridWindow.md#m-getcurrentrow) | 22 |  |
| [GridWindow](../libraries/GridWindow.md) | [IsSortAscending](../libraries/GridWindow.md#m-issortascending) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellData](../libraries/GridWindow.md#m-setcelldata) | 3 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellDoc](../libraries/GridWindow.md#m-setcelldoc) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellImage](../libraries/GridWindow.md#m-setcellimage) | 3 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellSortText](../libraries/GridWindow.md#m-setcellsorttext) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetColumnText](../libraries/GridWindow.md#m-setcolumntext) | 8 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCurrentRow](../libraries/GridWindow.md#m-setcurrentrow) | 30 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetSortColumn](../libraries/GridWindow.md#m-setsortcolumn) | 3 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetGuilds](../libraries/GuildLib.md#fn-getguilds) | 3 |  |
| [HousingLib](../libraries/HousingLib.md) | [AddItemToCrate](../libraries/HousingLib.md#fn-additemtocrate) | 1 | ClientHousingAddItemToCrate |
| [HousingLib](../libraries/HousingLib.md) | [CanCrateAllDecor](../libraries/HousingLib.md#fn-cancratealldecor) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [CanRenameCommunity](../libraries/HousingLib.md#fn-canrenamecommunity) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [CanReserveCommunityPlot](../libraries/HousingLib.md#fn-canreservecommunityplot) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [CanRevokeCommunityPlotReservations](../libraries/HousingLib.md#fn-canrevokecommunityplotreservations) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [CanSetCommunityPrivacyLevel](../libraries/HousingLib.md#fn-cansetcommunityprivacylevel) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [CrateAllDecor](../libraries/HousingLib.md#fn-cratealldecor) | 1 | ClientHousingCrateAllDecor |
| [HousingLib](../libraries/HousingLib.md) | [GetBakedDecorDetails](../libraries/HousingLib.md#fn-getbakeddecordetails) | 2 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetCommunityPrivacyLevel](../libraries/HousingLib.md#fn-getcommunityprivacylevel) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetCommunityRenameCosts](../libraries/HousingLib.md#fn-getcommunityrenamecosts) | 3 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetControlMode](../libraries/HousingLib.md#fn-getcontrolmode) | 3 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetDecorCatalogList](../libraries/HousingLib.md#fn-getdecorcataloglist) | 2 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetDecorColorInfo](../libraries/HousingLib.md#fn-getdecorcolorinfo) | 3 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetDecorColorOptions](../libraries/HousingLib.md#fn-getdecorcoloroptions) | 2 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetDecorColorPrice](../libraries/HousingLib.md#fn-getdecorcolorprice) | 4 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetDecorCrateList](../libraries/HousingLib.md#fn-getdecorcratelist) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetDecorTypeList](../libraries/HousingLib.md#fn-getdecortypelist) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetPlot](../libraries/HousingLib.md#fn-getplot) | 25 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetPlotCount](../libraries/HousingLib.md#fn-getplotcount) | 3 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetPlugItem](../libraries/HousingLib.md#fn-getplugitem) | 11 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetRandomCommunityList](../libraries/HousingLib.md#fn-getrandomcommunitylist) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetRandomResidenceList](../libraries/HousingLib.md#fn-getrandomresidencelist) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetRemodelDoorList](../libraries/HousingLib.md#fn-getremodeldoorlist) | 2 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetRemodelEntryList](../libraries/HousingLib.md#fn-getremodelentrylist) | 2 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetRemodelGroundList](../libraries/HousingLib.md#fn-getremodelgroundlist) | 3 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetRemodelMusicExteriorList](../libraries/HousingLib.md#fn-getremodelmusicexteriorlist) | 3 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetRemodelRoofList](../libraries/HousingLib.md#fn-getremodelrooflist) | 2 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetRemodelSkyExteriorList](../libraries/HousingLib.md#fn-getremodelskyexteriorlist) | 3 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetRemodelWallpaperExteriorList](../libraries/HousingLib.md#fn-getremodelwallpaperexteriorlist) | 2 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetRemodelWallpaperInteriorList](../libraries/HousingLib.md#fn-getremodelwallpaperinteriorlist) | 6 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetReservedCommunityPlotIndex](../libraries/HousingLib.md#fn-getreservedcommunityplotindex) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetResidence](../libraries/HousingLib.md#fn-getresidence) | 75 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetVendorList](../libraries/HousingLib.md#fn-getvendorlist) | 2 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetWarplotMaintenanceCost](../libraries/HousingLib.md#fn-getwarplotmaintenancecost) | 4 |  |
| [HousingLib](../libraries/HousingLib.md) | [HasCommunity](../libraries/HousingLib.md#fn-hascommunity) | 3 |  |
| [HousingLib](../libraries/HousingLib.md) | [IsHousingWorld](../libraries/HousingLib.md#fn-ishousingworld) | 6 |  |
| [HousingLib](../libraries/HousingLib.md) | [IsMyResidenceOnCommunity](../libraries/HousingLib.md#fn-ismyresidenceoncommunity) | 2 |  |
| [HousingLib](../libraries/HousingLib.md) | [IsOnMyCommunity](../libraries/HousingLib.md#fn-isonmycommunity) | 2 |  |
| [HousingLib](../libraries/HousingLib.md) | [IsOnMyResidence](../libraries/HousingLib.md#fn-isonmyresidence) | 8 |  |
| [HousingLib](../libraries/HousingLib.md) | [IsWarplotResidence](../libraries/HousingLib.md#fn-iswarplotresidence) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [PreviewCrateDecor](../libraries/HousingLib.md#fn-previewcratedecor) | 2 |  |
| [HousingLib](../libraries/HousingLib.md) | [PreviewVendorDecor](../libraries/HousingLib.md#fn-previewvendordecor) | 2 |  |
| [HousingLib](../libraries/HousingLib.md) | [PurchaseDecorIntoCrate](../libraries/HousingLib.md#fn-purchasedecorintocrate) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [RefreshUI](../libraries/HousingLib.md#fn-refreshui) | 4 |  |
| [HousingLib](../libraries/HousingLib.md) | [RemoveCommunityPlotReservation](../libraries/HousingLib.md#fn-removecommunityplotreservation) | 1 | ClientGuildOperation |
| [HousingLib](../libraries/HousingLib.md) | [RequestCommunityPlacedResidencesList](../libraries/HousingLib.md#fn-requestcommunityplacedresidenceslist) | 1 | ClientHousingRequestCommunityPlacedResidencesList |
| [HousingLib](../libraries/HousingLib.md) | [RequestCommunityPlacement](../libraries/HousingLib.md#fn-requestcommunityplacement) | 1 | ClientHousingRequestCommunityPlacement |
| [HousingLib](../libraries/HousingLib.md) | [RequestCommunityRemoveResidence](../libraries/HousingLib.md#fn-requestcommunityremoveresidence) | 1 | ClientHousingCommunityRemoval |
| [HousingLib](../libraries/HousingLib.md) | [RequestCommunityVisit](../libraries/HousingLib.md#fn-requestcommunityvisit) | 1 | ClientHousingVisit |
| [HousingLib](../libraries/HousingLib.md) | [RequestRandomCommunityList](../libraries/HousingLib.md#fn-requestrandomcommunitylist) | 2 | ClientHousingRequestRandomCommunityList |
| [HousingLib](../libraries/HousingLib.md) | [RequestRandomCommunityVisit](../libraries/HousingLib.md#fn-requestrandomcommunityvisit) | 1 | ClientHousingVisit |
| [HousingLib](../libraries/HousingLib.md) | [RequestRandomResidenceList](../libraries/HousingLib.md#fn-requestrandomresidencelist) | 3 | ClientHousingRequestRandomResidenceList |
| [HousingLib](../libraries/HousingLib.md) | [RequestRandomVisit](../libraries/HousingLib.md#fn-requestrandomvisit) | 1 | ClientHousingVisit |
| [HousingLib](../libraries/HousingLib.md) | [RequestTakeMeHome](../libraries/HousingLib.md#fn-requesttakemehome) | 1 | ClientHousingTakeMeHome |
| [HousingLib](../libraries/HousingLib.md) | [RequestVendorList](../libraries/HousingLib.md#fn-requestvendorlist) | 2 | ClientHousingVendorList |
| [HousingLib](../libraries/HousingLib.md) | [RequestVisitCommunityByName](../libraries/HousingLib.md#fn-requestvisitcommunitybyname) | 1 | ClientHousingVisit |
| [HousingLib](../libraries/HousingLib.md) | [RequestVisitPlayer](../libraries/HousingLib.md#fn-requestvisitplayer) | 1 | ClientHousingVisit |
| [HousingLib](../libraries/HousingLib.md) | [ReserveCommunityPlot](../libraries/HousingLib.md#fn-reservecommunityplot) | 2 | ClientGuildOperation |
| [HousingLib](../libraries/HousingLib.md) | [SetCommunityPrivacyLevel](../libraries/HousingLib.md#fn-setcommunityprivacylevel) | 2 | ClientHousingCommunityPrivacyLevel |
| [HousingLib](../libraries/HousingLib.md) | [SetControlMode](../libraries/HousingLib.md#fn-setcontrolmode) | 2 |  |
| [HousingLib](../libraries/HousingLib.md) | [SetEditMode](../libraries/HousingLib.md#fn-seteditmode) | 6 | ClientHousingEditMode |
| [HousingLib](../libraries/HousingLib.md) | [SetPlugRotation](../libraries/HousingLib.md#fn-setplugrotation) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [ShowMoveControls](../libraries/HousingLib.md#fn-showmovecontrols) | 2 |  |
| [HousingLib](../libraries/HousingLib.md) | [ShowRotateControls](../libraries/HousingLib.md#fn-showrotatecontrols) | 2 |  |
| [HousingPlot](../libraries/HousingPlot.md) | [CanBeRotated](../libraries/HousingPlot.md#m-canberotated) | 2 |  |
| [HousingPlot](../libraries/HousingPlot.md) | [GetBuildTimeRemaining](../libraries/HousingPlot.md#m-getbuildtimeremaining) | 1 |  |
| [HousingPlot](../libraries/HousingPlot.md) | [GetChargesRemaining](../libraries/HousingPlot.md#m-getchargesremaining) | 1 |  |
| [HousingPlot](../libraries/HousingPlot.md) | [GetPlotType](../libraries/HousingPlot.md#m-getplottype) | 2 |  |
| [HousingPlot](../libraries/HousingPlot.md) | [GetPlugFacing](../libraries/HousingPlot.md#m-getplugfacing) | 2 |  |
| [HousingPlot](../libraries/HousingPlot.md) | [GetPlugItemId](../libraries/HousingPlot.md#m-getplugitemid) | 21 |  |
| [HousingPlot](../libraries/HousingPlot.md) | [GetPlugItemUpgrade](../libraries/HousingPlot.md#m-getplugitemupgrade) | 1 |  |
| [HousingPlot](../libraries/HousingPlot.md) | [GetPlugName](../libraries/HousingPlot.md#m-getplugname) | 2 |  |
| [HousingPlot](../libraries/HousingPlot.md) | [GetPlugTooltip](../libraries/HousingPlot.md#m-getplugtooltip) | 1 |  |
| [HousingPlot](../libraries/HousingPlot.md) | [GetRepairCosts](../libraries/HousingPlot.md#m-getrepaircosts) | 1 |  |
| [HousingPlot](../libraries/HousingPlot.md) | [GetTimeRemaining](../libraries/HousingPlot.md#m-gettimeremaining) | 1 |  |
| [HousingPlot](../libraries/HousingPlot.md) | [GetUpkeepType](../libraries/HousingPlot.md#m-getupkeeptype) | 7 |  |
| [HousingPlot](../libraries/HousingPlot.md) | [HasUpgrade](../libraries/HousingPlot.md#m-hasupgrade) | 1 |  |
| [HousingPlot](../libraries/HousingPlot.md) | [IsBuilding](../libraries/HousingPlot.md#m-isbuilding) | 3 |  |
| [HousingPlot](../libraries/HousingPlot.md) | [NeedsRepair](../libraries/HousingPlot.md#m-needsrepair) | 2 |  |
| [HousingPlot](../libraries/HousingPlot.md) | [PlacePlug](../libraries/HousingPlot.md#m-placeplug) | 1 | ClientHousingPlugUpdate |
| [HousingPlot](../libraries/HousingPlot.md) | [RemovePlug](../libraries/HousingPlot.md#m-removeplug) | 1 | ClientHousingPlugUpdate |
| [HousingPlot](../libraries/HousingPlot.md) | [RepairPlug](../libraries/HousingPlot.md#m-repairplug) | 1 | ClientHousingPlugUpdate |
| [IconButton](../libraries/IconButton.md) | [SetItemInfo](../libraries/IconButton.md#m-setiteminfo) | 3 |  |
| [IconButton](../libraries/IconButton.md) | [SetMoneyInfo](../libraries/IconButton.md#m-setmoneyinfo) | 9 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemType](../libraries/Item.md#fn-getitemtype) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 11 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 13 |  |
| [ModelWindow](../libraries/ModelWindow.md) | [SetDecorInfo](../libraries/ModelWindow.md#m-setdecorinfo) | 4 |  |
| [Money](../libraries/Money.md) | [AddToTooltip](../libraries/Money.md#m-addtotooltip) | 6 |  |
| [Money](../libraries/Money.md) | [GetMoneyString](../libraries/Money.md#m-getmoneystring) | 1 |  |
| [Money](../libraries/Money.md) | [GetMoneyType](../libraries/Money.md#m-getmoneytype) | 2 |  |
| [Residence](../libraries/Residence.md) | [AreSkyplotsHidden](../libraries/Residence.md#m-areskyplotshidden) | 2 |  |
| [Residence](../libraries/Residence.md) | [DestroyDecorFromCrate](../libraries/Residence.md#m-destroydecorfromcrate) | 1 |  |
| [Residence](../libraries/Residence.md) | [GetBakedDecorDetails](../libraries/Residence.md#m-getbakeddecordetails) | 3 |  |
| [Residence](../libraries/Residence.md) | [GetCurrentMaxPlacedDecorExterior](../libraries/Residence.md#m-getcurrentmaxplaceddecorexterior) | 4 |  |
| [Residence](../libraries/Residence.md) | [GetCurrentMaxPlacedDecorInterior](../libraries/Residence.md#m-getcurrentmaxplaceddecorinterior) | 4 |  |
| [Residence](../libraries/Residence.md) | [GetCustomizationMode](../libraries/Residence.md#m-getcustomizationmode) | 3 |  |
| [Residence](../libraries/Residence.md) | [GetDecorCrateList](../libraries/Residence.md#m-getdecorcratelist) | 1 |  |
| [Residence](../libraries/Residence.md) | [GetDecorDetailsBySector](../libraries/Residence.md#m-getdecordetailsbysector) | 1 |  |
| [Residence](../libraries/Residence.md) | [GetMaxOwnedDecor](../libraries/Residence.md#m-getmaxowneddecor) | 1 |  |
| [Residence](../libraries/Residence.md) | [GetMaxPlacedDecorExterior](../libraries/Residence.md#m-getmaxplaceddecorexterior) | 1 |  |
| [Residence](../libraries/Residence.md) | [GetMaxPlacedDecorFromCategory](../libraries/Residence.md#m-getmaxplaceddecorfromcategory) | 3 |  |
| [Residence](../libraries/Residence.md) | [GetMaxPlacedDecorInterior](../libraries/Residence.md#m-getmaxplaceddecorinterior) | 1 |  |
| [Residence](../libraries/Residence.md) | [GetNeighborGardenSplit](../libraries/Residence.md#m-getneighborgardensplit) | 1 |  |
| [Residence](../libraries/Residence.md) | [GetNeighborHarvestSplit](../libraries/Residence.md#m-getneighborharvestsplit) | 1 |  |
| [Residence](../libraries/Residence.md) | [GetNumOwnedDecor](../libraries/Residence.md#m-getnumowneddecor) | 1 |  |
| [Residence](../libraries/Residence.md) | [GetNumPlacedDecorExterior](../libraries/Residence.md#m-getnumplaceddecorexterior) | 3 |  |
| [Residence](../libraries/Residence.md) | [GetNumPlacedDecorFromCategory](../libraries/Residence.md#m-getnumplaceddecorfromcategory) | 3 |  |
| [Residence](../libraries/Residence.md) | [GetNumPlacedDecorInterior](../libraries/Residence.md#m-getnumplaceddecorinterior) | 3 |  |
| [Residence](../libraries/Residence.md) | [GetPlacedDecorList](../libraries/Residence.md#m-getplaceddecorlist) | 1 |  |
| [Residence](../libraries/Residence.md) | [GetPlotCount](../libraries/Residence.md#m-getplotcount) | 8 |  |
| [Residence](../libraries/Residence.md) | [GetPropertyName](../libraries/Residence.md#m-getpropertyname) | 6 |  |
| [Residence](../libraries/Residence.md) | [GetResidencePrivacyLevel](../libraries/Residence.md#m-getresidenceprivacylevel) | 1 |  |
| [Residence](../libraries/Residence.md) | [IsCommunityResidence](../libraries/Residence.md#m-iscommunityresidence) | 12 |  |
| [Residence](../libraries/Residence.md) | [IsGroundClutterHidden](../libraries/Residence.md#m-isgroundclutterhidden) | 2 |  |
| [Residence](../libraries/Residence.md) | [IsWarplotResidence](../libraries/Residence.md#m-iswarplotresidence) | 16 |  |
| [Residence](../libraries/Residence.md) | [ModifyResidenceDecor](../libraries/Residence.md#m-modifyresidencedecor) | 2 |  |
| [Residence](../libraries/Residence.md) | [PreviewResidenceBakedDecor](../libraries/Residence.md#m-previewresidencebakeddecor) | 4 |  |
| [Residence](../libraries/Residence.md) | [PreviewResidenceSectorDecor](../libraries/Residence.md#m-previewresidencesectordecor) | 2 |  |
| [Residence](../libraries/Residence.md) | [PurchaseInteriorWallpaper](../libraries/Residence.md#m-purchaseinteriorwallpaper) | 1 | ClientHousingChangeInteriorWallpaper |
| [Residence](../libraries/Residence.md) | [RemoveInteriorWallpaper](../libraries/Residence.md#m-removeinteriorwallpaper) | 1 | ClientHousingChangeInteriorWallpaper |
| [Residence](../libraries/Residence.md) | [RenameProperty](../libraries/Residence.md#m-renameproperty) | 1 | ClientHousingRenameProperty |
| [Residence](../libraries/Residence.md) | [SetCustomizationMode](../libraries/Residence.md#m-setcustomizationmode) | 2 |  |
| [Residence](../libraries/Residence.md) | [SetGroundClutterHidden](../libraries/Residence.md#m-setgroundclutterhidden) | 1 | ClientHousingFlagsUpdate |
| [Residence](../libraries/Residence.md) | [SetNeighborGardenSplit](../libraries/Residence.md#m-setneighborgardensplit) | 1 |  |
| [Residence](../libraries/Residence.md) | [SetNeighborHarvestSplit](../libraries/Residence.md#m-setneighborharvestsplit) | 1 |  |
| [Residence](../libraries/Residence.md) | [SetResidencePrivacyLevel](../libraries/Residence.md#m-setresidenceprivacylevel) | 1 | ClientHousingResidencePrivacyLevel |
| [Residence](../libraries/Residence.md) | [SetSkyplotsHidden](../libraries/Residence.md#m-setskyplotshidden) | 1 | ClientHousingFlagsUpdate |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 43 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 12 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetHousingBuffTooltipForm](../libraries/Tooltip.md#fn-gethousingbufftooltipform) | 2 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 16 |  |
| [Window](../libraries/Window.md) | [ClearFocus](../libraries/Window.md#m-clearfocus) | 46 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 31 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 22 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 12 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 199 |  |
| [Window](../libraries/Window.md) | [EnsureChildVisible](../libraries/Window.md#m-ensurechildvisible) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 973 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 37 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 8 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 32 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 15 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 74 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 17 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 6 |  |
| [Window](../libraries/Window.md) | [GetRadioSel](../libraries/Window.md#m-getradiosel) | 38 |  |
| [Window](../libraries/Window.md) | [GetRadioSelButton](../libraries/Window.md#m-getradioselbutton) | 3 |  |
| [Window](../libraries/Window.md) | [GetRect](../libraries/Window.md#m-getrect) | 2 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 36 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 2 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 27 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 23 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 11 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 35 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 1 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 5 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 19 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 7 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 18 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 2 |  |
| [Window](../libraries/Window.md) | [SetFont](../libraries/Window.md#m-setfont) | 6 |  |
| [Window](../libraries/Window.md) | [SetRadioSel](../libraries/Window.md#m-setradiosel) | 35 |  |
| [Window](../libraries/Window.md) | [SetRotation](../libraries/Window.md#m-setrotation) | 2 |  |
| [Window](../libraries/Window.md) | [SetScale](../libraries/Window.md#m-setscale) | 3 |  |
| [Window](../libraries/Window.md) | [SetSizingMaximum](../libraries/Window.md#m-setsizingmaximum) | 2 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 16 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 155 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 62 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 22 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 4 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 5 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 448 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 6 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 4 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [StartTooltip](../libraries/XmlDoc.md#m-starttooltip) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [ToString](../libraries/XmlDoc.md#m-tostring) | 6 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 8 |  |

## Window events used in its forms

`ButtonSignal` (229), `ButtonCheck` (122), `ButtonUncheck` (44), `WindowClosed` (25), `GenerateTooltip` (8), `EditBoxChanged` (7), `EditBoxReturn` (7), `MouseButtonUp` (7), `GridSelChange` (5), `MouseButtonDown` (5), `HousingColorShifted` (4), `GridSort` (2), `SliderBarChanged` (2), `EditBoxChanging` (2)
