# FriendsList

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Contacts tab: character friends, rivals, ignored players, suggested players, account friends, incoming invites, own presence and public note, and the account block toggles.

*Files:* `FriendsList.lua`, `FriendsList.xml`, `toc.xml` · 2509 lines of Lua

## Server-driven state it needs

- FriendshipLib.IsLoaded() must be true, otherwise the list stays behind ListBlocker with the tabs disabled until FriendshipLoaded fires. FriendshipLoaded only fires on login; it is traced from ServerFriendshipList.
- FriendshipLib.GetList() entries have nId, strCharacterName, bFriend, bRival, bIgnore (bIgnore excludes the others), strNote, nLevel, nClassId, nPathId and fLastOnline (0 = online). GetAccountList(), GetInviteList(), GetAccountInviteList() and GetSuggestedList() are also read.
- ServerFriendshipRemove -> FriendshipRemove; ServerFriendshipLevelUpdate -> FriendshipUpdate; ServerFriendshipResult -> FriendshipResult(strName, eResult); ServerFriendshipInviteRemove -> FriendshipInviteRemoved (all traced)
- Account side: ServerFriendshipAccountUpdate, AccountRemovedCharacter, AccountPrivateNote and AccountLastOnlineUpdate -> FriendshipAccountDataUpdate; AccountRemoved -> FriendshipAccountFriendRemoved; AccountInviteRemove -> FriendshipAccountInviteRemoved; AccountPresenceUpdate and IgnoreStrangersState -> FriendshipAccountPersonalStatusUpdate; AccountCharacterLevelUpdate -> FriendshipAccountCharacterLevelUpdate (all traced)
- ServerFriendshipAdd -> FriendshipAdd (traced). FriendshipInvitesRecieved, FriendshipAccountInvitesRecieved, FriendshipAccountFriendsRecieved and FriendshipLocation have no traced server source (presumably ServerFriendshipInviteList, AccountInviteList, AccountList and LocationUpdate; inferred)

## Notable logic

- FriendshipUpdate(nId) is the main 'membership changed' signal. The UI re-reads GetById(nId) and moves the entry between the Friend, Rival and Ignore lists based on the flags. It also calls InviteMarkSeen(nId) every time.
- Adding: FriendshipLib.AddByName(eType, name, realm or nil, note). eType comes from the current tab (Friend, Rival or Ignore) or is CharacterFriendshipType_Account. If an email is given instead of a name, AccountAddByEmail(email, note) is used. Notes are validated with IsTextValid(FriendshipInviteNote).
- Removing: Remove(nId, eType of the current tab) for character lists, or AccountRemove(nId) for account friends.
- Location: a 10 s one-shot timer calls GetLocations({online friend ids}) while the Friends tab is shown, and FriendshipLocation redraws the rows. A 120 s repeating timer refreshes the last-online text.
- Invites: RespondToInvite(id, FriendshipResponse_Accept, Mutual, Decline or Ignore) and AccountInviteRespond(id, bAccept). AccountInviteMarkSeen is called when an invite is viewed.
- Own status: SetPersonalPresenceState (Available/Away/Busy/Invisible) returns the effective state and the UI re-checks its buttons from that return value. SetPublicNote, SetPublicDisplayName and SetFriendPrivateData (account note) or SetNote (character note) are also available.
- Block toggles: SetLock(bBlocked) blocks friend requests. SetPersonalIgnoreStrangersState(bBlocked) returns the effective value and the UI resyncs the checkbox when it differs.
- FriendshipRequest(tRequest {nId, strCharacterName, nLevel, nClassId, nPathId}) shows a request popup. FriendshipRequestWithdrawn(tRequest, eResult) hides it and prints the result.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [EventGeneric_ConfirmRemoveAccountFriend](../events/E.md#ev-eventgeneric-confirmremoveaccountfriend) | addon (Lua generic event) |  |
| [FriendshipAccountCharacterLevelUpdate](../events/F.md#ev-friendshipaccountcharacterlevelupdate) | traced (direct) | ServerFriendshipAccountCharacterLevelUpdate |
| [FriendshipAccountDataUpdate](../events/F.md#ev-friendshipaccountdataupdate) | traced (direct) | ServerFriendshipAccountUpdate, ServerFriendshipAccountRemovedCharacter, ServerFriendshipAccountDisplayNameUpdate |
| [FriendshipAccountFriendRemoved](../events/F.md#ev-friendshipaccountfriendremoved) | traced (direct) | ServerFriendshipAccountRemoved |
| [FriendshipAccountFriendsRecieved](../events/F.md#ev-friendshipaccountfriendsrecieved) | client-internal |  |
| [FriendshipAccountInviteRemoved](../events/F.md#ev-friendshipaccountinviteremoved) | traced (direct) | ServerFriendshipAccountInviteRemove |
| [FriendshipAccountInvitesRecieved](../events/F.md#ev-friendshipaccountinvitesrecieved) | client-internal |  |
| [FriendshipAccountPersonalStatusUpdate](../events/F.md#ev-friendshipaccountpersonalstatusupdate) | traced (direct) | ServerFriendshipIgnoreStrangersState, ServerFriendshipAccountDisplayNameUpdate, ServerFriendshipAccountPersonalStatus |
| [FriendshipAdd](../events/F.md#ev-friendshipadd) | traced (direct) | ServerFriendshipAdd |
| [FriendshipInviteRemoved](../events/F.md#ev-friendshipinviteremoved) | traced (direct) | ServerFriendshipInviteRemove |
| [FriendshipInvitesRecieved](../events/F.md#ev-friendshipinvitesrecieved) | client-internal |  |
| [FriendshipLoaded](../events/F.md#ev-friendshiploaded) | traced (direct) | ServerFriendshipList |
| [FriendshipLocation](../events/F.md#ev-friendshiplocation) | inferred from naming | ServerFriendshipLocationUpdate |
| [FriendshipRemove](../events/F.md#ev-friendshipremove) | traced (direct) | ServerFriendshipRemove |
| [FriendshipRequest](../events/F.md#ev-friendshiprequest) | unknown |  |
| [FriendshipRequestWithdrawn](../events/F.md#ev-friendshiprequestwithdrawn) | unknown |  |
| [FriendshipResult](../events/F.md#ev-friendshipresult) | traced (direct) | ServerFriendshipResult, ServerFriendshipAccountPresenceUpdate |
| [FriendshipSuggestedAdd](../events/F.md#ev-friendshipsuggestedadd) | client-internal |  |
| [FriendshipSuggestedRemove](../events/F.md#ev-friendshipsuggestedremove) | traced (indirect) | ServerP2PTradeResult, ServerFriendshipAdd, ServerFriendshipTypeUpdate |
| [FriendshipSuggestedUpdate](../events/F.md#ev-friendshipsuggestedupdate) | client-internal |  |
| [FriendshipUpdate](../events/F.md#ev-friendshipupdate) | traced (direct) | ServerFriendshipLevelUpdate, ServerFriendshipTypeUpdate |
| [FriendshipUpdateOnline](../events/F.md#ev-friendshipupdateonline) | client-internal |  |
| [GenericEvent_DestroyFriends](../events/G.md#ev-genericevent-destroyfriends) | addon (Lua generic event) |  |
| [GenericEvent_InitializeFriends](../events/G.md#ev-genericevent-initializefriends) | addon (Lua generic event) |  |
| [TopLevelWindowMove](../events/T.md#ev-toplevelwindowmove) | unknown |  |

## Events it fires (Event_FireGenericEvent)

[EventGeneric_FriendInviteSeen](../events/E.md#ev-eventgeneric-friendinviteseen), [GenericEvent_NewContextMenuFriend](../events/G.md#ev-genericevent-newcontextmenufriend), [GenericEvent_ReportPlayerFriendInvite](../events/G.md#ev-genericevent-reportplayerfriendinvite), [GenericEvent_SystemChannelMessage](../events/G.md#ev-genericevent-systemchannelmessage)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 103 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 25 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 10 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 3 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 3 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 6 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 6 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 16 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 31 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PostOnChannel](../libraries/ChatSystemLib.md#fn-postonchannel) | 9 |  |
| [EditBox](../libraries/EditBox.md) | [SetMaxTextLength](../libraries/EditBox.md#m-setmaxtextlength) | 4 |  |
| [EditBox](../libraries/EditBox.md) | [SetSel](../libraries/EditBox.md#m-setsel) | 3 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [AccountAddByEmail](../libraries/FriendshipLib.md#fn-accountaddbyemail) | 1 | ClientFriendshipAccountAddByEmail |
| [FriendshipLib](../libraries/FriendshipLib.md) | [AccountInviteMarkSeen](../libraries/FriendshipLib.md#fn-accountinvitemarkseen) | 1 | ClientFriendshipAccountInviteMarkSeen |
| [FriendshipLib](../libraries/FriendshipLib.md) | [AccountInviteRespond](../libraries/FriendshipLib.md#fn-accountinviterespond) | 2 | ClientFriendshipAccountInviteResponse |
| [FriendshipLib](../libraries/FriendshipLib.md) | [AccountRemove](../libraries/FriendshipLib.md#fn-accountremove) | 2 | ClientFriendshipAccountRemove |
| [FriendshipLib](../libraries/FriendshipLib.md) | [AddByName](../libraries/FriendshipLib.md#fn-addbyname) | 1 | ClientFriendshipAddByName |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetAccountById](../libraries/FriendshipLib.md#fn-getaccountbyid) | 15 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetAccountInviteById](../libraries/FriendshipLib.md#fn-getaccountinvitebyid) | 4 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetAccountInviteList](../libraries/FriendshipLib.md#fn-getaccountinvitelist) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetAccountList](../libraries/FriendshipLib.md#fn-getaccountlist) | 2 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetById](../libraries/FriendshipLib.md#fn-getbyid) | 18 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetInviteById](../libraries/FriendshipLib.md#fn-getinvitebyid) | 5 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetInviteList](../libraries/FriendshipLib.md#fn-getinvitelist) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetList](../libraries/FriendshipLib.md#fn-getlist) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetLocations](../libraries/FriendshipLib.md#fn-getlocations) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetPersonalStatus](../libraries/FriendshipLib.md#fn-getpersonalstatus) | 9 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetSuggestedById](../libraries/FriendshipLib.md#fn-getsuggestedbyid) | 3 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetSuggestedList](../libraries/FriendshipLib.md#fn-getsuggestedlist) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [InviteMarkSeen](../libraries/FriendshipLib.md#fn-invitemarkseen) | 2 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [IsLoaded](../libraries/FriendshipLib.md#fn-isloaded) | 2 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [IsLocked](../libraries/FriendshipLib.md#fn-islocked) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [Remove](../libraries/FriendshipLib.md#fn-remove) | 1 | ClientFriendshipRemoveByIdentity |
| [FriendshipLib](../libraries/FriendshipLib.md) | [RespondToInvite](../libraries/FriendshipLib.md#fn-respondtoinvite) | 4 | ClientFriendshipInviteResponse |
| [FriendshipLib](../libraries/FriendshipLib.md) | [SetFriendPrivateData](../libraries/FriendshipLib.md#fn-setfriendprivatedata) | 1 | ClientFriendshipAccountSetPrivateData |
| [FriendshipLib](../libraries/FriendshipLib.md) | [SetLock](../libraries/FriendshipLib.md#fn-setlock) | 1 | ClientFriendshipBlock |
| [FriendshipLib](../libraries/FriendshipLib.md) | [SetNote](../libraries/FriendshipLib.md#fn-setnote) | 1 | ClientFriendshipSetNoteByIdentity |
| [FriendshipLib](../libraries/FriendshipLib.md) | [SetPersonalIgnoreStrangersState](../libraries/FriendshipLib.md#fn-setpersonalignorestrangersstate) | 1 | ClientFriendshipIgnoreStrangersState |
| [FriendshipLib](../libraries/FriendshipLib.md) | [SetPersonalPresenceState](../libraries/FriendshipLib.md#fn-setpersonalpresencestate) | 2 | ClientFriendshipSetAutoResponseMessage, ClientFriendshipAccountPersonalPresenceChange |
| [FriendshipLib](../libraries/FriendshipLib.md) | [SetPublicDisplayName](../libraries/FriendshipLib.md#fn-setpublicdisplayname) | 1 | ClientFriendshipAccountSetPublicDisplayName |
| [FriendshipLib](../libraries/FriendshipLib.md) | [SetPublicNote](../libraries/FriendshipLib.md#fn-setpublicnote) | 2 | ClientFriendshipAccountSetPublicNote |
| [GameLib](../libraries/GameLib.md) | [GetTextTypeMaxLength](../libraries/GameLib.md#fn-gettexttypemaxlength) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [IsTextValid](../libraries/GameLib.md#fn-istextvalid) | 5 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 11 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 18 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 4 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 6 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 3 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 9 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 11 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 232 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 17 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 82 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 4 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 28 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 35 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 15 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 21 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 23 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 1 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 6 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 14 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 4 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 4 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 43 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 13 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 11 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 48 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (38), `ButtonSignal` (36), `ButtonUncheck` (11), `EditBoxReturn` (6), `EditBoxChanged` (5), `WindowClosed` (2), `EditBoxChanging` (1)
