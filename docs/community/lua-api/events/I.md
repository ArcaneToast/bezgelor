# Events: I

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · [D](D.md) · [E](E.md) · [F](F.md) · [G](G.md) · [H](H.md) · **I** · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · [P](P.md) · [Q](Q.md) · [R](R.md) · [S](S.md) · [T](T.md) · [U](U.md) · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-iconlistboxclicked"></a>
### IconListBoxClicked

*documented under [IconListBox](../libraries/IconListBox.md#ev-iconlistboxclicked); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `id` | Integer |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-inputchangedupdatesuggested"></a>
### InputChangedUpdateSuggested

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [SuggestedMenu](../addons/SuggestedMenu.md)

<a id="ev-inputreturn"></a>
### InputReturn

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [SuggestedMenu](../addons/SuggestedMenu.md)

<a id="ev-inspect"></a>
### Inspect

Fires whenever the server returns information from the Unit:Inspect() function.

| Parameter | Type | Description |
|---|---|---|
| `unitTarget` | Unit | The unit that the inspect function was called on. |
| `arItems` | Item[] | The items that unitTarget currently has equipped. |

*Argument types passed by the client binary:* `UT` → (Unit, Table) — **differs from the documented parameters: parameter `arItems` is documented as Item but the client passes Table.**

**Trigger:** traced (direct)
- server message `ServerInspectPlayerResponse` (0x553) — handler fires it directly

**Registered by:** [Character](../addons/Character.md)

<a id="ev-instancesetbusy"></a>
### InstanceSetBusy

*flags: Deprecated, Incomplete*

*Developer note (from the docs):* Seems to be depricated, but more info is needed.

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** traced (direct)
- server message `ServerInstanceBusy` (0x555) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-interaction"></a>
### Interaction

*flags: Deprecated, Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `title` | String |  |
| `type` | Integer |  |
| `speed` | Integer |  |
| `sweetspot` | Integer |  |
| `width1` | Integer |  |
| `width2` | Integer |  |

*Developer note (from the docs):* Appears to be depricated. Unable to get it to fire.

**Trigger:** inferred from naming
- probably `ServerInteractionChange` (0x237) (name match only; no handler path found)

**Registered by:** [NCCB](../addons/NCCB.md)

<a id="ev-interactiveunitchanged"></a>
### InteractiveUnitChanged

*documented under [Unit](../libraries/Unit.md#ev-interactiveunitchanged); flags: Incomplete*

This event is fired when the player targets an interactive unit, such as vendors, quest givers, and quest objective NPCs/props.

| Parameter | Type | Description |
|---|---|---|
| `unitNewTarget` | Unit | The interactive unit that the player is now targeting |
| `strContext` | String | A brief description of how the player can interact with the unit |

*Argument types passed by the client binary:* `US` → (Unit, String)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [HUDAlerts](../addons/HUDAlerts.md)

<a id="ev-interfacemenu-invoketaxiwindow"></a>
### InterfaceMenu_InvokeTaxiWindow

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [TaxiMap](../addons/TaxiMap.md)

<a id="ev-interfacemenu-keybindings"></a>
### InterfaceMenu_Keybindings

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Keybinding](../addons/Keybinding.md)

<a id="ev-interfacemenu-toggleinventory"></a>
### InterfaceMenu_ToggleInventory

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [XPBar](../addons/XPBar.md)

**Registered by:** [Inventory](../addons/Inventory.md)

<a id="ev-interfacemenu-togglelorewindow"></a>
### InterfaceMenu_ToggleLoreWindow

*flags: NotStandard*

Fires whenever the player presses the key bound to the Lore window.

*Developer note (from the docs):* This should probably be renamed to something more generic like every other event.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [LoreWindow](../addons/LoreWindow.md)

<a id="ev-interfacemenu-togglemacro"></a>
### InterfaceMenu_ToggleMacro

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Macros](../addons/Macros.md)

<a id="ev-interfacemenu-togglemarketplacelistings"></a>
### InterfaceMenu_ToggleMarketplaceListings

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [MarketplaceCommodity](../addons/MarketplaceCommodity.md)

**Registered by:** [MarketplaceListings](../addons/MarketplaceListings.md)

<a id="ev-interfacemenulist-alertaddon"></a>
### InterfaceMenuList_AlertAddOn

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Abilities](../addons/Abilities.md), [AccountInventory](../addons/AccountInventory.md), [Challenges](../addons/Challenges.md), [Mail](../addons/Mail.md), [MarketplaceListings](../addons/MarketplaceListings.md), [SocialPanel](../addons/SocialPanel.md)

**Registered by:** [InterfaceMenuList](../addons/InterfaceMenuList.md)

<a id="ev-interfacemenulist-newaddon"></a>
### InterfaceMenuList_NewAddOn

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Abilities](../addons/Abilities.md), [AccountInventory](../addons/AccountInventory.md), [Achievements](../addons/Achievements.md), [Challenges](../addons/Challenges.md), [Character](../addons/Character.md), [Collectables](../addons/Collectables.md), [Contracts](../addons/Contracts.md), [Costumes](../addons/Costumes.md), [Inventory](../addons/Inventory.md), [Leaderboards](../addons/Leaderboards.md), [LevelUpUnlocks](../addons/LevelUpUnlocks.md), [LoreWindow](../addons/LoreWindow.md), [Macros](../addons/Macros.md), [Mail](../addons/Mail.md), [MarketplaceListings](../addons/MarketplaceListings.md), [MatchMaker](../addons/MatchMaker.md), [NonCombatSpellbook](../addons/NonCombatSpellbook.md), [PlayerPath](../addons/PlayerPath.md), [PrimalMatrix](../addons/PrimalMatrix.md), [QuestLog](../addons/QuestLog.md), [Runecrafting](../addons/Runecrafting.md), [SocialPanel](../addons/SocialPanel.md), [TaxiMap](../addons/TaxiMap.md), [Tradeskills](../addons/Tradeskills.md), [WelcomeWindow](../addons/WelcomeWindow.md), [Who](../addons/Who.md), [ZoneMap](../addons/ZoneMap.md), `PlayerTicket/PlayerTicket.lua`

**Registered by:** [InterfaceMenuList](../addons/InterfaceMenuList.md)

<a id="ev-interfacemenulisthasloaded"></a>
### InterfaceMenuListHasLoaded

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [InterfaceMenuList](../addons/InterfaceMenuList.md)

**Registered by:** [Who](../addons/Who.md) (2), [Abilities](../addons/Abilities.md), [AccountInventory](../addons/AccountInventory.md), [Achievements](../addons/Achievements.md), [Challenges](../addons/Challenges.md), [Character](../addons/Character.md), [Collectables](../addons/Collectables.md), [Contracts](../addons/Contracts.md), [Costumes](../addons/Costumes.md), [Inventory](../addons/Inventory.md), [Leaderboards](../addons/Leaderboards.md), [LevelUpUnlocks](../addons/LevelUpUnlocks.md), [LoreWindow](../addons/LoreWindow.md), [Macros](../addons/Macros.md), [Mail](../addons/Mail.md), [MarketplaceCREDD](../addons/MarketplaceCREDD.md), [MarketplaceListings](../addons/MarketplaceListings.md), [MatchMaker](../addons/MatchMaker.md), [NonCombatSpellbook](../addons/NonCombatSpellbook.md), [PlayerPath](../addons/PlayerPath.md), [PrimalMatrix](../addons/PrimalMatrix.md), [QuestLog](../addons/QuestLog.md), [Runecrafting](../addons/Runecrafting.md), [SocialPanel](../addons/SocialPanel.md), [TaxiMap](../addons/TaxiMap.md), [Tradeskills](../addons/Tradeskills.md), [WelcomeWindow](../addons/WelcomeWindow.md), [ZoneMap](../addons/ZoneMap.md), `PlayerTicket/PlayerTicket.lua`

<a id="ev-invokecraftingwindow"></a>
### InvokeCraftingWindow

Fires whenever the player interacts with a crafting station.

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [CraftingResume](../addons/CraftingResume.md)

<a id="ev-invokeescapemenu"></a>
### InvokeEscapeMenu

*flags: Deprecated*

*Developer note (from the docs):* This doesn't seem to be called anymore.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-invokefriendslist"></a>
### InvokeFriendsList

*flags: Deprecated*

*Developer note (from the docs):* The keybinding that would have called this is removed.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [SocialPanel](../addons/SocialPanel.md)

<a id="ev-invokeneighborslist"></a>
### InvokeNeighborsList

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [SocialPanel](../addons/SocialPanel.md)

<a id="ev-invokeoptionsdialog"></a>
### InvokeOptionsDialog

*flags: Deprecated*

*Developer note (from the docs):* This keybinding does not seem to exist anymore.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-invokescientistexperimentation"></a>
### InvokeScientistExperimentation

Fires whenever the player interacts with an object or NPC that starts a Scientist Experimentation minigame.

| Parameter | Type | Description |
|---|---|---|
| `pmMission` | PathMission | The mission that the experimentation minigame belongs to. |

*Argument types passed by the client binary:* `p` → (PathMission)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [PathScientistContent](../addons/PathScientistContent.md)

<a id="ev-invokesettlerbuild"></a>
### InvokeSettlerBuild

Fires whenever a settler interacts with a settler depot.

| Parameter | Type | Description |
|---|---|---|
| `unitHub` | Unit | The settler hub that the player is interacting with. |
| `arImprovements` | SettlerImprovement[] | An array of settler improvements that can be built at this hub. |

*Argument types passed by the client binary:* `UT` → (Unit, Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [BuildMap](../addons/BuildMap.md)

<a id="ev-invokeshuttleprompt"></a>
### InvokeShuttlePrompt

*flags: Deprecated*

*Developer note (from the docs):* Unable to get this to fire. May need to do some research in case this is still a thing.

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `Shuttle` (0x2D) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [TaxiMap](../addons/TaxiMap.md)

<a id="ev-invokesoldierbuild"></a>
### InvokeSoldierBuild

*flags: Deprecated*

*Developer note (from the docs):* Soldier improvements are not currently in the game, but may be someday.

*Argument types passed by the client binary:* `U#` → (Unit, SoldierEvent)

**Trigger:** traced (direct)
- server message `ServerPathSoldierSoldierBuildInvoke` (0x676) — handler fires it directly

**Registered by:** [BuildMap](../addons/BuildMap.md)

<a id="ev-invoketaxiwindow"></a>
### InvokeTaxiWindow

Fires whenever the player interacts with a taxi vendor.

| Parameter | Type | Description |
|---|---|---|
| `unitTaxi` | Unit | The taxi station that the player interacted with. |
| `bIsSettlerTaxi` | Boolean | Whether or not this taxi station was created as a settler improvement. |

*Argument types passed by the client binary:* `Ub` → (Unit, Boolean)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `FlightPathNew` (0x2F) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))
- fired by the client when an NPC interaction of type `FlightPath` (0x30) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [MiniMap](../addons/MiniMap.md), [ZoneMap](../addons/ZoneMap.md)

**Registered by:** [TaxiMap](../addons/TaxiMap.md)

<a id="ev-invoketradeskilltrainerwindow"></a>
### InvokeTradeskillTrainerWindow

Fires whenever the player interacts with a tradeskill trainer.

| Parameter | Type | Description |
|---|---|---|
| `unitTrainer` | Unit | The tradeskill trainer NPC that the player interacted with. |

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `TradeskillTrainer` (0x2B) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [TradeskillTrainer](../addons/TradeskillTrainer.md)

<a id="ev-invokevendorwindow"></a>
### InvokeVendorWindow

Fires whenever the player interacts with a vendor NPC.

| Parameter | Type | Description |
|---|---|---|
| `unitVendor` | Unit | The vendor that the player interacted with. |

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** traced (direct)
- server message `ServerVendorItemsUpdated` (0x90B) — handler fires it directly

**Registered by:** [Inventory](../addons/Inventory.md), [Vendor](../addons/Vendor.md)

<a id="ev-itemadded"></a>
### ItemAdded

Fires whenever an item is placed in a player's inventory by a method other than looting.

| Parameter | Type | Description |
|---|---|---|
| `itemBase` | Item | The base version of the item that was added, before random stats, glyphs, or microchips are factored in. |
| `nCount` | Integer | How many stacks of the item were added to the player's inventory. |
| `eUpdateReason` | Item.CodeEnumItemUpdateReason | A value that represents the method that was used to obtain the item. |
| `itemInstance` | Item | The specific instance of the item. This is the version of the item that the player sees in their inventory. |

*Argument types passed by the client binary:* `oiiO` → (Item, Integer, Integer, Item)

**Trigger:** traced (indirect)
- server message `ServerItemAdd` (0x111) — handler fires it through 2 helper calls
- server message `ServerItemStackCountUpdate` (0x17F) — handler fires it through 2 helper calls

**Registered by:** [Vendor](../addons/Vendor.md)

<a id="ev-itemauctionbidposted"></a>
### ItemAuctionBidPosted

Fires whenever someone places a bid on an item that the player has posted on the Auction House. This does not apply for items where the person who bought the item selected the "Buy Now" option

| Parameter | Type | Description |
|---|---|---|
| `auctBidOn` | ItemAuction | The auction that was bid on. |

*Argument types passed by the client binary:* `D` → (ItemAuction)

**Trigger:** traced (direct)
- server message `ServerAuctionBidPosted` (0x55F) — handler fires it directly

**Registered by:** [MarketplaceListings](../addons/MarketplaceListings.md)

<a id="ev-itemauctionbidresult"></a>
### ItemAuctionBidResult

Fires whenever the player places a bid or selects the "Buy Now" option for an item on the auction house.

| Parameter | Type | Description |
|---|---|---|
| `eResult` | GameLib.CodeEnumGenericError | The result of the player's attempt to place a bid on the auction. A result of Ok means the bid was successful. |
| `auctBidOn` | ItemAuction | The auction that the player bid on or bought. |

*Argument types passed by the client binary:* `iD` → (Integer, ItemAuction)

**Trigger:** traced (direct)
- server message `ServerAuctionBidResult` (0x560) — handler fires it directly

**Registered by:** [MarketplaceAuction](../addons/MarketplaceAuction.md), [MarketplaceListings](../addons/MarketplaceListings.md)

<a id="ev-itemauctionbuyordersubmitted"></a>
### ItemAuctionBuyOrderSubmitted

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-itemauctionbuyordersubmitted); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `bSuccess` | Boolean |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-itemauctionexpired"></a>
### ItemAuctionExpired

Fires whenever an auction's listing expires.

| Parameter | Type | Description |
|---|---|---|
| `auctExpired` | ItemAuction | The auction that expired. |

*Argument types passed by the client binary:* `D` → (ItemAuction)

**Trigger:** traced (direct)
- server message `ServerAuctionExpired` (0x561) — handler fires it directly

**Registered by:** [MarketplaceAuction](../addons/MarketplaceAuction.md), [MarketplaceListings](../addons/MarketplaceListings.md)

<a id="ev-itemauctionoutbid"></a>
### ItemAuctionOutbid

Fires whenever someone else places a higher bid or buys an auction that the player had bid on.

| Parameter | Type | Description |
|---|---|---|
| `auctBidOn` | ItemAuction | The item that the player was outbid on. |

*Argument types passed by the client binary:* `D` → (ItemAuction)

**Trigger:** traced (direct)
- server message `ServerAuctionOutbid` (0x562) — handler fires it directly

**Registered by:** [MarketplaceAuction](../addons/MarketplaceAuction.md), [MarketplaceListings](../addons/MarketplaceListings.md)

<a id="ev-itemauctionsdisabled"></a>
### ItemAuctionsDisabled

Fires if the Auction House is disabled or re-enabled by the server.

| Parameter | Type | Description |
|---|---|---|
| `bDisabled` | Boolean | Whether or not the Auction House is disabled. |

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** traced (direct)
- server message `ServerMarketplaceStatus` (0x640) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-itemauctionsearchresults"></a>
### ItemAuctionSearchResults

Returns results from the the MarketplaceLib.SearchAuctionableItems() function.

| Parameter | Type | Description |
|---|---|---|
| `nPage` | Integer | The page that the player is currently viewing. |
| `nTotalResults` | Integer | The total number of search results that the player has received. |
| `arAuctions` | ItemAuction[] | An array containing all of the auctions returned in the search results. |

*Argument types passed by the client binary:* `iiT` → (Integer, Integer, Table) — **differs from the documented parameters: parameter `arAuctions` is documented as ItemAuction but the client passes Table.**

**Trigger:** traced (direct)
- server message `ServerAuctionSearchResults` (0x563) — handler fires it directly

**Registered by:** [MarketplaceAuction](../addons/MarketplaceAuction.md)

<a id="ev-itemauctionsellordersubmitted"></a>
### ItemAuctionSellOrderSubmitted

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-itemauctionsellordersubmitted); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-itemauctionwon"></a>
### ItemAuctionWon

Fires whenever the player wins an auction.

| Parameter | Type | Description |
|---|---|---|
| `auctWon` | ItemAuction | The auction that the player won. |

*Argument types passed by the client binary:* `D` → (ItemAuction)

**Trigger:** traced (direct)
- server message `ServerAuctionWon` (0x564) — handler fires it directly

**Registered by:** [MarketplaceAuction](../addons/MarketplaceAuction.md), [MarketplaceListings](../addons/MarketplaceListings.md)

<a id="ev-itemcancelresult"></a>
### ItemCancelResult

Fires whenever the player tries to cancel one of their auctions.

| Parameter | Type | Description |
|---|---|---|
| `eResult` | GameLib.CodeEnumGenericError | The result of the player's attempt to cancel the auction. If it was successful, this value will be Ok. |
| `auctCanceled` | ItemAuction | The auction that the player attempted to cancel. |

*Argument types passed by the client binary:* `iD` → (Integer, ItemAuction)

**Trigger:** traced (direct)
- server message `ServerAuctionCancelResult` (0x565) — handler fires it directly

**Registered by:** [MarketplaceAuction](../addons/MarketplaceAuction.md), [MarketplaceListings](../addons/MarketplaceListings.md)

<a id="ev-itemclick"></a>
### ItemClick

*documented under [BagWindow](../libraries/BagWindow.md#ev-itemclick); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-itemconfirmclearrestockonequip"></a>
### ItemConfirmClearRestockOnEquip

*flags: Incomplete*

*Argument types passed by the client binary:* `iii` → (Integer, Integer, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API calls: `GameLib.SwapBagItems`, `BagWindow.AssignBag`

**Registered by:** [Character](../addons/Character.md)

<a id="ev-itemconfirmsoulboundonequip"></a>
### ItemConfirmSoulboundOnEquip

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-itemconfirmsoulboundonequip); flags: Incomplete*

*Argument types passed by the client binary:* `iii` → (Integer, Integer, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API calls: `GameLib.SwapBagItems`, `BagWindow.AssignBag`

**Registered by:** [Character](../addons/Character.md)

<a id="ev-itemdeprecationalert"></a>
### ItemDeprecationAlert

*flags: Incomplete*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** traced (indirect)
- server message `ServerMailItemDeprecation` (0x566) — handler fires it through 2 helper calls
- server message `ServerMailAvailable` (0x5A3) — handler fires it through 3 helper calls

**Registered by:** no shipped addon

<a id="ev-itemdropontarget"></a>
### ItemDropOnTarget

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [TargetFrame](../addons/TargetFrame.md)

**Registered by:** no shipped addon

<a id="ev-itemdurabilityupdate"></a>
### ItemDurabilityUpdate

Fires whenever one of the player's items loses some durability or gets repaired.

| Parameter | Type | Description |
|---|---|---|
| `itemUpdated` | Item | The item whose durability changed. |
| `nPreviousDurability` | Integer | The item's durability before the update. |

*Argument types passed by the client binary:* `Oi` → (Item, Integer)

**Trigger:** traced (direct)
- server message `Msg_0x1A7` (0x1A7) — handler fires it directly

**Registered by:** [Character](../addons/Character.md), [HUDAlerts](../addons/HUDAlerts.md), [Vendor](../addons/Vendor.md)

<a id="ev-itemlink"></a>
### ItemLink

Fires whenever the player attempts to add an item link to the chat window.

| Parameter | Type | Description |
|---|---|---|
| `itemLinked` | Item | The item that was linked in chat. |

*Argument types passed by the client binary:* `O` → (Item)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ContextMenuItem](../addons/ContextMenuItem.md)

<a id="ev-itemmodified"></a>
### ItemModified

Fires whenever the player makes a change to an item. These changes include adding runes, removing runes, and unlocking additional rune slots.

| Parameter | Type | Description |
|---|---|---|
| `itemModified` | Item | The item that the player modified. |

*Argument types passed by the client binary:* `O` → (Item)

**Trigger:** traced (direct)
- server message `Msg_0x07E` (0x07E) — handler fires it directly
- server message `Msg_0x56B` (0x56B) — handler fires it directly
- server message `Msg_0x56D` (0x56D) — handler fires it directly
- server message `Msg_0x56C` (0x56C) — handler fires it through 2 helper calls
- server message `ServerGuildBankInventoryAdd` (0x46F) — handler fires it through 3 helper calls

**Registered by:** [RuneSets](../addons/RuneSets.md), [Runecrafting](../addons/Runecrafting.md)

<a id="ev-itemremoved"></a>
### ItemRemoved

Fires whenever an item is removed from the player's inventory. This can be caused by destroying the item, turning in a quest that auto-removes the item, salvaging the item, or selling the item at a vendor.

| Parameter | Type | Description |
|---|---|---|
| `itemRemoved` | Item | The item that was removed from the player's inventory. |
| `nCount` | Integer | The stack size of the item that was deleted. |
| `eReason` | Item.CodeEnumItemUpdateReason | The reason the item was updated. |

*Argument types passed by the client binary:* `oii` → (Item, Integer, Integer)

**Trigger:** traced (indirect)
- server message `ServerItemDelete` (0x148) — handler fires it through 2 helper calls
- server message `ServerItemStackCountUpdate` (0x17F) — handler fires it through 2 helper calls
- server message `ServerItemAdd` (0x111) — handler fires it through 3 helper calls

**Registered by:** [Vendor](../addons/Vendor.md)

<a id="ev-itemsenttocrate"></a>
### ItemSentToCrate

Fires whenever the player sends a decor item from their inventory to the crate.

| Parameter | Type | Description |
|---|---|---|
| `itemMoved` | Item | The decor item that the player placed in their crate. |
| `nCount` | Integer | The stack size of the item that was sent to the crate. |
| `eReason` | Item.CodeEnumItemUpdateReason | The method the player used to send the item to the crate. |

*Argument types passed by the client binary:* `oii` → (Item, Integer, Integer)

**Trigger:** traced (indirect)
- server message `ServerItemDelete` (0x148) — handler fires it through 2 helper calls
- server message `ServerItemStackCountUpdate` (0x17F) — handler fires it through 2 helper calls
- server message `ServerItemAdd` (0x111) — handler fires it through 3 helper calls

**Registered by:** [ChatLog](../addons/ChatLog.md)
