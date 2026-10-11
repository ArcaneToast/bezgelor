# Decor

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 6 | 31 | 0 | 0 | 72 | 1 |

## Functions

[is](#fn-is) · [GetAttachedUnit](#fn-getattachedunit) · [GetDecorColor](#fn-getdecorcolor) · [GetSavedDecorColor](#fn-getsaveddecorcolor) · [RevertDecorColor](#fn-revertdecorcolor) · [SetColor](#fn-setcolor)

## Methods

[GetName](#m-getname) · [GetId](#m-getid) · [GetHandle](#m-gethandle) · [GetDecorInfoId](#m-getdecorinfoid) · [GetDecorType](#m-getdecortype) · [GetHookType](#m-gethooktype) · [GetBuffSpell](#m-getbuffspell) · [GetDecorIconInfo](#m-getdecoriconinfo) · [IsPreview](#m-ispreview) · [IsChair](#m-ischair) · [IsUsable](#m-isusable) · [Select](#m-select) · [Deselect](#m-deselect) · [Crate](#m-crate) · [DestroyDecor](#m-destroydecor) · [Place](#m-place) · [CancelTransform](#m-canceltransform) · [SetPosition](#m-setposition) · [SetRotation](#m-setrotation) · [SetScale](#m-setscale) · [Translate](#m-translate) · [Rotate](#m-rotate) · [ResetOrientation](#m-resetorientation) · [ValidatePlacement](#m-validateplacement) · [Link](#m-link) · [Unlink](#m-unlink) · [UnlinkAllChildren](#m-unlinkallchildren) · [IsParent](#m-isparent) · [IsChild](#m-ischild) · [GetChildren](#m-getchildren) · [GetParent](#m-getparent)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with Decor by name or because one of its functions fires them in the client binary.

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
| [GenericError](../events/G.md#ev-genericerror) | Fires whenever the player causes a generic error that is flashed on the screen. | traced (direct) | ServerGenericError, Msg_0x110, ServerHousingResult … |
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

`Decor.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getattachedunit"></a>
### GetAttachedUnit

`Decor.GetAttachedUnit()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getdecorcolor"></a>
### GetDecorColor

`Decor.GetDecorColor()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getsaveddecorcolor"></a>
### GetSavedDecorColor

`Decor.GetSavedDecorColor()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-revertdecorcolor"></a>
### RevertDecorColor

`Decor.RevertDecorColor()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setcolor"></a>
### SetColor

`Decor.SetColor()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getname"></a>
### GetName

`Decor:GetName()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getid"></a>
### GetId

`Decor:GetId()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gethandle"></a>
### GetHandle

`Decor:GetHandle()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdecorinfoid"></a>
### GetDecorInfoId

`Decor:GetDecorInfoId()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="m-getdecortype"></a>
### GetDecorType

`Decor:GetDecorType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gethooktype"></a>
### GetHookType

`Decor:GetHookType()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-getbuffspell"></a>
### GetBuffSpell

`Decor:GetBuffSpell()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [Housing](../addons/Housing.md) (4).

<a id="m-getdecoriconinfo"></a>
### GetDecorIconInfo

`Decor:GetDecorIconInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 1 addon: [Housing](../addons/Housing.md) (5).

<a id="m-ispreview"></a>
### IsPreview

`Decor:IsPreview()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [Housing](../addons/Housing.md) (4).

<a id="m-ischair"></a>
### IsChair

`Decor:IsChair()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-isusable"></a>
### IsUsable

`Decor:IsUsable()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-select"></a>
### Select

`Decor:Select()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-deselect"></a>
### Deselect

`Decor:Deselect()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-crate"></a>
### Crate

`Decor:Crate()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingDecorUpdate` (0x50B).

*Used by shipped addons:* 3 call sites in 1 addon: [Housing](../addons/Housing.md) (3).

<a id="m-destroydecor"></a>
### DestroyDecor

`Decor:DestroyDecor()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingDecorUpdate` (0x50B).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-place"></a>
### Place

`Decor:Place()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingDecorUpdate` (0x50B); fires [GenericError](../events/G.md#ev-genericerror), [HousingMyResidenceDecorChanged](../events/H.md#ev-housingmyresidencedecorchanged).

*Used by shipped addons:* 7 call sites in 1 addon: [Housing](../addons/Housing.md) (7).

<a id="m-canceltransform"></a>
### CancelTransform

`Decor:CancelTransform()`

*Docs flags:* Incomplete

*Used by shipped addons:* 11 call sites in 1 addon: [Housing](../addons/Housing.md) (11).

<a id="m-setposition"></a>
### SetPosition

`Decor:SetPosition()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setrotation"></a>
### SetRotation

`Decor:SetRotation()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setscale"></a>
### SetScale

`Decor:SetScale()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-translate"></a>
### Translate

`Decor:Translate()`

*Docs flags:* Incomplete

*Used by shipped addons:* 12 call sites in 1 addon: [Housing](../addons/Housing.md) (12).

<a id="m-rotate"></a>
### Rotate

`Decor:Rotate()`

*Docs flags:* Incomplete

*Used by shipped addons:* 12 call sites in 1 addon: [Housing](../addons/Housing.md) (12).

<a id="m-resetorientation"></a>
### ResetOrientation

`Decor:ResetOrientation()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-validateplacement"></a>
### ValidatePlacement

`Decor:ValidatePlacement()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="m-link"></a>
### Link

`Decor:Link()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientHousingDecorUpdate` (0x50B).

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-unlink"></a>
### Unlink

`Decor:Unlink()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-unlinkallchildren"></a>
### UnlinkAllChildren

`Decor:UnlinkAllChildren()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-isparent"></a>
### IsParent

`Decor:IsParent()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-ischild"></a>
### IsChild

`Decor:IsChild()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Housing](../addons/Housing.md) (1).

<a id="m-getchildren"></a>
### GetChildren

`Decor:GetChildren()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getparent"></a>
### GetParent

`Decor:GetParent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for Decor or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetAttachedUnit`](#fn-getattachedunit), [`GetDecorColor`](#fn-getdecorcolor), [`GetSavedDecorColor`](#fn-getsaveddecorcolor), [`RevertDecorColor`](#fn-revertdecorcolor), [`SetColor`](#fn-setcolor)
