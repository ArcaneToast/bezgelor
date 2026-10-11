# HousingPlot

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 1 | 22 | 0 | 0 | 51 | 1 |

## Functions

[is](#fn-is)

## Methods

[GetPlugName](#m-getplugname) · [GetPlugTooltip](#m-getplugtooltip) · [GetIndex](#m-getindex) · [GetPlugItemId](#m-getplugitemid) · [GetPlotType](#m-getplottype) · [GetPlugFacing](#m-getplugfacing) · [IsBuilding](#m-isbuilding) · [IsActive](#m-isactive) · [HasUpgrade](#m-hasupgrade) · [NeedsRepair](#m-needsrepair) · [CanBeRotated](#m-canberotated) · [GetBuildTimeRemaining](#m-getbuildtimeremaining) · [GetChargesRemaining](#m-getchargesremaining) · [GetTimeRemaining](#m-gettimeremaining) · [GetUpkeepType](#m-getupkeeptype) · [GetWarplotPlugInfo](#m-getwarplotpluginfo) · [GetRepairCosts](#m-getrepaircosts) · [GetPlugItemUpgrade](#m-getplugitemupgrade) · [RemovePlug](#m-removeplug) · [PlacePlug](#m-placeplug) · [RepairPlug](#m-repairplug) · [SetPlugRotation](#m-setplugrotation)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with HousingPlot by name or because one of its functions fires them in the client binary.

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

`HousingPlot.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getplugname"></a>
### GetPlugName

`HousingPlot:GetPlugName()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="m-getplugtooltip"></a>
### GetPlugTooltip

`HousingPlot:GetPlugTooltip()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-getindex"></a>
### GetIndex

`HousingPlot:GetIndex()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getplugitemid"></a>
### GetPlugItemId

`HousingPlot:GetPlugItemId()`

*Docs flags:* Incomplete

*Used by shipped addons:* 21 call sites in 1 addon: [Housing](../addons/Housing.md) (21).

<a id="m-getplottype"></a>
### GetPlotType

`HousingPlot:GetPlotType()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="m-getplugfacing"></a>
### GetPlugFacing

`HousingPlot:GetPlugFacing()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="m-isbuilding"></a>
### IsBuilding

`HousingPlot:IsBuilding()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Housing](../addons/Housing.md) (3).

<a id="m-isactive"></a>
### IsActive

`HousingPlot:IsActive()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-hasupgrade"></a>
### HasUpgrade

`HousingPlot:HasUpgrade()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-needsrepair"></a>
### NeedsRepair

`HousingPlot:NeedsRepair()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="m-canberotated"></a>
### CanBeRotated

`HousingPlot:CanBeRotated()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="m-getbuildtimeremaining"></a>
### GetBuildTimeRemaining

`HousingPlot:GetBuildTimeRemaining()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-getchargesremaining"></a>
### GetChargesRemaining

`HousingPlot:GetChargesRemaining()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-gettimeremaining"></a>
### GetTimeRemaining

`HousingPlot:GetTimeRemaining()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-getupkeeptype"></a>
### GetUpkeepType

`HousingPlot:GetUpkeepType()`

*Docs flags:* Incomplete

*Used by shipped addons:* 7 call sites in 1 addon: [Housing](../addons/Housing.md) (7).

<a id="m-getwarplotpluginfo"></a>
### GetWarplotPlugInfo

`HousingPlot:GetWarplotPlugInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getrepaircosts"></a>
### GetRepairCosts

`HousingPlot:GetRepairCosts()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-getplugitemupgrade"></a>
### GetPlugItemUpgrade

`HousingPlot:GetPlugItemUpgrade()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-removeplug"></a>
### RemovePlug

`HousingPlot:RemovePlug()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingPlugUpdate` (0x510); fires [HousingTheseResourcesRequired](../events/H.md#ev-housingtheseresourcesrequired).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-placeplug"></a>
### PlacePlug

`HousingPlot:PlacePlug()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingPlugUpdate` (0x510); fires [HousingBuildStarted](../events/H.md#ev-housingbuildstarted).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-repairplug"></a>
### RepairPlug

`HousingPlot:RepairPlug()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingPlugUpdate` (0x510).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-setplugrotation"></a>
### SetPlugRotation

`HousingPlot:SetPlugRotation()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingPlugUpdate` (0x510); fires [HousingBuildStarted](../events/H.md#ev-housingbuildstarted).

*Used by shipped addons:* not called by any shipped addon.
