# Residence

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 4 | 43 | 0 | 0 | 102 | 2 |

## Functions

[is](#fn-is) · [CanDeleteDecor](#fn-candeletedecor) · [CanDonateDecorToCommunity](#fn-candonatedecortocommunity) · [DonateDecorToCommunityFromCrate](#fn-donatedecortocommunityfromcrate)

## Methods

[GetPropertyName](#m-getpropertyname) · [GetPropertyOwnerName](#m-getpropertyownername) · [RenameProperty](#m-renameproperty) · [GetPlotCount](#m-getplotcount) · [IsWarplotResidence](#m-iswarplotresidence) · [IsCommunityResidence](#m-iscommunityresidence) · [GetResidencePrivileges](#m-getresidenceprivileges) · [GetBakedDecorDetails](#m-getbakeddecordetails) · [GetDecorDetailsBySector](#m-getdecordetailsbysector) · [GetNumPlacedDecorInterior](#m-getnumplaceddecorinterior) · [GetNumPlacedDecorExterior](#m-getnumplaceddecorexterior) · [GetCurrentMaxPlacedDecorInterior](#m-getcurrentmaxplaceddecorinterior) · [GetCurrentMaxPlacedDecorExterior](#m-getcurrentmaxplaceddecorexterior) · [GetMaxPlacedDecorInterior](#m-getmaxplaceddecorinterior) · [GetMaxPlacedDecorExterior](#m-getmaxplaceddecorexterior) · [GetNumOwnedDecor](#m-getnumowneddecor) · [GetMaxOwnedDecor](#m-getmaxowneddecor) · [GetNumCratedDecor](#m-getnumcrateddecor) · [GetNumPlacedDecorFromCategory](#m-getnumplaceddecorfromcategory) · [GetMaxPlacedDecorFromCategory](#m-getmaxplaceddecorfromcategory) · [GetDecorById](#m-getdecorbyid) · [GetDecorByHandle](#m-getdecorbyhandle) · [GetSelectedDecor](#m-getselecteddecor) · [GetDecorCrateList](#m-getdecorcratelist) · [GetPlacedDecorList](#m-getplaceddecorlist) · [PreviewResidenceBakedDecor](#m-previewresidencebakeddecor) · [PreviewResidenceSectorDecor](#m-previewresidencesectordecor) · [ModifyResidenceDecor](#m-modifyresidencedecor) · [PurchaseInteriorWallpaper](#m-purchaseinteriorwallpaper) · [RemoveInteriorWallpaper](#m-removeinteriorwallpaper) · [DestroyDecorFromCrate](#m-destroydecorfromcrate) · [GetCustomizationMode](#m-getcustomizationmode) · [SetCustomizationMode](#m-setcustomizationmode) · [GetResidencePrivacyLevel](#m-getresidenceprivacylevel) · [SetResidencePrivacyLevel](#m-setresidenceprivacylevel) · [SetNeighborHarvestSplit](#m-setneighborharvestsplit) · [GetNeighborHarvestSplit](#m-getneighborharvestsplit) · [SetNeighborGardenSplit](#m-setneighborgardensplit) · [GetNeighborGardenSplit](#m-getneighborgardensplit) · [IsGroundClutterHidden](#m-isgroundclutterhidden) · [SetGroundClutterHidden](#m-setgroundclutterhidden) · [AreSkyplotsHidden](#m-areskyplotshidden) · [SetSkyplotsHidden](#m-setskyplotshidden)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with Residence by name or because one of its functions fires them in the client binary.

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

## Function reference

<a id="fn-is"></a>
### is

`Residence.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-candeletedecor"></a>
### CanDeleteDecor

`Residence.CanDeleteDecor()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-candonatedecortocommunity"></a>
### CanDonateDecorToCommunity

`Residence.CanDonateDecorToCommunity()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-donatedecortocommunityfromcrate"></a>
### DonateDecorToCommunityFromCrate

`Residence.DonateDecorToCommunityFromCrate()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getpropertyname"></a>
### GetPropertyName

`Residence:GetPropertyName()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 1 addon: [Housing](../addons/Housing.md) (6).

<a id="m-getpropertyownername"></a>
### GetPropertyOwnerName

`Residence:GetPropertyOwnerName()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientPlayerInfoRequest` (0x597) (2 calls deep).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-renameproperty"></a>
### RenameProperty

`Residence:RenameProperty()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingRenameProperty` (0x529).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-getplotcount"></a>
### GetPlotCount

`Residence:GetPlotCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* 8 call sites in 1 addon: [Housing](../addons/Housing.md) (8).

<a id="m-iswarplotresidence"></a>
### IsWarplotResidence

`Residence:IsWarplotResidence()`

*Docs flags:* Incomplete

*Used by shipped addons:* 17 call sites in 2 addons: [Housing](../addons/Housing.md) (16), [HousingAlerts](../addons/HousingAlerts.md) (1).

<a id="m-iscommunityresidence"></a>
### IsCommunityResidence

`Residence:IsCommunityResidence()`

*Docs flags:* Incomplete

*Used by shipped addons:* 12 call sites in 1 addon: [Housing](../addons/Housing.md) (12).

<a id="m-getresidenceprivileges"></a>
### GetResidencePrivileges

`Residence:GetResidencePrivileges()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbakeddecordetails"></a>
### GetBakedDecorDetails

`Residence:GetBakedDecorDetails()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Housing](../addons/Housing.md) (3).

<a id="m-getdecordetailsbysector"></a>
### GetDecorDetailsBySector

`Residence:GetDecorDetailsBySector()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-getnumplaceddecorinterior"></a>
### GetNumPlacedDecorInterior

`Residence:GetNumPlacedDecorInterior()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Housing](../addons/Housing.md) (3).

<a id="m-getnumplaceddecorexterior"></a>
### GetNumPlacedDecorExterior

`Residence:GetNumPlacedDecorExterior()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Housing](../addons/Housing.md) (3).

<a id="m-getcurrentmaxplaceddecorinterior"></a>
### GetCurrentMaxPlacedDecorInterior

`Residence:GetCurrentMaxPlacedDecorInterior()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [Housing](../addons/Housing.md) (4).

<a id="m-getcurrentmaxplaceddecorexterior"></a>
### GetCurrentMaxPlacedDecorExterior

`Residence:GetCurrentMaxPlacedDecorExterior()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [Housing](../addons/Housing.md) (4).

<a id="m-getmaxplaceddecorinterior"></a>
### GetMaxPlacedDecorInterior

`Residence:GetMaxPlacedDecorInterior()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-getmaxplaceddecorexterior"></a>
### GetMaxPlacedDecorExterior

`Residence:GetMaxPlacedDecorExterior()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-getnumowneddecor"></a>
### GetNumOwnedDecor

`Residence:GetNumOwnedDecor()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-getmaxowneddecor"></a>
### GetMaxOwnedDecor

`Residence:GetMaxOwnedDecor()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-getnumcrateddecor"></a>
### GetNumCratedDecor

`Residence:GetNumCratedDecor()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getnumplaceddecorfromcategory"></a>
### GetNumPlacedDecorFromCategory

`Residence:GetNumPlacedDecorFromCategory()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Housing](../addons/Housing.md) (3).

<a id="m-getmaxplaceddecorfromcategory"></a>
### GetMaxPlacedDecorFromCategory

`Residence:GetMaxPlacedDecorFromCategory()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Housing](../addons/Housing.md) (3).

<a id="m-getdecorbyid"></a>
### GetDecorById

`Residence:GetDecorById()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdecorbyhandle"></a>
### GetDecorByHandle

`Residence:GetDecorByHandle()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getselecteddecor"></a>
### GetSelectedDecor

`Residence:GetSelectedDecor()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdecorcratelist"></a>
### GetDecorCrateList

`Residence:GetDecorCrateList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-getplaceddecorlist"></a>
### GetPlacedDecorList

`Residence:GetPlacedDecorList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-previewresidencebakeddecor"></a>
### PreviewResidenceBakedDecor

`Residence:PreviewResidenceBakedDecor()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [Housing](../addons/Housing.md) (4).

<a id="m-previewresidencesectordecor"></a>
### PreviewResidenceSectorDecor

`Residence:PreviewResidenceSectorDecor()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="m-modifyresidencedecor"></a>
### ModifyResidenceDecor

`Residence:ModifyResidenceDecor()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="m-purchaseinteriorwallpaper"></a>
### PurchaseInteriorWallpaper

`Residence:PurchaseInteriorWallpaper()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingChangeInteriorWallpaper` (0x50D).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-removeinteriorwallpaper"></a>
### RemoveInteriorWallpaper

`Residence:RemoveInteriorWallpaper()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingChangeInteriorWallpaper` (0x50D).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-destroydecorfromcrate"></a>
### DestroyDecorFromCrate

`Residence:DestroyDecorFromCrate()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-getcustomizationmode"></a>
### GetCustomizationMode

`Residence:GetCustomizationMode()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Housing](../addons/Housing.md) (3).

<a id="m-setcustomizationmode"></a>
### SetCustomizationMode

`Residence:SetCustomizationMode()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="m-getresidenceprivacylevel"></a>
### GetResidencePrivacyLevel

`Residence:GetResidencePrivacyLevel()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-setresidenceprivacylevel"></a>
### SetResidencePrivacyLevel

`Residence:SetResidencePrivacyLevel()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingResidencePrivacyLevel` (0x0C9).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-setneighborharvestsplit"></a>
### SetNeighborHarvestSplit

`Residence:SetNeighborHarvestSplit()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-getneighborharvestsplit"></a>
### GetNeighborHarvestSplit

`Residence:GetNeighborHarvestSplit()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-setneighborgardensplit"></a>
### SetNeighborGardenSplit

`Residence:SetNeighborGardenSplit()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-getneighborgardensplit"></a>
### GetNeighborGardenSplit

`Residence:GetNeighborGardenSplit()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-isgroundclutterhidden"></a>
### IsGroundClutterHidden

`Residence:IsGroundClutterHidden()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="m-setgroundclutterhidden"></a>
### SetGroundClutterHidden

`Residence:SetGroundClutterHidden()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingFlagsUpdate` (0x50E).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-areskyplotshidden"></a>
### AreSkyplotsHidden

`Residence:AreSkyplotsHidden()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="m-setskyplotshidden"></a>
### SetSkyplotsHidden

`Residence:SetSkyplotsHidden()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingFlagsUpdate` (0x50E).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for Residence or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`CanDeleteDecor`](#fn-candeletedecor), [`CanDonateDecorToCommunity`](#fn-candonatedecortocommunity), [`DonateDecorToCommunityFromCrate`](#fn-donatedecortocommunityfromcrate)
