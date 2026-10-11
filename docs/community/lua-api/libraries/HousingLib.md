# HousingLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 161 | 0 | 0 | 12 | 272 | 12 |

## Functions

[RequestNeighborhoods](#fn-requestneighborhoods) · [RequestVisit](#fn-requestvisit) · [RequestTakeMeHome](#fn-requesttakemehome) · [GetNeighborhoodCount](#fn-getneighborhoodcount) · [GetResidenceCount](#fn-getresidencecount) · [GetPlotCount](#fn-getplotcount) · [GetBakedDecorDetails](#fn-getbakeddecordetails) · [GetDecorDetailsBySector](#fn-getdecordetailsbysector) · [GetNeighborhood](#fn-getneighborhood) · [GetPlot](#fn-getplot) · [ClearPlot](#fn-clearplot) · [RequestVendorList](#fn-requestvendorlist) · [PlaceFromVendor](#fn-placefromvendor) · [GetVendorList](#fn-getvendorlist) · [GetBlueprintList](#fn-getblueprintlist) · [GetStorageList](#fn-getstoragelist) · [GetRemodelRoofList](#fn-getremodelrooflist) · [GetRemodelEntryList](#fn-getremodelentrylist) · [GetRemodelWallpaperInteriorList](#fn-getremodelwallpaperinteriorlist) · [GetRemodelWallpaperExteriorList](#fn-getremodelwallpaperexteriorlist) · [GetRemodelDoorList](#fn-getremodeldoorlist) · [GetDecorCrateList](#fn-getdecorcratelist) · [ModifyResidenceDecor](#fn-modifyresidencedecor) · [PreviewResidenceBakedDecor](#fn-previewresidencebakeddecor) · [PreviewResidenceSectorDecor](#fn-previewresidencesectordecor) · [PreviewVendorDecor](#fn-previewvendordecor) · [PreviewCrateDecor](#fn-previewcratedecor) · [PreviewPlacedDecor](#fn-previewplaceddecor) · [PreviewDecor_Cancel](#fn-previewdecor-cancel) · [PurchaseInteriorWallpaper](#fn-purchaseinteriorwallpaper) · [RemoveInteriorWallpaper](#fn-removeinteriorwallpaper) · [CrateDecor](#fn-cratedecor) · [DestroyDecor](#fn-destroydecor) · [PlaceDecorFromCrate](#fn-placedecorfromcrate) · [ApplyPreviewEffectToDecor](#fn-applyprevieweffecttodecor) · [TranslateDecor](#fn-translatedecor) · [RotateDecor](#fn-rotatedecor) · [RotateDecor_ResetOrientation](#fn-rotatedecor-resetorientation) · [ScaleDecor](#fn-scaledecor) · [FreePlaceDecorDisplacement_Cancel](#fn-freeplacedecordisplacement-cancel) · [FreePlaceDecorDisplacement_Confirm](#fn-freeplacedecordisplacement-confirm) · [RefreshUI](#fn-refreshui) · [Decorate](#fn-decorate) · [GetResourcesMetDetails](#fn-getresourcesmetdetails) · [GetDecorIconInfo](#fn-getdecoriconinfo) · [JoinNeighborhood](#fn-joinneighborhood) · [LeaveNeighborhood](#fn-leaveneighborhood) · [CreateGuildNeighborhood](#fn-createguildneighborhood) · [GetCommunityPlotCount](#fn-getcommunityplotcount) · [GetCommunityPlot](#fn-getcommunityplot) · [GetPlotContributions](#fn-getplotcontributions) · [GetPlotUpkeepContributions](#fn-getplotupkeepcontributions) · [GetPlugUpgradeList](#fn-getplugupgradelist) · [GetNeighborhoodList](#fn-getneighborhoodlist) · [GetMyNeighborhoodList](#fn-getmyneighborhoodlist) · [AddItemToCrate](#fn-additemtocrate) · [SetEditMode](#fn-seteditmode) · [UpdatePlotContributions](#fn-updateplotcontributions) · [UpdatePlotUpkeep](#fn-updateplotupkeep) · [GetPropertyName](#fn-getpropertyname) · [RenameProperty](#fn-renameproperty) · [GetPlugItem](#fn-getplugitem) · [ValidateDecorPlacement](#fn-validatedecorplacement) · [RepairPlot](#fn-repairplot) · [IsResidenceOwner](#fn-isresidenceowner) · [IsOnMyResidence](#fn-isonmyresidence) · [IsWarplotResidence](#fn-iswarplotresidence) · [GetNeighborList](#fn-getneighborlist) · [NeighborInviteByName](#fn-neighborinvitebyname) · [NeighborEvict](#fn-neighborevict) · [NeighborInviteAccept](#fn-neighborinviteaccept) · [NeighborInviteDecline](#fn-neighborinvitedecline) · [NeighborSetPermission](#fn-neighborsetpermission) · [VisitNeighborResidence](#fn-visitneighborresidence) · [DestroyDecorFromCrate](#fn-destroydecorfromcrate) · [RequestRandomResidenceList](#fn-requestrandomresidencelist) · [RequestRandomVisit](#fn-requestrandomvisit) · [GetRandomResidenceList](#fn-getrandomresidencelist) · [IsHousingWorld](#fn-ishousingworld) · [GetResidencePrivileges](#fn-getresidenceprivileges) · [GetRemodelSkyExteriorList](#fn-getremodelskyexteriorlist) · [GetDecorCrateListWarplot](#fn-getdecorcratelistwarplot) · [GetDecorListWarplot](#fn-getdecorlistwarplot) · [GetDecorTypeListWarplot](#fn-getdecortypelistwarplot) · [GetPlacedDecorListWarplot](#fn-getplaceddecorlistwarplot) · [GetNumCratedDecor](#fn-getnumcrateddecor) · [GetNumPlacedDecorFromCategory](#fn-getnumplaceddecorfromcategory) · [GetMaxPlacedDecorFromCategory](#fn-getmaxplaceddecorfromcategory) · [SetPlugRotation](#fn-setplugrotation) · [GetMannequinPoseList](#fn-getmannequinposelist) · [PurchaseDecorIntoCrate](#fn-purchasedecorintocrate) · [SetDecorPosition](#fn-setdecorposition) · [SetDecorRotation](#fn-setdecorrotation) · [LinkDecor](#fn-linkdecor) · [UnlinkDecor](#fn-unlinkdecor) · [UnlinkDecorAllChildren](#fn-unlinkdecorallchildren) · [IsDecorParent](#fn-isdecorparent) · [IsDecorChild](#fn-isdecorchild) · [IsInEditMode](#fn-isineditmode) · [GetCustomizationMode](#fn-getcustomizationmode) · [SetCustomizationMode](#fn-setcustomizationmode) · [GetResidencePrivacyLevel](#fn-getresidenceprivacylevel) · [SetResidencePrivacyLevel](#fn-setresidenceprivacylevel) · [SetNeighborHarvestSplit](#fn-setneighborharvestsplit) · [GetNeighborHarvestSplit](#fn-getneighborharvestsplit) · [GetMannequinPose](#fn-getmannequinpose) · [SetMannequinPose](#fn-setmannequinpose) · [ShowMoveControls](#fn-showmovecontrols) · [ShowRotateControls](#fn-showrotatecontrols) · [GetNumOwnedDecor](#fn-getnumowneddecor) · [GetMaxOwnedDecor](#fn-getmaxowneddecor) · [GetDecorList](#fn-getdecorlist) · [GetDecorTypeList](#fn-getdecortypelist) · [GetPlacedDecorList](#fn-getplaceddecorlist) · [CrateAllDecor](#fn-cratealldecor) · [GetWarplotValue](#fn-getwarplotvalue) · [GetWarplotMaintenanceCost](#fn-getwarplotmaintenancecost) · [GetNumPlacedDecorInterior](#fn-getnumplaceddecorinterior) · [GetNumPlacedDecorExterior](#fn-getnumplaceddecorexterior) · [GetMaxPlacedDecorExterior](#fn-getmaxplaceddecorexterior) · [GetRemodelMusicExteriorList](#fn-getremodelmusicexteriorlist) · [PrepareInfractionReport](#fn-prepareinfractionreport) · [GetMaxPlacedDecorInterior](#fn-getmaxplaceddecorinterior) · [RequestVisitPlayer](#fn-requestvisitplayer) · [GetRemodelGroundList](#fn-getremodelgroundlist) · [SetNeighborGardenSplit](#fn-setneighborgardensplit) · [GetNeighborGardenSplit](#fn-getneighborgardensplit) · [GetControlMode](#fn-getcontrolmode) · [SetControlMode](#fn-setcontrolmode) · [IsGroundClutterHidden](#fn-isgroundclutterhidden) · [SetGroundClutterHidden](#fn-setgroundclutterhidden) · [RemodelOptionTypeCommunity](#fn-remodeloptiontypecommunity) · [GetResidence](#fn-getresidence) · [RequestCommunityPlacement](#fn-requestcommunityplacement) · [GetDecorCatalogList](#fn-getdecorcataloglist) · [PreviewVendorDecorAtLocation](#fn-previewvendordecoratlocation) · [PreviewCrateDecorAtLocation](#fn-previewcratedecoratlocation) · [CanCrateAllDecor](#fn-cancratealldecor) · [CanRenameCommunity](#fn-canrenamecommunity) · [CanReserveCommunityPlot](#fn-canreservecommunityplot) · [CanRevokeCommunityPlotReservations](#fn-canrevokecommunityplotreservations) · [CanSetCommunityPrivacyLevel](#fn-cansetcommunityprivacylevel) · [GetCommunityPrivacyLevel](#fn-getcommunityprivacylevel) · [GetCommunityRenameCosts](#fn-getcommunityrenamecosts) · [GetDecorColorInfo](#fn-getdecorcolorinfo) · [GetDecorColorOptions](#fn-getdecorcoloroptions) · [GetDecorColorPrice](#fn-getdecorcolorprice) · [GetRandomCommunityList](#fn-getrandomcommunitylist) · [GetReservedCommunityPlotIndex](#fn-getreservedcommunityplotindex) · [HasCommunity](#fn-hascommunity) · [IsMyResidenceOnCommunity](#fn-ismyresidenceoncommunity) · [IsOnMyCommunity](#fn-isonmycommunity) · [RemoveCommunityPlotReservation](#fn-removecommunityplotreservation) · [RequestCommunityPlacedResidencesList](#fn-requestcommunityplacedresidenceslist) · [RequestCommunityRemoveResidence](#fn-requestcommunityremoveresidence) · [RequestCommunityVisit](#fn-requestcommunityvisit) · [RequestRandomCommunityList](#fn-requestrandomcommunitylist) · [RequestRandomCommunityVisit](#fn-requestrandomcommunityvisit) · [RequestVisitCommunityByName](#fn-requestvisitcommunitybyname) · [ReserveCommunityPlot](#fn-reservecommunityplot) · [SetCommunityPrivacyLevel](#fn-setcommunityprivacylevel)

## Related global events

The client documents most events in a single global namespace. These are associated with HousingLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [CommunityRegistrarClose](../events/C.md#ev-communityregistrarclose) |  | client (NPC interaction) | NPC interaction CommunityRegistrar close |
| [CommunityRegistrarOpen](../events/C.md#ev-communityregistraropen) |  | client (NPC interaction) | NPC interaction CommunityRegistrar open |
| [CommunityRenameResult](../events/C.md#ev-communityrenameresult) | *(not in the client docs)* | traced (direct) | ServerHousingCommunityRename |
| [DatachronDecorateBtn](../events/D.md#ev-datachrondecoratebtn) | *(not in the client docs)* | addon (Lua generic event) |  |
| [DatachronHousingListBtn](../events/D.md#ev-datachronhousinglistbtn) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Datachron_LoadHousingContent](../events/D.md#ev-datachron-loadhousingcontent) | *(not in the client docs)* | unknown |  |
| [DecorPreviewClose](../events/D.md#ev-decorpreviewclose) | Fires whenever a decor or plug preview window closes. | unknown |  |
| [DecorPreviewOpen](../events/D.md#ev-decorpreviewopen) | Fires whenever the player opens the decor or plug preview window. | client-internal |  |
| [GenericEvent_DestroyNeighbors](../events/G.md#ev-genericevent-destroyneighbors) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_InitializeNeighbors](../events/G.md#ev-genericevent-initializeneighbors) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_LoadDecorPreview](../events/G.md#ev-genericevent-loaddecorpreview) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_OpenNeighborsPanel](../events/G.md#ev-genericevent-openneighborspanel) | *(not in the client docs)* | unknown |  |
| [GenericEvent_ReportPlayerNeighborInvite](../events/G.md#ev-genericevent-reportplayerneighborinvite) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GuildBankTab](../events/G.md#ev-guildbanktab) | Fires in response to Guild:OpenBankTab(), verifying that the tab was successfully opened. | inferred from naming | (inferred) ServerGuildBankTabCount, ServerGuildBankTabRename |
| [HousingActivateDecorIcon](../events/H.md#ev-housingactivatedecoricon) | *(not in the client docs)* | addon (Lua generic event) |  |
| [HousingBasicsUpdated](../events/H.md#ev-housingbasicsupdated) | Fires whenever the player changes the visitor rules for their housing plot. | traced (direct) | ServerHousingBasics |
| [HousingBuildComplete](../events/H.md#ev-housingbuildcomplete) | Fires whenever a housing plug starts building. | client-internal |  |
| [HousingBuildStarted](../events/H.md#ev-housingbuildstarted) | Fires whenever the player starts to build a plug on a housing plot. | traced (indirect) | ServerHousingBuildState |
| [HousingButtonCrate](../events/H.md#ev-housingbuttoncrate) |  | addon (Lua generic event) |  |
| [HousingButtonLandscape](../events/H.md#ev-housingbuttonlandscape) |  | unknown |  |
| [HousingButtonList](../events/H.md#ev-housingbuttonlist) |  | unknown |  |
| [HousingButtonRemodel](../events/H.md#ev-housingbuttonremodel) |  | unknown |  |
| [HousingButtonVendor](../events/H.md#ev-housingbuttonvendor) |  | unknown |  |
| [HousingCommunityPlacedResidencesListRecieved](../events/H.md#ev-housingcommunityplacedresidenceslistrecieved) | *(not in the client docs)* | client-internal |  |
| [HousingConfirmReplace](../events/H.md#ev-housingconfirmreplace) | *(not in the client docs)* | client-internal |  |
| [HousingContributionsOpen](../events/H.md#ev-housingcontributionsopen) | *(not in the client docs)* | client-internal |  |
| [HousingDeactivateDecorIcon](../events/H.md#ev-housingdeactivatedecoricon) | *(not in the client docs)* | addon (Lua generic event) |  |
| [HousingDestroyDecorControlOpen](../events/H.md#ev-housingdestroydecorcontrolopen) | *(not in the client docs)* | unknown |  |
| [HousingDestroyDecorControlOpen2](../events/H.md#ev-housingdestroydecorcontrolopen2) | *(not in the client docs)* | addon (Lua generic event) |  |
| [HousingEditModeChanged](../events/H.md#ev-housingeditmodechanged) |  | client-internal |  |
| [HousingEnterEditMode](../events/H.md#ev-housingentereditmode) | *(not in the client docs)* | addon (Lua generic event) |  |
| [HousingExitEditMode](../events/H.md#ev-housingexiteditmode) |  | client-internal |  |
| [HousingFreePlaceControlClose](../events/H.md#ev-housingfreeplacecontrolclose) | *(not in the client docs)* | addon (Lua generic event) |  |
| [HousingFreePlaceDecorCancelled](../events/H.md#ev-housingfreeplacedecorcancelled) | *(not in the client docs)* | client-internal |  |
| [HousingFreePlaceDecorMoveBegin](../events/H.md#ev-housingfreeplacedecormovebegin) | *(not in the client docs)* | client-internal |  |
| [HousingFreePlaceDecorMoveEnd](../events/H.md#ev-housingfreeplacedecormoveend) | *(not in the client docs)* | client-internal |  |
| [HousingFreePlaceDecorMoving](../events/H.md#ev-housingfreeplacedecormoving) | *(not in the client docs)* | client-internal |  |
| [HousingFreePlaceDecorPlaced](../events/H.md#ev-housingfreeplacedecorplaced) | *(not in the client docs)* | client-internal |  |
| [HousingFreePlaceDecorQuery](../events/H.md#ev-housingfreeplacedecorquery) | *(not in the client docs)* | client-internal |  |
| [HousingFreePlaceDecorSelected](../events/H.md#ev-housingfreeplacedecorselected) | *(not in the client docs)* | client-internal |  |
| [HousingGuildNeighborhoodBrokerClose](../events/H.md#ev-housingguildneighborhoodbrokerclose) | *(not in the client docs)* | client (NPC interaction) | NPC interaction HousingGuildBroker close |
| [HousingGuildNeighborhoodBrokerOpen](../events/H.md#ev-housingguildneighborhoodbrokeropen) | *(not in the client docs)* | client-internal |  |
| [HousingHookDecorPlaced](../events/H.md#ev-housinghookdecorplaced) | *(not in the client docs)* | client-internal |  |
| [HousingMannequinClose](../events/H.md#ev-housingmannequinclose) | Fires when the player is interacting with a mannequin and either interacts with another NPC or moves too far away from the mannequin. | client (NPC interaction) | NPC interaction HousingMannequin close |
| [HousingMannequinOpen](../events/H.md#ev-housingmannequinopen) | Fires whenever the player interacts with a Mannequin. | client (NPC interaction) | NPC interaction HousingMannequin open |
| [HousingMyResidenceDecorChanged](../events/H.md#ev-housingmyresidencedecorchanged) | *(not in the client docs)* | client-internal |  |
| [HousingNamePropertyOpen](../events/H.md#ev-housingnamepropertyopen) | Fires when a player enters their housing plot when it does not have a name. It is meant to inform the UI that the player needs to name thei… | client-internal |  |
| [HousingNeighborInviteAccepted](../events/H.md#ev-housingneighborinviteaccepted) | Fires whenever a player is added to the Neighbors list. | traced (direct) | ServerHousingResult |
| [HousingNeighborInviteDeclined](../events/H.md#ev-housingneighborinvitedeclined) | Fired whenever a player declines a neighbor invite that they received. This event is sent to both the person who sent the invite and the pe… | traced (direct) | ServerHousingResult |
| [HousingNeighborInviteRecieved](../events/H.md#ev-housingneighborinviterecieved) | Fires whenever a player is sent an invite from another player. | traced (direct) | ServerHousingNeighbourInviteReceived |
| [HousingNeighborUpdate](../events/H.md#ev-housingneighborupdate) | Fires whenever a player is added as a neighbor, a neighbor goes offline or comes online, or a player is set as a roommate. | traced (direct) | ServerHousingNeighbourUpdate |
| [HousingNeighborhoodRecieved](../events/H.md#ev-housingneighborhoodrecieved) | *(not in the client docs)* | traced (direct) | ServerHousingNeighbourhoods |
| [HousingNeighborsLoaded](../events/H.md#ev-housingneighborsloaded) | Fires whenever a player is removed from the Neighbors list. | traced (direct) | ServerHousingNeighbours, ServerHousingNeighbourUpdate |
| [HousingOwnershipRecieved](../events/H.md#ev-housingownershiprecieved) | *(not in the client docs)* | inferred from naming | (inferred) ServerHousingOwnership |
| [HousingPanelControlClose](../events/H.md#ev-housingpanelcontrolclose) | *(not in the client docs)* | traced (direct) | ServerHousingOwnership, ServerChangeWorld, ServerHousingNeighbourUpdate |
| [HousingPanelControlOpen](../events/H.md#ev-housingpanelcontrolopen) | *(not in the client docs)* | traced (indirect) | ServerHousingOwnership, ServerHousingNeighbourUpdate |
| [HousingPlotsRecieved](../events/H.md#ev-housingplotsrecieved) | *(not in the client docs)* | traced (direct) | ServerHousingPlots |
| [HousingPrivacyUpdated](../events/H.md#ev-housingprivacyupdated) | Fires whenever a player changes their housing plot's visiter rules to or from Private. | traced (direct) | ServerHousingBasics |
| [HousingPropertiesRecieved](../events/H.md#ev-housingpropertiesrecieved) | *(not in the client docs)* | traced (direct) | ServerHousingResidences |
| [HousingPropertyUpkeepOpen](../events/H.md#ev-housingpropertyupkeepopen) | *(not in the client docs)* | client-internal |  |
| [HousingRandomCommunityListReceived](../events/H.md#ev-housingrandomcommunitylistreceived) | *(not in the client docs)* | traced (direct) | ServerHousingRandomCommunityList |
| [HousingRandomResidenceListRecieved](../events/H.md#ev-housingrandomresidencelistrecieved) | Fires in response to HousingLib.RequestRandomResidenceList(). | traced (direct) | ServerHousingRandomResidenceList |
| [HousingRealtorOpen](../events/H.md#ev-housingrealtoropen) |  | unknown |  |
| [HousingResult](../events/H.md#ev-housingresult) | Fires whenever an error is thrown due to a housing operation. | traced (direct) | ServerHousingResult |
| [HousingResultInterceptRequest](../events/H.md#ev-housingresultinterceptrequest) | *(not in the client docs)* | addon (Lua generic event) |  |
| [HousingResultInterceptResponse](../events/H.md#ev-housingresultinterceptresponse) | *(not in the client docs)* | addon (Lua generic event) |  |
| [HousingSelectHook](../events/H.md#ev-housingselecthook) | *(not in the client docs)* | unknown |  |
| [HousingSelectIvalidHook](../events/H.md#ev-housingselectivalidhook) | *(not in the client docs)* | unknown |  |
| [HousingStorageListRecieved](../events/H.md#ev-housingstoragelistrecieved) | *(not in the client docs)* | unknown |  |
| [HousingTheseResourcesRequired](../events/H.md#ev-housingtheseresourcesrequired) | *(not in the client docs)* | client-internal |  |
| [HousingVendorListRecieved](../events/H.md#ev-housingvendorlistrecieved) | *(not in the client docs)* | traced (direct) | ServerHousingVendorList |
| [InvokeNeighborsList](../events/I.md#ev-invokeneighborslist) | *(not in the client docs)* | unknown |  |
| [PlugPreviewClose](../events/P.md#ev-plugpreviewclose) | *(not in the client docs)* | unknown |  |
| [PlugPreviewOpen](../events/P.md#ev-plugpreviewopen) | *(not in the client docs)* | unknown |  |
| [WarPartyBattleClose](../events/W.md#ev-warpartybattleclose) | Fires whenever the player's UI reloads and they are not on a warplot or in a warplot match. | traced (indirect) | ServerHousingOwnership, ServerHousingNeighbourUpdate |

## Function reference

<a id="fn-requestneighborhoods"></a>
### RequestNeighborhoods

`HousingLib.RequestNeighborhoods()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-requestvisit"></a>
### RequestVisit

`HousingLib.RequestVisit()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-requesttakemehome"></a>
### RequestTakeMeHome

`HousingLib.RequestTakeMeHome()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingTakeMeHome` (0x52E).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-getneighborhoodcount"></a>
### GetNeighborhoodCount

`HousingLib.GetNeighborhoodCount()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getresidencecount"></a>
### GetResidenceCount

`HousingLib.GetResidenceCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getplotcount"></a>
### GetPlotCount

`HousingLib.GetPlotCount()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Housing](../addons/Housing.md) (3).

<a id="fn-getbakeddecordetails"></a>
### GetBakedDecorDetails

`HousingLib.GetBakedDecorDetails()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-getdecordetailsbysector"></a>
### GetDecorDetailsBySector

`HousingLib.GetDecorDetailsBySector()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getneighborhood"></a>
### GetNeighborhood

`HousingLib.GetNeighborhood()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getplot"></a>
### GetPlot

`HousingLib.GetPlot()`

*Docs flags:* Incomplete

*Used by shipped addons:* 25 call sites in 1 addon: [Housing](../addons/Housing.md) (25).

<a id="fn-clearplot"></a>
### ClearPlot

`HousingLib.ClearPlot()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-requestvendorlist"></a>
### RequestVendorList

`HousingLib.RequestVendorList()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingVendorList` (0x525).

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-placefromvendor"></a>
### PlaceFromVendor

`HousingLib.PlaceFromVendor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getvendorlist"></a>
### GetVendorList

`HousingLib.GetVendorList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-getblueprintlist"></a>
### GetBlueprintList

`HousingLib.GetBlueprintList()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getstoragelist"></a>
### GetStorageList

`HousingLib.GetStorageList()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getremodelrooflist"></a>
### GetRemodelRoofList

`HousingLib.GetRemodelRoofList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-getremodelentrylist"></a>
### GetRemodelEntryList

`HousingLib.GetRemodelEntryList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-getremodelwallpaperinteriorlist"></a>
### GetRemodelWallpaperInteriorList

`HousingLib.GetRemodelWallpaperInteriorList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 1 addon: [Housing](../addons/Housing.md) (6).

<a id="fn-getremodelwallpaperexteriorlist"></a>
### GetRemodelWallpaperExteriorList

`HousingLib.GetRemodelWallpaperExteriorList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-getremodeldoorlist"></a>
### GetRemodelDoorList

`HousingLib.GetRemodelDoorList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-getdecorcratelist"></a>
### GetDecorCrateList

`HousingLib.GetDecorCrateList()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-modifyresidencedecor"></a>
### ModifyResidenceDecor

`HousingLib.ModifyResidenceDecor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-previewresidencebakeddecor"></a>
### PreviewResidenceBakedDecor

`HousingLib.PreviewResidenceBakedDecor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-previewresidencesectordecor"></a>
### PreviewResidenceSectorDecor

`HousingLib.PreviewResidenceSectorDecor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-previewvendordecor"></a>
### PreviewVendorDecor

`HousingLib.PreviewVendorDecor()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-previewcratedecor"></a>
### PreviewCrateDecor

`HousingLib.PreviewCrateDecor()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-previewplaceddecor"></a>
### PreviewPlacedDecor

`HousingLib.PreviewPlacedDecor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-previewdecor-cancel"></a>
### PreviewDecor_Cancel

`HousingLib.PreviewDecor_Cancel()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-purchaseinteriorwallpaper"></a>
### PurchaseInteriorWallpaper

`HousingLib.PurchaseInteriorWallpaper()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-removeinteriorwallpaper"></a>
### RemoveInteriorWallpaper

`HousingLib.RemoveInteriorWallpaper()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-cratedecor"></a>
### CrateDecor

`HousingLib.CrateDecor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-destroydecor"></a>
### DestroyDecor

`HousingLib.DestroyDecor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-placedecorfromcrate"></a>
### PlaceDecorFromCrate

`HousingLib.PlaceDecorFromCrate()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-applyprevieweffecttodecor"></a>
### ApplyPreviewEffectToDecor

`HousingLib.ApplyPreviewEffectToDecor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-translatedecor"></a>
### TranslateDecor

`HousingLib.TranslateDecor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-rotatedecor"></a>
### RotateDecor

`HousingLib.RotateDecor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-rotatedecor-resetorientation"></a>
### RotateDecor_ResetOrientation

`HousingLib.RotateDecor_ResetOrientation()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-scaledecor"></a>
### ScaleDecor

`HousingLib.ScaleDecor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-freeplacedecordisplacement-cancel"></a>
### FreePlaceDecorDisplacement_Cancel

`HousingLib.FreePlaceDecorDisplacement_Cancel()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-freeplacedecordisplacement-confirm"></a>
### FreePlaceDecorDisplacement_Confirm

`HousingLib.FreePlaceDecorDisplacement_Confirm()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-refreshui"></a>
### RefreshUI

`HousingLib.RefreshUI()`

*Docs flags:* Incomplete

*Client binary trace:* fires [HousingPanelControlClose](../events/H.md#ev-housingpanelcontrolclose), [HousingPanelControlOpen](../events/H.md#ev-housingpanelcontrolopen), [WarPartyBattleClose](../events/W.md#ev-warpartybattleclose), [GuildBankTab](../events/G.md#ev-guildbanktab).

*Used by shipped addons:* 4 call sites in 1 addon: [Housing](../addons/Housing.md) (4).

<a id="fn-decorate"></a>
### Decorate

`HousingLib.Decorate()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getresourcesmetdetails"></a>
### GetResourcesMetDetails

`HousingLib.GetResourcesMetDetails()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getdecoriconinfo"></a>
### GetDecorIconInfo

`HousingLib.GetDecorIconInfo()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-joinneighborhood"></a>
### JoinNeighborhood

`HousingLib.JoinNeighborhood()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-leaveneighborhood"></a>
### LeaveNeighborhood

`HousingLib.LeaveNeighborhood()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-createguildneighborhood"></a>
### CreateGuildNeighborhood

`HousingLib.CreateGuildNeighborhood()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcommunityplotcount"></a>
### GetCommunityPlotCount

`HousingLib.GetCommunityPlotCount()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcommunityplot"></a>
### GetCommunityPlot

`HousingLib.GetCommunityPlot()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getplotcontributions"></a>
### GetPlotContributions

`HousingLib.GetPlotContributions(idPlot) → Table`

*Docs flags:* Deprecated, Incomplete

| Parameter | Type | Description |
|---|---|---|
| `idPlot` | Integer | The id of the plot being polled |

**Returns** *Table*
  - `name` *String* — The name of the plug
  - `type` *HousingContributionType* — An enum representing the type of contribution
  - `plotInfoId` *Integer* — The ID of the plot
  - `requiredPoints` *Integer* — The number of contribution points required to complete the upgrade
  - `currentPoints` *Integer* — The current progress towards an upgrade
  - `None` *Table[]* — Contains item contribution info. Only created if type == HousingContributionType_Item
  - `pointValue` *Integer* — Defines how much each unit of money contributes to the upgrade. Only used with HousingContributionType_Money or HousingContributionType_WarCoins

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getplotupkeepcontributions"></a>
### GetPlotUpkeepContributions

`HousingLib.GetPlotUpkeepContributions()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getplugupgradelist"></a>
### GetPlugUpgradeList

`HousingLib.GetPlugUpgradeList()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getneighborhoodlist"></a>
### GetNeighborhoodList

`HousingLib.GetNeighborhoodList()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmyneighborhoodlist"></a>
### GetMyNeighborhoodList

`HousingLib.GetMyNeighborhoodList()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-additemtocrate"></a>
### AddItemToCrate

`HousingLib.AddItemToCrate()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingAddItemToCrate` (0x4E7).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-seteditmode"></a>
### SetEditMode

`HousingLib.SetEditMode()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingEditMode` (0x53C); fires [HousingEditModeChanged](../events/H.md#ev-housingeditmodechanged).

*Used by shipped addons:* 9 call sites in 2 addons: [Housing](../addons/Housing.md) (6), [Warparty](../addons/Warparty.md) (3).

<a id="fn-updateplotcontributions"></a>
### UpdatePlotContributions

`HousingLib.UpdatePlotContributions()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-updateplotupkeep"></a>
### UpdatePlotUpkeep

`HousingLib.UpdatePlotUpkeep()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getpropertyname"></a>
### GetPropertyName

`HousingLib.GetPropertyName()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-renameproperty"></a>
### RenameProperty

`HousingLib.RenameProperty()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getplugitem"></a>
### GetPlugItem

`HousingLib.GetPlugItem()`

*Docs flags:* Incomplete

*Used by shipped addons:* 11 call sites in 1 addon: [Housing](../addons/Housing.md) (11).

<a id="fn-validatedecorplacement"></a>
### ValidateDecorPlacement

`HousingLib.ValidateDecorPlacement()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-repairplot"></a>
### RepairPlot

`HousingLib.RepairPlot()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isresidenceowner"></a>
### IsResidenceOwner

`HousingLib.IsResidenceOwner()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 3 addons: [RecallFrame](../addons/RecallFrame.md) (3), [SocialPanel](../addons/SocialPanel.md) (2), [Stuck](../addons/Stuck.md) (1).

<a id="fn-isonmyresidence"></a>
### IsOnMyResidence

`HousingLib.IsOnMyResidence()`

*Docs flags:* Incomplete

*Used by shipped addons:* 8 call sites in 1 addon: [Housing](../addons/Housing.md) (8).

<a id="fn-iswarplotresidence"></a>
### IsWarplotResidence

`HousingLib.IsWarplotResidence()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-getneighborlist"></a>
### GetNeighborList

`HousingLib.GetNeighborList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [NeighborList](../addons/NeighborList.md) (1), [SuggestedMenu](../addons/SuggestedMenu.md) (1).

<a id="fn-neighborinvitebyname"></a>
### NeighborInviteByName

`HousingLib.NeighborInviteByName()`

*Docs flags:* Incomplete

*Client binary trace:* sends `Msg_0x512` (0x512).

*Used by shipped addons:* 2 call sites in 2 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [NeighborList](../addons/NeighborList.md) (1).

<a id="fn-neighborevict"></a>
### NeighborEvict

`HousingLib.NeighborEvict()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingNeighbourEvict` (0x515); fires [HousingResult](../events/H.md#ev-housingresult).

*Used by shipped addons:* 1 call site in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="fn-neighborinviteaccept"></a>
### NeighborInviteAccept

`HousingLib.NeighborInviteAccept()`

*Docs flags:* Incomplete

*Client binary trace:* sends `Msg_0x513` (0x513).

*Used by shipped addons:* 1 call site in 1 addon: [NeighborList](../addons/NeighborList.md) (1).

<a id="fn-neighborinvitedecline"></a>
### NeighborInviteDecline

`HousingLib.NeighborInviteDecline()`

*Docs flags:* Incomplete

*Client binary trace:* sends `Msg_0x513` (0x513).

*Used by shipped addons:* 1 call site in 1 addon: [NeighborList](../addons/NeighborList.md) (1).

<a id="fn-neighborsetpermission"></a>
### NeighborSetPermission

`HousingLib.NeighborSetPermission()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingNeighbourSetPermission` (0x518); fires [HousingResult](../events/H.md#ev-housingresult).

*Used by shipped addons:* 2 call sites in 1 addon: [NeighborList](../addons/NeighborList.md) (2).

<a id="fn-visitneighborresidence"></a>
### VisitNeighborResidence

`HousingLib.VisitNeighborResidence()`

*Docs flags:* Incomplete

*Client binary trace:* fires [HousingResult](../events/H.md#ev-housingresult).

*Used by shipped addons:* 1 call site in 1 addon: [NeighborList](../addons/NeighborList.md) (1).

<a id="fn-destroydecorfromcrate"></a>
### DestroyDecorFromCrate

`HousingLib.DestroyDecorFromCrate()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-requestrandomresidencelist"></a>
### RequestRandomResidenceList

`HousingLib.RequestRandomResidenceList()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingRequestRandomResidenceList` (0x52D).

*Used by shipped addons:* 3 call sites in 1 addon: [Housing](../addons/Housing.md) (3).

<a id="fn-requestrandomvisit"></a>
### RequestRandomVisit

`HousingLib.RequestRandomVisit()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingVisit` (0x531); fires [HousingResult](../events/H.md#ev-housingresult).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-getrandomresidencelist"></a>
### GetRandomResidenceList

`HousingLib.GetRandomResidenceList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-ishousingworld"></a>
### IsHousingWorld

`HousingLib.IsHousingWorld()`

*Docs flags:* Incomplete

*Used by shipped addons:* 12 call sites in 4 addons: [Housing](../addons/Housing.md) (6), [NeighborList](../addons/NeighborList.md) (3), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (2), [TaxiMap](../addons/TaxiMap.md) (1).

<a id="fn-getresidenceprivileges"></a>
### GetResidencePrivileges

`HousingLib.GetResidencePrivileges()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getremodelskyexteriorlist"></a>
### GetRemodelSkyExteriorList

`HousingLib.GetRemodelSkyExteriorList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Housing](../addons/Housing.md) (3).

<a id="fn-getdecorcratelistwarplot"></a>
### GetDecorCrateListWarplot

`HousingLib.GetDecorCrateListWarplot()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getdecorlistwarplot"></a>
### GetDecorListWarplot

`HousingLib.GetDecorListWarplot()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getdecortypelistwarplot"></a>
### GetDecorTypeListWarplot

`HousingLib.GetDecorTypeListWarplot()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getplaceddecorlistwarplot"></a>
### GetPlacedDecorListWarplot

`HousingLib.GetPlacedDecorListWarplot()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getnumcrateddecor"></a>
### GetNumCratedDecor

`HousingLib.GetNumCratedDecor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getnumplaceddecorfromcategory"></a>
### GetNumPlacedDecorFromCategory

`HousingLib.GetNumPlacedDecorFromCategory()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmaxplaceddecorfromcategory"></a>
### GetMaxPlacedDecorFromCategory

`HousingLib.GetMaxPlacedDecorFromCategory()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setplugrotation"></a>
### SetPlugRotation

`HousingLib.SetPlugRotation()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-getmannequinposelist"></a>
### GetMannequinPoseList

`HousingLib.GetMannequinPoseList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Costumes](../addons/Costumes.md) (1).

<a id="fn-purchasedecorintocrate"></a>
### PurchaseDecorIntoCrate

`HousingLib.PurchaseDecorIntoCrate()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-setdecorposition"></a>
### SetDecorPosition

`HousingLib.SetDecorPosition()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setdecorrotation"></a>
### SetDecorRotation

`HousingLib.SetDecorRotation()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-linkdecor"></a>
### LinkDecor

`HousingLib.LinkDecor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-unlinkdecor"></a>
### UnlinkDecor

`HousingLib.UnlinkDecor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-unlinkdecorallchildren"></a>
### UnlinkDecorAllChildren

`HousingLib.UnlinkDecorAllChildren()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isdecorparent"></a>
### IsDecorParent

`HousingLib.IsDecorParent()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isdecorchild"></a>
### IsDecorChild

`HousingLib.IsDecorChild()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isineditmode"></a>
### IsInEditMode

`HousingLib.IsInEditMode()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcustomizationmode"></a>
### GetCustomizationMode

`HousingLib.GetCustomizationMode()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setcustomizationmode"></a>
### SetCustomizationMode

`HousingLib.SetCustomizationMode()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getresidenceprivacylevel"></a>
### GetResidencePrivacyLevel

`HousingLib.GetResidencePrivacyLevel()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setresidenceprivacylevel"></a>
### SetResidencePrivacyLevel

`HousingLib.SetResidencePrivacyLevel()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setneighborharvestsplit"></a>
### SetNeighborHarvestSplit

`HousingLib.SetNeighborHarvestSplit()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getneighborharvestsplit"></a>
### GetNeighborHarvestSplit

`HousingLib.GetNeighborHarvestSplit()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmannequinpose"></a>
### GetMannequinPose

`HousingLib.GetMannequinPose()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Costumes](../addons/Costumes.md) (1).

<a id="fn-setmannequinpose"></a>
### SetMannequinPose

`HousingLib.SetMannequinPose()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingDecorUpdate` (0x50B).

*Used by shipped addons:* 1 call site in 1 addon: [Costumes](../addons/Costumes.md) (1).

<a id="fn-showmovecontrols"></a>
### ShowMoveControls

`HousingLib.ShowMoveControls()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-showrotatecontrols"></a>
### ShowRotateControls

`HousingLib.ShowRotateControls()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-getnumowneddecor"></a>
### GetNumOwnedDecor

`HousingLib.GetNumOwnedDecor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmaxowneddecor"></a>
### GetMaxOwnedDecor

`HousingLib.GetMaxOwnedDecor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getdecorlist"></a>
### GetDecorList

`HousingLib.GetDecorList()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getdecortypelist"></a>
### GetDecorTypeList

`HousingLib.GetDecorTypeList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-getplaceddecorlist"></a>
### GetPlacedDecorList

`HousingLib.GetPlacedDecorList()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-cratealldecor"></a>
### CrateAllDecor

`HousingLib.CrateAllDecor()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingCrateAllDecor` (0x4EC).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-getwarplotvalue"></a>
### GetWarplotValue

`HousingLib.GetWarplotValue()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getwarplotmaintenancecost"></a>
### GetWarplotMaintenanceCost

`HousingLib.GetWarplotMaintenanceCost()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [Housing](../addons/Housing.md) (4).

<a id="fn-getnumplaceddecorinterior"></a>
### GetNumPlacedDecorInterior

`HousingLib.GetNumPlacedDecorInterior()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getnumplaceddecorexterior"></a>
### GetNumPlacedDecorExterior

`HousingLib.GetNumPlacedDecorExterior()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmaxplaceddecorexterior"></a>
### GetMaxPlacedDecorExterior

`HousingLib.GetMaxPlacedDecorExterior()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getremodelmusicexteriorlist"></a>
### GetRemodelMusicExteriorList

`HousingLib.GetRemodelMusicExteriorList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Housing](../addons/Housing.md) (3).

<a id="fn-prepareinfractionreport"></a>
### PrepareInfractionReport

`HousingLib.PrepareInfractionReport()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ReportPlayer](../addons/ReportPlayer.md) (1).

<a id="fn-getmaxplaceddecorinterior"></a>
### GetMaxPlacedDecorInterior

`HousingLib.GetMaxPlacedDecorInterior()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-requestvisitplayer"></a>
### RequestVisitPlayer

`HousingLib.RequestVisitPlayer()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingVisit` (0x531); fires [HousingResult](../events/H.md#ev-housingresult).

*Used by shipped addons:* 2 call sites in 2 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [Housing](../addons/Housing.md) (1).

<a id="fn-getremodelgroundlist"></a>
### GetRemodelGroundList

`HousingLib.GetRemodelGroundList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Housing](../addons/Housing.md) (3).

<a id="fn-setneighborgardensplit"></a>
### SetNeighborGardenSplit

`HousingLib.SetNeighborGardenSplit()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getneighborgardensplit"></a>
### GetNeighborGardenSplit

`HousingLib.GetNeighborGardenSplit()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcontrolmode"></a>
### GetControlMode

`HousingLib.GetControlMode()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Housing](../addons/Housing.md) (3).

<a id="fn-setcontrolmode"></a>
### SetControlMode

`HousingLib.SetControlMode()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-isgroundclutterhidden"></a>
### IsGroundClutterHidden

`HousingLib.IsGroundClutterHidden()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setgroundclutterhidden"></a>
### SetGroundClutterHidden

`HousingLib.SetGroundClutterHidden()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-remodeloptiontypecommunity"></a>
### RemodelOptionTypeCommunity

`HousingLib.RemodelOptionTypeCommunity()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getresidence"></a>
### GetResidence

`HousingLib.GetResidence()`

*Docs flags:* Incomplete

*Used by shipped addons:* 77 call sites in 2 addons: [Housing](../addons/Housing.md) (75), [HousingAlerts](../addons/HousingAlerts.md) (2).

<a id="fn-requestcommunityplacement"></a>
### RequestCommunityPlacement

`HousingLib.RequestCommunityPlacement()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingRequestCommunityPlacement` (0x52B).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-getdecorcataloglist"></a>
### GetDecorCatalogList

`HousingLib.GetDecorCatalogList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-previewvendordecoratlocation"></a>
### PreviewVendorDecorAtLocation

`HousingLib.PreviewVendorDecorAtLocation()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-previewcratedecoratlocation"></a>
### PreviewCrateDecorAtLocation

`HousingLib.PreviewCrateDecorAtLocation()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-cancratealldecor"></a>
### CanCrateAllDecor

`HousingLib.CanCrateAllDecor()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-canrenamecommunity"></a>
### CanRenameCommunity

`HousingLib.CanRenameCommunity()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-canreservecommunityplot"></a>
### CanReserveCommunityPlot

`HousingLib.CanReserveCommunityPlot()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-canrevokecommunityplotreservations"></a>
### CanRevokeCommunityPlotReservations

`HousingLib.CanRevokeCommunityPlotReservations()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-cansetcommunityprivacylevel"></a>
### CanSetCommunityPrivacyLevel

`HousingLib.CanSetCommunityPrivacyLevel()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-getcommunityprivacylevel"></a>
### GetCommunityPrivacyLevel

`HousingLib.GetCommunityPrivacyLevel()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-getcommunityrenamecosts"></a>
### GetCommunityRenameCosts

`HousingLib.GetCommunityRenameCosts()`

*Docs flags:* Undocumented

*Used by shipped addons:* 3 call sites in 1 addon: [Housing](../addons/Housing.md) (3).

<a id="fn-getdecorcolorinfo"></a>
### GetDecorColorInfo

`HousingLib.GetDecorColorInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* 3 call sites in 1 addon: [Housing](../addons/Housing.md) (3).

<a id="fn-getdecorcoloroptions"></a>
### GetDecorColorOptions

`HousingLib.GetDecorColorOptions()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-getdecorcolorprice"></a>
### GetDecorColorPrice

`HousingLib.GetDecorColorPrice()`

*Docs flags:* Undocumented

*Used by shipped addons:* 4 call sites in 1 addon: [Housing](../addons/Housing.md) (4).

<a id="fn-getrandomcommunitylist"></a>
### GetRandomCommunityList

`HousingLib.GetRandomCommunityList()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-getreservedcommunityplotindex"></a>
### GetReservedCommunityPlotIndex

`HousingLib.GetReservedCommunityPlotIndex()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-hascommunity"></a>
### HasCommunity

`HousingLib.HasCommunity()`

*Docs flags:* Undocumented

*Used by shipped addons:* 3 call sites in 1 addon: [Housing](../addons/Housing.md) (3).

<a id="fn-ismyresidenceoncommunity"></a>
### IsMyResidenceOnCommunity

`HousingLib.IsMyResidenceOnCommunity()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-isonmycommunity"></a>
### IsOnMyCommunity

`HousingLib.IsOnMyCommunity()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-removecommunityplotreservation"></a>
### RemoveCommunityPlotReservation

`HousingLib.RemoveCommunityPlotReservation()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 42 PlotReservationRemoval.

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-requestcommunityplacedresidenceslist"></a>
### RequestCommunityPlacedResidencesList

`HousingLib.RequestCommunityPlacedResidencesList()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientHousingRequestCommunityPlacedResidencesList` (0x52A).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-requestcommunityremoveresidence"></a>
### RequestCommunityRemoveResidence

`HousingLib.RequestCommunityRemoveResidence()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientHousingCommunityRemoval` (0x4EA).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-requestcommunityvisit"></a>
### RequestCommunityVisit

`HousingLib.RequestCommunityVisit()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientHousingVisit` (0x531).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-requestrandomcommunitylist"></a>
### RequestRandomCommunityList

`HousingLib.RequestRandomCommunityList()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientHousingRequestRandomCommunityList` (0x52C).

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-requestrandomcommunityvisit"></a>
### RequestRandomCommunityVisit

`HousingLib.RequestRandomCommunityVisit()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientHousingVisit` (0x531); fires [HousingResult](../events/H.md#ev-housingresult).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-requestvisitcommunitybyname"></a>
### RequestVisitCommunityByName

`HousingLib.RequestVisitCommunityByName()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientHousingVisit` (0x531); fires [HousingResult](../events/H.md#ev-housingresult).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="fn-reservecommunityplot"></a>
### ReserveCommunityPlot

`HousingLib.ReserveCommunityPlot()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 41 PlotReservation.

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-setcommunityprivacylevel"></a>
### SetCommunityPrivacyLevel

`HousingLib.SetCommunityPrivacyLevel()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientHousingCommunityPrivacyLevel` (0x538).

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for HousingLib or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`CanCrateAllDecor`](#fn-cancratealldecor), [`CanRenameCommunity`](#fn-canrenamecommunity), [`CanReserveCommunityPlot`](#fn-canreservecommunityplot), [`CanRevokeCommunityPlotReservations`](#fn-canrevokecommunityplotreservations), [`CanSetCommunityPrivacyLevel`](#fn-cansetcommunityprivacylevel), [`GetCommunityPrivacyLevel`](#fn-getcommunityprivacylevel), [`GetCommunityRenameCosts`](#fn-getcommunityrenamecosts), [`GetDecorColorInfo`](#fn-getdecorcolorinfo), [`GetDecorColorOptions`](#fn-getdecorcoloroptions), [`GetDecorColorPrice`](#fn-getdecorcolorprice), [`GetRandomCommunityList`](#fn-getrandomcommunitylist), [`GetReservedCommunityPlotIndex`](#fn-getreservedcommunityplotindex), [`HasCommunity`](#fn-hascommunity), [`IsMyResidenceOnCommunity`](#fn-ismyresidenceoncommunity), [`IsOnMyCommunity`](#fn-isonmycommunity), [`RemoveCommunityPlotReservation`](#fn-removecommunityplotreservation), [`RequestCommunityPlacedResidencesList`](#fn-requestcommunityplacedresidenceslist), [`RequestCommunityRemoveResidence`](#fn-requestcommunityremoveresidence), [`RequestCommunityVisit`](#fn-requestcommunityvisit), [`RequestRandomCommunityList`](#fn-requestrandomcommunitylist), [`RequestRandomCommunityVisit`](#fn-requestrandomcommunityvisit), [`RequestVisitCommunityByName`](#fn-requestvisitcommunitybyname), [`ReserveCommunityPlot`](#fn-reservecommunityplot), [`SetCommunityPrivacyLevel`](#fn-setcommunityprivacylevel)

## Enumerations

- **HousingLib.CodeEnumDecorHookType**: `Roof`, `Entryway`, `Door`, `Wallpaper`, `FreePlace`, `DefaultHook`, `Crate`, `Landscape`, `WarplotFreePlace`, `Mannequin`
- **HousingLib.HousingUpkeepType**: `Permanent`, `Timed`, `Charged`, `TimedCharged`, `Decay`, `StructurePoints`
- **HousingLib.NeighborPermissionLevel**: `Normal`, `Roommate`, `Account`
- **HousingLib.ResidencePrivileges**: `None`, `Owner`, `Roommate`
- **HousingLib.ResidencePrivacyLevel**: `Public`, `NeighborsOnly`, `RoommatesOnly`, `Private`
- **HousingLib.DecorCategoryLimit**: `Mannequin`, `Light`, `Special`
- **HousingLib.ResidenceCustomizationMode**: `Advanced`, `Simple`
- **HousingLib.HousingPlugFacing**: `North`, `South`, `East`, `West`, `Default`
- **HousingLib.RemodelOptionTypeInterior**: `Wallpaper`, `Floor`, `Ceiling`, `Trim`, `Lighting`, `Music`
- **HousingLib.RemodelOptionTypeExterior**: `Roof`, `Wallpaper`, `Entry`, `Door`, `Sky`, `Music`, `Ground`
- **HousingLib.DecorControlMode**: `Local`, `Global`
- **HousingLib.RemodelOptionTypeCommunity**: `Sky`, `Music`, `Ground`

## Constants

`PropertyRenameCost`, `HousingResult_Success`, `HousingResult_Failed`, `HousingResult_Neighbor_Success`, `HousingResult_Neighbor_RequestTimedOut`, `HousingResult_Neighbor_RequestDeclined`, `HousingResult_Neighbor_PlayerNotFound`, `HousingResult_Neighbor_PlayerNotOnline`, `HousingResult_Neighbor_PlayerNotAHomeowner`, `HousingResult_Neighbor_PlayerDoesntExist`, `HousingResult_Neighbor_InvalidNeighbor`, `HousingResult_Neighbor_AlreadyNeighbors`, `HousingResult_Neighbor_NoPendingInvite`, `HousingResult_Neighbor_PlayerWrongFaction`, `HousingResult_Neighbor_Full`, `HousingResult_Neighbor_PlayerIsIgnored`, `HousingResult_Neighbor_IgnoredByPlayer`, `HousingResult_Neighbor_MissingEntitlement`, `HousingResult_Visit_Private`, `HousingResult_Visit_Ignored`, `HousingResult_InvalidPermissions`, `HousingResult_Visit_InvalidWorld`, `HousingResult_Neighbor_RequestAccepted`, `HousingResult_Guild_TransactionFailed`, `HousingResult_Guild_NotMember`, `HousingResult_Neighbor_InvitePending`, `HousingResult_Visit_Failed`, `HousingResult_Decor_InvalidPosition`, `HousingResult_Decor_CannotAfford`, `HousingResult_Decor_ExceedsDecorLimit`, `HousingResult_Decor_CouldNotValidate`, `HousingResult_Decor_PrereqNotMet`, `HousingResult_Decor_CannotCreateDecor`, `HousingResult_Decor_CannotModifyDecor`, `HousingResult_Decor_CannotDeleteDecor`, `HousingResult_Decor_InvalidDecor`, `HousingResult_Decor_MustBeUnique`, `HousingResult_Decor_CannotOwnMore`, `HousingResult_Plug_PrereqNotMet`, `HousingResult_Plug_InvalidPlug`, `HousingResult_Plug_CannotAfford`, `HousingResult_Plug_ModifyFailed`, `HousingResult_Plug_MustBeUnique`, `HousingResult_Plug_NotActive`, `HousingResult_Plug_CannotRotate`, `HousingResult_InvalidResidence`, `HousingResult_InvalidNeighborhood`, `HousingResult_InvalidResidenceName`, `HousingResult_MustHaveResidenceName`, `HousingResult_Neighbor_PrivilegeRestricted`
