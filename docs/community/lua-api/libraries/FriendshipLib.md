# FriendshipLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object

A library that contains functions for interacting with the game's Friend and Account Friend systems.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 41 | 0 | 0 | 0 | 118 | 11 |

## Functions

[RespondToInvite](#fn-respondtoinvite) · [AddByName](#fn-addbyname) · [AddByUnit](#fn-addbyunit) · [AddByGroupIndex](#fn-addbygroupindex) · [AddBySuggested](#fn-addbysuggested) · [GetInviteList](#fn-getinvitelist) · [GetInviteById](#fn-getinvitebyid) · [InviteMarkSeen](#fn-invitemarkseen) · [Remove](#fn-remove) · [SetNote](#fn-setnote) · [SetType](#fn-settype) · [GetById](#fn-getbyid) · [GetList](#fn-getlist) · [IsLoaded](#fn-isloaded) · [IsLocked](#fn-islocked) · [SetLock](#fn-setlock) · [GetLocations](#fn-getlocations) · [SetAutoResponseMessages](#fn-setautoresponsemessages) · [SetAwayFromKeyboardMessage](#fn-setawayfromkeyboardmessage) · [SetDoNotDisturbMessage](#fn-setdonotdisturbmessage) · [GetPersonalStatus](#fn-getpersonalstatus) · [SetPersonalPresenceState](#fn-setpersonalpresencestate) · [SetPersonalIgnoreStrangersState](#fn-setpersonalignorestrangersstate) · [GetAccountInviteList](#fn-getaccountinvitelist) · [GetAccountList](#fn-getaccountlist) · [AccountAddByEmail](#fn-accountaddbyemail) · [AccountAddByUpgrade](#fn-accountaddbyupgrade) · [AccountInviteMarkSeen](#fn-accountinvitemarkseen) · [AccountInviteRespond](#fn-accountinviterespond) · [AccountRemove](#fn-accountremove) · [GetAccountById](#fn-getaccountbyid) · [GetAccountInviteById](#fn-getaccountinvitebyid) · [SetPublicNote](#fn-setpublicnote) · [SetPublicDisplayName](#fn-setpublicdisplayname) · [SetFriendPrivateData](#fn-setfriendprivatedata) · [GetUnitById](#fn-getunitbyid) · [GetSuggestedList](#fn-getsuggestedlist) · [GetSuggestedById](#fn-getsuggestedbyid) · [VisitResidence](#fn-visitresidence) · [NeighborInvite](#fn-neighborinvite) · [PrepareInfractionReportInvite](#fn-prepareinfractionreportinvite)

## Related global events

The client documents most events in a single global namespace. These are associated with FriendshipLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [EventGeneric_ConfirmRemoveAccountFriend](../events/E.md#ev-eventgeneric-confirmremoveaccountfriend) | *(not in the client docs)* | addon (Lua generic event) |  |
| [EventGeneric_FriendInviteSeen](../events/E.md#ev-eventgeneric-friendinviteseen) | *(not in the client docs)* | addon (Lua generic event) |  |
| [FriendshipAccountCharacterLevelUpdate](../events/F.md#ev-friendshipaccountcharacterlevelupdate) | Fires whenever an account friend's character gains a level. | traced (direct) | ServerFriendshipAccountCharacterLevelUpdate |
| [FriendshipAccountDataUpdate](../events/F.md#ev-friendshipaccountdataupdate) | Fires whenever an account friend's nickname, presence, public note, or online/offline status changes. | traced (direct) | ServerFriendshipAccountUpdate, ServerFriendshipAccountRemovedCharacter, ServerFriendshipAccountDisplayNameUpdate … |
| [FriendshipAccountFriendRemoved](../events/F.md#ev-friendshipaccountfriendremoved) | Fires whenever one person on either side of an account friendship removes the other as an account friend. | traced (direct) | ServerFriendshipAccountRemoved |
| [FriendshipAccountFriendsRecieved](../events/F.md#ev-friendshipaccountfriendsrecieved) | Fires whenever a player accepts an account friend invite that was sent to them, when another player accepts an account friend invite that t… | client-internal |  |
| [FriendshipAccountInviteRemoved](../events/F.md#ev-friendshipaccountinviteremoved) | Fires whenever the player declines an account friend invite from another player. | traced (direct) | ServerFriendshipAccountInviteRemove |
| [FriendshipAccountInvitesRecieved](../events/F.md#ev-friendshipaccountinvitesrecieved) | Fired whenever the player receives an account friend invite from another player or when the player logs in. | client-internal |  |
| [FriendshipAccountPersonalStatusUpdate](../events/F.md#ev-friendshipaccountpersonalstatusupdate) | Fires if an account friend logs on or off, updates their presence, or updates their public note. | traced (direct) | ServerFriendshipIgnoreStrangersState, ServerFriendshipAccountDisplayNameUpdate, ServerFriendshipAccountPersonalStatus … |
| [FriendshipAdd](../events/F.md#ev-friendshipadd) | Fires whenever a new friend is added to the friends list. | traced (direct) | ServerFriendshipAdd |
| [FriendshipInviteRemoved](../events/F.md#ev-friendshipinviteremoved) | Fires whenever a player declines a friend invite from another player. | traced (direct) | ServerFriendshipInviteRemove |
| [FriendshipInvitesRecieved](../events/F.md#ev-friendshipinvitesrecieved) | Fires whenever the player receives a new friend invite. | client-internal |  |
| [FriendshipLoaded](../events/F.md#ev-friendshiploaded) | Fires when the FriendshipLib has loaded. This only occurrs when a character is logged in, not when reloading the UI. | traced (direct) | ServerFriendshipList |
| [FriendshipLocation](../events/F.md#ev-friendshiplocation) | Fired in response to FriendshipLib.GetLocations(). Returns all the necessary data to see the name of the zone that the player is in. | inferred from naming | (inferred) ServerFriendshipLocationUpdate |
| [FriendshipPostRemove](../events/F.md#ev-friendshippostremove) |  | traced (direct) | ServerFriendshipRemove |
| [FriendshipRemove](../events/F.md#ev-friendshipremove) | Fired whenever a friend is removed from the player's friends list. | traced (direct) | ServerFriendshipRemove |
| [FriendshipRequest](../events/F.md#ev-friendshiprequest) |  | unknown |  |
| [FriendshipRequestWithdrawn](../events/F.md#ev-friendshiprequestwithdrawn) | *(not in the client docs)* | unknown |  |
| [FriendshipResult](../events/F.md#ev-friendshipresult) | Fires whenever an error is encountered when working with FriendsLib functionality. | traced (direct) | ServerFriendshipResult, ServerFriendshipAccountPresenceUpdate |
| [FriendshipSuggestedAdd](../events/F.md#ev-friendshipsuggestedadd) | Fired whenever a suggested player is added to the friends list. | client-internal |  |
| [FriendshipSuggestedRemove](../events/F.md#ev-friendshipsuggestedremove) | Fires whenever a player is removed from the Suggested Friends list. This includes when players on the Suggested list are removed due to goi… | traced (indirect) | ServerP2PTradeResult, ServerFriendshipAdd, ServerFriendshipTypeUpdate … |
| [FriendshipSuggestedUpdate](../events/F.md#ev-friendshipsuggestedupdate) | Fires whenever a suggested friend's information updates. This is usually due to level changes. | client-internal |  |
| [FriendshipUpdate](../events/F.md#ev-friendshipupdate) | Fired whenever a friend's character gets updated, such as when their level changes. | traced (direct) | ServerFriendshipLevelUpdate, ServerFriendshipTypeUpdate |
| [FriendshipUpdateOnline](../events/F.md#ev-friendshipupdateonline) | Fired whenever the player comes online or goes offline. | client-internal |  |
| [GenericEvent_DestroyFriends](../events/G.md#ev-genericevent-destroyfriends) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_InitializeFriends](../events/G.md#ev-genericevent-initializefriends) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_NewContextMenuFriend](../events/G.md#ev-genericevent-newcontextmenufriend) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_OpenFriendsPanel](../events/G.md#ev-genericevent-openfriendspanel) | *(not in the client docs)* | unknown |  |
| [GenericEvent_ReportPlayerFriendInvite](../events/G.md#ev-genericevent-reportplayerfriendinvite) | *(not in the client docs)* | addon (Lua generic event) |  |
| [InvokeFriendsList](../events/I.md#ev-invokefriendslist) |  | client-internal |  |

## Function reference

<a id="fn-respondtoinvite"></a>
### RespondToInvite

`FriendshipLib.RespondToInvite()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientFriendshipInviteResponse` (0x3BC); fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* 4 call sites in 1 addon: [FriendsList](../addons/FriendsList.md) (4).

<a id="fn-addbyname"></a>
### AddByName

`FriendshipLib.AddByName(eFriendshipType, strName, strRealmName, strNote)`

Changes the friendship type with the player with the specified name.

| Parameter | Type | Description |
|---|---|---|
| `eFriendshipType` | Integer | The friendship type that the player will change to. This value lines up with FriendshipLib.CharacterFriendshipType set of constants. |
| `strName` | String | The name of the player whose friendship type will be updated. |
| `strRealmName` | String | The name of the realm that the player is on. This is only necessary for players that are not on the same realm. |
| `strNote` | String | A note that will be sent to the specified player if the friendship type is either Friend or Account Friend. This note will be visible in the invite that the player receives. |

*Client binary trace:* sends `ClientFriendshipAddByName` (0x3B4); fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* 6 call sites in 4 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (3), [FriendsList](../addons/FriendsList.md) (1), [PublicEventStats](../addons/PublicEventStats.md) (1), `PlayerTicket/PlayerTicket.lua` (1).

<a id="fn-addbyunit"></a>
### AddByUnit

`FriendshipLib.AddByUnit()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientFriendshipAccountAddByIdentity` (0x3B3); fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-addbygroupindex"></a>
### AddByGroupIndex

`FriendshipLib.AddByGroupIndex(eType, nMemberIdx)`

Attempts to change the friendship status of a player in your current group.

| Parameter | Type | Description |
|---|---|---|
| `eType` | Integer | The friendship status that the player wants to add to the specified group member. This value lines up with the FriendshipLib.CharacterFriendshipType set of constants. |
| `nMemberIdx` | Integer | The index of the player within the group. |

*Client binary trace:* sends `ClientFriendshipAccountAddByIdentity` (0x3B3); fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-addbysuggested"></a>
### AddBySuggested

`FriendshipLib.AddBySuggested()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientFriendshipAccountAddByIdentity` (0x3B3); fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getinvitelist"></a>
### GetInviteList

`FriendshipLib.GetInviteList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [FriendsList](../addons/FriendsList.md) (1), [SocialPanel](../addons/SocialPanel.md) (1).

<a id="fn-getinvitebyid"></a>
### GetInviteById

`FriendshipLib.GetInviteById()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 1 addon: [FriendsList](../addons/FriendsList.md) (5).

<a id="fn-invitemarkseen"></a>
### InviteMarkSeen

`FriendshipLib.InviteMarkSeen()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [FriendsList](../addons/FriendsList.md) (2).

<a id="fn-remove"></a>
### Remove

`FriendshipLib.Remove()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientFriendshipRemoveByIdentity` (0x3C1); fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* 4 call sites in 2 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (3), [FriendsList](../addons/FriendsList.md) (1).

<a id="fn-setnote"></a>
### SetNote

`FriendshipLib.SetNote()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientFriendshipSetNoteByIdentity` (0x3C7); fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* 1 call site in 1 addon: [FriendsList](../addons/FriendsList.md) (1).

<a id="fn-settype"></a>
### SetType

`FriendshipLib.SetType()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientFriendshipAccountAddByIdentity` (0x3B3); fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getbyid"></a>
### GetById

`FriendshipLib.GetById()`

*Docs flags:* Incomplete

*Used by shipped addons:* 21 call sites in 3 addons: [FriendsList](../addons/FriendsList.md) (18), [SuggestedMenu](../addons/SuggestedMenu.md) (2), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="fn-getlist"></a>
### GetList

`FriendshipLib.GetList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 5 addons: [FriendsList](../addons/FriendsList.md) (1), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1), [SocialPanel](../addons/SocialPanel.md) (1), [SuggestedMenu](../addons/SuggestedMenu.md) (1).

<a id="fn-isloaded"></a>
### IsLoaded

`FriendshipLib.IsLoaded()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [FriendsList](../addons/FriendsList.md) (2), [SuggestedMenu](../addons/SuggestedMenu.md) (1).

<a id="fn-islocked"></a>
### IsLocked

`FriendshipLib.IsLocked()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [FriendsList](../addons/FriendsList.md) (1).

<a id="fn-setlock"></a>
### SetLock

`FriendshipLib.SetLock()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientFriendshipBlock` (0x0B8).

*Used by shipped addons:* 1 call site in 1 addon: [FriendsList](../addons/FriendsList.md) (1).

<a id="fn-getlocations"></a>
### GetLocations

`FriendshipLib.GetLocations()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [FriendsList](../addons/FriendsList.md) (1).

<a id="fn-setautoresponsemessages"></a>
### SetAutoResponseMessages

`FriendshipLib.SetAutoResponseMessages()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientFriendshipSetAutoResponseMessage` (0x3B7); fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setawayfromkeyboardmessage"></a>
### SetAwayFromKeyboardMessage

`FriendshipLib.SetAwayFromKeyboardMessage()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientFriendshipSetAutoResponseMessage` (0x3B7); fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setdonotdisturbmessage"></a>
### SetDoNotDisturbMessage

`FriendshipLib.SetDoNotDisturbMessage()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientFriendshipSetAutoResponseMessage` (0x3B7); fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getpersonalstatus"></a>
### GetPersonalStatus

`FriendshipLib.GetPersonalStatus()`

*Docs flags:* Incomplete

*Used by shipped addons:* 9 call sites in 1 addon: [FriendsList](../addons/FriendsList.md) (9).

<a id="fn-setpersonalpresencestate"></a>
### SetPersonalPresenceState

`FriendshipLib.SetPersonalPresenceState()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientFriendshipSetAutoResponseMessage` (0x3B7), `ClientFriendshipAccountPersonalPresenceChange` (0x3A7) (2 calls deep); fires [FriendshipAccountPersonalStatusUpdate](../events/F.md#ev-friendshipaccountpersonalstatusupdate), [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* 2 call sites in 1 addon: [FriendsList](../addons/FriendsList.md) (2).

<a id="fn-setpersonalignorestrangersstate"></a>
### SetPersonalIgnoreStrangersState

`FriendshipLib.SetPersonalIgnoreStrangersState()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientFriendshipIgnoreStrangersState` (0x39E); fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* 1 call site in 1 addon: [FriendsList](../addons/FriendsList.md) (1).

<a id="fn-getaccountinvitelist"></a>
### GetAccountInviteList

`FriendshipLib.GetAccountInviteList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [FriendsList](../addons/FriendsList.md) (1), [SocialPanel](../addons/SocialPanel.md) (1).

<a id="fn-getaccountlist"></a>
### GetAccountList

`FriendshipLib.GetAccountList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 5 addons: [FriendsList](../addons/FriendsList.md) (2), [ChatLog](../addons/ChatLog.md) (1), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1), [SocialPanel](../addons/SocialPanel.md) (1), [SuggestedMenu](../addons/SuggestedMenu.md) (1).

<a id="fn-accountaddbyemail"></a>
### AccountAddByEmail

`FriendshipLib.AccountAddByEmail(strAddress, strNote)`

Attempts to send an account friend invite to the account that is registered to the specified email address.

| Parameter | Type | Description |
|---|---|---|
| `strAddress` | String | The email address associated with the account that the player wants to send the invite to. |
| `strNote` | String | A note that will be sent to the player that receives the account friend invite. |

*Client binary trace:* sends `ClientFriendshipAccountAddByEmail` (0x397); fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* 1 call site in 1 addon: [FriendsList](../addons/FriendsList.md) (1).

<a id="fn-accountaddbyupgrade"></a>
### AccountAddByUpgrade

`FriendshipLib.AccountAddByUpgrade(idFriend, strNote)`

Attempts to send an invitation to upgrade a Friend to an Account Friend.

| Parameter | Type | Description |
|---|---|---|
| `idFriend` | Integer | The Friend id of the player that will receive the Account Friend Invite. |
| `strNote` | String | A note that the person who receives the Account Friend invite will see in the invite. |

*Client binary trace:* sends `ClientFriendshipAccountUpgradeFromFriend` (0x398); fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* 1 call site in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="fn-accountinvitemarkseen"></a>
### AccountInviteMarkSeen

`FriendshipLib.AccountInviteMarkSeen()`

Marks an account invite as "Seen" by the system.

*Remarks:* This flag has no set use, however the UI tends to use it to inform the player that they have pending invites.

*Client binary trace:* sends `ClientFriendshipAccountInviteMarkSeen` (0x3A2).

*Used by shipped addons:* 1 call site in 1 addon: [FriendsList](../addons/FriendsList.md) (1).

<a id="fn-accountinviterespond"></a>
### AccountInviteRespond

`FriendshipLib.AccountInviteRespond(idFriend, bAccepted)`

Sends a response to an Account Invite that the player has received.

| Parameter | Type | Description |
|---|---|---|
| `idFriend` | Integer | The id of the friend invite that the player is responding to. |
| `bAccepted` | Boolean | Whether the player accepted the invite or not. |

*Client binary trace:* sends `ClientFriendshipAccountInviteResponse` (0x3A1).

*Used by shipped addons:* 2 call sites in 1 addon: [FriendsList](../addons/FriendsList.md) (2).

<a id="fn-accountremove"></a>
### AccountRemove

`FriendshipLib.AccountRemove(idFriend)`

Removes the specified Account Friend from the player's friends' list

| Parameter | Type | Description |
|---|---|---|
| `idFriend` | Integer | The Friend id of the Account Friend that the player wants to remove. |

*Client binary trace:* sends `ClientFriendshipAccountRemove` (0x3AF).

*Used by shipped addons:* 2 call sites in 1 addon: [FriendsList](../addons/FriendsList.md) (2).

<a id="fn-getaccountbyid"></a>
### GetAccountById

`FriendshipLib.GetAccountById()`

*Docs flags:* Incomplete

*Used by shipped addons:* 17 call sites in 3 addons: [FriendsList](../addons/FriendsList.md) (15), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [SuggestedMenu](../addons/SuggestedMenu.md) (1).

<a id="fn-getaccountinvitebyid"></a>
### GetAccountInviteById

`FriendshipLib.GetAccountInviteById()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [FriendsList](../addons/FriendsList.md) (4).

<a id="fn-setpublicnote"></a>
### SetPublicNote

`FriendshipLib.SetPublicNote()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientFriendshipAccountSetPublicNote` (0x3AC); fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* 2 call sites in 1 addon: [FriendsList](../addons/FriendsList.md) (2).

<a id="fn-setpublicdisplayname"></a>
### SetPublicDisplayName

`FriendshipLib.SetPublicDisplayName()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientFriendshipAccountSetPublicDisplayName` (0x39B); fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* 1 call site in 1 addon: [FriendsList](../addons/FriendsList.md) (1).

<a id="fn-setfriendprivatedata"></a>
### SetFriendPrivateData

`FriendshipLib.SetFriendPrivateData()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientFriendshipAccountSetPrivateData` (0x39D); fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* 1 call site in 1 addon: [FriendsList](../addons/FriendsList.md) (1).

<a id="fn-getunitbyid"></a>
### GetUnitById

`FriendshipLib.GetUnitById()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 2 addons: [MiniMap](../addons/MiniMap.md) (3), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="fn-getsuggestedlist"></a>
### GetSuggestedList

`FriendshipLib.GetSuggestedList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [FriendsList](../addons/FriendsList.md) (1).

<a id="fn-getsuggestedbyid"></a>
### GetSuggestedById

`FriendshipLib.GetSuggestedById()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 2 addons: [FriendsList](../addons/FriendsList.md) (3), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="fn-visitresidence"></a>
### VisitResidence

`FriendshipLib.VisitResidence()`

*Docs flags:* Incomplete

*Client binary trace:* fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-neighborinvite"></a>
### NeighborInvite

`FriendshipLib.NeighborInvite()`

*Docs flags:* Incomplete

*Client binary trace:* sends `Msg_0x512` (0x512); fires [FriendshipResult](../events/F.md#ev-friendshipresult).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-prepareinfractionreportinvite"></a>
### PrepareInfractionReportInvite

`FriendshipLib.PrepareInfractionReportInvite()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ReportPlayer](../addons/ReportPlayer.md) (1).

## Constants

`CharacterFriendshipType_Friend`, `CharacterFriendshipType_Ignore`, `CharacterFriendshipType_Rival`, `CharacterFriendshipType_Account`, `FriendshipResult_PlayerNotFound`, `FriendshipResult_RealmNotFound`, `FriendshipResult_RequestDenied`, `FriendshipResult_PlayerAlreadyFriend`, `FriendshipResult_PlayerOffline`, `FriendshipResult_FriendshipNotFound`, `FriendshipResult_InvalidType`, `FriendshipResult_RequestNotFound`, `FriendshipResult_RequestTimedOut`, `FriendshipResult_Busy`, `FriendshipResult_InvalidNote`, `FriendshipResult_MaxFriends`, `FriendshipResult_MaxRivals`, `FriendshipResult_MaxIgnored`, `FriendshipResult_UnableToProcess`, `FriendshipResult_PlayerNotFriend`, `FriendshipResult_PlayerConsideringOtherFriend`, `FriendshipResult_RequestSent`, `FriendshipResult_PlayerAlreadyRival`, `FriendshipResult_PlayerAlreadyNeighbor`, `FriendshipResult_PlayerAlreadyIgnored`, `FriendshipResult_PlayerOnIgnored`, `FriendshipResult_PlayerNotRival`, `FriendshipResult_PlayerNotIgnored`, `FriendshipResult_PlayerNotNeighbor`, `FriendshipResult_PlayerNotOfThisRealm`, `FriendshipResult_FriendsBlocked`, `FriendshipResult_LocationsBusy`, `FriendshipResult_CannotInviteSelf`, `FriendshipResult_ThrottledRequest`, `FriendshipResult_ContainsProfanity`, `FriendshipResult_InvalidPublicNote`, `FriendshipResult_InvalidPublicDisplayName`, `FriendshipResult_InvalidEmail`, `FriendshipResult_InvalidInviteNote`, `FriendshipResult_BlockedForStrangers`, `FriendshipResult_InvalidAutoResponse`, `FriendshipResult_MissingEntitlement`, `FriendshipResult_NameUnavailable`, `FriendshipResult_PrivilegeRestricted`, `AccountPresenceState_Available`, `AccountPresenceState_Away`, `AccountPresenceState_Busy`, `AccountPresenceState_Invisible`, `FriendshipResponse_Mutual`, `FriendshipResponse_Accept`, `FriendshipResponse_Decline`, `FriendshipResponse_Ignore`
