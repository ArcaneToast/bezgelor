# Events: O

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · [D](D.md) · [E](E.md) · [F](F.md) · [G](G.md) · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · **O** · [P](P.md) · [Q](Q.md) · [R](R.md) · [S](S.md) · [T](T.md) · [U](U.md) · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-objectivetracker-buttonadded"></a>
### ObjectiveTracker_ButtonAdded

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ObjectiveTracker](../addons/ObjectiveTracker.md)

**Registered by:** no shipped addon

<a id="ev-objectivetracker-externalrequestredraw"></a>
### ObjectiveTracker_ExternalRequestRedraw

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [ObjectiveTracker](../addons/ObjectiveTracker.md)

<a id="ev-objectivetracker-newaddon"></a>
### ObjectiveTracker_NewAddOn

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Challenges](../addons/Challenges.md), [ContractTracker](../addons/ContractTracker.md), [ObjectiveTracker](../addons/ObjectiveTracker.md), [PathTracker](../addons/PathTracker.md), [PubliceventTracker](../addons/PubliceventTracker.md), [QuestTracker](../addons/QuestTracker.md)

**Registered by:** [ObjectiveTracker](../addons/ObjectiveTracker.md)

<a id="ev-objectivetracker-removeaddon"></a>
### ObjectiveTracker_RemoveAddOn

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [PathTracker](../addons/PathTracker.md)

**Registered by:** [ObjectiveTracker](../addons/ObjectiveTracker.md)

<a id="ev-objectivetracker-requestparent"></a>
### ObjectiveTracker_RequestParent

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Challenges](../addons/Challenges.md), [ContractTracker](../addons/ContractTracker.md), [ObjectiveTracker](../addons/ObjectiveTracker.md), [PathTracker](../addons/PathTracker.md), [PubliceventTracker](../addons/PubliceventTracker.md), [QuestTracker](../addons/QuestTracker.md)

**Registered by:** [ObjectiveTracker](../addons/ObjectiveTracker.md)

<a id="ev-objectivetracker-updateaddon"></a>
### ObjectiveTracker_UpdateAddOn

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Challenges](../addons/Challenges.md), [ContractTracker](../addons/ContractTracker.md), [ObjectiveTracker](../addons/ObjectiveTracker.md), [PathTracker](../addons/PathTracker.md), [PubliceventTracker](../addons/PubliceventTracker.md), [QuestTracker](../addons/QuestTracker.md)

**Registered by:** [ObjectiveTracker](../addons/ObjectiveTracker.md)

<a id="ev-objectivetrackerloaded"></a>
### ObjectiveTrackerLoaded

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ObjectiveTracker](../addons/ObjectiveTracker.md)

**Registered by:** [Challenges](../addons/Challenges.md), [ContractTracker](../addons/ContractTracker.md), [ObjectiveTracker](../addons/ObjectiveTracker.md), [PathTracker](../addons/PathTracker.md), [PubliceventTracker](../addons/PubliceventTracker.md), [QuestTracker](../addons/QuestTracker.md)

<a id="ev-objectivetrackerupdated"></a>
### ObjectiveTrackerUpdated

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ObjectiveTracker](../addons/ObjectiveTracker.md)

**Registered by:** [Challenges](../addons/Challenges.md)

<a id="ev-oninstanceresetresult"></a>
### OnInstanceResetResult

Fires whenever the player attempts to reset an instance of a dungeon or adventure.

| Parameter | Type | Description |
|---|---|---|
| `bSuccessful` | Boolean | Whether or not the instance was able to reset. |

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** traced (direct)
- server message `ServerInstanceResetFailed` (0x154) — handler fires it directly
- server message `ServerInstanceResetResult` (0x155) — handler fires it directly

**Registered by:** [AdventureNorthernWilds](../addons/AdventureNorthernWilds.md), [InstanceSettings](../addons/InstanceSettings.md)

<a id="ev-openaddons"></a>
### OpenAddons

*documented under [OptionsScreen](../libraries/OptionsScreen.md#ev-openaddons); flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-opencharactercreate50btn"></a>
### OpenCharacterCreate50Btn

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md)

**Registered by:** [PreGame/Character](../addons/PreGame-Character.md)

<a id="ev-opencharactercreatebtn"></a>
### OpenCharacterCreateBtn

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md)

**Registered by:** [PreGame/AccountServices](../addons/PreGame-AccountServices.md), [PreGame/Character](../addons/PreGame-Character.md)

<a id="ev-opencontentfindertounlock"></a>
### OpenContentFinderToUnlock

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-opendailylogin"></a>
### OpenDailyLogin

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [InterfaceMenuList](../addons/InterfaceMenuList.md)

**Registered by:** no shipped addon

<a id="ev-openoptions"></a>
### OpenOptions

*documented under [OptionsScreen](../libraries/OptionsScreen.md#ev-openoptions); flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 18 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API calls: `PreGameLib.OnLoginOptions`, `PreGameLib.InvokeOptions`, `ZoneMapWindow.InvokeOptionsScreen`

**Registered by:** [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md)

<a id="ev-openqueuewindow"></a>
### OpenQueueWindow

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [MiniMap](../addons/MiniMap.md)

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-opensignature"></a>
### OpenSignature

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `StorefrontLib.OpenLink`

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-openstore"></a>
### OpenStore

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API calls: `GameLib.OpenStore`, `GameLib.OpenAccountInventory`

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-openstorefrombanner"></a>
### OpenStoreFromBanner

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `StorefrontLib.OpenStoreFromBannerLink`

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-openstorelinkcategory"></a>
### OpenStoreLinkCategory

*flags: Incomplete*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-openstorelinksingle"></a>
### OpenStoreLinkSingle

*flags: Incomplete*

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [PreGame/Character](../addons/PreGame-Character.md), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md)

**Registered by:** [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-options-updateactionbartooltiplocation"></a>
### Options_UpdateActionBarTooltipLocation

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [OptionsInterface](../addons/OptionsInterface.md)

**Registered by:** [ActionBarFrame](../addons/ActionBarFrame.md)

<a id="ev-optionsinterface-showpvpflagwarningchanged"></a>
### OptionsInterface_ShowPvpFlagWarningChanged

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [OptionsInterface](../addons/OptionsInterface.md)

**Registered by:** [Dialog](../addons/Dialog.md)

<a id="ev-optionsupdated-floaters"></a>
### OptionsUpdated_Floaters

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [OptionsInterface](../addons/OptionsInterface.md)

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-optionsupdated-hudinteract"></a>
### OptionsUpdated_HUDInteract

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [OptionsInterface](../addons/OptionsInterface.md)

**Registered by:** [HUDAlerts](../addons/HUDAlerts.md)

<a id="ev-optionsupdated-hudpreferences"></a>
### OptionsUpdated_HUDPreferences

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [OptionsInterface](../addons/OptionsInterface.md)

**Registered by:** [ActionBarFrame](../addons/ActionBarFrame.md), [MiniMap](../addons/MiniMap.md), [OptionsInterface](../addons/OptionsInterface.md), [PathFrame](../addons/PathFrame.md), [RecallFrame](../addons/RecallFrame.md), [XPBar](../addons/XPBar.md)

<a id="ev-optionsupdated-hudtriggertutorial"></a>
### OptionsUpdated_HUDTriggerTutorial

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [ActionBarFrame](../addons/ActionBarFrame.md), [XPBar](../addons/XPBar.md)

**Registered by:** [OptionsInterface](../addons/OptionsInterface.md)

<a id="ev-optionsupdated-questtracker"></a>
### OptionsUpdated_QuestTracker

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [ObjectiveTracker](../addons/ObjectiveTracker.md), [OptionsInterface](../addons/OptionsInterface.md)

**Registered by:** [MiniMap](../addons/MiniMap.md), [ObjectiveTracker](../addons/ObjectiveTracker.md), [QuestTracker](../addons/QuestTracker.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-optionsupdated-showtutorials"></a>
### OptionsUpdated_ShowTutorials

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Tutorial](../addons/Tutorial.md)

**Registered by:** [Tutorial](../addons/Tutorial.md)

<a id="ev-optionsupdated-unitframesupdated"></a>
### OptionsUpdated_UnitFramesUpdated

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [OptionsInterface](../addons/OptionsInterface.md)

**Registered by:** [TargetFrame](../addons/TargetFrame.md)

<a id="ev-overview-loaded"></a>
### OverView_Loaded

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [WelcomeWindow](../addons/WelcomeWindow.md)

**Registered by:** [WelcomeWindow](../addons/WelcomeWindow.md) (4)

<a id="ev-overview-requestparent"></a>
### OverView_RequestParent

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [WelcomeWindow](../addons/WelcomeWindow.md)

**Registered by:** [WelcomeWindow](../addons/WelcomeWindow.md)

<a id="ev-ownedcommodityorders"></a>
### OwnedCommodityOrders

Fires in response to MarketplaceLib.RequestOwnedCommodityOrders().

| Parameter | Type | Description |
|---|---|---|
| `arOrders` | CommodityOrder[] | An array that contains the player's open buy and sell orders on the commodity exchange. |

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: parameter `arOrders` is documented as CommodityOrder but the client passes Table.**

**Trigger:** traced (direct)
- server message `ServerOwnedCommodityOrders` (0x64C) — handler fires it directly

**Registered by:** [MarketplaceCommodity](../addons/MarketplaceCommodity.md), [MarketplaceListings](../addons/MarketplaceListings.md)

<a id="ev-owneditemauctions"></a>
### OwnedItemAuctions

Fires in response to the MarketplaceLib.RequestOwnedItemAuctions() function.

| Parameter | Type | Description |
|---|---|---|
| `arAuctions` | ItemAuction | An array of the player's open bids and listed items on the auction house. |

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: parameter `arAuctions` is documented as ItemAuction but the client passes Table.**

**Trigger:** traced (direct)
- server message `ServerOwnedItemAuctions` (0x64D) — handler fires it directly

**Registered by:** [MarketplaceAuction](../addons/MarketplaceAuction.md), [MarketplaceListings](../addons/MarketplaceListings.md)
