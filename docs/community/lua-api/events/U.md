# Events: U

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · [D](D.md) · [E](E.md) · [F](F.md) · [G](G.md) · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · [P](P.md) · [Q](Q.md) · [R](R.md) · [S](S.md) · [T](T.md) · **U** · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-ude"></a>
### UDE

*documented under [Window](../libraries/Window.md#ev-ude); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-ui-effectivelevelchanged"></a>
### UI_EffectiveLevelChanged

Fires whenever the player's effective level changes due to rallying or mentoring.

| Parameter | Type | Description |
|---|---|---|
| `nNewEffectiveLevel` | Integer | The player's current effective level. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (indirect)
- server message `ServerEntityStatUpdateFloat` (0x935) — handler fires it through 2 helper calls
- server message `ServerEntityStatUpdateInteger` (0x938) — handler fires it through 2 helper calls

**Registered by:** [Character](../addons/Character.md)

<a id="ev-ui-energychanged"></a>
### UI_EnergyChanged

*flags: Deprecated*

Fires whenever the amount of energy that the player has for sprinting changes.

| Parameter | Type | Description |
|---|---|---|
| `nCurrentEnergy` | Integer | The amount of energy the player currently has. |
| `nMaxEnergy` | Integer | The maximum amount of energy the player can have. |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-ui-healthchanged"></a>
### UI_HealthChanged

Fires whenever the player's HP changes

| Parameter | Type | Description |
|---|---|---|
| `nHP` | Integer | The player's current HP. |
| `nMaxHP` | Integer | The character's maximum HP. |

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** traced (direct)
- server message `ServerPlayerHealthUpdate` (0x92F) — handler fires it directly
- server message `ServerEntityStatUpdateFloat` (0x935) — handler fires it through 2 helper calls
- server message `ServerEntityStatUpdateInteger` (0x938) — handler fires it through 2 helper calls

**Registered by:** no shipped addon

<a id="ev-ui-levelchanged"></a>
### UI_LevelChanged

Fires whenever the player's level changes.

| Parameter | Type | Description |
|---|---|---|
| `nLevel` | Integer | The player's current level. |

*Developer note (from the docs):* Isn't this covered by PlayerLevelChange?

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (indirect)
- server message `ServerEntityStatUpdateFloat` (0x935) — handler fires it through 2 helper calls
- server message `ServerEntityStatUpdateInteger` (0x938) — handler fires it through 2 helper calls

**Registered by:** [ZoneMap](../addons/ZoneMap.md)

<a id="ev-ui-xpbonusawarded"></a>
### UI_XPBonusAwarded

*flags: Deprecated*

Queues an XP award bonus to various RewardQueues and updates the RewardBar's progress.

| Parameter | Type | Description |
|---|---|---|
| `awardType` | CharacterStat | The corresponding queue to award towards. Calculated as: awardType - CharacterStat_KillingSpreeBonus + 1 |
| `newValue` | Float | The amount to reward. |

*Developer note (from the docs):* This does not appear to be called from code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-ui-xpbonusupdated"></a>
### UI_XPBonusUpdated

*flags: Deprecated*

| Parameter | Type | Description |
|---|---|---|
| `who` | Integer |  |
| `preview` | Boolean |  |
| `earnsXP` | Boolean |  |

*Developer note (from the docs):* This does not appear to be called from code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-ui-xpchanged"></a>
### UI_XPChanged

Fires whenever the player's XP, Elder Points, or rested bonus changes.

| Parameter | Type | Description |
|---|---|---|
| `nXP` | Integer | The player's current XP. Note, this will not list the player's current EP once they have hit level 50. |
| `nMinXPForLevel` | Integer | The amount of XP the player had to earn before becoming their current level. |
| `nXPToLevel` | Integer | The amount of XP the player needs to reach the next level. This is -1 if the player is at the maximum level. |
| `nRestedBonus` | Integer | The amount of XP or EP the player can get from their rested bonus. |

*Argument types passed by the client binary:* `iiii` → (Integer, Integer, Integer, Integer)

**Trigger:** traced (indirect)
- server message `ServerExperienceGained` (0x1AC) — handler fires it through 2 helper calls
- server message `ServerPlayerCreate` (0x25E) — handler fires it through 2 helper calls

**Registered by:** [XPBar](../addons/XPBar.md)

<a id="ev-unavailablemail"></a>
### UnavailableMail

Fires whenever a piece of mail is deleted or the player reports a piece of mail as spam.

| Parameter | Type | Description |
|---|---|---|
| `strMailId` | String[] | An array of strings that contain the mail's Id |

*Developer note (from the docs):* Why does this return an array with one element???

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: parameter `strMailId` is documented as String but the client passes Table.**

**Trigger:** traced (direct)
- server message `ServerMailUnavailable` (0x5A7) — handler fires it directly

**Registered by:** [Mail](../addons/Mail.md)

<a id="ev-unitactivationtypechanged"></a>
### UnitActivationTypeChanged

*documented under [Unit](../libraries/Unit.md#ev-unitactivationtypechanged); flags: Incomplete*

An event that gets fired whenever the effect that happens when you interact with the object changes.

| Parameter | Type | Description |
|---|---|---|
| `unitChanged` | Unit | The unit who has a new activation type |

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** traced (indirect)
- server message `ServerEntityHealthUpdate` (0x937) — handler fires it through 3 helper calls

**Registered by:** [MiniMap](../addons/MiniMap.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-unitcreated"></a>
### UnitCreated

*documented under [Unit](../libraries/Unit.md#ev-unitcreated); flags: Incomplete*

An event that is fired whenever a unit is spawned or a player enters the world

| Parameter | Type | Description |
|---|---|---|
| `unitSpawned` | Unit | The newly created unit |

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** client-internal
- fired from client code in 4 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Nameplates](../addons/Nameplates.md) (2), [ZoneMap](../addons/ZoneMap.md) (2), [MiniMap](../addons/MiniMap.md), [RaidFrameBase](../addons/RaidFrameBase.md), [Who](../addons/Who.md)

<a id="ev-unitdestroyed"></a>
### UnitDestroyed

*documented under [Unit](../libraries/Unit.md#ev-unitdestroyed); flags: Incomplete*

An event that gets fired whenever a unit is despawned or a player leaves the game world

| Parameter | Type | Description |
|---|---|---|
| `unitDestroyed` | Unit | The unit that has left this world |

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** traced (direct)
- server message `ServerLootGrant` (0x8A5) — handler fires it directly
- server message `ServerChangeWorld` (0x0AD) — handler fires it through 2 helper calls
- server message `ServerEntityDestroy` (0x355) — handler fires it through 2 helper calls

**Registered by:** [HUDAlerts](../addons/HUDAlerts.md), [MiniMap](../addons/MiniMap.md), [Nameplates](../addons/Nameplates.md), [PathSoldierContent](../addons/PathSoldierContent.md), [RaidFrameBase](../addons/RaidFrameBase.md), [Who](../addons/Who.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-unitenteredcombat"></a>
### UnitEnteredCombat

*documented under [Unit](../libraries/Unit.md#ev-unitenteredcombat); flags: Incomplete*

An event that gets fired whenever a unit enters or leaves combat

| Parameter | Type | Description |
|---|---|---|
| `unitInCombat` | Unit | The unit that just entered combat |
| `bInCombat` | Boolean | A boolean stating whether or not the unit has entered or left combat |

*Argument types passed by the client binary:* `Ub` → (Unit, Boolean)

**Trigger:** inferred from naming
- probably `ServerUnitEnteredCombat` (0x89A) (name match only; no handler path found)

**Registered by:** [ClassResources](../addons/ClassResources.md) (3), [Abilities](../addons/Abilities.md), [ActionBarFrame](../addons/ActionBarFrame.md), [CustomerSurvey](../addons/CustomerSurvey.md), [Nameplates](../addons/Nameplates.md), [PathFrame](../addons/PathFrame.md), [PlayerPath](../addons/PlayerPath.md), [PrimalMatrix](../addons/PrimalMatrix.md), [RaidFrameBase](../addons/RaidFrameBase.md), [SprintMeter](../addons/SprintMeter.md), [TaxiMap](../addons/TaxiMap.md), [XPBar](../addons/XPBar.md)

<a id="ev-unitevaded"></a>
### UnitEvaded

*flags: NotStandard*

Fires if an NPC evades or resets due to the player being in stealth for too long.

| Parameter | Type | Description |
|---|---|---|
| `unitEvading` | Unit | The unit that evaded. |
| `unitTarget` | Unit | The unit that the NPC was targeting before it evaded. |
| `eReason` | Integer | The reason that the NPC evaded. This should be either 2 (Timeout), 5 (FailedToPath) or 6 (StealthWanderTimeout) |
| `strText` | String | The floating text that should be shown when the unit evades. |

*Developer note (from the docs):* We need an enum for eReason.

*Argument types passed by the client binary:* `UUiS` → (Unit, Unit, Integer, String)

**Trigger:** traced (direct)
- server message `Msg_0x897` (0x897) — handler fires it directly

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-unitgibbed"></a>
### UnitGibbed

*flags: Incomplete*

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Nameplates](../addons/Nameplates.md)

<a id="ev-unitgroupchanged"></a>
### UnitGroupChanged

Fires whenever a player is added or removed from the group. This is sent to every member of the group.

| Parameter | Type | Description |
|---|---|---|
| `unitUpdated` | Unit | The unit that was added or removed from the group. |

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** traced (direct)
- server message `ServerEntityGroupAssociation` (0x936) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-unitguildnameplatechanged"></a>
### UnitGuildNameplateChanged

Fires whenever a nearby player updates their guild tag on their nameplate.

| Parameter | Type | Description |
|---|---|---|
| `unitUpdated` | Unit | The unit whose guild tag was updated. |

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** traced (direct)
- server message `ServerUnitGuildNameplateChanged` (0x4AE) — handler fires it directly

**Registered by:** [Nameplates](../addons/Nameplates.md)

<a id="ev-unitlevelchanged"></a>
### UnitLevelChanged

Fires whenever a nearby player's level or effective level changes.

| Parameter | Type | Description |
|---|---|---|
| `unitUpdated` | Unit | The unit whose level or effective level changed. |

*Developer note (from the docs):* Firing multiple times for the same level change. Only seems to fire once for each effective level change.

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [MatchMaker](../addons/MatchMaker.md), [Nameplates](../addons/Nameplates.md), [Who](../addons/Who.md)

<a id="ev-unitmemberofguildchange"></a>
### UnitMemberOfGuildChange

Fires whenever a nearby player is added or removed from a guild.

| Parameter | Type | Description |
|---|---|---|
| `unitUpdated` | Unit | The player that was added to or removed from a guild. |

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** traced (direct)
- server message `ServerUnitMemberOfGuildChange` (0x4D4) — handler fires it directly

**Registered by:** [Nameplates](../addons/Nameplates.md)

<a id="ev-unitminimapmarkerchanged"></a>
### UnitMiniMapMarkerChanged

*documented under [Unit](../libraries/Unit.md#ev-unitminimapmarkerchanged); flags: Incomplete*

An event that is fired whenever a player whose location shows on the map/minimap moves

| Parameter | Type | Description |
|---|---|---|
| `unitMoving` | Unit | The unit who has changed position |

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** traced (direct)
- server message `Msg_0x88A` (0x88A) — handler fires it directly
- server message `Msg_0x8AC` (0x8AC) — handler fires it directly

**Registered by:** [MiniMap](../addons/MiniMap.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-unitnamechanged"></a>
### UnitNameChanged

*documented under [Unit](../libraries/Unit.md#ev-unitnamechanged); flags: Incomplete*

An event that gets fired whenever the unit's name gets changed

| Parameter | Type | Description |
|---|---|---|
| `unitChanged` | Unit | The unit whose name was changed |
| `strNewName` | String | The unit's new name |

*Argument types passed by the client binary:* `US` → (Unit, String)

**Trigger:** traced (direct)
- server message `Msg_0x8CC` (0x8CC) — handler fires it directly
- server message `Msg_0x939` (0x939) — handler fires it directly

**Registered by:** [Nameplates](../addons/Nameplates.md), [XPBar](../addons/XPBar.md)

<a id="ev-unitocclusionchanged"></a>
### UnitOcclusionChanged

*documented under [WorldFixedWindow](../libraries/WorldFixedWindow.md#ev-unitocclusionchanged); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-unitpvpflagschanged"></a>
### UnitPvpFlagsChanged

Fires whenever a nearby player changes their PvP flag state.

| Parameter | Type | Description |
|---|---|---|
| `unitUpdated` | Unit | The unit who toggled their PvP flag state. |

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** traced (direct)
- server message `ServerPvpCooldownClear` (0x13D) — handler fires it directly
- server message `ServerPvpCooldownUpdate` (0x13E) — handler fires it directly
- server message `ServerUnitPvpStateChange` (0x8BD) — handler fires it directly

**Registered by:** [ContextMenuPlayer](../addons/ContextMenuPlayer.md), [MiniMap](../addons/MiniMap.md), [XPBar](../addons/XPBar.md)

<a id="ev-unittextbubblecreate"></a>
### UnitTextBubbleCreate

Fires whenever an unit should display a text bubble over their head.

| Parameter | Type | Description |
|---|---|---|
| `unitSpeaker` | Unit | The unit that the text bubble is attached to. |
| `strText` | String | The text in the text bubble. |
| `bImmediate` | Boolean | Whether the text bubble should be shown immediately or fade in. |
| `fRange` | Boolean | The maximum range that people can see the text bubble from. |

*Argument types passed by the client binary:* `USbf` → (Unit, String, Boolean, Float) — **differs from the documented parameters: parameter `fRange` is documented as Boolean but the client passes Float.**

**Trigger:** traced (indirect)
- server message `ServerStoryTextUnit` (0x753) — handler fires it through 2 helper calls
- also fired synchronously by Lua API call: `Unit.AddTextBubble`

**Registered by:** [Nameplates](../addons/Nameplates.md), [PathExplorerContent](../addons/PathExplorerContent.md)

<a id="ev-unittextbubblesdestroyed"></a>
### UnitTextBubblesDestroyed

Fires whenever a text bubble's internal timer has expired.

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Nameplates](../addons/Nameplates.md), [PathExplorerContent](../addons/PathExplorerContent.md)

<a id="ev-unittitlechanged"></a>
### UnitTitleChanged

Fires whenever a nearby unit changes their title.

| Parameter | Type | Description |
|---|---|---|
| `unitUpdated` | Unit | The unit who changed their title. |

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** traced (direct)
- server message `ServerTitleSet` (0x189) — handler fires it directly
- server message `Msg_0x939` (0x939) — handler fires it directly

**Registered by:** [Nameplates](../addons/Nameplates.md)

<a id="ev-unlockcostumeitem"></a>
### UnlockCostumeItem

*flags: Incomplete*

*Argument types passed by the client binary:* `O` → (Item)

**Trigger:** inferred from naming
- probably `ServerCostumeItemUnlock` (0x259) (name match only; no handler path found)

**Registered by:** no shipped addon

<a id="ev-untargetedbyunit"></a>
### UnTargetedByUnit

Fires whenever a unit stops targeting the current player.

| Parameter | Type | Description |
|---|---|---|
| `unitAttacking` | Unit | The unit who changed their target. |

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** traced (direct)
- server message `ServerEntityThreatUpdate` (0x90A) — handler fires it directly
- server message `ServerEntityTargetUnit` (0x908) — handler fires it through 2 helper calls

**Registered by:** no shipped addon

<a id="ev-updateccstatestun"></a>
### UpdateCCStateStun

Fires every 0.2 seconds while the player is stunned. This event informs the UI how much progress the player has made towards breaking out of the stun.

| Parameter | Type | Description |
|---|---|---|
| `fProgress` | Float | The progress the player has made towards breaking out of the stun. This value is percentage based, with the player breaking out on 100 or higher. |

*Argument types passed by the client binary:* `f` → (Float)

**Trigger:** traced (indirect)
- server message `ServerEntityCCStateRemove` (0x880) — handler fires it through 3 helper calls

**Registered by:** [CrowdControlGameplay](../addons/CrowdControlGameplay.md)

<a id="ev-updategearscore"></a>
### UpdateGearScore

Fires whenever an item is added or removed from the player that changes their Gear Score.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `Msg_0x1A6` (0x1A6) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-updateheaderdisplay"></a>
### UpdateHeaderDisplay

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-updateinventory"></a>
### UpdateInventory

Fires whenever an item is added to, removed from, or moved within the player's inventory.

**Trigger:** unknown

**Registered by:** [Housing](../addons/Housing.md) (2), [AccountInventory](../addons/AccountInventory.md), [ActionBarFrame](../addons/ActionBarFrame.md), [Crafting](../addons/Crafting.md), [CraftingGrid](../addons/CraftingGrid.md), [HUDAlerts](../addons/HUDAlerts.md), [Inventory](../addons/Inventory.md), [MarketplaceAuction](../addons/MarketplaceAuction.md), [ResourceConversion](../addons/ResourceConversion.md), [Runecrafting](../addons/Runecrafting.md), [SupplySatchel](../addons/SupplySatchel.md), [Tradeskills](../addons/Tradeskills.md), [Vendor](../addons/Vendor.md), [XPBar](../addons/XPBar.md)

<a id="ev-updatepathxp"></a>
### UpdatePathXp

Fires whenever the player gains Path XP.

| Parameter | Type | Description |
|---|---|---|
| `nXPDelta` | Integer | The amount of Path XP the player gained. |
| `strFloaterMessage` | String | The message that should be displayed on a combat floater when this event is fired. |

*Argument types passed by the client binary:* `iS` → (Integer, String)

**Trigger:** traced (direct)
- server message `ServerPathUpdateXP` (0x1AA) — handler fires it directly

**Registered by:** [CombatLog](../addons/CombatLog.md), [FloatText](../addons/FloatText.md), [PathFrame](../addons/PathFrame.md), [PlayerPath](../addons/PlayerPath.md), [XPBar](../addons/XPBar.md)

<a id="ev-updaterecent"></a>
### UpdateRecent

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ChatLog](../addons/ChatLog.md)

**Registered by:** [SuggestedMenu](../addons/SuggestedMenu.md)

<a id="ev-updateresurrectdialog"></a>
### UpdateResurrectDialog

*flags: Incomplete*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** traced (direct)
- server message `ServerResurrectionUpdate` (0x1AB) — handler fires it directly

**Registered by:** [Death](../addons/Death.md)

<a id="ev-updaterewardproperties"></a>
### UpdateRewardProperties

*flags: Incomplete*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [GuildRegistration](../addons/GuildRegistration.md), [Housing](../addons/Housing.md), [XPBar](../addons/XPBar.md)

<a id="ev-updaterunesets"></a>
### UpdateRuneSets

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Character](../addons/Character.md)

**Registered by:** [RuneSets](../addons/RuneSets.md)

<a id="ev-updatesoldierbuild"></a>
### UpdateSoldierBuild

*flags: Deprecated, NotStandard*

*Developer note (from the docs):* Are soldier buildings still a thing?

*Argument types passed by the client binary:* `#` → (SoldierEvent)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [BuildMap](../addons/BuildMap.md)

<a id="ev-updatespellthreshold"></a>
### UpdateSpellThreshold

Fires whenever the player uses a spell with a threshold timer, while the timer is running.

| Parameter | Type | Description |
|---|---|---|
| `idSpell` | Integer | The spell's id number. |
| `nCurrentThreshold` | Integer | The number of times the player has used the ability since the threshold timer was started. |

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** inferred from naming
- probably `ServerSpellThresholdUpdate` (0x817) (name match only; no handler path found)

**Registered by:** [CastBar](../addons/CastBar.md)
