# Events: M

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · [D](D.md) · [E](E.md) · [F](F.md) · [G](G.md) · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · **M** · [N](N.md) · [O](O.md) · [P](P.md) · [Q](Q.md) · [R](R.md) · [S](S.md) · [T](T.md) · [U](U.md) · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-mailaddattachment"></a>
### MailAddAttachment

Fires whenever the player right clicks an item in their inventory to attach it to a mail message.

| Parameter | Type | Description |
|---|---|---|
| `nLocationId` | Integer | An id number that represents the item's location in the player's inventory. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Mail](../addons/Mail.md)

<a id="ev-mailboxactivate"></a>
### MailBoxActivate

Fires whenever the player interacts with a mailbox.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `Mail` (0x44) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [Mail](../addons/Mail.md)

<a id="ev-mailboxdeactivate"></a>
### MailBoxDeactivate

Fires whenever the player is interacting with a mailbox and interacts with another targets or moves far enough away from the mailbox.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `Mail` (0x44) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [Mail](../addons/Mail.md)

<a id="ev-mailread"></a>
### MailRead

Fires whenever the player opens a piece of mail that was previously unread.

| Parameter | Type | Description |
|---|---|---|
| `strMailId` | String | The identifier for the mail that was read. |

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `MailSystemLib.MarkAsRead`

**Registered by:** [Mail](../addons/Mail.md)

<a id="ev-mailresult"></a>
### MailResult

Fires whenever an error is thrown when the player attempts to perform a mail action

| Parameter | Type | Description |
|---|---|---|
| `eResult` | GameLib.CodeEnumGenericError | The reason the operation failed. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerMailResult` (0x5A2) — handler fires it directly
- server message `ServerMailTakeAttachment` (0x5A8) — handler fires it directly
- also fired synchronously by Lua API calls: `MailSystemLib.TakeAllAttachments`, `MailSystemLib.TakeAttachment`, `MailSystemLib.MarkAsRead`, `MailSystemLib.DeleteMessage`, `MailSystemLib.ReturnToSender`, `MailSystemLib.TakeMoney`

**Registered by:** [Mail](../addons/Mail.md)

<a id="ev-mailwindowhasbeenclosed"></a>
### MailWindowHasBeenClosed

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Mail](../addons/Mail.md)

**Registered by:** no shipped addon

<a id="ev-mailwindowhasbeentoggled"></a>
### MailWindowHasBeenToggled

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Mail](../addons/Mail.md)

**Registered by:** no shipped addon

<a id="ev-mannequinwindowclose"></a>
### MannequinWindowClose

*flags: Deprecated*

*Developer note (from the docs):* Depricated. This has been replaced by HousingMannequinClose

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `Mannequin` (0x41) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** no shipped addon

<a id="ev-mannequinwindowopen"></a>
### MannequinWindowOpen

*flags: Deprecated*

*Developer note (from the docs):* Depricated. This has been replaced by HousingMannequinOpen

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `Mannequin` (0x41) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** no shipped addon

<a id="ev-mapghostmode"></a>
### MapGhostMode

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ZoneMap](../addons/ZoneMap.md)

**Registered by:** [MiniMap](../addons/MiniMap.md)

<a id="ev-maphexesrevealed"></a>
### MapHexesRevealed

*flags: Deprecated*

*Developer note (from the docs):* This appears to be depricated, as it isn't being called anywhere in code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-mappulsetimer"></a>
### MapPulseTimer

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [ZoneMap](../addons/ZoneMap.md)

<a id="ev-maptrackedunitdisable"></a>
### MapTrackedUnitDisable

*flags: Deprecated, NotTested*

*Developer note (from the docs):* Unsure of how to track units on the map, so unable to get this to fire.

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerMapTrackedUnitDisable` (0x848) — handler fires it directly

**Registered by:** [ZoneMap](../addons/ZoneMap.md)

<a id="ev-maptrackedunitupdate"></a>
### MapTrackedUnitUpdate

*flags: Deprecated, NotTested*

*Developer note (from the docs):* Unable to figure out how to track units on the zone map, so unable to get this to fire.

*Argument types passed by the client binary:* `iT` → (Integer, Table)

**Trigger:** traced (indirect)
- server message `ServerMapTrackedUnitUpdate` (0x849) — handler fires it through 2 helper calls

**Registered by:** [ZoneMap](../addons/ZoneMap.md)

<a id="ev-marketplacecommoditiessubmitted"></a>
### MarketplaceCommoditiesSubmitted

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-marketplacecommoditiessubmitted); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `bSuccess` | Boolean |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-marketplacewindowclose"></a>
### MarketplaceWindowClose

Fires whenever the player is interacting with the Commodities Exchange NPC, then interacts with another NPC or moves too far from the Commodities Exchange NPC.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `CommodityMarketplace` (0x4B) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [MarketplaceCommodity](../addons/MarketplaceCommodity.md)

<a id="ev-mastercraftsmanclose"></a>
### MasterCraftsmanClose

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `MasterCraftsman` (0x57) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [MasterCraftsman](../addons/MasterCraftsman.md)

<a id="ev-mastercraftsmanopen"></a>
### MasterCraftsmanOpen

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `MasterCraftsman` (0x57) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [MasterCraftsman](../addons/MasterCraftsman.md)

<a id="ev-masterlootupdate"></a>
### MasterLootUpdate

Fires whenever the items available to be assigned by the master looter change. This is fired for everyone in the party or raid.

**Trigger:** unknown

**Registered by:** [GroupFrame](../addons/GroupFrame.md), [MasterLoot](../addons/MasterLoot.md), [RaidFrameBase](../addons/RaidFrameBase.md)

<a id="ev-matchentered"></a>
### MatchEntered

Fired whenever the player enters a PvP Match.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerMatchingMatchEntered` (0x5BF) — handler fires it directly

**Registered by:** [DungeonMedals](../addons/DungeonMedals.md), [MatchMaker](../addons/MatchMaker.md), [MatchTracker](../addons/MatchTracker.md), [Protogames](../addons/Protogames.md), [PvPKillBoard](../addons/PvPKillBoard.md), [Sabotage](../addons/Sabotage.md), [ToolTips](../addons/ToolTips.md), [Warplots](../addons/Warplots.md)

<a id="ev-matchexited"></a>
### MatchExited

Fires whenever the player leaves a PvP Match.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerMatchingMatchExited` (0x5C0) — handler fires it directly

**Registered by:** [Death](../addons/Death.md), [MatchMaker](../addons/MatchMaker.md), [MatchTracker](../addons/MatchTracker.md), [PvPKillBoard](../addons/PvPKillBoard.md)

<a id="ev-matchfinished"></a>
### MatchFinished

Fires when the PvP Match ends.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerMatchingMatchFinished` (0x5BE) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-matchingaveragewaittimeupdated"></a>
### MatchingAverageWaitTimeUpdated

*flags: NotStandard*

Fires whenever the server recognizes a change in the average wait time for the Match the player is queued for.

*Developer note (from the docs):* Need to find out how often this is fired.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerMatchingAverageWaitTimeUpdate` (0x628) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-matchingcancelpendinggame"></a>
### MatchingCancelPendingGame

*flags: NotStandard*

Fires whenever a player fails to respond to a pending Match notification before it times out or a member of the group declines to join the pending game.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerMatchingMatchReadyCancel` (0x5BC) — handler fires it directly
- server message `ServerMatchingQueueResultAnnounce` (0x5E1) — handler fires it directly

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-matchingeligibilitychanged"></a>
### MatchingEligibilityChanged

Fires whenever a group member's eligibility for the dungeon that the group is queued for changes.

**Trigger:** inferred from naming
- probably `ServerMatchingEligibilityChanged` (0x5B8) (name match only; no handler path found)

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-matchinggamependingupdate"></a>
### MatchingGamePendingUpdate

Fires whenever players that were sent the pending game notification accept or decline to join the match.

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** traced (direct)
- server message `ServerMatchingMatchInProgressReady` (0x5C4) — handler fires it directly
- server message `ServerMatchingMatchParticipantCountUpdate` (0x5CC) — handler fires it directly

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-matchinggameready"></a>
### MatchingGameReady

Fires whenever the player is able to join a matching game.

| Parameter | Type | Description |
|---|---|---|
| `bInProgress` | Boolean | Whether the match that the player has already started or not. |

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** traced (direct)
- server message `ServerMatchingMatchInProgressReady` (0x5C4) — handler fires it directly
- server message `ServerMatchingMatchReady` (0x5CA) — handler fires it directly

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-matchinggamerespondedtopending"></a>
### MatchingGameRespondedToPending

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-matchinggamerespondedtopending); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `bResponse` | Boolean | Was the matching game accepted or declined |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-matchingjoinqueue"></a>
### MatchingJoinQueue

Fires whenever the player successfully joins a matching queue.

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerMatchingQueueJoin` (0x5DF) — handler fires it directly

**Registered by:** [MatchMaker](../addons/MatchMaker.md), [MiniMap](../addons/MiniMap.md)

<a id="ev-matchingleavequeue"></a>
### MatchingLeaveQueue

Fires whenever the player successfully leaves a matching queue, declines to join a pending match, or allows a pending match notification to time out.

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** traced (indirect)
- server message `ServerMatchingQueueResultAnnounce` (0x5E1) — handler fires it through 3 helper calls
- server message `ServerMatchingQueueStatus` (0x5E3) — handler fires it through 3 helper calls

**Registered by:** [MatchMaker](../addons/MatchMaker.md), [MiniMap](../addons/MiniMap.md)

<a id="ev-matchingpenaltyupdated"></a>
### MatchingPenaltyUpdated

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `Msg_0x436` (0x436) — handler fires it directly
- server message `ServerMatchingPenaltyUpdated` (0x5D9) — handler fires it directly

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-matchingpvpinactivityalert"></a>
### MatchingPvpInactivityAlert

Fires at regular intervals if the player is AFK in a PvP match. This is triggered when the player has 2 minutes, 1 minute, 30 seconds, and 5 second intervals before they are removed from a match.

| Parameter | Type | Description |
|---|---|---|
| `nRemainingTimeMs` | Integer | The amount of time before the player is removed from the match, in Milliseconds. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerMatchingPvpInactivityAlert` (0x5E6) — handler fires it directly

**Registered by:** [MatchTracker](../addons/MatchTracker.md)

<a id="ev-matchingrolecheckcanceled"></a>
### MatchingRoleCheckCanceled

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerMatchingQueueResultAnnounce` (0x5E1) — handler fires it directly

**Registered by:** [MatchMaker](../addons/MatchMaker.md) (2)

<a id="ev-matchingrolecheckhidden"></a>
### MatchingRoleCheckHidden

Fires if the player is the one who joined the queue for a dungeon or adventure. If the player is part of a group that joined the queue together but is not the leader of that group, they will not receive this event.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-matchingrolecheckstarted"></a>
### MatchingRoleCheckStarted

Fires when a group queues for a dungeon or adventure or when they look for new members from the queue.

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** traced (direct)
- server message `ServerMatchingRoleCheckStarted` (0x5F1) — handler fires it directly

**Registered by:** [MatchMaker](../addons/MatchMaker.md) (2)

<a id="ev-matchjoined"></a>
### MatchJoined

Fires when the player initially joins a match.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerMatchingMatchJoined` (0x5C6) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-matchleft"></a>
### MatchLeft

Fires whenever the player leaves the matching game.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerMatchingMatchLeft` (0x5DC) — handler fires it directly
- server message `ServerMatchingQueueResultAnnounce` (0x5E1) — handler fires it directly
- server message `ServerMatchingQueueStatus` (0x5E3) — handler fires it directly

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-matchlookingforreplacements"></a>
### MatchLookingForReplacements

Fires when an existing group starts looking for replacements. This event is the result of the MatchingGame:LookForReplacements() function successfully processing.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerMatchingGroupIsQueued` (0x5F2) — handler fires it directly

**Registered by:** [MatchMaker](../addons/MatchMaker.md) (2)

<a id="ev-matchstoppedlookingforreplacements"></a>
### MatchStoppedLookingForReplacements

Fires whenever a group that is looking for replacements fills or in response to MatchingGame:StopLookingForReplacements()

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerMatchingLeftQueue` (0x604) — handler fires it directly

**Registered by:** [MatchMaker](../addons/MatchMaker.md) (2)

<a id="ev-matchvotekickbegin"></a>
### MatchVoteKickBegin

Fires in response to someone in the group starting a vote to kick another player from the group using the MatchingGame:InitiateVoteToKick() function.

| Parameter | Type | Description |
|---|---|---|
| `unitMember` | Unit | The member that will be kicked if the vote is successful. |

*Argument types passed by the client binary:* `y` → (?y) — **differs from the documented parameters: parameter `unitMember` is documented as Unit but the client passes y.**

**Trigger:** traced (direct)
- server message `ServerMatchingMatchVoteKickBegin` (0x614) — handler fires it directly

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-matchvotekickend"></a>
### MatchVoteKickEnd

Fires when the server determines that a vote to kick a player has finished or was canceled.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerMatchingMatchVoteKickCancelled` (0x60D) — handler fires it directly
- server message `ServerMatchingMatchVoteKickFailed` (0x612) — handler fires it directly
- server message `ServerMatchingMatchVoteKickSucceeded` (0x61A) — handler fires it directly

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-matchvotesurrenderbegin"></a>
### MatchVoteSurrenderBegin

Fires whenever a call to MatchingGame:InitiateVoteToSurrender() is successfully called by someone on the player's team during a PvP match.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerMatchingMatchVoteSurrenderBegin` (0x621) — handler fires it directly

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-matchvotesurrenderend"></a>
### MatchVoteSurrenderEnd

Fires when the server determines that a vote to surrender a PvP match has finished or was canceled.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerMatchingMatchVoteSurrenderFailed` (0x61F) — handler fires it directly

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-maxcharacterlevelachieved"></a>
### MaxCharacterLevelAchieved

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** inferred from naming
- probably `ServerMaxCharacterLevelAchieved` (0x036) (name match only; no handler path found)

**Registered by:** no shipped addon

<a id="ev-menuselection"></a>
### MenuSelection

*documented under [ItemSlotWindow](../libraries/ItemSlotWindow.md#ev-menuselection); flags: Deprecated, Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `iOption` | Integer |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-messagefinished"></a>
### MessageFinished

*flags: NotStandard*

Fires whenever a floating text message is destroyed.

| Parameter | Type | Description |
|---|---|---|
| `uMessage` | Userdata | The floating text object that was destroyed. |

*Developer note (from the docs):* This seems to be firing 3 times for each floating text. Two are when the message is created and one when it is destroyed. All of the floaters passed out have different memory addresses, so maybe we have invisible floaters? The value we're…

*Argument types passed by the client binary:* `F` → (userdata)

**Trigger:** client-internal
- fired from client code in 19 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [MessageManager](../addons/MessageManager.md)

<a id="ev-messagemanager-displaystorypanel"></a>
### MessageManager_DisplayStoryPanel

*documented under [MessageManagerLib](../libraries/MessageManagerLib.md#ev-messagemanager-displaystorypanel); flags: Incomplete*

*Argument types passed by the client binary:* `iTf` → (Integer, Table, Float)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `MessageManagerLib.DisplayStoryPanel`

**Registered by:** no shipped addon

<a id="ev-messagemanager-hidestorypanel"></a>
### MessageManager_HideStoryPanel

*documented under [MessageManagerLib](../libraries/MessageManagerLib.md#ev-messagemanager-hidestorypanel); flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `MessageManagerLib.HideStoryPanel`

**Registered by:** no shipped addon

<a id="ev-mlnodeclick"></a>
### MLNodeClick

*documented under [MLWindow](../libraries/MLWindow.md#ev-mlnodeclick); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-modelloaded"></a>
### ModelLoaded

*documented under [CostumeWindow](../libraries/CostumeWindow.md#ev-modelloaded); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-moduleloaded"></a>
### ModuleLoaded

*documented under [Apollo](../libraries/Apollo.md#ev-moduleloaded)*

Fires when every addon has finished loading.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-modulerestore"></a>
### ModuleRestore

*documented under [Apollo](../libraries/Apollo.md#ev-modulerestore); flags: Deprecated*

*Developer note (from the docs):* This does not seem to be fired anywhere in code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-moneytradelimitchanged"></a>
### MoneyTradeLimitChanged

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [GuildBank](../addons/GuildBank.md), [Mail](../addons/Mail.md), [Trading](../addons/Trading.md)

<a id="ev-mount"></a>
### Mount

*documented under [Unit](../libraries/Unit.md#ev-mount); flags: Incomplete*

An event that gets fired when the player mounts or dismounts

| Parameter | Type | Description |
|---|---|---|
| `bMounted` | Boolean | A boolean that states whether the player is mounting or dismounting |

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** traced (direct)
- server message `ServerVehiclePassengerAdd` (0x86F) — handler fires it directly
- server message `Server089B` (0x89B) — handler fires it directly
- server message `ServerVehiclePassengerRemove` (0x8C7) — handler fires it directly

**Registered by:** [PathTracker](../addons/PathTracker.md)

<a id="ev-mountunlocked"></a>
### MountUnlocked

Fires whenever the player unlocks a new mount.

| Parameter | Type | Description |
|---|---|---|
| `nMountId` | Integer | The id number of the mount that was unlocked. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerUnlockMount` (0x129) — handler fires it directly

**Registered by:** [MountCustomization](../addons/MountCustomization.md)

<a id="ev-mousebuttondown"></a>
### MouseButtonDown

*documented under [Window](../libraries/Window.md#ev-mousebuttondown); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `eMouseButton` | EMouseButton |  |
| `nLastRelativeMouseX` | Integer |  |
| `nLastRelativeMouseY` | Integer |  |
| `bDoubleClick` | Boolean |  |
| `bStopPropagation` | Boolean |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-mousebuttonup"></a>
### MouseButtonUp

*documented under [Window](../libraries/Window.md#ev-mousebuttonup); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `eMouseButton` | EMouseButton |  |
| `nLastRelativeMouseX` | Integer |  |
| `nLastRelativeMouseY` | Integer |  |

**Trigger:** unknown

**Registered by:** [Keybinding](../addons/Keybinding.md)

<a id="ev-mouseenter"></a>
### MouseEnter

*documented under [Window](../libraries/Window.md#ev-mouseenter); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `x` | Integer |  |
| `y` | Integer |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-mouseexit"></a>
### MouseExit

*documented under [Window](../libraries/Window.md#ev-mouseexit); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `x` | Integer |  |
| `y` | Integer |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-mousemove"></a>
### MouseMove

*documented under [Window](../libraries/Window.md#ev-mousemove); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `nLastRelativeMouseX` | Integer |  |
| `nLastRelativeMouseY` | Integer |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-mouseoverunitchanged"></a>
### MouseOverUnitChanged

Fires whenever the mouse is moved over a unit or off of a unit.

| Parameter | Type | Description |
|---|---|---|
| `unitMouseOver` | unit | The unit that the mouse is currently over. This value is nil if the mouse moves off of a unit. |

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ToolTips](../addons/ToolTips.md)

<a id="ev-mousewheel"></a>
### MouseWheel

*documented under [Window](../libraries/Window.md#ev-mousewheel); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `nLastRelativeMouseX` | Integer |  |
| `nLastRelativeMouseY` | Integer |  |
| `fScrollAmount` | Float |  |
| `bConsumeMouseWheel` | Boolean |  |

**Trigger:** unknown

**Registered by:** [Keybinding](../addons/Keybinding.md)

<a id="ev-moviefinished"></a>
### MovieFinished

*documented under [MovieWindow](../libraries/MovieWindow.md#ev-moviefinished); flags: Deprecated, Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon
