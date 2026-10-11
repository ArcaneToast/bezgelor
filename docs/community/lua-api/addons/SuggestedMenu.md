# SuggestedMenu

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Name autocomplete dropdown for text boxes (friends, account friends, group members, neighbors, recent contacts).

*Files:* `SuggestedMenu.lua`, `SuggestedMenu.xml`, `SuggestedTextBoxSubclass.lua`, `toc.xml` · 780 lines of Lua

## Server-driven state it needs

- FriendshipLib lists and Friendship* events, Group_* events, HousingNeighborsLoaded/HousingNeighborUpdate

## Notable logic

- Provides a window subclass (SuggestedTextBoxSubclass via Apollo.RegisterWindowSubclass); results are returned with SuggestedMenuResult(tInfo, nTextBoxId)

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [FriendshipAccountFriendRemoved](../events/F.md#ev-friendshipaccountfriendremoved) | traced (direct) | ServerFriendshipAccountRemoved |
| [FriendshipAccountFriendsRecieved](../events/F.md#ev-friendshipaccountfriendsrecieved) | client-internal |  |
| [FriendshipLoaded](../events/F.md#ev-friendshiploaded) | traced (direct) | ServerFriendshipList |
| [FriendshipRemove](../events/F.md#ev-friendshipremove) | traced (direct) | ServerFriendshipRemove |
| [FriendshipUpdate](../events/F.md#ev-friendshipupdate) | traced (direct) | ServerFriendshipLevelUpdate, ServerFriendshipTypeUpdate |
| [Group_Add](../events/G.md#ev-group-add) | traced (direct) | ServerGroupMemberAdd |
| [Group_Join](../events/G.md#ev-group-join) | traced (direct) | ServerGroupJoin |
| [Group_Left](../events/G.md#ev-group-left) | traced (direct) | ServerGroupLeave, ServerGroupJoin |
| [Group_Remove](../events/G.md#ev-group-remove) | traced (direct) | ServerGroupRemove |
| [HousingNeighborUpdate](../events/H.md#ev-housingneighborupdate) | traced (direct) | ServerHousingNeighbourUpdate |
| [HousingNeighborsLoaded](../events/H.md#ev-housingneighborsloaded) | traced (direct) | ServerHousingNeighbours, ServerHousingNeighbourUpdate |
| [InputChangedUpdateSuggested](../events/I.md#ev-inputchangedupdatesuggested) | unknown |  |
| [InputReturn](../events/I.md#ev-inputreturn) | unknown |  |
| [UpdateRecent](../events/U.md#ev-updaterecent) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[SuggestedMenuResult](../events/S.md#ev-suggestedmenuresult)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [IsShiftKeyDown](../libraries/Apollo.md#fn-isshiftkeydown) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LinkAddon](../libraries/Apollo.md#fn-linkaddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 14 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterWindowSubclass](../libraries/Apollo.md#fn-registerwindowsubclass) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StringToLower](../libraries/Apollo.md#fn-stringtolower) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [UnlinkAddon](../libraries/Apollo.md#fn-unlinkaddon) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 3 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetAccountById](../libraries/FriendshipLib.md#fn-getaccountbyid) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetAccountList](../libraries/FriendshipLib.md#fn-getaccountlist) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetById](../libraries/FriendshipLib.md#fn-getbyid) | 2 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetList](../libraries/FriendshipLib.md#fn-getlist) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [IsLoaded](../libraries/FriendshipLib.md#fn-isloaded) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetRealmName](../libraries/GameLib.md#fn-getrealmname) | 3 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetGroupMember](../libraries/GroupLib.md#fn-getgroupmember) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetMemberCount](../libraries/GroupLib.md#fn-getmembercount) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [InGroup](../libraries/GroupLib.md#fn-ingroup) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetNeighborList](../libraries/HousingLib.md#fn-getneighborlist) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 8 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 2 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 3 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 3 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 2 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 3 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 4 |  |
| [Window](../libraries/Window.md) | [SetWindowSubclass](../libraries/Window.md#m-setwindowsubclass) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |

## Window events used in its forms

`ButtonSignal` (2), `WindowClosed` (1), `WindowHide` (1), `WindowShow` (1)
