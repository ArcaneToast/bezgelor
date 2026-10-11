# NeighborList

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

The Neighbors tab of the Social panel: lists neighbors and roommates; handles adding by name, permission changes, visiting, and accepting or declining neighbor invites.

*Files:* `NeighborsList.lua`, `NeighborsList.xml`, `toc.xml` · 633 lines of Lua

## Server-driven state it needs

- HousingLib.GetNeighborList() entries: nId, strCharacterName, ePermissionNeighbor (HousingLib.NeighborPermissionLevel.Normal/Roommate/Account), nLevel, nClassId, nPathId, fLastOnline (0 = online, otherwise days), and a zone string shown when online
- ServerHousingNeighbourUpdate -> HousingNeighborUpdate / HousingNeighborsLoaded (traced); both refresh the list
- ServerHousingResult -> HousingNeighborInviteAccepted / HousingNeighborInviteDeclined (traced)
- ServerHousingNeighbourInviteReceived -> HousingNeighborInviteRecieved(strInviterName) (traced)
- HousingPrivacyUpdated(bIsPrivate) comes from ServerHousingBasics (traced)

## Notable logic

- The window is created by GenericEvent_InitializeNeighbors from SocialPanel. SocialPanel only enables the Neighbors tab when HousingLib.IsResidenceOwner() is true.
- When shown, it registers a HousingResultInterceptRequest for all Neighbor_* and Visit_* results (Visit_Private, Visit_Ignored, Visit_InvalidWorld, Visit_Failed). Intercepted messages are shown in the window and also posted to the system channel.
- Add: NeighborInviteByName(strName) (opcode 0x512, traced). The UI immediately posts 'added to neighbors' locally without waiting for the server.
- Permission toggle: NeighborSetPermission(nId, Roommate or Normal) (traced). Account-level neighbors cannot be modified.
- Visit: VisitNeighborResidence(nId). It is enabled only while HousingLib.IsHousingWorld() is true.
- An invite popup can arrive at any time (registered at load): accepting calls NeighborInviteAccept() and declining calls NeighborInviteDecline() (both opcode 0x513, traced). Neither takes arguments, so the server must track the single pending invite.
- Removing a neighbor is done from ContextMenuPlayer with HousingLib.NeighborEvict(tNeighbor.nId) (ClientHousingNeighbourEvict, traced).

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [GenericEvent_DestroyNeighbors](../events/G.md#ev-genericevent-destroyneighbors) | addon (Lua generic event) |  |
| [GenericEvent_InitializeNeighbors](../events/G.md#ev-genericevent-initializeneighbors) | addon (Lua generic event) |  |
| [HousingNeighborInviteAccepted](../events/H.md#ev-housingneighborinviteaccepted) | traced (direct) | ServerHousingResult |
| [HousingNeighborInviteDeclined](../events/H.md#ev-housingneighborinvitedeclined) | traced (direct) | ServerHousingResult |
| [HousingNeighborInviteRecieved](../events/H.md#ev-housingneighborinviterecieved) | traced (direct) | ServerHousingNeighbourInviteReceived |
| [HousingNeighborUpdate](../events/H.md#ev-housingneighborupdate) | traced (direct) | ServerHousingNeighbourUpdate |
| [HousingNeighborsLoaded](../events/H.md#ev-housingneighborsloaded) | traced (direct) | ServerHousingNeighbours, ServerHousingNeighbourUpdate |
| [HousingPrivacyUpdated](../events/H.md#ev-housingprivacyupdated) | traced (direct) | ServerHousingBasics |
| [HousingResultInterceptResponse](../events/H.md#ev-housingresultinterceptresponse) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_NewContextMenuPlayer](../events/G.md#ev-genericevent-newcontextmenuplayer), [GenericEvent_ReportPlayerNeighborInvite](../events/G.md#ev-genericevent-reportplayerneighborinvite), [GenericEvent_SystemChannelMessage](../events/G.md#ev-genericevent-systemchannelmessage), [HousingResultInterceptRequest](../events/H.md#ev-housingresultinterceptrequest)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 35 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 10 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 2 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 3 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 3 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 5 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PostOnChannel](../libraries/ChatSystemLib.md#fn-postonchannel) | 3 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 6 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 6 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetNeighborList](../libraries/HousingLib.md#fn-getneighborlist) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [IsHousingWorld](../libraries/HousingLib.md#fn-ishousingworld) | 3 |  |
| [HousingLib](../libraries/HousingLib.md) | [NeighborInviteAccept](../libraries/HousingLib.md#fn-neighborinviteaccept) | 1 | Msg_0x513 |
| [HousingLib](../libraries/HousingLib.md) | [NeighborInviteByName](../libraries/HousingLib.md#fn-neighborinvitebyname) | 1 | Msg_0x512 |
| [HousingLib](../libraries/HousingLib.md) | [NeighborInviteDecline](../libraries/HousingLib.md#fn-neighborinvitedecline) | 1 | Msg_0x513 |
| [HousingLib](../libraries/HousingLib.md) | [NeighborSetPermission](../libraries/HousingLib.md#fn-neighborsetpermission) | 2 | ClientHousingNeighbourSetPermission |
| [HousingLib](../libraries/HousingLib.md) | [VisitNeighborResidence](../libraries/HousingLib.md#fn-visitneighborresidence) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 6 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 5 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 49 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 4 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 8 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 5 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 5 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 4 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 8 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 6 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 12 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 3 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 4 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 10 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 1 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (12), `ButtonCheck` (10), `ButtonUncheck` (8), `WindowClosed` (2), `EditBoxReturn` (1)
