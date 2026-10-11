# Events: C

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · **C** · [D](D.md) · [E](E.md) · [F](F.md) · [G](G.md) · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · [P](P.md) · [Q](Q.md) · [R](R.md) · [S](S.md) · [T](T.md) · [U](U.md) · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-canvacuumchange"></a>
### CanVacuumChange

Fires when the player's ability to vacuum nearby loot has changed due to loot dropping, being vacuumed, or being removed from the world.

| Parameter | Type | Description |
|---|---|---|
| `bCanVacuum` | Boolean | Whether or not the ability to vacuum is active. |

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [HUDAlerts](../addons/HUDAlerts.md)

<a id="ev-cardflipped"></a>
### CardFlipped

*flags: Incomplete*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 3 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ProtectedAddons/Gacha](../addons/ProtectedAddons-Gacha.md)

<a id="ev-cashwindowamountchanged"></a>
### CashWindowAmountChanged

*documented under [CashWindow](../libraries/CashWindow.md#ev-cashwindowamountchanged); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-casterresurrectedplayer"></a>
### CasterResurrectedPlayer

Fires when the current player is revived by another player.

| Parameter | Type | Description |
|---|---|---|
| `strCasterName` | String | The name of the player that resurrected the player. |

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** traced (direct)
- server message `ServerResurrectRequest` (0x15B) — handler fires it directly

**Registered by:** [Death](../addons/Death.md)

<a id="ev-challengeabandon"></a>
### ChallengeAbandon

*documented under [ChallengesLib](../libraries/ChallengesLib.md#ev-challengeabandon)*

Fires whenever the player abandons a challenge, clears their challenge data, or reqests that the challenge is abandoned via the ChallengesLib.ShowAbandonChallenge() function

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The id number of the challenge that was abandoned. |
| `strDescription` | String | The challenge's fail message. |

*Argument types passed by the client binary:* `iS` → (Integer, String)

**Trigger:** client-internal
- fired from client code in 3 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Challenges](../addons/Challenges.md) (3), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-challengeabandonconfirmed"></a>
### ChallengeAbandonConfirmed

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [MiniMap](../addons/MiniMap.md)

<a id="ev-challengeactivate"></a>
### ChallengeActivate

*documented under [ChallengesLib](../libraries/ChallengesLib.md#ev-challengeactivate)*

Fires whenever a challenge is activated

| Parameter | Type | Description |
|---|---|---|
| `clgActivated` | Challenge | The challenge that was activated. |

*Argument types passed by the client binary:* `$` → (Challenge)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Challenges](../addons/Challenges.md) (4), [MiniMap](../addons/MiniMap.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-challengearearestriction"></a>
### ChallengeAreaRestriction

Fires when the player attempts to start/retry a challenge while they are outside of the challenge's starting area.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The ID number for the challenge. |
| `strHeader` | String | The challenge's title. |
| `strDescription` | String | The message that should be displayed so the player knows they are outside of the challenge area. |
| `fDuration` | Float | The length of time (in seconds) that the message is displayed. |

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Challenges](../addons/Challenges.md) (2)

<a id="ev-challengecompleted"></a>
### ChallengeCompleted

*documented under [ChallengesLib](../libraries/ChallengesLib.md#ev-challengecompleted)*

Fires whenever the player completes a challenge.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The id number of the challenge. |
| `strHeaderText` | String | The channel's name. |
| `strDescription` | String | The challenge's description text. |
| `nDuration` | Integer | The amount of time (in milliseconds) that the Challenge Complete window will appear on the screen. |

*Argument types passed by the client binary:* `iSSi` → (Integer, String, String, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Challenges](../addons/Challenges.md) (3), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-challengecompletedsound"></a>
### ChallengeCompletedSound

Fires whenever we should play the sound for a completed challenge.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The id number of the challenge that was completed. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Challenges](../addons/Challenges.md)

<a id="ev-challengecooldownactive"></a>
### ChallengeCooldownActive

*flags: NotTested*

Fires when the player attempts to start a challenge that is on cooldown.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The id number of the challenge. |
| `strHeader` | String | The challenge's title. |
| `strErrorMsg` | String | The error message that should be shown for this event. |
| `nDuration` | Integer | The duration that the error message should be shown for (in milliseconds). |

*Developer note (from the docs):* Possibly depricated? It's hard to tell since I think we block the case where we'd receive this event in Lua

*Argument types passed by the client binary:* `iSSi` → (Integer, String, String, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Challenges](../addons/Challenges.md)

<a id="ev-challengefailarea"></a>
### ChallengeFailArea

Fires when a challenge fails because the player left the area.

| Parameter | Type | Description |
|---|---|---|
| `chalFailed` | Challenge | The challenge that was failed. |
| `strHeader` | String | The header for the "Fail" notification. |
| `strDescription` | String | The body of the "Fail" notification. |
| `nDuration` | Integer | How long the "Fail" notification should be shown (in milliseconds). |

*Argument types passed by the client binary:* `$SSi` → (Challenge, String, String, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Challenges](../addons/Challenges.md) (3), [MiniMap](../addons/MiniMap.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-challengefailgeneric"></a>
### ChallengeFailGeneric

Fires if a player fails a challenge for reasons other than time or leaving the area.

| Parameter | Type | Description |
|---|---|---|
| `chalFailed` | Challenge | The challenge that the player failed. |
| `strHeader` | String | The header for the "Fail" notification. |
| `strDescription` | String | The body of the "Fail" notification. |
| `nDuration` | Integer | How long the "Fail" notification should be shown (in milliseconds). |

*Argument types passed by the client binary:* `$SSi` → (Challenge, String, String, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Challenges](../addons/Challenges.md)

<a id="ev-challengefailsound"></a>
### ChallengeFailSound

Fires when the "Fail" sound should be played for a challenge.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The id number for the challenge that the sound is played for. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Challenges](../addons/Challenges.md)

<a id="ev-challengefailtime"></a>
### ChallengeFailTime

Fires when the player fails a challenge due to time running out before any tiers were reached.

| Parameter | Type | Description |
|---|---|---|
| `chalFailed` | Challenge | The challenge that was failed. |
| `strHeader` | String | The header for the "Fail" notification. |
| `strDescription` | String | The body of the "Fail" notification. |
| `nDuration` | Integer | How long the "Fail" notification should be displayed (in milliseconds). |

*Argument types passed by the client binary:* `$SSi` → (Challenge, String, String, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Challenges](../addons/Challenges.md) (3), [MiniMap](../addons/MiniMap.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-challengeflashstartlocation"></a>
### ChallengeFlashStartLocation

*documented under [ChallengesLib](../libraries/ChallengesLib.md#ev-challengeflashstartlocation)*

Fires whenever the player leaves the challenge area and the challenge has a valid start location. It tells the UI that it should attempt to lead the player back to the start location.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The id number for the challenge that fired the event. |
| `strDescription` | String | The message that should be communicated to the player when the UI receives this message. |
| `fDuration` | Float | How long the start location should flash, in seconds. |
| `tLocation` | Table | The coordinates that the player should be directed towards. Fields: `x` Float; `y` Float; `z` Float |

*Argument types passed by the client binary:* `iSfT` → (Integer, String, Float, Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [MiniMap](../addons/MiniMap.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-challengeleftarea"></a>
### ChallengeLeftArea

*documented under [ChallengesLib](../libraries/ChallengesLib.md#ev-challengeleftarea)*

Fires whenever the player leaves the challenge area.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The id number for the challenge that fired the event. |
| `strHeader` | String | The header that should be shown on the challenge tracker after this event is fired. |
| `strDescription` | String | The message that should be shown to the player after the event is fired. |
| `bShow` | Boolean |  |

*Argument types passed by the client binary:* `iSSb` → (Integer, String, String, Boolean)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Challenges](../addons/Challenges.md) (2)

<a id="ev-challengelog-updatesharechallengepreference"></a>
### ChallengeLog_UpdateShareChallengePreference

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Challenges](../addons/Challenges.md)

**Registered by:** [OptionsInterface](../addons/OptionsInterface.md)

<a id="ev-challengelogstartbtn"></a>
### ChallengeLogStartBtn

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Challenges](../addons/Challenges.md)

**Registered by:** no shipped addon

<a id="ev-challengerewardlistready"></a>
### ChallengeRewardListReady

*flags: NotStandard*

Fires when we have the information we need to populate the challenge's rewards.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The challenge that was completed. |
| `nRewardTier` | Integer | The challenge tier that the player completed. 1 is Bronze, 2 is Silver, 3 is Gold. |

*Developer note (from the docs):* We could really use an enum for reward tiers

**Trigger:** unknown

**Registered by:** [Challenges](../addons/Challenges.md)

<a id="ev-challengerewardready"></a>
### ChallengeRewardReady

Fires when the challenge's reward has been determined.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Challenge | The id number of the challenge that was completed. |
| `nReward` | Integer | The reward number that the player received from the challenge. |

**Trigger:** unknown

**Registered by:** [Challenges](../addons/Challenges.md)

<a id="ev-challengeshared"></a>
### ChallengeShared

*flags: NotTested, NotStandard*

Fired when a challenge is shared with the player.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The id number of the challenge being shared. |
| `idSharingPlayer` | Integer | The id number of the player who shared the challenge. |
| `nTimeToAccept` | Integer | The amount of time the player has to accept the challenge (in seconds). |

*Developer note (from the docs):* Is this even possible anymore?

*Argument types passed by the client binary:* `iUi` → (Integer, Unit, Integer) — **differs from the documented parameters: parameter `idSharingPlayer` is documented as Integer but the client passes Unit.**

**Trigger:** traced (direct)
- server message `ServerChallengeShared` (0x0A9) — handler fires it directly

**Registered by:** [Challenges](../addons/Challenges.md)

<a id="ev-challengesharetimedout"></a>
### ChallengeShareTimedOut

*flags: NotTested, NotStandard*

Fires when the player runs out of time to accept a shared challenge.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The id number of the challenge that was shared. |

*Developer note (from the docs):* Is sharing challenges even a thing?

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerChallengeShareTimeout` (0x0AA) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-challengesshow-nohide"></a>
### ChallengesShow_NoHide

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Challenges](../addons/Challenges.md)

**Registered by:** [ProgressLog](../addons/ProgressLog.md)

<a id="ev-challengetierachieved"></a>
### ChallengeTierAchieved

*flags: NotStandard*

Fires whenever the player completes a challenge tier.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The id number of the challenge. |
| `nTierCompleted` | Integer | The challenge tier that was completed. 1 = Bronze, 2 = Silver, 3 = Gold. |

*Developer note (from the docs):* We could really use an enum for the tiers

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Challenges](../addons/Challenges.md) (3)

<a id="ev-challengetimeupdated"></a>
### ChallengeTimeUpdated

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** [Challenges](../addons/Challenges.md)

<a id="ev-challengetypealreadyactive"></a>
### ChallengeTypeAlreadyActive

*documented under [ChallengesLib](../libraries/ChallengesLib.md#ev-challengetypealreadyactive)*

Fires whenever the player activates a challenge when they already have an active challenge of the same type.

| Parameter | Type | Description |
|---|---|---|
| `idActivating` | Integer | The id of the challenge that was activated. |
| `idAbandoned` | Integer | The id of the challenge that was abandoned. |

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-challengeunlocked"></a>
### ChallengeUnlocked

*documented under [ChallengesLib](../libraries/ChallengesLib.md#ev-challengeunlocked)*

Fires whenever a new challenge is unlocked.

| Parameter | Type | Description |
|---|---|---|
| `clgUnlocked` | Challenge | The challenge that was unlocked. |

*Argument types passed by the client binary:* `$` → (Challenge)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Challenges](../addons/Challenges.md) (2), [HUDAlerts](../addons/HUDAlerts.md)

<a id="ev-challengeupdated"></a>
### ChallengeUpdated

Fires whenever progress is made on a challenge, when the player leaves and re-enters a challenge area, and whenever the player selects a challenge reward to receive their tier roll bonus.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The id number of the challenge that was updated. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerChallengeUpdate` (0x0C7) — handler fires it directly

**Registered by:** [Challenges](../addons/Challenges.md) (3), [Inventory](../addons/Inventory.md)

<a id="ev-changeworld"></a>
### ChangeWorld

Fires when the player is moved to a different zone or instance.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerChangeWorld` (0x0AD) — handler fires it directly

**Registered by:** [Housing](../addons/Housing.md) (3), [Abilities](../addons/Abilities.md), [AdventureLevianBay](../addons/AdventureLevianBay.md), [AdventureMalgrave](../addons/AdventureMalgrave.md), [AdventureNorthernWilds](../addons/AdventureNorthernWilds.md), [AdventureWhitevale](../addons/AdventureWhitevale.md), [BuildMap](../addons/BuildMap.md), [Character](../addons/Character.md), [CombatLog](../addons/CombatLog.md), [Costumes](../addons/Costumes.md), [Datachron](../addons/Datachron.md), [DungeonMedals](../addons/DungeonMedals.md), [FloatText](../addons/FloatText.md), [HUDAlerts](../addons/HUDAlerts.md), [Hazards](../addons/Hazards.md), [InstanceSettings](../addons/InstanceSettings.md), [MatchMaker](../addons/MatchMaker.md), [MatchTracker](../addons/MatchTracker.md), [NeighborList](../addons/NeighborList.md), [PathExplorerContent](../addons/PathExplorerContent.md), [PathFrame](../addons/PathFrame.md), [PathSettlerContent](../addons/PathSettlerContent.md), [PathSoldierContent](../addons/PathSoldierContent.md), [PathTracker](../addons/PathTracker.md), [Protogames](../addons/Protogames.md), [PublicEventStats](../addons/PublicEventStats.md), [QuestTracker](../addons/QuestTracker.md), [RecallFrame](../addons/RecallFrame.md), [Sabotage](../addons/Sabotage.md), [StoryPanel](../addons/StoryPanel.md), [TaxiMap](../addons/TaxiMap.md), [Warplots](../addons/Warplots.md), [Who](../addons/Who.md), [XPBar](../addons/XPBar.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-channelupdate-crafting"></a>
### ChannelUpdate_Crafting

*flags: Incomplete*

*Argument types passed by the client binary:* `iT` → (Integer, Table)

**Trigger:** traced (indirect)
- server message `ServerItemAdd` (0x111) — handler fires it through 3 helper calls
- server message `ServerItemStackCountUpdate` (0x17F) — handler fires it through 3 helper calls

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-channelupdate-loot"></a>
### ChannelUpdate_Loot

*flags: Incomplete*

*Argument types passed by the client binary:* `iT` → (Integer, Table)

**Trigger:** traced (indirect)
- server message `ServerChannelUpdateLoot` (0x0DD) — handler fires it through 2 helper calls
- server message `ServerItemAdd` (0x111) — handler fires it through 3 helper calls
- server message `ServerItemStackCountUpdate` (0x17F) — handler fires it through 3 helper calls
- server message `ServerCombatLog` (0x247) — handler fires it through 3 helper calls
- also fired synchronously by Lua API call: `Unit.FloatLootText`

**Registered by:** [LootNotificationWindow](../addons/LootNotificationWindow.md) (2), [ChatLog](../addons/ChatLog.md), [FloatText](../addons/FloatText.md)

<a id="ev-channelupdate-progress"></a>
### ChannelUpdate_Progress

*flags: Incomplete*

*Argument types passed by the client binary:* `iT` → (Integer, Table)

**Trigger:** traced (indirect)
- server message `Msg_0x1A4` (0x1A4) — handler fires it through 2 helper calls
- server message `ServerRewardTrackUpdate` (0x7D5) — handler fires it through 3 helper calls

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-characterback"></a>
### CharacterBack

*documented under [CharacterScreenLib](../libraries/CharacterScreenLib.md#ev-characterback); flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [PreGame/Character](../addons/PreGame-Character.md)

<a id="ev-charactercreated"></a>
### CharacterCreated

Fires when the player's character is first placed in the world.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerPlayerCreate` (0x25E) — handler fires it directly

**Registered by:** [Abilities](../addons/Abilities.md), [ActionBarFrame](../addons/ActionBarFrame.md), [ClassResources](../addons/ClassResources.md), [ContractTracker](../addons/ContractTracker.md), [Death](../addons/Death.md), [HUDAlerts](../addons/HUDAlerts.md), [InterfaceMenuList](../addons/InterfaceMenuList.md), [Inventory](../addons/Inventory.md), [LevelUpUnlocks](../addons/LevelUpUnlocks.md), [MatchMaker](../addons/MatchMaker.md), [MiniMap](../addons/MiniMap.md), [PathExplorerContent](../addons/PathExplorerContent.md), [PathFrame](../addons/PathFrame.md), [PathSettlerContent](../addons/PathSettlerContent.md), [PathSoldierContent](../addons/PathSoldierContent.md), [PopupText](../addons/PopupText.md), [RaidFrameBase](../addons/RaidFrameBase.md), [RaidFrameReady](../addons/RaidFrameReady.md), [RecallFrame](../addons/RecallFrame.md), [SprintMeter](../addons/SprintMeter.md), [TargetFrame](../addons/TargetFrame.md), [WelcomeWindow](../addons/WelcomeWindow.md), [Who](../addons/Who.md), [XPBar](../addons/XPBar.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-charactercreatefailed"></a>
### CharacterCreateFailed

*documented under [CharacterScreenLib](../libraries/CharacterScreenLib.md#ev-charactercreatefailed); flags: DevOnly, Incomplete*

Fires whenever the server rejected the player's attempt at character creation.

*Argument types passed by the client binary:* `i>b` → (Integer, ?>, Boolean)

**Trigger:** inferred from naming
- probably `ServerCharacterCreate` (0x0DC) (name match only; no handler path found)

**Registered by:** [PreGame/Character](../addons/PreGame-Character.md)

<a id="ev-characterdelete"></a>
### CharacterDelete

*documented under [CharacterScreenLib](../libraries/CharacterScreenLib.md#ev-characterdelete); flags: DevOnly, Incomplete*

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** inferred from naming
- probably `ServerCharacterDeleteResult` (0x0E6), `ServerCharacterDeletedInfo` (0x116) (name match only; no handler path found)

**Registered by:** [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md)

<a id="ev-characterdisabled"></a>
### CharacterDisabled

*documented under [CharacterScreenLib](../libraries/CharacterScreenLib.md#ev-characterdisabled); flags: DevOnly, Incomplete*

*Argument types passed by the client binary:* `ib` → (Integer, Boolean)

**Trigger:** inferred from naming
- probably `ServerCharacterDisabled` (0x0E7) (name match only; no handler path found)

**Registered by:** [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md)

<a id="ev-charactereldanaugmentationsreset"></a>
### CharacterEldanAugmentationsReset

*flags: Deprecated, NotImplemented*

*Developer note (from the docs):* Does not seem to fire when resetting the player's AMPs. It is most likely depricated.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerAmpRespecResult` (0x152) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-charactereldanaugmentationsupdated"></a>
### CharacterEldanAugmentationsUpdated

*flags: NotStandard*

Fires whenever the player selects an AMP or purchases an AMP reset.

*Developer note (from the docs):* We may want to rename this event from Eldan Augmentations to AMPs

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerAmpPowerUpdate` (0x1A1) — handler fires it directly
- server message `ServerAmpList` (0x1A3) — handler fires it directly
- server message `Msg_0x6DF` (0x6DF) — handler fires it directly
- also fired synchronously by Lua API calls: `AbilityBook.RespecEldanAugmentations`, `AbilityBook.UpdateEldanAugmentationSpec`

**Registered by:** [Abilities](../addons/Abilities.md), [AbilityAMPs](../addons/AbilityAMPs.md), [AbilityVendor](../addons/AbilityVendor.md)

<a id="ev-characterentitlementupdate"></a>
### CharacterEntitlementUpdate

*flags: Incomplete, NotTested, NotStandard*

*Developer note (from the docs):* Need a way to test this to see how it works.

*Argument types passed by the client binary:* `TSb` → (Table, String, Boolean)

**Trigger:** traced (indirect)
- server message `ServerEntitlement` (0x918) — handler fires it through 2 helper calls
- server message `ServerPlayerCreate` (0x25E) — handler fires it through 3 helper calls

**Registered by:** [AccountInventory](../addons/AccountInventory.md), [BankViewer](../addons/BankViewer.md), [Challenges](../addons/Challenges.md), [Character](../addons/Character.md), [Circles](../addons/Circles.md), [Communities](../addons/Communities.md), [Costumes](../addons/Costumes.md), [CraftingGrid](../addons/CraftingGrid.md), [FloatText](../addons/FloatText.md), [GuildContentRoster](../addons/GuildContentRoster.md), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md), [RealmBankViewer](../addons/RealmBankViewer.md), [Warparty](../addons/Warparty.md)

<a id="ev-characterflagsupdated"></a>
### CharacterFlagsUpdated

Fires whenever the player's state flags are updated. Changing any of the following states will trigger this event: PvP Flag Block Friendships Limit Hazard Rez Ignore Duel Requests Hide Top Guild Holomark Hide Left Guild Holomark Hide Right Guild Holomark Hide Back Guild Holomark Disable Character Display Guild Holomark Near Require Name Change

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerCharacterFlagsUpdated` (0x0FE) — handler fires it directly

**Registered by:** [OptionsInterface](../addons/OptionsInterface.md)

<a id="ev-characterlist"></a>
### CharacterList

*documented under [CharacterScreenLib](../libraries/CharacterScreenLib.md#ev-characterlist); flags: DevOnly, Incomplete*

*Argument types passed by the client binary:* `iTTi` → (Integer, Table, Table, Integer)

**Trigger:** inferred from naming
- probably `ServerCharacterList` (0x117), `ServerGenericUnlockCharacterList` (0x983) (name match only; no handler path found)

**Registered by:** [PreGame/AccountServices](../addons/PreGame-AccountServices.md), [PreGame/Character](../addons/PreGame-Character.md)

<a id="ev-characterrecustomizationresult"></a>
### CharacterRecustomizationResult

*flags: Incomplete*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerCharacterAppearanceResult` (0x145) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-characterrename"></a>
### CharacterRename

*documented under [CharacterScreenLib](../libraries/CharacterScreenLib.md#ev-characterrename); flags: DevOnly, Incomplete*

*Argument types passed by the client binary:* `iS` → (Integer, String)

**Trigger:** inferred from naming
- probably `ServerCharacterRenameResult` (0x14B) (name match only; no handler path found)

**Registered by:** [PreGame/AccountServices](../addons/PreGame-AccountServices.md), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md)

<a id="ev-characterselectfail"></a>
### CharacterSelectFail

*documented under [CharacterScreenLib](../libraries/CharacterScreenLib.md#ev-characterselectfail); flags: DevOnly, Incomplete*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** inferred from naming
- probably `ServerCharacterSelectFail` (0x162) (name match only; no handler path found)

**Registered by:** [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md)

<a id="ev-characterunlockedinlaideldanaugmentation"></a>
### CharacterUnlockedInlaidEldanAugmentation

Fires whenever the player unlocks a new AMP.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `Msg_0x19C` (0x19C) — handler fires it directly
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [AbilityAMPs](../addons/AbilityAMPs.md)

**Registered by:** [Abilities](../addons/Abilities.md), [AbilityAMPs](../addons/AbilityAMPs.md)

<a id="ev-characterwindowhasbeenclosed"></a>
### CharacterWindowHasBeenClosed

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Character](../addons/Character.md)

**Registered by:** no shipped addon

<a id="ev-characterwindowhasbeentoggled"></a>
### CharacterWindowHasBeenToggled

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Character](../addons/Character.md)

**Registered by:** no shipped addon

<a id="ev-chataccounttellfailed"></a>
### ChatAccountTellFailed

Fires whenever the player tries to send an account whisper to an invalid player.

| Parameter | Type | Description |
|---|---|---|
| `channelWhisper` | ChatChannelLib | The chat channel that the player tried to whisper from. This should always be the "Account Whisper" channel. |
| `strName` | String | The name of the player who was intended to receive the account whisper. |

*Argument types passed by the client binary:* `HS` → (ChatChannel, String)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `ChatChannelLib.Send`

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-chataction"></a>
### ChatAction

*flags: NotStandard*

Fires whenever an action is taken on a custom chat channel. These actions include passing the owner of the channel to another player, adding or removing the Moderator status from a player, muting and unmuting a player, kicking a player from the channel, and adding/removing a password to the channel.

| Parameter | Type | Description |
|---|---|---|
| `channelSource` | ChatChannelLib | The channel that the action was applied to. |
| `eAction` | Integer | The action that fired the event. This value lines up with the ChatSystemLib.ChatChannelAction set of constants. |
| `strActor` | String | The player who performed the action. |
| `strActedOn` | String | The target of the action. |

*Developer note (from the docs):* ChatSystemLib.ChatChannelAction should be an enum, not int constants

*Argument types passed by the client binary:* `HiSS` → (ChatChannel, Integer, String, String)

**Trigger:** traced (direct)
- server message `ServerChatAction` (0x1B5) — handler fires it directly

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-chatflag"></a>
### ChatFlag

*flags: Incomplete, NotTested, NotStandard*

*Developer note (from the docs):* Unsure if this is a thing. We aren't handling it anywhere in Lua and there's no API calls to get the channel's flags

*Argument types passed by the client binary:* `H` → (ChatChannel)

**Trigger:** traced (direct)
- server message `ServerChatFlag` (0x1B7) — handler fires it directly

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-chatjoin"></a>
### ChatJoin

Fires when the player joins a chat channel.

| Parameter | Type | Description |
|---|---|---|
| `chanJoined` | ChatChannelLib | The chat channel that the character just joined. |

*Argument types passed by the client binary:* `H` → (ChatChannel)

**Trigger:** traced (direct)
- server message `ServerChatJoin` (0x1BC) — handler fires it directly

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-chatjoinresult"></a>
### ChatJoinResult

*flags: NotStandard*

Fires whenever the player fails to join a channel.

| Parameter | Type | Description |
|---|---|---|
| `chanJoin` | ChatChannelLib | The channel that the player attempted to join. |
| `eResult` | Integer | The reason why the player failed to join the channel. This value lines up with the ChatSystemLib.ChatChannelResult system of int constants. |

*Developer note (from the docs):* We need an enum for ChatSystemLib.ChatChannelResult

*Argument types passed by the client binary:* `Si` → (String, Integer)

**Trigger:** traced (direct)
- server message `ServerChatJoinResult` (0x1BB) — handler fires it directly

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-chatleave"></a>
### ChatLeave

Fires when the player leaves or is kicked from a chat channel.

| Parameter | Type | Description |
|---|---|---|
| `chanLeft` | ChatChannelLib | The channel that the player left. |
| `bKicked` | Boolean | Whether or not the player was kicked from the channel |
| `bBanned` | Boolean | Whether or not the player was banned from the channel. |

*Argument types passed by the client binary:* `Hbb` → (ChatChannel, Boolean, Boolean)

**Trigger:** traced (direct)
- server message `ServerChatLeave` (0x1BF) — handler fires it directly

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-chatlist"></a>
### ChatList

*flags: NotTested, NotStandard*

Fired in response to the ChatChannel:RequestMembers() function. Passes the channel that was polled for its members.

| Parameter | Type | Description |
|---|---|---|
| `channelSource` | ChatChannel | The channel that is being polled for its members. |

*Developer note (from the docs):* Is this still needed since we have the channel:GetMembers() function? We still have a handler for it, but nothing is calling Channel:RequestMembers() anymore.

*Argument types passed by the client binary:* `H` → (ChatChannel)

**Trigger:** traced (direct)
- server message `ServerChatList` (0x1C0) — handler fires it directly

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-chatmessage"></a>
### ChatMessage

*flags: NotStandard*

Fires when a message is sent on a chat channel

| Parameter | Type | Description |
|---|---|---|
| `channelSource` | ChatChannel | The channel where the message should be displayed. |
| `tMessageInfo` | Table |  Fields: `bAutoResponse` Boolean; `bGM` Boolean; `bSelf` Boolean; `strSender` String; `strRealmName` String; `nPresenceState` Integer; `arMessageSegments` Table; `unitSource` Unit; `bShowChatBubble` Boolean; `bCrossFaction` Boolean; `nReportId` Integer |

*Argument types passed by the client binary:* `HT` → (ChatChannel, Table)

**Trigger:** traced (indirect)
- server message `ServerChat` (0x1C8) — handler fires it through 2 helper calls
- also fired synchronously by Lua API calls: `ChatSystemLib.PostOnChannel`, `ChatChannelLib.Post`

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-chatreply"></a>
### ChatReply

Fires when the player uses the ChatReply keybinding.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-chatresult"></a>
### ChatResult

*flags: NotStandard*

Fires when there is an error with a chat message that the player tried to send.

| Parameter | Type | Description |
|---|---|---|
| `channelSource` | ChatChannel | The channel where the original message was sent. |
| `eResult` | Integer | The error with the message that was sent. This value lines up with the ChatSystemLib.ChatChannelResult constants. |

*Developer note (from the docs):* Enum for ChatSystemLib.ChatChannelResult constants?

*Argument types passed by the client binary:* `Hi` → (ChatChannel, Integer)

**Trigger:** traced (direct)
- server message `ServerChatResult` (0x1D3) — handler fires it directly
- also fired synchronously by Lua API call: `ChatChannelLib.Send`

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-chatrewhisper"></a>
### ChatReWhisper

*flags: NotImplemented, NotTested*

Fires when the Chat Re-Whisper keybinding is pressed.

*Developer note (from the docs):* We are not using this at the moment, making the keybinding do nothing.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-chattellfailed"></a>
### ChatTellFailed

Fires whenever the player makes an unsuccessful tell

| Parameter | Type | Description |
|---|---|---|
| `channelSource` | ChatChannel | The channel that the player attempted to use for the failed tell. This is likely the Whisper channel. |
| `strName` | String | The name of the player you attempted to send a whisper to. |

*Argument types passed by the client binary:* `HS` → (ChatChannel, String)

**Trigger:** traced (direct)
- server message `ServerChatWhisperFail` (0x1D9) — handler fires it directly

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-chatzone"></a>
### ChatZone

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-chatzonechange"></a>
### ChatZoneChange

Fires when the Zone channel changes, such as when a player moves from one zone to another.

| Parameter | Type | Description |
|---|---|---|
| `strNewZone` | String | The name of the new zone that the player has moved into. |

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** traced (direct)
- server message `ServerChatZoneChange` (0x1DA) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-cinematicscancel"></a>
### CinematicsCancel

*flags: Deprecated*

| Parameter | Type | Description |
|---|---|---|
| `nParam` | Integer |  |

*Developer note (from the docs):* This event doesn't seem to be called anywhere in C++

**Trigger:** unknown

**Registered by:** [Cinematics](../addons/Cinematics.md)

<a id="ev-cinematicsnotify"></a>
### CinematicsNotify

*flags: Deprecated*

Notifies the player that a cinematic is starting

| Parameter | Type | Description |
|---|---|---|
| `strMessage` | String | The notification message that should be displayed. |
| `idParam` | Integer | The message's id. |

*Developer note (from the docs):* Event doesn't seem to be fired.

*Argument types passed by the client binary:* `Si` → (String, Integer)

**Trigger:** traced (direct)
- server message `ServerCinematicNotify` (0x232) — handler fires it directly

**Registered by:** [Cinematics](../addons/Cinematics.md)

<a id="ev-citydirectionclear"></a>
### CityDirectionClear

*flags: NotTested*

Removes the specified direction marker from the map.

| Parameter | Type | Description |
|---|---|---|
| `idDirection` | Integer | The ID number for the direction that should be cleared. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 3 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API calls: `GameLib.MarkCityDirection`, `GameLib.ClearCityDirection`

**Registered by:** no shipped addon

<a id="ev-citydirectionmarked"></a>
### CityDirectionMarked

Fires when a city direction marker is displayed on the map / minimap

| Parameter | Type | Description |
|---|---|---|
| `tLocationInfo` | Table |  Fields: `idDestination` Integer; `eType` GameLib.CityDirectionType; `strName` String; `tLoc` Table |

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [MiniMap](../addons/MiniMap.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-citydirectionsclose"></a>
### CityDirectionsClose

Fires when the City Directions UI closes.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `CityDirections` (0x51) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [ZoneMap](../addons/ZoneMap.md)

<a id="ev-citydirectionslist"></a>
### CityDirectionsList

Fires when the player interacts with a guard in a capital city.

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ZoneMap](../addons/ZoneMap.md)

<a id="ev-clearspellthreshold"></a>
### ClearSpellThreshold

Fires when the "Window of Opportunity" for spells with multiple uses (ex. Stalker's Nano Field, Esper's Psychic Frenzy) should close. This can happen either because the timer ran out, the player used another ability, or the player activated the max number of times.

| Parameter | Type | Description |
|---|---|---|
| `idSpell` | Integer | The id number of the spell whose threshold needs to close. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (indirect)
- server message `ServerChangeWorld` (0x0AD) — handler fires it through 2 helper calls
- server message `ServerSpellThresholdClear` (0x814) — handler fires it through 2 helper calls

**Registered by:** [CastBar](../addons/CastBar.md)

<a id="ev-closeallopenaccountwindows"></a>
### CloseAllOpenAccountWindows

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md)

**Registered by:** [PreGame/AccountServices](../addons/PreGame-AccountServices.md)

<a id="ev-closecommdisplay"></a>
### CloseCommDisplay

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Datachron](../addons/Datachron.md)

**Registered by:** [CommDisplay](../addons/CommDisplay.md)

<a id="ev-closecraftingwindow"></a>
### CloseCraftingWindow

Fired when the UI explicity calls the Event_CloseCraftingWindow() function.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `Global.Event_CloseCraftingWindow`

**Registered by:** no shipped addon

<a id="ev-closedialog"></a>
### CloseDialog

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (2), [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md)

<a id="ev-closeneedsfunds"></a>
### CloseNeedsFunds

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

**Registered by:** [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-closestore"></a>
### CloseStore

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [PreGame/Character](../addons/PreGame-Character.md), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md)

**Registered by:** [PreGame/Microstore](../addons/PreGame-Microstore.md)

<a id="ev-closetradeskilltrainerwindow"></a>
### CloseTradeskillTrainerWindow

Fired if the player interacts with another unit while interacting with a tradeskill trainer. It's also fired when the Event_CloseTradeskillTrainerWindow() function is called in Lua.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `TradeskillTrainer` (0x2B) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- also fired synchronously by Lua API call: `Global.Event_CloseTradeskillTrainerWindow`

**Registered by:** [TradeskillTrainer](../addons/TradeskillTrainer.md)

<a id="ev-closevendorwindow"></a>
### CloseVendorWindow

Fired when the player interacts with another unit while the Vendor UI is up, moves out of range of a vendor while the Vendor UI is open, or the Event_CloseVendorWindow() function is explicitly called in Lua.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `Vendor` (0x31) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- also fired synchronously by Lua API call: `Global.Event_CloseVendorWindow`

**Registered by:** [BankViewer](../addons/BankViewer.md), [Costumes](../addons/Costumes.md), [RealmBankViewer](../addons/RealmBankViewer.md), [TaxiMap](../addons/TaxiMap.md), [Vendor](../addons/Vendor.md)

<a id="ev-codexwindowhasbeenclosed"></a>
### CodexWindowHasBeenClosed

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ProgressLog](../addons/ProgressLog.md)

**Registered by:** [Challenges](../addons/Challenges.md)

<a id="ev-colorchanged"></a>
### ColorChanged

*flags: NotTested, NotStandard*

Fired whent he player selects a color from the ColorPicker window

| Parameter | Type | Description |
|---|---|---|
| `crNewColor` | CColor | The color that was selected when this event was fired. |

*Developer note (from the docs):* Uses CColor instead of ApolloColor

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-combatfloaters-configure"></a>
### CombatFloaters_Configure

*flags: Deprecated*

Fires when the player uses the /cfconfig command in chat

*Developer note (from the docs):* We aren't using this anywhere in Lua. Do we still want to keep it?

**Trigger:** unknown

**Registered by:** `CombatFloaterConfig.lua`

<a id="ev-combatlogabsorption"></a>
### CombatLogAbsorption

Fires whenever a unit is granted an absorb shield.

| Parameter | Type | Description |
|---|---|---|
| `tCombatLogInfo` | Table |  Fields: `unitCaster` Unit; `unitCasterOwner` Unit; `unitTarget` Unit; `unitTargetOwner` Unit; `eCombatResult` GameLib.CodeEnumCombatResult; `splCallingSpell` Spell; `nAmount` Integer |

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogbuildswitch"></a>
### CombatLogBuildSwitch

Fires when the player switches to a different action set.

| Parameter | Type | Description |
|---|---|---|
| `tLogInfo` | Table |  Fields: `unitCaster` Unit; `nNewSpecIndex` Integer |

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogccstate"></a>
### CombatLogCCState

*flags: NotStandard*

Fires whenever a player enters a crowd control state.

| Parameter | Type | Description |
|---|---|---|
| `tLogInfo` | Table |  Fields: `unitCaster` Unit; `unitCasterOwner` Unit; `unitTarget` Unit; `unitTargetOwner` Unit; `eCombatResult` GameLib.CodeEnumCombatResult; `splCallingSpell` Spell; `eState` Unit.CodeEnumCCState; `bRemoved` Boolean; `strState` String; `strTriggerCapCategory` String; `bHideFloater` Boolean; `nInterruptArmorHit` Integer; `eResult` CombatFloaterLib.CodeEnumCCStateApplyRulesResult |

*Developer note (from the docs):* Why does bHideFloater usually return nil instead of false?

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** inferred from naming
- probably `ServerCombatLog` (0x247) (name match only; no handler path found)

**Registered by:** [CombatLog](../addons/CombatLog.md), [FloatText](../addons/FloatText.md)

<a id="ev-combatlogccstatebreak"></a>
### CombatLogCCStateBreak

Fires when the player breaks out of a CC state.

| Parameter | Type | Description |
|---|---|---|
| `tLogInfo` | Table |  Fields: `unitCaster` Unit; `unitCasterOwner` Unit; `eState` Unit.CodeEnumCCState; `strState` String |

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** inferred from naming
- probably `ServerCombatLog` (0x247) (name match only; no handler path found)

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogcrafting"></a>
### CombatLogCrafting

*flags: Deprecated*

Fires when the player finishes crafting an item using a non-simple craft schematic.

| Parameter | Type | Description |
|---|---|---|
| `tLogInfo` | Table |  Fields: `unitCaster` Unit; `itemCrafted` Item |

**Trigger:** inferred from naming
- probably `ServerCombatLog` (0x247) (name match only; no handler path found)

**Registered by:** no shipped addon

<a id="ev-combatlogdamage"></a>
### CombatLogDamage

*flags: NotStandard*

Fires when a unit takes damage.

| Parameter | Type | Description |
|---|---|---|
| `tLogInfo` | Table |  Fields: `unitCaster` Unit; `unitCasterOwner` Unit; `unitTarget` Unit; `unitTargetOwner` Unit; `eCombatResult` GameLib.CodeEnumCombatResult; `splCallingSpell` Spell; `nDamageAmount` Integer; `nRawDamage` Integer; `eDamageType` GameLib.CodeEnumDamageType; `nShield` Integer; `nAbsorbtion` Integer; `nOverkill` Integer; `bTargetVulnerable` Boolean; `bTargetKilled` Boolean; `bPeriodic` Boolean; `eEffectType` Integer |

*Developer note (from the docs):* ESpellEffectType needs to be exposed to Apollo. Need to find out wtf nRawDamage is.

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** inferred from naming
- probably `ServerCombatLog` (0x247) (name match only; no handler path found)

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogdamageshields"></a>
### CombatLogDamageShields

*flags: Incomplete*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** inferred from naming
- probably `ServerCombatLog` (0x247) (name match only; no handler path found)

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogdatacube"></a>
### CombatLogDatacube

*flags: NotStandard*

Fires when the player interacts with a datacube, journal, or TFBTF entry in the world.

| Parameter | Type | Description |
|---|---|---|
| `tLogInfo` | Table |  Fields: `unitCaster` Unit; `eDatacubeType` Integer; `bHasPieces` Boolean |

*Developer note (from the docs):* Need to change DatacubeLib.DatacubeType int contstants to enums.

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-combatlogdeath"></a>
### CombatLogDeath

*flags: NotStandard*

Fires when the player dies.

| Parameter | Type | Description |
|---|---|---|
| `tLogInfo` | Table |  Fields: `unitCaster` Unit |

*Developer note (from the docs):* Why are we returning a table with only one element?

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogdeflect"></a>
### CombatLogDeflect

Fires when a unit deflects an attack.

| Parameter | Type | Description |
|---|---|---|
| `tLogInfo` | Table |  Fields: `unitCaster` Unit; `unitCasterOwner` Unit; `unitTarget` Unit; `unitTargetOwner` Unit; `eCombatResult` GameLib.CodeEnumCombatResult; `splCallingSpell` Spell |

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogdelaydeath"></a>
### CombatLogDelayDeath

*flags: Incomplete*

Fires when death missed his bus?

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogdispel"></a>
### CombatLogDispel

*flags: Deprecated, NotStandard*

Fires when a buff or debuff is dispelled.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit that used the spell that triggered the event. |
| `unitCasterOwner` | Unit | The unit who owns unitCaster. This only applies if unitCaster is a pet. |
| `unitTarget` | Unit | The unit that the buff/debuff was dispelled from. |
| `unitTargetOwner` | Unit | The unit that owns unitTarget. This only applies if unitTarget is a pet. |
| `bRemoveSingleInstance` | Boolean | Whether or not a single stack of the buff is removed. |
| `nInstancesRemoved` | Integer | The number of stacks of the buff that are removed from the unit. |
| `splRemovedSpell` | Spell | The spell that was removed from the unit. |

*Developer note (from the docs):* Is this used anymore? Why have bRemoveSingleInstance if we're listing the number removed?

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: the client passes a single table; the documented parameters are presumably its fields.**

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogdurabilityloss"></a>
### CombatLogDurabilityLoss

*flags: Deprecated, NotStandard*

Fires when a player's equipment loses a point of durability.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit wearing the equipment that lost durability. This will always be the current player. |
| `nAmount` | Integer | The amount of durability that was lost. |

*Developer note (from the docs):* Does not appear to be fired anymore?

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: the client passes a single table; the documented parameters are presumably its fields.**

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogelderpointslimitreached"></a>
### CombatLogElderPointsLimitReached

Fires when the player reaches the daily cap of elder points.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit that reached their Elder Point Cap. This should always be the current player. |

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: parameter `unitCaster` is documented as Unit but the client passes Table.**

**Trigger:** inferred from naming
- probably `ServerCombatLog` (0x247) (name match only; no handler path found)

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogendgamecurrencies"></a>
### CombatLogEndGameCurrencies

*flags: Deprecated*

Fires whenever the player gains non-credit currencies.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit that gained the currency. This is always the current player. |
| `monLoot` | Money | The currency that was gained. |

**Trigger:** inferred from naming
- probably `ServerCombatLog` (0x247) (name match only; no handler path found)

**Registered by:** no shipped addon

<a id="ev-combatlogexperience"></a>
### CombatLogExperience

Fires whenever the player gaines experience or elder points.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit that gained the experience or elder points. This will always be the current player. |
| `nXP` | Integer | The base amount of experience gained. |
| `nRestXP` | Integer | The amount of experience gained from the player's rested bonus. |
| `nEP` | Integer | The amount of elder points the player gained. |
| `nRestEP` | Integer | The amount of elder points gained from the player's rested bonus. |

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: the client passes a single table; the documented parameters are presumably its fields.**

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogextracting"></a>
### CombatLogExtracting

*flags: Deprecated, Incomplete*

*Developer note (from the docs):* What fires this?

**Trigger:** inferred from naming
- probably `ServerCombatLog` (0x247) (name match only; no handler path found)

**Registered by:** no shipped addon

<a id="ev-combatlogfallingdamage"></a>
### CombatLogFallingDamage

Fires whenever the player takes fall damage

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit that took the falling damage. This should always be the current player. |
| `nAmount` | Integer | The amount of damage the player took. |

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: the client passes a single table; the documented parameters are presumably its fields.**

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogheal"></a>
### CombatLogHeal

Fires whenever a unit gets healed.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit who used the spell that caused the heal. |
| `unitCasterOwner` | Unit | The owner of unitCaster. This only applies if unitCaster is a pet. |
| `unitTarget` | Unit | The unit that received the heal. |
| `unitTargetOwner` | Unit | The unit that owns unitTarget. This only applies if unitTarget is a pet. |
| `nHealAmount` | Integer | The amount missing health that was healed for the target. This value does not include overheals. |
| `nOverheal` | Integer | The amount of overhealing done by the spell. |
| `eCombatResult` | GameLib.CodeEnumCombatResult | A number representing any special things that went on with the spell, such as a critical hit. |
| `splCallingSpell` | Spell | The spell that was used for the heal. |
| `eEffectType` | Spell.CodeEnumSpellEffectType | The effect the spell has on the target. |

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: the client passes a single table; the documented parameters are presumably its fields.**

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatloghealingabsorption"></a>
### CombatLogHealingAbsorption

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogimmunity"></a>
### CombatLogImmunity

*flags: Incomplete*

*Developer note (from the docs):* Unsure of a case where this will fire.

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md), [FloatText](../addons/FloatText.md)

<a id="ev-combatloginterrupted"></a>
### CombatLogInterrupted

Fires when a unit is interrupted by a spell. This includes if the player interrupted their own spell cast.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit that cast the spell that caused the interrupt. |
| `unitCasterOwner` | Unit | The owner of unitCaster. This only applies if unitCaster is a pet. |
| `unitTarget` | Unit | The unit that was interrupted. |
| `unitTargetOwner` | Unit | The owner of unitTarget. This only applies if unitTarget is a pet. |
| `eCombatResult` | Integer | The result the spell that was used. |
| `splCallingSpell` | Spell | The spell that was interrupted. |
| `splInterruptingSpell` | Spell | The spell that caused the interrupt. |
| `eCastResult` | Spell.CodeEnumCastResult | Explains why the spell was interrupted. |
| `strCastResult` | String | A string explaining why the spell was interrupted. |

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: the client passes a single table; the documented parameters are presumably its fields.**

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogitemdestroy"></a>
### CombatLogItemDestroy

*flags: Deprecated*

Fires when the player destroys an item.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit that destroyed the item. |
| `itemDestroyed` | Item | The item that was destroyed. |

**Trigger:** inferred from naming
- probably `ServerCombatLog` (0x247) (name match only; no handler path found)

**Registered by:** no shipped addon

<a id="ev-combatlogkillpvp"></a>
### CombatLogKillPVP

*flags: NotStandard*

Fires when a player assists in a PvP kill.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit that assisted in the kill. |
| `unitCasterOwner` | Unit | The unit that owns unitCaster. This only applies if unitCaster is a pet. |
| `unitTarget` | Unit | The unit that was killed in PvP. |
| `unitTargetOwner` | Unit | The unit that owns unitTarget. This only applies if unitTarget was a pet. |
| `eCombatResult` | GameLib.CodeEnumCombatResult | The result of using the ability. |
| `splCallingSpell` | Spell | The spell that killed the player. |

*Developer note (from the docs):* Description based on use in CombatLog. If it's wrong, then we should look into it.

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: the client passes a single table; the documented parameters are presumably its fields.**

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogkillstreak"></a>
### CombatLogKillStreak

Fires when the player gets multiple kills in quick succession.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit that got the kill streak. This should either be the current player or one of their pets. |
| `unitCasterOwner` | Unit | The unit that owns unitCaster. This only applies if unitCaster is a pet. |
| `eStatType` | CombatFloater.CodeEnumCombatMomentum | The type of streak the player is on. |
| `nStreakAmount` | Integer | The player's current streak count. |

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: the client passes a single table; the documented parameters are presumably its fields.**

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatloglas"></a>
### CombatLogLAS

Fires when a player changes their Limited Action Set.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit that changed their Limited Action Set. This should always be the current player. |

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: parameter `unitCaster` is documented as Unit but the client passes Table.**

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatloglifesteal"></a>
### CombatLogLifeSteal

*flags: Incomplete*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogloot"></a>
### CombatLogLoot

*flags: Deprecated*

Fires whenever a player loots money or an item. This will fire for each visible "item" looted in the world and each item distributed to the player via the group's looting system.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit that received the money or item. |
| `monLoot` | Money | The money object for the money that was looted. If there was no money looted, this will be nil. |
| `itemLoot` | Item | The item that was looted. If no item was looted in this event, this will be nil. |
| `nItemAmount` | Integer | The stack size of itemLooted for this event. If money was looted in this event and not an item, this value will be 0. |

**Trigger:** inferred from naming
- probably `ServerCombatLog` (0x247) (name match only; no handler path found)

**Registered by:** no shipped addon

<a id="ev-combatlogmodifying"></a>
### CombatLogModifying

*flags: NotStandard*

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit that fired this event. |
| `itemHost` | Item |  |
| `itemRemoved` | Item |  |
| `itemAdded` | Item |  |

*Developer note (from the docs):* Unknown functionality. Possibly depricated.

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: the client passes a single table; the documented parameters are presumably its fields.**

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [ChatLog](../addons/ChatLog.md), [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogmodifyinterruptarmor"></a>
### CombatLogModifyInterruptArmor

Fires whenever a player gains or loses interrupt armor.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit who caused a player's interrupt armor to change |
| `unitCasterOwner` | Unit | The owner of unitCaster. This is nil if unitCaster is not a pet. |
| `unitTarget` | Unit | The unit whose interrupt armor was changed. |
| `unitTargetOwner` | Unit | The player who owns unitTarget. This is nil if unitTarget is not a pet. |
| `nAmount` | Integer | The change in the unit's interrupt armor. |

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: the client passes a single table; the documented parameters are presumably its fields.**

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogmount"></a>
### CombatLogMount

Fires if the player mounts or dismounts.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The player that mounted. |
| `bDismounted` | Boolean | Whether or not the player dismounted. |

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: the client passes a single table; the documented parameters are presumably its fields.**

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogmultiheal"></a>
### CombatLogMultiHeal

*flags: Incomplete*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** inferred from naming
- probably `ServerCombatLog` (0x247) (name match only; no handler path found)

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogmultihit"></a>
### CombatLogMultiHit

*flags: Incomplete*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** inferred from naming
- probably `ServerCombatLog` (0x247) (name match only; no handler path found)

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogmultihitshields"></a>
### CombatLogMultiHitShields

*flags: Incomplete*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** inferred from naming
- probably `ServerCombatLog` (0x247) (name match only; no handler path found)

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogpet"></a>
### CombatLogPet

Fires whenever a player summons or despawns a pet, or a pet dies.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit who used the ability to summon, kill, or despawn the pet. |
| `unitTarget` | Unit | The pet that was spawned. |
| `unitTargetOwner` | Unit | The unit that owns the pet. This is the current player. |
| `bDismissed` | Boolean | Whether or not the pet was despawned. |
| `bKilled` | Boolean | Whether or not the pet was killed. |
| `eCombatResult` | GameLib.CodeEnumCombatResult | The end result of the spell that was used. |

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: the client passes a single table; the documented parameters are presumably its fields.**

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogreflect"></a>
### CombatLogReflect

*flags: Incomplete*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogresurrect"></a>
### CombatLogResurrect

Fires whenever the player is rezzed. This includes all methods of resurrection.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit that was resurrected. |

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: parameter `unitCaster` is documented as Unit but the client passes Table.**

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogstealth"></a>
### CombatLogStealth

Fires whenever the player enters or leaves stealth.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit whose stealth state has changed. |
| `bExiting` | Boolean | Whether or not the player left stealth. |

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: the client passes a single table; the documented parameters are presumably its fields.**

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogstring"></a>
### CombatLogString

*flags: NotTested*

Fires whenever a string is directly written in the combat log. This event will always accompany another combat log event

| Parameter | Type | Description |
|---|---|---|
| `strLogMessage` | String | The message printed to the combat log. |

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** inferred from naming
- probably `ServerCombatLog` (0x247) (name match only; no handler path found)

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogtransference"></a>
### CombatLogTransference

Fires whenever a spell does damage and heals the user at the same time.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit who used the spell that triggered the event. |
| `unitCasterOwner` | Unit | The player that owns unitCaster. This only applies if unitCaster was a pet. |
| `unitTarget` | Unit | The unit that was affected by the spell that triggered this event. |
| `unitTargetOwner` | Unit | The unit who owns unitTarget. This only applies if unitTarget is a pet. |
| `eCombatResult` | GameLib.CodeEnumCombatResult | The effect of the spell that triggered the event. |
| `splCallingSpell` | Spell | The spell that triggered the event. |
| `nDamageAmount` | Integer | The amount of damage done to unitTarget. |
| `eDamageType` | GameLib.CodeEnumDamageType | The type of damage done by the spell. |
| `nShield` | Integer | The amount of damage done to the target's shields. |
| `nAbsorption` | Integer | The amount of damage done to the target's absorption shield. |
| `nOverkill` | Integer | The amount of damage done over the target's max health. |
| `bTargetVulnerable` | Boolean | Whether or not the target is in a "Moment of Opportunity" state. |
| `tHealData` | Table[] |  Fields: `nHealAmount` Integer; `eVitalType` GameLib.CodeEnumVital; `nOverheal` Integer |

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: the client passes a single table; the documented parameters are presumably its fields.**

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 3 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatlogvitalmodifier"></a>
### CombatLogVitalModifier

*flags: Deprecated, NotTested, NotStandard*

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit that used the spell that caused the event to fire. |
| `unitCasterOwner` | Unit | The unit that owns unitCaster. This only applies if unitCaster is a pet. |
| `unitTarget` | Unit | The unit that was the target of the spell. |
| `unitTargetOwner` | Unit | The unit that owns unitTarget. This only applies if unitTarget is a pet. |
| `eCombatResult` | GameLib.CodeEnumCombatResult | The spell's effect on the target. |
| `splCallingSpell` | Spell | The spell that caused the event to fire. |
| `nAmount` | Integer | How much the specified vital is modified by. |
| `eVitalType` | GameLib.CodeEnumVital | The vital that is modified. |
| `bShowCombatLog` | Boolean | Whether or not this event should appear in the combat log. |

*Developer note (from the docs):* Unsure what fires this.

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: the client passes a single table; the documented parameters are presumably its fields.**

**Trigger:** traced (indirect)
- server message `ServerCombatLog` (0x247) — handler fires it through 2 helper calls

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-combatmomentum"></a>
### CombatMomentum

Fires whenever one of the player's "momentum" bonuses increases.

| Parameter | Type | Description |
|---|---|---|
| `eType` | CombatFloater.CodeEnumCombatMomentum | The type of momentum bonus that was increased. |
| `nCount` | Integer | The current count for the momentum bonus. |
| `strMessage` | String | A string for displaying the event. |

*Argument types passed by the client binary:* `iiS` → (Integer, Integer, String)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-comboboxselectionchanged"></a>
### ComboBoxSelectionChanged

*documented under [ComboBox](../libraries/ComboBox.md#ev-comboboxselectionchanged); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-comboboxselectionchanging"></a>
### ComboBoxSelectionChanging

*documented under [ComboBox](../libraries/ComboBox.md#ev-comboboxselectionchanging); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-commdisplay-closed"></a>
### CommDisplay_Closed

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [CommDisplay](../addons/CommDisplay.md)

**Registered by:** [Datachron](../addons/Datachron.md)

<a id="ev-commdisplayquesttext"></a>
### CommDisplayQuestText

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Datachron](../addons/Datachron.md)

**Registered by:** [CommDisplay](../addons/CommDisplay.md)

<a id="ev-commdisplayregulartext"></a>
### CommDisplayRegularText

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Datachron](../addons/Datachron.md)

**Registered by:** [CommDisplay](../addons/CommDisplay.md)

<a id="ev-commitcustomizationchangesresult"></a>
### CommitCustomizationChangesResult

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-commitcustomizationchangesresult); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-commodityauctionfilledpartial"></a>
### CommodityAuctionFilledPartial

Fires whenever a buy or sell order on the Commodities Exchange is partially filled by another player.

| Parameter | Type | Description |
|---|---|---|
| `nFilledCount` | Integer | How many items in the order were actually bought or sold. |
| `orderFilled` | CommodityOrder | The order that was partially filled. |

*Argument types passed by the client binary:* `di` → (CommodityOrder, Integer) — **differs from the documented parameters: parameter `nFilledCount` is documented as Integer but the client passes CommodityOrder.**

**Trigger:** traced (direct)
- server message `ServerCommodityAuctionFilledPartial` (0x24A) — handler fires it directly

**Registered by:** [MarketplaceListings](../addons/MarketplaceListings.md)

<a id="ev-commodityauctionremoved"></a>
### CommodityAuctionRemoved

Fires whenever a buy or sell order is removed from the Commodities Exchange.

| Parameter | Type | Description |
|---|---|---|
| `eReason` | MarketplaceLib.AuctionEventType | The reason the auction was removed from the Commodities Exchange. This will either be Fill, Expire, or Cancel. |
| `orderRemoved` | CommodityOrder | The order that was removed from the Commodities Exchange. |

*Argument types passed by the client binary:* `id` → (Integer, CommodityOrder)

**Trigger:** inferred from naming
- probably `ServerCommodityAuctionRemoved` (0x24B) (name match only; no handler path found)

**Registered by:** [MarketplaceCommodity](../addons/MarketplaceCommodity.md), [MarketplaceListings](../addons/MarketplaceListings.md)

<a id="ev-commodityauctionsdisabled"></a>
### CommodityAuctionsDisabled

*flags: NotTested*

Fired when the Commodity Exchange gets disabled or enabled.

| Parameter | Type | Description |
|---|---|---|
| `bDisabled` | Boolean | Whether or not this event was fired because the Commodity Exchange is disabled. |

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** traced (indirect)
- server message `ServerMarketplaceStatus` (0x640) — handler fires it through 2 helper calls

**Registered by:** no shipped addon

<a id="ev-commodityinforesults"></a>
### CommodityInfoResults

Fires for each item returned by MarketplaceLib.RequestCommodityInfo(). It contains information on all of the buy and sell orders out for the item.

| Parameter | Type | Description |
|---|---|---|
| `idItem` | Integer | The id number for the item that the results are referencing. |
| `tStats` | Table |  Fields: `nBuyOrderCount` Integer; `nSellOrderCount` Integer; `arBuyOrderPrices` Table; `arSellOrderPrices` Table |
| `arOrders` | CommodityOrder[] | A listing of all of the buy and sell orders open for the item. |

*Argument types passed by the client binary:* `iTT` → (Integer, Table, Table) — **differs from the documented parameters: parameter `arOrders` is documented as CommodityOrder but the client passes Table.**

**Trigger:** traced (direct)
- server message `ServerCommodityInfoResults` (0x24C) — handler fires it directly

**Registered by:** [MarketplaceCommodity](../addons/MarketplaceCommodity.md)

<a id="ev-communicator-endincoming"></a>
### Communicator_EndIncoming

*documented under [CommunicatorLib](../libraries/CommunicatorLib.md#ev-communicator-endincoming)*

Fires when an incoming communicator times out and becomes a "missed call"

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 3 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API calls: `CommunicatorLib.CallContact`, `CommunicatorLib.CallbackLastContact`, `CommunicatorLib.IgnoreCallback`

**Registered by:** [Datachron](../addons/Datachron.md)

<a id="ev-communicator-showquestmsg"></a>
### Communicator_ShowQuestMsg

*documented under [CommunicatorLib](../libraries/CommunicatorLib.md#ev-communicator-showquestmsg)*

| Parameter | Type | Description |
|---|---|---|
| `idMsg` | Integer | The id number for the message. |
| `idCreature` | Integer | The id number for the NPC that sent the communicator message. |
| `queShown` | Quest | The quest that the message will offer the player. |
| `strText` | String | The quest text that the message will show. |

*Argument types passed by the client binary:* `iiQS` → (Integer, Integer, Quest, String)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Datachron](../addons/Datachron.md), [HUDAlerts](../addons/HUDAlerts.md), [QuestTracker](../addons/QuestTracker.md)

<a id="ev-communicator-showqueuedmsg"></a>
### Communicator_ShowQueuedMsg

*flags: Incomplete*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [CommDisplay](../addons/CommDisplay.md)

<a id="ev-communicator-showspammsg"></a>
### Communicator_ShowSpamMsg

*documented under [CommunicatorLib](../libraries/CommunicatorLib.md#ev-communicator-showspammsg); flags: NotTested*

Fires if a communicator message is sent to the player but does not have a valid Quest tied to it.

| Parameter | Type | Description |
|---|---|---|
| `idMsg` | Integer | The id number of the communicator message. |
| `idCreature` | Integer | The id number of the creature that sent the message. |
| `strText` | String | The text that should be shown in the message. |
| `bPriorty` | Boolean | Whether the message should have priority over other messages. |

*Developer note (from the docs):* Does not seem to be handled by the UI. Will it ever be fired?

*Argument types passed by the client binary:* `iiSb` → (Integer, Integer, String, Boolean)

**Trigger:** traced (indirect)
- server message `ServerCommunicatorMessage` (0x757) — handler fires it through 2 helper calls
- server message `ServerStoryTextCommunicator` (0x73A) — handler fires it through 3 helper calls

**Registered by:** [Datachron](../addons/Datachron.md)

<a id="ev-communicator-spamvoended"></a>
### Communicator_SpamVOEnded

*documented under [CommunicatorLib](../libraries/CommunicatorLib.md#ev-communicator-spamvoended)*

Fires when a communicator's voice over ends.

*Developer note (from the docs):* Like ShowSpamMsg, idk that this is actually used anymore.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Datachron](../addons/Datachron.md)

<a id="ev-communicator-updatecallback"></a>
### Communicator_UpdateCallback

*documented under [CommunicatorLib](../libraries/CommunicatorLib.md#ev-communicator-updatecallback)*

Fires whenever a communicator message gets updated in response to a player abandoning, botching, or completing a quest.

| Parameter | Type | Description |
|---|---|---|
| `bHasCallback` | Boolean | Whether the player gets an immediate communicator message or not. |
| `bRedeemsQuest` | Boolean | Whether the callback allows the player to turn in a quest or not. |

*Argument types passed by the client binary:* `bb` → (Boolean, Boolean)

**Trigger:** traced (indirect)
- server message `ServerQuestStateChange` (0x35C) — handler fires it through 2 helper calls
- server message `ServerCommunicatorMessage` (0x757) — handler fires it through 3 helper calls

**Registered by:** no shipped addon

<a id="ev-communityregistrarclose"></a>
### CommunityRegistrarClose

*flags: Incomplete*

*Developer note (from the docs):* This is new...haven't seen anything about this.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `CommunityRegistrar` (0x54) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [GuildRegistration](../addons/GuildRegistration.md)

<a id="ev-communityregistraropen"></a>
### CommunityRegistrarOpen

*flags: Incomplete*

*Developer note (from the docs):* This is new...haven't seen anything about this.

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `CommunityRegistrar` (0x54) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [GuildRegistration](../addons/GuildRegistration.md)

<a id="ev-communityrenameresult"></a>
### CommunityRenameResult

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerHousingCommunityRename` (0x24D) — handler fires it directly

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-confirmpartialunlock"></a>
### ConfirmPartialUnlock

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `O` → (Item)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `GameLib.ConfirmPartialUnlock`

**Registered by:** no shipped addon

<a id="ev-contentfinder-openmaptonavpoint"></a>
### ContentFinder_OpenMapToNavPoint

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [MatchMaker](../addons/MatchMaker.md), [WelcomeWindow](../addons/WelcomeWindow.md)

**Registered by:** [ZoneMap](../addons/ZoneMap.md)

<a id="ev-contractboardclose"></a>
### ContractBoardClose

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `ContractBoard` (0x55) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [Contracts](../addons/Contracts.md)

<a id="ev-contractboardopen"></a>
### ContractBoardOpen

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `ContractBoard` (0x55) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [Contracts](../addons/Contracts.md)

<a id="ev-contractfloater"></a>
### ContractFloater

*flags: Incomplete*

*Argument types passed by the client binary:* `USB` → (Unit, String, ?B)

**Trigger:** traced (indirect)
- server message `ServerQuestStateChange` (0x35C) — handler fires it through 2 helper calls

**Registered by:** no shipped addon

<a id="ev-contractgoodqualitychanged"></a>
### ContractGoodQualityChanged

*flags: Incomplete*

*Argument types passed by the client binary:* `BB` → (?B, ?B)

**Trigger:** traced (direct)
- server message `ServerQuestContractGoodQualityChanged` (0x252) — handler fires it directly

**Registered by:** [Contracts](../addons/Contracts.md)

<a id="ev-contractobjectiveupdated"></a>
### ContractObjectiveUpdated

*flags: Incomplete*

*Argument types passed by the client binary:* `Bi` → (?B, Integer)

**Trigger:** traced (direct)
- server message `ServerQuestSpellShortcut` (0x176) — handler fires it directly
- server message `ServerQuestObjectiveUpdate` (0x361) — handler fires it directly

**Registered by:** [ContractTracker](../addons/ContractTracker.md), [Contracts](../addons/Contracts.md)

<a id="ev-contractstatechanged"></a>
### ContractStateChanged

*flags: Incomplete*

*Argument types passed by the client binary:* `Bi` → (?B, Integer)

**Trigger:** traced (direct)
- server message `ServerQuestSpellShortcut` (0x176) — handler fires it directly
- server message `ServerQuestStateChange` (0x35C) — handler fires it directly

**Registered by:** [ContractTracker](../addons/ContractTracker.md), [Contracts](../addons/Contracts.md)

<a id="ev-costumecooldowncomplete"></a>
### CostumeCooldownComplete

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** [Character](../addons/Character.md), [Costumes](../addons/Costumes.md)

<a id="ev-costumeforgetresult"></a>
### CostumeForgetResult

*flags: Incomplete*

*Argument types passed by the client binary:* `oi` → (Item, Integer)

**Trigger:** traced (direct)
- server message `ServerCostumeItemUnlockMultiple` (0x258) — handler fires it directly
- server message `ServerCostumeItemUnlock` (0x259) — handler fires it through 2 helper calls

**Registered by:** [Costumes](../addons/Costumes.md)

<a id="ev-costumesaveresult"></a>
### CostumeSaveResult

*flags: Incomplete*

*Argument types passed by the client binary:* `iii` → (Integer, Integer, Integer)

**Trigger:** traced (direct)
- server message `ServerCostumeSaveResult` (0x257) — handler fires it directly

**Registered by:** [Costumes](../addons/Costumes.md), [ServiceTokenConfirmation](../addons/ServiceTokenConfirmation.md)

<a id="ev-costumeset"></a>
### CostumeSet

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Character](../addons/Character.md), [Costumes](../addons/Costumes.md)

**Registered by:** [Character](../addons/Character.md), [Costumes](../addons/Costumes.md)

<a id="ev-costumeunlockresult"></a>
### CostumeUnlockResult

*flags: Incomplete*

*Argument types passed by the client binary:* `oi` → (Item, Integer)

**Trigger:** traced (direct)
- server message `ServerCostumeItemUnlockMultiple` (0x258) — handler fires it directly
- server message `ServerCostumeItemUnlock` (0x259) — handler fires it through 2 helper calls

**Registered by:** [Costumes](../addons/Costumes.md)

<a id="ev-countdowntick"></a>
### CountdownTick

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** traced (indirect)
- server message `ServerResurrectionState` (0x100) — handler fires it through 2 helper calls
- server message `Msg_0x63F` (0x63F) — handler fires it through 2 helper calls

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-craftingbotched"></a>
### CraftingBotched

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-craftingbotched); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-craftingdiscoveryhotcold"></a>
### CraftingDiscoveryHotCold

Fires whenever the player completes a coordinate crafting session inside a discovery area.

| Parameter | Type | Description |
|---|---|---|
| `eHotColdResult` | CraftingLib.CodeEnumCraftingDiscoveryHotCold | Returns how close the previous crafting attempt was to a discoverable recipe. |
| `eDirection` | CraftingLib.CodeEnumCraftingDirection | The direction of the discoverable schematic from the previous result. |

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** traced (direct)
- server message `ServerCraftingFinish` (0x853) — handler fires it directly

**Registered by:** [CraftingGrid](../addons/CraftingGrid.md), [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md)

<a id="ev-craftingextractitem"></a>
### CraftingExtractItem

*flags: Deprecated*

*Developer note (from the docs):* This doesn't appear to be in code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-craftinginterrupted"></a>
### CraftingInterrupted

Fires whenever a crafting attempt is interrupted by the player moving or other external source.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerSpellInterrupted1` (0x7F9) — handler fires it directly
- server message `ServerSpellInterrupted2` (0x7FA) — handler fires it directly
- also fired synchronously by Lua API call: `CraftingLib.CraftItem`

**Registered by:** [Crafting](../addons/Crafting.md), [CraftingGrid](../addons/CraftingGrid.md), [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md)

<a id="ev-craftingmoditem"></a>
### CraftingModItem

*flags: Deprecated*

Fires when the player is holding ALT and clicks on an item. This fires when the mouse button is raised.

| Parameter | Type | Description |
|---|---|---|
| `itemMod` | Item | The item that the player is attempting to moddify. |

*Developer note (from the docs):* The functionality tied to this event seems to be depricated.

*Argument types passed by the client binary:* `O` → (Item)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-craftingschematiccomplete"></a>
### CraftingSchematicComplete

Fires when the player finishes crafting an item.

| Parameter | Type | Description |
|---|---|---|
| `idSchematic` | Integer | The id number for the schematic that was completed. |
| `bSuccess` | Boolean | Whether or not the crafting attempt was successful. |
| `nXPGained` | Integer | The amount of XP gained from the crafting attempt. |
| `arMaterials` | Integer[] | The id number of each material that is returned to the player. |
| `idResultSchematic` | Integer | The schematic id for the final item that is created. This can be different from idSchematic when crafting a variant. |
| `idCraftedItem` | Integer | The item that was crafted from the schematic. |

*Argument types passed by the client binary:* `ibiTii` → (Integer, Boolean, Integer, Table, Integer, Integer) — **differs from the documented parameters: parameter `arMaterials` is documented as Integer but the client passes Table.**

**Trigger:** traced (indirect)
- server message `ServerCraftingFinish` (0x853) — handler fires it through 2 helper calls

**Registered by:** [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md)

<a id="ev-craftingschematicinforeceived"></a>
### CraftingSchematicInfoReceived

*flags: Deprecated*

*Developer note (from the docs):* No longer appears to be called by anything in code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-craftingschematiclearned"></a>
### CraftingSchematicLearned

Fires when the player learns a new crafting schematic.

| Parameter | Type | Description |
|---|---|---|
| `eTradeskill` | CraftingLib.CodeEnumTradeskill | The tradeskill associated with the schematic. |
| `idSchematic` | Integer | The id number for the schematic that the player learned. |

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [CraftingGrid](../addons/CraftingGrid.md), [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md), [Tradeskills](../addons/Tradeskills.md)

<a id="ev-craftingschematiclist"></a>
### CraftingSchematicList

*flags: Deprecated*

*Developer note (from the docs):* Does not appear to be getting called in code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-craftingstationclose"></a>
### CraftingStationClose

Fired when the player stops interacting with or moves too far away from a crafting station.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `CraftingStation` (0x2C) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [Crafting](../addons/Crafting.md)

<a id="ev-craftingupdatecurrent"></a>
### CraftingUpdateCurrent

Fires whenever the current crafting schematic is updated. This includes starting/resuming a schematic, adding additives and catalysts, adding/removing/modifying microchips, and completing the craft.

**Trigger:** unknown

**Registered by:** [Crafting](../addons/Crafting.md), [CraftingGrid](../addons/CraftingGrid.md), [MasterCraftsman](../addons/MasterCraftsman.md)

<a id="ev-creddexchangeinforesults"></a>
### CREDDExchangeInfoResults

Returns results for the CREDDExchangeLib.RequestExchangeInfo() call from the server.

| Parameter | Type | Description |
|---|---|---|
| `tStats` | Table |  Fields: `nBuyOrderCount` Integer; `nSellOrderCount` Integer; `arBuyOrderPrices` Table; `arSellOrderPrices` Table |
| `arOrders` | CREDDExchangeOrder[] | A table with all the CREDD buy and sell orders. |

*Argument types passed by the client binary:* `TT` → (Table, Table)

**Trigger:** traced (direct)
- server message `ServerCreddExchangeInfo` (0x26A) — handler fires it directly

**Registered by:** [MarketplaceCREDD](../addons/MarketplaceCREDD.md), [MarketplaceListings](../addons/MarketplaceListings.md)

<a id="ev-creddexchangeoperationresults"></a>
### CREDDExchangeOperationResults

*flags: Deprecated*

*Developer note (from the docs):* Does not appear to be fired from code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-creddexchangeordersubmitted"></a>
### CREDDExchangeOrderSubmitted

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-creddexchangeordersubmitted); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-creddexchangewindowclose"></a>
### CREDDExchangeWindowClose

Fires when the player changes their interaction target from a CREDD Exchange to another NPC, when a player moves far enough away from a CREDD Exchange, or after Event_CancelCREDDExchange() is called.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `CREDDExchange` (0x52) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [MarketplaceCREDD](../addons/MarketplaceCREDD.md)

<a id="ev-creddoperationhistoryresults"></a>
### CREDDOperationHistoryResults

Returns the results of the CREDDExchangeLib.GetCREDDHistory() call.

| Parameter | Type | Description |
|---|---|---|
| `tHistory` | Table[] |  Fields: `eOperation` CREDDExchangeLib.CodeEnumAccountOperation; `bInitiator` Boolean; `monAmount` Money; `nLogAge` Float; `nFriendId` Integer |

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** inferred from naming
- probably `ServerCreddOperationHistory` (0x978) (name match only; no handler path found)

**Registered by:** [MarketplaceCREDD](../addons/MarketplaceCREDD.md)

<a id="ev-creddredeemresult"></a>
### CREDDRedeemResult

*flags: Incomplete*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerCreddRedeemResult` (0x97B) — handler fires it directly

**Registered by:** [PreGame/AccountServices](../addons/PreGame-AccountServices.md)

<a id="ev-crystaltooltip"></a>
### CrystalTooltip

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-csikeypressed"></a>
### CSIKeyPressed

When the client side interaction input key is pressed or released

| Parameter | Type | Description |
|---|---|---|
| `bKeyDown` | Boolean | True when the key is down; false when the key is up. |

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [CSI](../addons/CSI.md)
