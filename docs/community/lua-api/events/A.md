# Events: A

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

**A** · [B](B.md) · [C](C.md) · [D](D.md) · [E](E.md) · [F](F.md) · [G](G.md) · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · [P](P.md) · [Q](Q.md) · [R](R.md) · [S](S.md) · [T](T.md) · [U](U.md) · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-abilitieswindowclose"></a>
### AbilitiesWindowClose

Fires when the Limited Action Set Builder window closes.

| Parameter | Type | Description |
|---|---|---|
| `bAtTrainer` | Boolean | Returns whether or not the player is at a training station when the window was closed. |

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `Trainer` (0x2A) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [AbilityVendor](../addons/AbilityVendor.md)

<a id="ev-abilityamps-toggledirtybit"></a>
### AbilityAMPs_ToggleDirtyBit

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [AbilityAMPs](../addons/AbilityAMPs.md)

**Registered by:** [Abilities](../addons/Abilities.md)

<a id="ev-abilitybookchange"></a>
### AbilityBookChange

Fires when a change is made to the Action Set Builder.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerActionSetClearCache` (0x0B2) — handler fires it directly
- server message `ServerAbilityPoints` (0x169) — handler fires it directly
- server message `ServerSpellUpdate` (0x17B) — handler fires it directly
- server message `ServerAbilityBook` (0x1A0) — handler fires it directly
- server message `ServerItemAdd` (0x111) — handler fires it through 2 helper calls
- server message `ServerPlayerCreate` (0x25E) — handler fires it through 2 helper calls

**Registered by:** [Abilities](../addons/Abilities.md), [ActionBarFrame](../addons/ActionBarFrame.md), [NonCombatSpellbook](../addons/NonCombatSpellbook.md), [PathFrame](../addons/PathFrame.md), [RecallFrame](../addons/RecallFrame.md), [VanityPets](../addons/VanityPets.md)

<a id="ev-abilityselected"></a>
### AbilitySelected

*documented under [AbilityItemWindow](../libraries/AbilityItemWindow.md#ev-abilityselected); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-abilitywindowhasbeentoggled"></a>
### AbilityWindowHasBeenToggled

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Abilities](../addons/Abilities.md)

**Registered by:** no shipped addon

<a id="ev-acceptprogressinput"></a>
### AcceptProgressInput

Fires when CSIs turn player input on and off. This is only used for the "Memory" CSI.

| Parameter | Type | Description |
|---|---|---|
| `bShouldAccept` | Boolean | Whether or not the CSI will accept user input. |

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [CSI](../addons/CSI.md)

<a id="ev-accountcreddredeemed"></a>
### AccountCREDDRedeemed

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-accountcreddredeemed); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-accountcurrencychanged"></a>
### AccountCurrencyChanged

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (2), [CharacterCustomization](../addons/CharacterCustomization.md), [ChatLog](../addons/ChatLog.md), [Costumes](../addons/Costumes.md), [InterfaceMenuList](../addons/InterfaceMenuList.md), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md), [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md), [RecallFrame](../addons/RecallFrame.md), [ResourceConversion](../addons/ResourceConversion.md), [ServiceTokenConfirmation](../addons/ServiceTokenConfirmation.md), [XPBar](../addons/XPBar.md)

<a id="ev-accountentitlementupdate"></a>
### AccountEntitlementUpdate

Fires when a change is made to the current account's entitlements.

*Argument types passed by the client binary:* `TSb` → (Table, String, Boolean)

**Trigger:** traced (direct)
- server message `ServerAccountEntitlements` (0x968) — handler fires it directly
- server message `ServerAccountEntitlement` (0x973) — handler fires it directly
- server message `ServerEntitlement` (0x918) — handler fires it through 2 helper calls
- server message `ServerPlayerCreate` (0x25E) — handler fires it through 3 helper calls

**Registered by:** [AccountInventory](../addons/AccountInventory.md), [BankViewer](../addons/BankViewer.md), [Challenges](../addons/Challenges.md), [Character](../addons/Character.md), [Circles](../addons/Circles.md), [Communities](../addons/Communities.md), [Costumes](../addons/Costumes.md), [CraftingGrid](../addons/CraftingGrid.md), [FloatText](../addons/FloatText.md), [GuildContentRoster](../addons/GuildContentRoster.md), [MarketplaceAuction](../addons/MarketplaceAuction.md), [MarketplaceCommodity](../addons/MarketplaceCommodity.md), [MarketplaceListings](../addons/MarketplaceListings.md), [PreGame/Character](../addons/PreGame-Character.md), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md), [RealmBankViewer](../addons/RealmBankViewer.md), [Warparty](../addons/Warparty.md)

<a id="ev-accountinventoryupdate"></a>
### AccountInventoryUpdate

Fires when the Account Inventory for the current account has changed.

**Trigger:** unknown

**Registered by:** [MarketplaceCREDD](../addons/MarketplaceCREDD.md) (2), [AccountInventory](../addons/AccountInventory.md), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md), [WelcomeWindow](../addons/WelcomeWindow.md)

<a id="ev-accountinventorywindowshow"></a>
### AccountInventoryWindowShow

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API calls: `GameLib.OpenAccountInventory`, `Global.OpenAccountInventory`

**Registered by:** [AccountInventory](../addons/AccountInventory.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-accountitemupdate"></a>
### AccountItemUpdate

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerAccountItemInProgressUpdate` (0x96A) — handler fires it directly
- server message `ServerAccountItems` (0x96D) — handler fires it directly
- server message `ServerAccountItemAdd` (0x975) — handler fires it directly
- server message `ServerPendingAccountItemAdd` (0x976) — handler fires it directly
- server message `ServerPendingAccountItemsAdd` (0x979) — handler fires it directly
- server message `ServerAccountItemRemove` (0x97C) — handler fires it directly
- server message `ServerPendingAccountItemGroupRemove` (0x97E) — handler fires it directly

**Registered by:** [PreGame/AccountServices](../addons/PreGame-AccountServices.md)

<a id="ev-accountoperationresults"></a>
### AccountOperationResults

*flags: NotTested, NotStandard*

| Parameter | Type | Description |
|---|---|---|
| `eOperation` | Integer |  |
| `eResult` | CREDDExchangeLib.CodeEnumAccountOperationResult | The result of the operation. |

*Developer note (from the docs):* Need more info on what this is.

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** traced (direct)
- server message `ServerAccountOperationResult` (0x970) — handler fires it directly

**Registered by:** [AccountInventory](../addons/AccountInventory.md), [MarketplaceCREDD](../addons/MarketplaceCREDD.md), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md)

<a id="ev-accountpendingitemsclaimed"></a>
### AccountPendingItemsClaimed

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-accountpendingitemsclaimed); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-accountpendingitemsgifted"></a>
### AccountPendingItemsGifted

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-accountpendingitemsgifted); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-accountpendingitemsreturned"></a>
### AccountPendingItemsReturned

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-accountpendingitemsreturned); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-accountpendingitemsupdate"></a>
### AccountPendingItemsUpdate

Fires when items are added or removed from the pending list for the player's account inventory.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerPendingAccountItemAdd` (0x976) — handler fires it directly
- server message `ServerPendingAccountItemsAdd` (0x979) — handler fires it directly
- server message `ServerPendingAccountItemGroupRemove` (0x97E) — handler fires it directly

**Registered by:** [AccountInventory](../addons/AccountInventory.md), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md)

<a id="ev-accountpendingitemtook"></a>
### AccountPendingItemTook

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-accountpendingitemtook); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-accountprivilegerestrictionupdate"></a>
### AccountPrivilegeRestrictionUpdate

*flags: Incomplete*

*Argument types passed by the client binary:* `ifb` → (Integer, Float, Boolean)

**Trigger:** traced (direct)
- server message `ServerAccountPrivilegeRestrictionUpdate` (0x971) — handler fires it directly

**Registered by:** [Mail](../addons/Mail.md)

<a id="ev-accountsupportticketresult"></a>
### AccountSupportTicketResult

Informs the player if the ticket that they submitted successfully made it to the server or not.

| Parameter | Type | Description |
|---|---|---|
| `channelGM` | Channel | The chat channel where the message will be displayed. |
| `bSuccess` | Boolean | Whether or not the ticket was successfully sent. |

*Developer note (from the docs):* Need more info on this one. It seems to be the channel to display the success/fail message and whether or not it succeeded or failed, but it's hard to tell

*Argument types passed by the client binary:* `Hb` → (ChatChannel, Boolean)

**Trigger:** traced (direct)
- server message `ServerSupportTicketResult` (0x972) — handler fires it directly

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-achievementgranted"></a>
### AchievementGranted

Fires when an achievement is completed.

| Parameter | Type | Description |
|---|---|---|
| `achComplete` | Achievement | The achievement that was completed. |

*Argument types passed by the client binary:* `a` → (Achievement)

**Trigger:** traced (direct)
- server message `ServerAchievementInit` (0x0AE) — handler fires it directly
- server message `ServerAchievementUpdate` (0x0AF) — handler fires it through 2 helper calls

**Registered by:** [Achievements](../addons/Achievements.md), [FloatText](../addons/FloatText.md), [MatchMaker](../addons/MatchMaker.md)

<a id="ev-achievementupdated"></a>
### AchievementUpdated

Fires when an progress is made towards an achievement's objective.

| Parameter | Type | Description |
|---|---|---|
| `achUpdated` | Achievement | The achievement that has been updated. |

*Argument types passed by the client binary:* `a` → (Achievement)

**Trigger:** traced (direct)
- server message `ServerAchievementUpdate` (0x0AF) — handler fires it directly

**Registered by:** [Achievements](../addons/Achievements.md), [GuildContentPerks](../addons/GuildContentPerks.md)

<a id="ev-actionbardescriptionspell"></a>
### ActionBarDescriptionSpell

*flags: NotStandard*

Displays information for a spell on the actionbar.

| Parameter | Type | Description |
|---|---|---|
| `splDisplayed` | Spell | The spell currently being displayed. |
| `tEffects` | Table | A table containing information about the spell. Fields: `sprite` String; `textString` String; `countString` String; `globalCooldown` Boolean; `cooldownPercent` Float; `cooldownTime` Integer; `casting` Boolean; `radarSweep` Boolean; `popIcon` Boolean; `readyBlingSprite` Boolean; `blur` Boolean; `shake` Boolean; `shatterSprite` Boolean; `itemUnavailable` Boolean; `textColor` CColor; `diffuse` CColor; `saturation` Float; `lightOverlay` Boolean; `diffused` Boolean; `indicatorSprite` Boolean |
| `tReasons` | Table | A list of flags that may be referenced by Lua. |

*Developer note (from the docs):* This is being fired to Lua all the time. Why? Make the Spell4CastResult table available since tReasons uses it?

*Argument types passed by the client binary:* `MTT` → (Spell, Table, Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-actionbarloaded"></a>
### ActionBarLoaded

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ActionBarFrame](../addons/ActionBarFrame.md)

**Registered by:** [ClassResources](../addons/ClassResources.md)

<a id="ev-actionbarnonspellshortcutaddfailed"></a>
### ActionBarNonSpellShortcutAddFailed

Fires when a non-spell fails to be placed on the action bar.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ActionBarFrame](../addons/ActionBarFrame.md), [FloatText](../addons/FloatText.md)

<a id="ev-actionbarready"></a>
### ActionBarReady

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ActionBarFrame](../addons/ActionBarFrame.md)

**Registered by:** [RecallFrame](../addons/RecallFrame.md)

<a id="ev-actionseterror"></a>
### ActionSetError

Fires when the player attempts to save an invalid action set.

| Parameter | Type | Description |
|---|---|---|
| `eResult` | ActionSetLib.CodeEnumLimitedActionSetResult | The message describing why there is an error in the current action set. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerActionSet` (0x19D) — handler fires it directly

**Registered by:** [Abilities](../addons/Abilities.md)

<a id="ev-activateccstatestun"></a>
### ActivateCCStateStun

Fires when the player is stunned.

| Parameter | Type | Description |
|---|---|---|
| `eChosenDirection` | Unit.CodeEnumCCStateStunVictimGameplay | The direction the player needs to press to get out of the CC State. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [HUDAlerts](../addons/HUDAlerts.md) (2), [CrowdControlGameplay](../addons/CrowdControlGameplay.md), [Tutorial](../addons/Tutorial.md)

<a id="ev-actorclicked"></a>
### ActorClicked

*documented under [ScreenModelActor](../libraries/ScreenModelActor.md#ev-actorclicked); flags: Incomplete*

*Argument types passed by the client binary:* `Ab` → (?A, Boolean)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [PreGame/Character](../addons/PreGame-Character.md)

<a id="ev-actormouseenter"></a>
### ActorMouseEnter

*documented under [ScreenModelActor](../libraries/ScreenModelActor.md#ev-actormouseenter); flags: Incomplete*

*Argument types passed by the client binary:* `A` → (?A)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [PreGame/Character](../addons/PreGame-Character.md)

<a id="ev-actormouseexit"></a>
### ActorMouseExit

*documented under [ScreenModelActor](../libraries/ScreenModelActor.md#ev-actormouseexit); flags: Incomplete*

*Argument types passed by the client binary:* `A` → (?A)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [PreGame/Character](../addons/PreGame-Character.md)

<a id="ev-addheaderdisplay"></a>
### AddHeaderDisplay

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-addspellshortcut"></a>
### AddSpellShortcut

*flags: NotStandard*

Fires whenever a spell is granted to the player as part of a quest, challenge, public event, or path mission.

| Parameter | Type | Description |
|---|---|---|
| `splDisplayed` | Spell | The spell that is granted to the player. |
| `eReason` | Integer | The reason the spell was granted to the player. |
| `idSource` | Integer | The id of the quest, quest objective, challenge, public event, public event objective, or path mission that granted the spell to the player. |

*Developer note (from the docs):* ESpellShortcutReason needs to be exposed to Lua for eReason.

*Argument types passed by the client binary:* `Mii` → (Spell, Integer, Integer)

**Trigger:** traced (direct)
- server message `ServerQuestSpellShortcut` (0x176) — handler fires it directly

**Registered by:** [PubliceventTracker](../addons/PubliceventTracker.md)

<a id="ev-advlevianbayhideui"></a>
### AdvLevianBayHideUI

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **91** (row of `LuaEvent.tbl`, argument types `-`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureLevianBay](../addons/AdventureLevianBay.md)

<a id="ev-advlevianbayteamdead"></a>
### AdvLevianBayTeamDead

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **92** (row of `LuaEvent.tbl`, argument types `i`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureLevianBay](../addons/AdventureLevianBay.md)

<a id="ev-advlevianbayupdateposition"></a>
### AdvLevianBayUpdatePosition

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **90** (row of `LuaEvent.tbl`, argument types `iiib`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureLevianBay](../addons/AdventureLevianBay.md)

<a id="ev-advlevianbayupdateprogress"></a>
### AdvLevianBayUpdateProgress

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **89** (row of `LuaEvent.tbl`, argument types `i`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureLevianBay](../addons/AdventureLevianBay.md)

<a id="ev-advmalgravehideresource"></a>
### AdvMalgraveHideResource

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **26** (row of `LuaEvent.tbl`, argument types `-`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureMalgrave](../addons/AdventureMalgrave.md)

<a id="ev-advmalgraveresourceset"></a>
### AdvMalgraveResourceSet

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **27** (row of `LuaEvent.tbl`, argument types `ii`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureMalgrave](../addons/AdventureMalgrave.md)

<a id="ev-advmalgraveshowresource"></a>
### AdvMalgraveShowResource

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **23** (row of `LuaEvent.tbl`, argument types `-`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureMalgrave](../addons/AdventureMalgrave.md)

<a id="ev-advmalgraveupdateresource"></a>
### AdvMalgraveUpdateResource

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **24** (row of `LuaEvent.tbl`, argument types `iiiii`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureMalgrave](../addons/AdventureMalgrave.md)

<a id="ev-alertachievement"></a>
### AlertAchievement

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** traced (direct)
- server message `ServerAchievementInit` (0x0AE) — handler fires it directly
- server message `ServerAchievementUpdate` (0x0AF) — handler fires it through 2 helper calls

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-alertmailinfo"></a>
### AlertMailInfo

Fires when the player gets new mail.

| Parameter | Type | Description |
|---|---|---|
| `tMessageInfo` | Table | A table containing information about the new piece of mail. Fields: `strId` String; `strSenderName` String; `strSubject` String; `strBody` String; `strBodyAML` String; `fDeliveryTime` Float; `fExpirationTime` Float; `monCOD` Money; `monGift` Money; `bIsRead` Boolean; `bIsSaved` Boolean; `bIsReturnable` Boolean; `eSenderType` Integer; `arAttachments` Table |

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-alerttitle"></a>
### AlertTitle

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-alternatetargetunitchanged"></a>
### AlternateTargetUnitChanged

Fires when the player's focus target changes.

| Parameter | Type | Description |
|---|---|---|
| `unitFocus` | Unit | The player's new focus target. |

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `Unit.SetAlternateTarget`

**Registered by:** [TargetFrame](../addons/TargetFrame.md)

<a id="ev-alwayshidetradeskills"></a>
### AlwaysHideTradeskills

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Tradeskills](../addons/Tradeskills.md)

**Registered by:** [Tradeskills](../addons/Tradeskills.md)

<a id="ev-alwaysshowtradeskills"></a>
### AlwaysShowTradeskills

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Crafting](../addons/Crafting.md), [CraftingGrid](../addons/CraftingGrid.md), [CraftingResume](../addons/CraftingResume.md), [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md)

**Registered by:** [Tradeskills](../addons/Tradeskills.md)

<a id="ev-animationfinished"></a>
### AnimationFinished

*documented under [ScreenModelActor](../libraries/ScreenModelActor.md#ev-animationfinished); flags: Incomplete*

*Argument types passed by the client binary:* `Aii` → (?A, Integer, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [PreGame/Character](../addons/PreGame-Character.md), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md), [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md)

<a id="ev-animended"></a>
### AnimEnded

*documented under [Window](../libraries/Window.md#ev-animended); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `strAnimDataId` | String |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-animstarted"></a>
### AnimStarted

*documented under [Window](../libraries/Window.md#ev-animstarted); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `strAnimDataId` | String |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-animstopped"></a>
### AnimStopped

*documented under [Window](../libraries/Window.md#ev-animstopped); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `strAnimDataId` | String |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-appearancechanged"></a>
### AppearanceChanged

Fires whenever the player updates a costume, purchases a dye job on their equipment, or purchases a character customization change.

**Trigger:** unknown

**Registered by:** [Costumes](../addons/Costumes.md)

<a id="ev-applicationwindowsizechanged"></a>
### ApplicationWindowSizeChanged

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** [ActionBarFrame](../addons/ActionBarFrame.md), [InterfaceMenuList](../addons/InterfaceMenuList.md), [OptionsInterface](../addons/OptionsInterface.md), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md), [ProtectedAddons/Gacha](../addons/ProtectedAddons-Gacha.md)

<a id="ev-applyccstate"></a>
### ApplyCCState

Fires when a CC state is applied to a unit.

| Parameter | Type | Description |
|---|---|---|
| `eState` | Unit.CodeEnumCCState | A number representing the CC applied to the player. |
| `unitTarget` | Unit | The unit that is affected by the CC state. |

*Argument types passed by the client binary:* `iU` → (Integer, Unit)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-attackmissed"></a>
### AttackMissed

*documented under [Unit](../libraries/Unit.md#ev-attackmissed); flags: Incomplete*

An event that is fired when a unit dodges an attack from another unit

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit that performed the attack |
| `unitTarget` | Unit | The unit that was the target of the attack |
| `eMissType` | Integer | An enum that describes why the attack missed. Uses the GameLib.CodeEnumMissType enum list |

*Argument types passed by the client binary:* `UUiS` → (Unit, Unit, Integer, String) — **differs from the documented parameters: docs list 3 parameters, client passes 4.**

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-auctionwindowclose"></a>
### AuctionWindowClose

Fires whent he player moves out of range of an Auctioneer NPC.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `ItemAuctionhouse` (0x4C) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [MarketplaceAuction](../addons/MarketplaceAuction.md)

<a id="ev-availablemail"></a>
### AvailableMail

*flags: NotStandard*

Fires mail is added to the player's inbox.

| Parameter | Type | Description |
|---|---|---|
| `arMail` | Integer | An array of mail IDs for the mail added to the player's inbox. |
| `bIsNewMail` | Boolean | Whether or not the messages added to the player's inbox are "new". |

*Developer note (from the docs):* How is this different from AlertMailInfo?

*Argument types passed by the client binary:* `Tb` → (Table, Boolean) — **differs from the documented parameters: parameter `arMail` is documented as Integer but the client passes Table.**

**Trigger:** inferred from naming
- probably `ServerMailAvailable` (0x5A3) (name match only; no handler path found)

**Registered by:** [Mail](../addons/Mail.md)
