# Events: F

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · [D](D.md) · [E](E.md) · **F** · [G](G.md) · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · [P](P.md) · [Q](Q.md) · [R](R.md) · [S](S.md) · [T](T.md) · [U](U.md) · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-factionfloater"></a>
### FactionFloater

Fires whenever the player gains reputation with a faction and float text should be shown.

| Parameter | Type | Description |
|---|---|---|
| `unitTarget` | Unit | The unit who gained the reputation. This should always be the current player. |
| `strMessage` | String | The string that should be displayed in the floating text. |
| `nAmount` | Integer | The amount of reputation gained. |
| `strFactionName` | String | The name of the faction that the player gained reputation with. |
| `idFaction` | Integer | The id number of the faction that the player gained reputation with. |

*Argument types passed by the client binary:* `USiSi` → (Unit, String, Integer, String, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [CombatLog](../addons/CombatLog.md), [FloatText](../addons/FloatText.md)

<a id="ev-flightpathupdate"></a>
### FlightPathUpdate

Fires whenever the player learns a new flight path, a settler builds a flight path improvement, or a settler built flight path expires.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerFlightPathUpdate` (0x188) — handler fires it directly

**Registered by:** [TaxiMap](../addons/TaxiMap.md)

<a id="ev-flippedcardmouseenter"></a>
### FlippedCardMouseEnter

*flags: Incomplete*

*Argument types passed by the client binary:* `io` → (Integer, Item)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ProtectedAddons/Gacha](../addons/ProtectedAddons-Gacha.md)

<a id="ev-flippedcardmouseleave"></a>
### FlippedCardMouseLeave

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** [ProtectedAddons/Gacha](../addons/ProtectedAddons-Gacha.md)

<a id="ev-float-requestshowtextfloater"></a>
### Float_RequestShowTextFloater

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [FloatText](../addons/FloatText.md)

**Registered by:** [MessageManager](../addons/MessageManager.md)

<a id="ev-floatermultiheal"></a>
### FloaterMultiHeal

*flags: Incomplete*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-floatermultihit"></a>
### FloaterMultiHit

*flags: Incomplete*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-floatertransference"></a>
### FloaterTransference

*flags: Incomplete*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 3 helper calls

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-floattextpanel-toggleachievementwindow"></a>
### FloatTextPanel_ToggleAchievementWindow

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [FloatText](../addons/FloatText.md)

**Registered by:** [ProgressLog](../addons/ProgressLog.md)

<a id="ev-floattextpanel-toggletechtreewindow"></a>
### FloatTextPanel_ToggleTechTreeWindow

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [FloatText](../addons/FloatText.md)

**Registered by:** [Tradeskills](../addons/Tradeskills.md)

<a id="ev-forceresurrect"></a>
### ForceResurrect

Fires when the player's automatic release timer runs out while they are dead.

*Developer note (from the docs):* There may be more cases.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `Msg_0x101` (0x101) — handler fires it directly

**Registered by:** [Death](../addons/Death.md)

<a id="ev-forcetutorial"></a>
### ForceTutorial

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Tutorial](../addons/Tutorial.md)

**Registered by:** [Tutorial](../addons/Tutorial.md)

<a id="ev-fortunecoinspent"></a>
### FortuneCoinSpent

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ProtectedAddons/Gacha](../addons/ProtectedAddons-Gacha.md)

<a id="ev-framecount"></a>
### FrameCount

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-friendshipaccountcharacterlevelupdate"></a>
### FriendshipAccountCharacterLevelUpdate

Fires whenever an account friend's character gains a level.

| Parameter | Type | Description |
|---|---|---|
| `idFriend` | Integer | The friend id of the player that gained a level. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerFriendshipAccountCharacterLevelUpdate` (0x3B2) — handler fires it directly

**Registered by:** [FriendsList](../addons/FriendsList.md)

<a id="ev-friendshipaccountdataupdate"></a>
### FriendshipAccountDataUpdate

Fires whenever an account friend's nickname, presence, public note, or online/offline status changes.

| Parameter | Type | Description |
|---|---|---|
| `idFriend` | Integer | The account friend ID of the player. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerFriendshipAccountUpdate` (0x399) — handler fires it directly
- server message `ServerFriendshipAccountRemovedCharacter` (0x39A) — handler fires it directly
- server message `ServerFriendshipAccountDisplayNameUpdate` (0x39C) — handler fires it directly
- server message `ServerFriendshipAccountPresenceUpdate` (0x3AA) — handler fires it directly
- server message `ServerFriendshipAccountPublicNote` (0x3AD) — handler fires it directly
- server message `ServerFriendshipAccountPrivateNote` (0x3AE) — handler fires it directly
- server message `ServerFriendshipAccountLastOnlineUpdate` (0x3B1) — handler fires it directly
- server message `ServerFriendshipAccountCharacterZoneChanged` (0x3A4) — handler fires it through 2 helper calls
- …and 1 more handlers

**Registered by:** [FriendsList](../addons/FriendsList.md), [SocialPanel](../addons/SocialPanel.md)

<a id="ev-friendshipaccountfriendremoved"></a>
### FriendshipAccountFriendRemoved

Fires whenever one person on either side of an account friendship removes the other as an account friend.

| Parameter | Type | Description |
|---|---|---|
| `idFriend` | Integer | The friend id of the account friend that was removed. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerFriendshipAccountRemoved` (0x3B0) — handler fires it directly

**Registered by:** [FriendsList](../addons/FriendsList.md), [MiniMap](../addons/MiniMap.md), [SocialPanel](../addons/SocialPanel.md), [SuggestedMenu](../addons/SuggestedMenu.md)

<a id="ev-friendshipaccountfriendsrecieved"></a>
### FriendshipAccountFriendsRecieved

*flags: NotStandard*

Fires whenever a player accepts an account friend invite that was sent to them, when another player accepts an account friend invite that they sent, or when the player logs in.

| Parameter | Type | Description |
|---|---|---|
| `arFriendInfo` | Table[] |  Fields: `nId` Integer; `strPublicNote` String; `strPrivateNote` String; `strCharacterName` String; `nPresenceState` Integer; `fLastOnline` Float |

*Developer note (from the docs):* FriendshipLib.AccountPresenceState needs to be converted to an enum

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [FriendsList](../addons/FriendsList.md), [MiniMap](../addons/MiniMap.md), [SuggestedMenu](../addons/SuggestedMenu.md)

<a id="ev-friendshipaccountinviteremoved"></a>
### FriendshipAccountInviteRemoved

Fires whenever the player declines an account friend invite from another player.

| Parameter | Type | Description |
|---|---|---|
| `idFriend` | Integer | The id number for the invite that was sent. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerFriendshipAccountInviteRemove` (0x3A0) — handler fires it directly

**Registered by:** [FriendsList](../addons/FriendsList.md), [SocialPanel](../addons/SocialPanel.md)

<a id="ev-friendshipaccountinvitesrecieved"></a>
### FriendshipAccountInvitesRecieved

*flags: NotStandard*

Fired whenever the player receives an account friend invite from another player or when the player logs in.

| Parameter | Type | Description |
|---|---|---|
| `arInviteInfo` | Table[] |  Fields: `nId` Integer; `strInviteType` Integer; `strNote` String; `strDisplayName` string; `bIsNew` Boolean |

*Developer note (from the docs):* FriendshipLib.CharacterFriendshipType needs to be set as an enum. strInviteType needs to use proper naming convention.

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [FriendsList](../addons/FriendsList.md), [SocialPanel](../addons/SocialPanel.md)

<a id="ev-friendshipaccountpersonalstatusupdate"></a>
### FriendshipAccountPersonalStatusUpdate

Fires if an account friend logs on or off, updates their presence, or updates their public note.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerFriendshipIgnoreStrangersState` (0x3A5) — handler fires it directly
- server message `ServerFriendshipAccountDisplayNameUpdate` (0x39C) — handler fires it directly
- server message `ServerFriendshipAccountPersonalStatus` (0x3A6) — handler fires it directly
- server message `ServerFriendshipAccountPresenceUpdate` (0x3AA) — handler fires it directly
- server message `ServerFriendshipAccountPublicNote` (0x3AD) — handler fires it directly
- also fired synchronously by Lua API call: `FriendshipLib.SetPersonalPresenceState`

**Registered by:** [FriendsList](../addons/FriendsList.md)

<a id="ev-friendshipadd"></a>
### FriendshipAdd

Fires whenever a new friend is added to the friends list.

| Parameter | Type | Description |
|---|---|---|
| `idFriend` | Integer | The friend id for the new friend. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerFriendshipAdd` (0x3B5) — handler fires it directly

**Registered by:** [FriendsList](../addons/FriendsList.md), [MiniMap](../addons/MiniMap.md)

<a id="ev-friendshipinviteremoved"></a>
### FriendshipInviteRemoved

Fires whenever a player declines a friend invite from another player.

| Parameter | Type | Description |
|---|---|---|
| `idFriend` | Integer | The friend id of the invite that was removed. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerFriendshipInviteRemove` (0x3BB) — handler fires it directly

**Registered by:** [FriendsList](../addons/FriendsList.md), [SocialPanel](../addons/SocialPanel.md)

<a id="ev-friendshipinvitesrecieved"></a>
### FriendshipInvitesRecieved

*flags: NotStandard*

Fires whenever the player receives a new friend invite.

| Parameter | Type | Description |
|---|---|---|
| `arInviteInfo` | Table[] |  Fields: `nId` Integer; `strCharacterName` String; `nClassId` GameLib.CodeEnumClass; `nPathId` Integer; `nLevel` Integer; `bIsNew` Boolean; `strNote` String; `fDaysUntilExpired` Float |

*Developer note (from the docs):* PlayerPathLib.PlayerPathType needs to be converted to an enum. Some variables need coding standard fix.

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [FriendsList](../addons/FriendsList.md), [SocialPanel](../addons/SocialPanel.md)

<a id="ev-friendshiploaded"></a>
### FriendshipLoaded

Fires when the FriendshipLib has loaded. This only occurrs when a character is logged in, not when reloading the UI.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerFriendshipList` (0x3BE) — handler fires it directly

**Registered by:** [FriendsList](../addons/FriendsList.md), [SuggestedMenu](../addons/SuggestedMenu.md)

<a id="ev-friendshiplocation"></a>
### FriendshipLocation

Fired in response to FriendshipLib.GetLocations(). Returns all the necessary data to see the name of the zone that the player is in.

| Parameter | Type | Description |
|---|---|---|
| `arLocationInfo` | Table[] |  Fields: `nId` Integer; `strWorldZone` String |

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** inferred from naming
- probably `ServerFriendshipLocationUpdate` (0x3C0) (name match only; no handler path found)

**Registered by:** [FriendsList](../addons/FriendsList.md)

<a id="ev-friendshippostremove"></a>
### FriendshipPostRemove

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerFriendshipRemove` (0x3C3) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-friendshipremove"></a>
### FriendshipRemove

Fired whenever a friend is removed from the player's friends list.

| Parameter | Type | Description |
|---|---|---|
| `idFriend` | Integer | The friend id of the player that was removed from the friends list. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerFriendshipRemove` (0x3C3) — handler fires it directly

**Registered by:** [FriendsList](../addons/FriendsList.md), [MiniMap](../addons/MiniMap.md), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md), [SocialPanel](../addons/SocialPanel.md), [SuggestedMenu](../addons/SuggestedMenu.md), [Who](../addons/Who.md)

<a id="ev-friendshiprequest"></a>
### FriendshipRequest

*flags: Deprecated, NotImplemented*

*Developer note (from the docs):* No implementation in code.

**Trigger:** unknown

**Registered by:** [FriendsList](../addons/FriendsList.md)

<a id="ev-friendshiprequestwithdrawn"></a>
### FriendshipRequestWithdrawn

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [FriendsList](../addons/FriendsList.md)

<a id="ev-friendshipresult"></a>
### FriendshipResult

*flags: NotStandard*

Fires whenever an error is encountered when working with FriendsLib functionality.

| Parameter | Type | Description |
|---|---|---|
| `strName` | String | This value is always 0. |
| `eResult` | Integer | The type of error that was fired. This lines up with the values in FriendshipLib.FriendshipResult. |

*Developer note (from the docs):* FriendshipLib.FriendshipResult constants need to be changed to enums.

*Argument types passed by the client binary:* `Si` → (String, Integer)

**Trigger:** traced (direct)
- server message `ServerFriendshipResult` (0x3C4) — handler fires it directly
- server message `ServerFriendshipAccountPresenceUpdate` (0x3AA) — handler fires it through 3 helper calls
- also fired synchronously by Lua API calls: `FriendshipLib.RespondToInvite`, `FriendshipLib.AddByName`, `FriendshipLib.AddByUnit`, `FriendshipLib.AddByGroupIndex`, `FriendshipLib.AddBySuggested`, `FriendshipLib.Remove`

**Registered by:** [FriendsList](../addons/FriendsList.md)

<a id="ev-friendshipsuggestedadd"></a>
### FriendshipSuggestedAdd

*flags: NotTested*

Fired whenever a suggested player is added to the friends list.

| Parameter | Type | Description |
|---|---|---|
| `idFriend` | Integer | The friend id that was added to the friends list from the suggested list. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [FriendsList](../addons/FriendsList.md)

<a id="ev-friendshipsuggestedremove"></a>
### FriendshipSuggestedRemove

Fires whenever a player is removed from the Suggested Friends list. This includes when players on the Suggested list are removed due to going over the maximum number of friends on that list.

| Parameter | Type | Description |
|---|---|---|
| `idFriend` | Integer | The friend id of the player that was removed from the friends list. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (indirect)
- server message `ServerP2PTradeResult` (0x196) — handler fires it through 2 helper calls
- server message `ServerFriendshipAdd` (0x3B5) — handler fires it through 2 helper calls
- server message `ServerFriendshipTypeUpdate` (0x3CB) — handler fires it through 2 helper calls
- server message `ServerGroupLeave` (0x42D) — handler fires it through 2 helper calls
- server message `ServerGroupRemove` (0x450) — handler fires it through 2 helper calls
- server message `ServerGroupJoin` (0x427) — handler fires it through 3 helper calls

**Registered by:** [FriendsList](../addons/FriendsList.md)

<a id="ev-friendshipsuggestedupdate"></a>
### FriendshipSuggestedUpdate

Fires whenever a suggested friend's information updates. This is usually due to level changes.

| Parameter | Type | Description |
|---|---|---|
| `idFriend` | Integer | The id number of the suggested friend that was updated. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [FriendsList](../addons/FriendsList.md)

<a id="ev-friendshipupdate"></a>
### FriendshipUpdate

Fired whenever a friend's character gets updated, such as when their level changes.

| Parameter | Type | Description |
|---|---|---|
| `idFriend` | Integer | The friend id of the player who was updated. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerFriendshipLevelUpdate` (0x3C6) — handler fires it directly
- server message `ServerFriendshipTypeUpdate` (0x3CB) — handler fires it directly

**Registered by:** [ContextMenuPlayer](../addons/ContextMenuPlayer.md), [FriendsList](../addons/FriendsList.md), [SuggestedMenu](../addons/SuggestedMenu.md), [Who](../addons/Who.md)

<a id="ev-friendshipupdateonline"></a>
### FriendshipUpdateOnline

Fired whenever the player comes online or goes offline.

| Parameter | Type | Description |
|---|---|---|
| `idFriend` | Integer | The friend id of the player whose online/offline state changed. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [FriendsList](../addons/FriendsList.md), [SocialPanel](../addons/SocialPanel.md)
