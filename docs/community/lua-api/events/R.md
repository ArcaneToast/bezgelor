# Events: R

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · [D](D.md) · [E](E.md) · [F](F.md) · [G](G.md) · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · [P](P.md) · [Q](Q.md) · **R** · [S](S.md) · [T](T.md) · [U](U.md) · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-raidinforesponse"></a>
### RaidInfoResponse

*flags: Deprecated, NotTested*

*Developer note (from the docs):* Unsure how to get this to fire. I don't think we're handling it atm.

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** inferred from naming
- probably `ServerRaidInfoResponse` (0x71A) (name match only; no handler path found)

**Registered by:** [GroupFrame](../addons/GroupFrame.md)

<a id="ev-rapidtransportresult"></a>
### RapidTransportResult

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-rapidtransportresult); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-realmback"></a>
### RealmBack

*documented under [RealmSelectScreenLib](../libraries/RealmSelectScreenLib.md#ev-realmback); flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md)

<a id="ev-realmbroadcast"></a>
### RealmBroadcast

*documented under [CharacterScreenLib](../libraries/CharacterScreenLib.md#ev-realmbroadcast); flags: DevOnly, Incomplete*

*Argument types passed by the client binary:* `Si` → (String, Integer)

**Trigger:** inferred from naming
- probably `ServerRealmBroadcast` (0x3E1) (name match only; no handler path found)

**Registered by:** [PreGame/Character](../addons/PreGame-Character.md)

<a id="ev-realmbroadcasttierhigh"></a>
### RealmBroadcastTierHigh

Fires whenever a high priority message is broadcast to the entire realm.

| Parameter | Type | Description |
|---|---|---|
| `strMessage` | String | The message that was broadcast. |

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** traced (direct)
- server message `ServerRealmBroadcast` (0x3E1) — handler fires it directly

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-realmbroadcasttiermedium"></a>
### RealmBroadcastTierMedium

Fires whenever a medium priority message is broadcast to the entire realm.

| Parameter | Type | Description |
|---|---|---|
| `strMessage` | String | The message that was broadcast. |

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** traced (direct)
- server message `ServerRealmBroadcast` (0x3E1) — handler fires it directly

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-realmfirstachievementannounce"></a>
### RealmFirstAchievementAnnounce

Fires whenever a player or guild is the first on the realm to earn an achievement. This only applies to select achievements, such as hitting a certain level, reaching the highest tier of a tradeskill, and clearing certain dungeons and raids, etc.

| Parameter | Type | Description |
|---|---|---|
| `idAchievement` | Integer | The achievement that the player or guild earned. |
| `bGuildAchievement` | Boolean | Whether the achievement was a guild achievement or not. |
| `strName` | String | The name of the player or guild who earned the achievement. |
| `strMessage` | String | The message that is broadcast to the realm when the achievement is earned. |

*Argument types passed by the client binary:* `ibSS` → (Integer, Boolean, String, String)

**Trigger:** traced (direct)
- server message `ServerRealmFirstAchievement` (0x75F) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-realmlistchanged"></a>
### RealmListChanged

*documented under [RealmSelectScreenLib](../libraries/RealmSelectScreenLib.md#ev-realmlistchanged); flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** inferred from naming
- probably `ServerRealmList` (0x761) (name match only; no handler path found)

**Registered by:** [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md)

<a id="ev-realmtransferflags"></a>
### RealmTransferFlags

*documented under [CharacterScreenLib](../libraries/CharacterScreenLib.md#ev-realmtransferflags); flags: DevOnly, Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-realmtransferresult"></a>
### RealmTransferResult

*documented under [CharacterScreenLib](../libraries/CharacterScreenLib.md#ev-realmtransferresult); flags: DevOnly, Incomplete*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** inferred from naming
- probably `ServerRealmTransferResult` (0x765) (name match only; no handler path found)

**Registered by:** [PreGame/AccountServices](../addons/PreGame-AccountServices.md)

<a id="ev-realmtrasnferresult"></a>
### RealmTrasnferResult

*documented under [CharacterScreenLib](../libraries/CharacterScreenLib.md#ev-realmtrasnferresult); flags: Deprecated, DevOnly, Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-recallshardchanged"></a>
### RecallShardChanged

*flags: Deprecated*

*Developer note (from the docs):* Does not seem to be called from code. Probably depricated.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-recruitmentdemands"></a>
### RecruitmentDemands

*flags: Incomplete*

*Argument types passed by the client binary:* `Z` → (Guild)

**Trigger:** traced (direct)
- server message `ServerRecruitmentGuildDemands` (0x768) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-recruitmentdescription"></a>
### RecruitmentDescription

*flags: Incomplete*

*Argument types passed by the client binary:* `Z` → (Guild)

**Trigger:** traced (direct)
- server message `ServerRecruitmentGuildDescription` (0x769) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-recruitmentdetailedguildinfo"></a>
### RecruitmentDetailedGuildInfo

*flags: Incomplete*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** traced (indirect)
- server message `ServerRecruitmentGuildDetails` (0x76A) — handler fires it through 2 helper calls

**Registered by:** no shipped addon

<a id="ev-recruitmentdetailedinforequestsunblocked"></a>
### RecruitmentDetailedInfoRequestsUnblocked

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-recruitmentguildslist"></a>
### RecruitmentGuildsList

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerRecruitmentGuildsList` (0x767) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-recruitmentguildsupdated"></a>
### RecruitmentGuildsUpdated

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerRecruitmentGuildsUpdate` (0x76B) — handler fires it directly
- server message `ServerRecruitmentGuildsRecruiters` (0x76D) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-recruitmentminlevel"></a>
### RecruitmentMinLevel

*flags: Incomplete*

*Argument types passed by the client binary:* `Z` → (Guild)

**Trigger:** traced (direct)
- server message `ServerRecruitmentGuildMinLevel` (0x76C) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-recruitmentunsubscribed"></a>
### RecruitmentUnsubscribed

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-refreshhealthceiling"></a>
### RefreshHealthCeiling

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `Msg_0x93F` (0x93F) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-refreshhealthfloor"></a>
### RefreshHealthFloor

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `Msg_0x940` (0x940) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-refreshhealthshieldbar"></a>
### RefreshHealthShieldBar

Fires whenever the a unit's health or shields is updated.

*Developer note (from the docs):* It would be awesome if we could get the unit whose health / shields updated and if it fired when absorb shields update.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerPlayerHealthUpdate` (0x92F) — handler fires it directly
- server message `ServerEntityStatUpdateFloat` (0x935) — handler fires it directly
- server message `ServerEntityHealthUpdate` (0x937) — handler fires it directly
- server message `ServerEntityStatUpdateInteger` (0x938) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-refreshinventorybags"></a>
### RefreshInventoryBags

Fires whenever the player right clicks to use an item or equip an item, or attempts to send a piece of decor to the crate. This only fires if the item is in the player's inventory.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-refreshmail"></a>
### RefreshMail

Fires whenever the player removes money or items attached to a piece of mail.

| Parameter | Type | Description |
|---|---|---|
| `strMailId` | String | The mail's unique id number....as a string. Yeah, it's weird. |

*Developer note (from the docs):* Why is the id a string?

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** traced (indirect)
- server message `ServerMailResult` (0x5A2) — handler fires it through 2 helper calls
- server message `ServerMailTakeAttachment` (0x5A8) — handler fires it through 2 helper calls

**Registered by:** [Mail](../addons/Mail.md)

<a id="ev-refreshoptionsdialog"></a>
### RefreshOptionsDialog

*documented under [OptionsScreen](../libraries/OptionsScreen.md#ev-refreshoptionsdialog); flags: Deprecated, Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-removeccstate"></a>
### RemoveCCState

Fires whenever a CC state is removed from a unit.

| Parameter | Type | Description |
|---|---|---|
| `eState` | Unit.CodeEnumCCState | The CC state that was removed from the unit. |
| `unitSource` | Unit | The unit that the CC state was removed from. |

*Argument types passed by the client binary:* `iU` → (Integer, Unit)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-removeccstatestun"></a>
### RemoveCCStateStun

Fires whenever the player leaves the Stun CC state.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (indirect)
- server message `ServerEntityCCStateRemove` (0x880) — handler fires it through 3 helper calls

**Registered by:** [HUDAlerts](../addons/HUDAlerts.md) (2), [CrowdControlGameplay](../addons/CrowdControlGameplay.md), [Tutorial](../addons/Tutorial.md)

<a id="ev-removespellshortcut"></a>
### RemoveSpellShortcut

*flags: NotStandard*

Fires whenever a spell that is part of a quest, challenge, public event, or path mission is removed from the character.

| Parameter | Type | Description |
|---|---|---|
| `spellData` | Spell | The spell that was removed from the character. |
| `eReason` | Integer | The reason the player had the spell. |
| `idSource` | Integer | The id number of the quest, quest objective, challenge, public event, public event objective, or path mission that the spell is tied to. |

*Developer note (from the docs):* ESpellShortcutReason needs to be exposed to Lua for eReason.

*Argument types passed by the client binary:* `Mii` → (Spell, Integer, Integer)

**Trigger:** traced (direct)
- server message `ServerQuestSpellShortcut` (0x176) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-repairitemcompleted"></a>
### RepairItemCompleted

*flags: Deprecated*

*Developer note (from the docs):* Does not seem to be fired.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `Msg_0x14D` (0x14D) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-reportplayercomplete"></a>
### ReportPlayerComplete

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-reportplayercomplete); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-reputationboundrywarning"></a>
### ReputationBoundryWarning

Fires whenever a player has 75% of the reputation required to reach the next reputation level with a faction

| Parameter | Type | Description |
|---|---|---|
| `strReputationLevel` | String | The name of the reputation level that the player is approaching. |
| `strFactionName` | String | The name of the faction that the player gained reputation with. |

*Argument types passed by the client binary:* `SS` → (String, String)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-reputationchanged"></a>
### ReputationChanged

Fires whenever the player gains or loses reputation with a faction.

| Parameter | Type | Description |
|---|---|---|
| `strFactionname` | String | The name of the faction that the player gained or lost reputation with. |
| `nReputation` | Integer | The amount of reputation the player has with the faction. |
| `fReputationDelta` | Float | The amount that the player's reputation was changed by. |

*Argument types passed by the client binary:* `Sif` → (String, Integer, Float)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [MiniMap](../addons/MiniMap.md), [Reputation](../addons/Reputation.md)

<a id="ev-reputationlevel"></a>
### ReputationLevel

Fires whenever the player reaches a new reputation level with a faction.

| Parameter | Type | Description |
|---|---|---|
| `strReputationLevel` | String | The name of the reputation level that the player reached. |
| `strFactionName` | String | The name of the faction that the player gained reputation with. |

*Argument types passed by the client binary:* `SS` → (String, String)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-requestcontinueoffer"></a>
### RequestContinueOffer

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-requestcontinueshopping"></a>
### RequestContinueShopping

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-requestconvertdialog"></a>
### RequestConvertDialog

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

**Registered by:** no shipped addon

<a id="ev-requestfulldialogprompt"></a>
### RequestFullDialogPrompt

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

**Registered by:** [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-requestfulldialogspinner"></a>
### RequestFullDialogSpinner

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

**Registered by:** [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-requestheaderdisplay"></a>
### RequestHeaderDisplay

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-requestsalvageall"></a>
### RequestSalvageAll

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Inventory](../addons/Inventory.md)

**Registered by:** [Inventory](../addons/Inventory.md)

<a id="ev-requestshowpvpflagwarningstate"></a>
### RequestShowPvpFlagWarningState

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [OptionsInterface](../addons/OptionsInterface.md)

**Registered by:** [Dialog](../addons/Dialog.md)

<a id="ev-requesttopupdialog"></a>
### RequestTopupDialog

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

**Registered by:** [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-resolutionchanged"></a>
### ResolutionChanged

Fires whenever the player logs into the game, reloads the UI, or changes their resolution.

| Parameter | Type | Description |
|---|---|---|
| `nWidth` | Integer | The resolution's width value. |
| `nHeight` | Integer | The resolution's height value. |

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ActionBarFrame](../addons/ActionBarFrame.md), [OptionsInterface](../addons/OptionsInterface.md), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md), [PublicEventStats](../addons/PublicEventStats.md)

<a id="ev-resourceconversionclose"></a>
### ResourceConversionClose

Fires whenever the UI calls Event_CancelConverting(), the player interacts with another NPC while interacting with a Resource Conversion NPC, or when the player moves far enough away from the resource conversion NPC.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `ConvertItem` (0x28) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- fired by the client when an NPC interaction of type `ConvertRep` (0x29) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [ResourceConversion](../addons/ResourceConversion.md)

<a id="ev-resourceconversionopen"></a>
### ResourceConversionOpen

Fires whenever the player interacts with a Resource Conversion NPC.

| Parameter | Type | Description |
|---|---|---|
| `unitTarget` | Unit | The resource conversion NPC that the player interacted with. |

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `ConvertItem` (0x28) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))
- fired by the client when an NPC interaction of type `ConvertRep` (0x29) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [ResourceConversion](../addons/ResourceConversion.md)

<a id="ev-rewardrotationsupdated"></a>
### RewardRotationsUpdated

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerRewardRotations` (0x7CA) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-rewardtrackactive"></a>
### RewardTrackActive

*flags: Incomplete*

*Argument types passed by the client binary:* `iww` → (Integer, ?w, ?w)

**Trigger:** traced (direct)
- server message `ServerRewardTrackUpdate` (0x7D5) — handler fires it directly

**Registered by:** [Challenges](../addons/Challenges.md), [Contracts](../addons/Contracts.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-rewardtracksloaded"></a>
### RewardTracksLoaded

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerRewardTracksReload` (0x7D3) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-rewardtrackupdated"></a>
### RewardTrackUpdated

*flags: Incomplete*

*Argument types passed by the client binary:* `w` → (?w)

**Trigger:** traced (indirect)
- server message `ServerRewardTrackUpdate` (0x7D5) — handler fires it through 2 helper calls

**Registered by:** [Challenges](../addons/Challenges.md), [Contracts](../addons/Contracts.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-runeslotadded"></a>
### RuneSlotAdded

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-runeslotadded); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-runeslotcleared"></a>
### RuneSlotCleared

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-runeslotcleared); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-runeslotrerolled"></a>
### RuneSlotRerolled

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-runeslotrerolled)*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-runetooltip"></a>
### RuneTooltip

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** [ProtectedAddons/Gacha](../addons/ProtectedAddons-Gacha.md)
