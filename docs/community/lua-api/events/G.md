# Events: G

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · [D](D.md) · [E](E.md) · [F](F.md) · **G** · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · [P](P.md) · [Q](Q.md) · [R](R.md) · [S](S.md) · [T](T.md) · [U](U.md) · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-galacticarchivearticleadded"></a>
### GalacticArchiveArticleAdded

Fires whenever the player unlocks the first entry of a particular Galactic Archive Article.

| Parameter | Type | Description |
|---|---|---|
| `artNewArticle` | GalacticArchiveArticle | The article that was just unlocked. |

*Argument types passed by the client binary:* `G` → (GalacticArchiveArticle)

**Trigger:** traced (indirect)
- server message `ServerGalacticArchiveUpdate` (0x104) — handler fires it through 2 helper calls

**Registered by:** [GalacticArchive](../addons/GalacticArchive.md), [LoreWindow](../addons/LoreWindow.md)

<a id="ev-galacticarchiveentryadded"></a>
### GalacticArchiveEntryAdded

Fires whenever a new entry is unlocked for an already known Galactic Archive Article.

| Parameter | Type | Description |
|---|---|---|
| `artParent` | GalacticArchiveArticle | The article that this entry belongs to. |
| `entUnlocked` | GalacticArchiveEntry | The newly unlocked entry. |

*Argument types passed by the client binary:* `Gg` → (GalacticArchiveArticle, GalacticArchiveEntry)

**Trigger:** traced (indirect)
- server message `ServerGalacticArchiveUpdate` (0x104) — handler fires it through 2 helper calls

**Registered by:** [GalacticArchive](../addons/GalacticArchive.md)

<a id="ev-galacticarchivelinkclick"></a>
### GalacticArchiveLinkClick

*flags: Deprecated*

Fired whenever a player clicks a link in a Galactic Archive article.

| Parameter | Type | Description |
|---|---|---|
| `artLinkTarget` | GalacticArchiveArticle | The target of the link that was clicked. |

*Developer note (from the docs):* This isn't being referenced in Lua and is likely depricated.

*Argument types passed by the client binary:* `G` → (GalacticArchiveArticle)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-galacticarchiverefresh"></a>
### GalacticArchiveRefresh

Fires whenever the Galactic Archive refreshes. This is generally when the player changes zones.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerGalacticArchiveRefresh` (0x102) — handler fires it directly
- server message `ServerChangeWorld` (0x0AD) — handler fires it through 2 helper calls
- server message `ServerGalacticArchiveUpdate` (0x104) — handler fires it through 2 helper calls
- server message `ServerPlayerCreate` (0x25E) — handler fires it through 2 helper calls

**Registered by:** [GalacticArchive](../addons/GalacticArchive.md)

<a id="ev-gameclickprop"></a>
### GameClickProp

Fires whenever the player left clicks on a non-interactive object in the world.

| Parameter | Type | Description |
|---|---|---|
| `idProp` | Integer | The id number of the prop that the player selected. |

**Trigger:** unknown

**Registered by:** [ErrorDialog](../addons/ErrorDialog.md)

<a id="ev-gameclicksky"></a>
### GameClickSky

Fires when the player left clicks on the sky.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-gameclickunit"></a>
### GameClickUnit

Fires whenever the player left clicks on a unit in game.

| Parameter | Type | Description |
|---|---|---|
| `unitSelected` | Unit | The unit that was clicked on. |

**Trigger:** unknown

**Registered by:** [ErrorDialog](../addons/ErrorDialog.md)

<a id="ev-gameclickworld"></a>
### GameClickWorld

Fires whenever the player left clicks a location in the world.

| Parameter | Type | Description |
|---|---|---|
| `vec3Location` | Vector3 | The location where the player clicked in the world. |

**Trigger:** unknown

**Registered by:** [ErrorDialog](../addons/ErrorDialog.md)

<a id="ev-gameend"></a>
### GameEnd

*flags: Incomplete*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ProtectedAddons/Gacha](../addons/ProtectedAddons-Gacha.md)

<a id="ev-gametimehoursremaining"></a>
### GameTimeHoursRemaining

*documented under [CharacterScreenLib](../libraries/CharacterScreenLib.md#ev-gametimehoursremaining); flags: Deprecated, DevOnly, Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-generatetooltip"></a>
### GenerateTooltip

*documented under [Window](../libraries/Window.md#ev-generatetooltip); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `eToolTipType` | EToolTipType |  |
| `x` | Integer |  |
| `y` | Integer |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-genercievent-costumeswindowclosed"></a>
### GenerciEvent_CostumesWindowClosed

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Costumes](../addons/Costumes.md)

**Registered by:** [Inventory](../addons/Inventory.md)

<a id="ev-genercievent-costumeswindowopened"></a>
### GenerciEvent_CostumesWindowOpened

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Costumes](../addons/Costumes.md)

**Registered by:** [Inventory](../addons/Inventory.md)

<a id="ev-generic-matchmaker-togglecombatrole"></a>
### Generic_MatchMaker_ToggleCombatRole

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [MatchMaker](../addons/MatchMaker.md)

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-genericerror"></a>
### GenericError

Fires whenever the player causes a generic error that is flashed on the screen.

| Parameter | Type | Description |
|---|---|---|
| `eError` | GameLib.CodeEnumGenericError | The error that was fired. |
| `strMessage` | String | The string that should be shown when the error is thrown. |

*Argument types passed by the client binary:* `iS` → (Integer, String)

**Trigger:** traced (direct)
- server message `ServerGenericError` (0x106) — handler fires it directly
- server message `Msg_0x110` (0x110) — handler fires it directly
- server message `ServerHousingResult` (0x536) — handler fires it through 2 helper calls
- server message `ServerItemError` (0x56A) — handler fires it through 2 helper calls
- also fired synchronously by Lua API calls: `CraftingLib.InstallRuneIntoSlot`, `GameLib.ReplayLevelUp`, `ChallengesLib.ActivateChallenge`, `MatchMakingLib.Queue`, `MatchMakingLib.QueueAsGroup`, `Decor.Place`

**Registered by:** [FloatText](../addons/FloatText.md), [Vendor](../addons/Vendor.md)

<a id="ev-genericevent"></a>
### GenericEvent_

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Collectables](../addons/Collectables.md)

**Registered by:** no shipped addon

<a id="ev-genericevent-archivearticlelink"></a>
### GenericEvent_ArchiveArticleLink

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [GalacticArchive](../addons/GalacticArchive.md)

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-genericevent-attachwindow-groupdisplayoptions"></a>
### GenericEvent_AttachWindow_GroupDisplayOptions

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [GroupFrame](../addons/GroupFrame.md)

<a id="ev-genericevent-botchcraft"></a>
### GenericEvent_BotchCraft

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [CraftingResume](../addons/CraftingResume.md)

**Registered by:** [Crafting](../addons/Crafting.md), [CraftingGrid](../addons/CraftingGrid.md)

<a id="ev-genericevent-chatlogwhisper"></a>
### GenericEvent_ChatLogWhisper

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ContextMenuPlayer](../addons/ContextMenuPlayer.md)

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-genericevent-clearcraftsummary"></a>
### GenericEvent_ClearCraftSummary

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Crafting](../addons/Crafting.md), [CraftingGrid](../addons/CraftingGrid.md), [Runecrafting](../addons/Runecrafting.md), [Tradeskills](../addons/Tradeskills.md)

**Registered by:** [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md)

<a id="ev-genericevent-clearguild"></a>
### GenericEvent_ClearGuild

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [GuildContentRoster](../addons/GuildContentRoster.md)

**Registered by:** [Guild](../addons/Guild.md)

<a id="ev-genericevent-closecollectableswindow"></a>
### GenericEvent_CloseCollectablesWindow

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [VanityPets](../addons/VanityPets.md)

**Registered by:** [Collectables](../addons/Collectables.md)

<a id="ev-genericevent-closeeldanaugmentation"></a>
### GenericEvent_CloseEldanAugmentation

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Abilities](../addons/Abilities.md)

**Registered by:** [AbilityAMPs](../addons/AbilityAMPs.md)

<a id="ev-genericevent-closegareader"></a>
### GenericEvent_CloseGAReader

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [LoreWindow](../addons/LoreWindow.md)

**Registered by:** [GalacticArchive](../addons/GalacticArchive.md)

<a id="ev-genericevent-closezonecompletion"></a>
### GenericEvent_CloseZoneCompletion

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ZoneMap](../addons/ZoneMap.md)

**Registered by:** [ZoneCompletion](../addons/ZoneCompletion.md)

<a id="ev-genericevent-collectablesclose"></a>
### GenericEvent_CollectablesClose

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Collectables](../addons/Collectables.md)

**Registered by:** [MountCustomization](../addons/MountCustomization.md), [VanityPets](../addons/VanityPets.md)

<a id="ev-genericevent-collectablesready"></a>
### GenericEvent_CollectablesReady

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Collectables](../addons/Collectables.md)

**Registered by:** [MountCustomization](../addons/MountCustomization.md), [VanityPets](../addons/VanityPets.md)

<a id="ev-genericevent-collections-stopdatacube"></a>
### GenericEvent_Collections_StopDatacube

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [LoreWindow](../addons/LoreWindow.md)

**Registered by:** [HUDAlerts](../addons/HUDAlerts.md)

<a id="ev-genericevent-contextmenuitem"></a>
### GenericEvent_ContextMenuItem

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [CommDisplay](../addons/CommDisplay.md), [Dialog](../addons/Dialog.md), [MarketplaceAuction](../addons/MarketplaceAuction.md), [MarketplaceCommodity](../addons/MarketplaceCommodity.md), [MasterLoot](../addons/MasterLoot.md), [NeedVsGreed](../addons/NeedVsGreed.md), [QuestLog](../addons/QuestLog.md), [Tradeskills](../addons/Tradeskills.md), [Util](../addons/Util.md), [Vendor](../addons/Vendor.md)

**Registered by:** [ContextMenuItem](../addons/ContextMenuItem.md)

<a id="ev-genericevent-costumeunlock"></a>
### GenericEvent_CostumeUnlock

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [ContextMenuItem](../addons/ContextMenuItem.md), [Inventory](../addons/Inventory.md)

**Registered by:** [Costumes](../addons/Costumes.md)

<a id="ev-genericevent-craftfrompl"></a>
### GenericEvent_CraftFromPL

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [CraftingResume](../addons/CraftingResume.md), [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md), [MasterCraftsman](../addons/MasterCraftsman.md), [Tradeskills](../addons/Tradeskills.md)

**Registered by:** [CraftingResume](../addons/CraftingResume.md)

<a id="ev-genericevent-craftingresume-closecraftingwindows"></a>
### GenericEvent_CraftingResume_CloseCraftingWindows

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [CraftingResume](../addons/CraftingResume.md)

**Registered by:** [Crafting](../addons/Crafting.md), [CraftingGrid](../addons/CraftingGrid.md)

<a id="ev-genericevent-craftingresume-closeengraving"></a>
### GenericEvent_CraftingResume_CloseEngraving

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [CraftingResume](../addons/CraftingResume.md)

**Registered by:** [Runecrafting](../addons/Runecrafting.md)

<a id="ev-genericevent-craftingresume-openengraving"></a>
### GenericEvent_CraftingResume_OpenEngraving

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [CraftingResume](../addons/CraftingResume.md)

**Registered by:** [Runecrafting](../addons/Runecrafting.md), [Trading](../addons/Trading.md)

<a id="ev-genericevent-craftingsummary-closed"></a>
### GenericEvent_CraftingSummary_Closed

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md)

**Registered by:** [Crafting](../addons/Crafting.md), [Runecrafting](../addons/Runecrafting.md)

<a id="ev-genericevent-craftingsummaryisfinished"></a>
### GenericEvent_CraftingSummaryIsFinished

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md)

**Registered by:** [Crafting](../addons/Crafting.md), [CraftingGrid](../addons/CraftingGrid.md)

<a id="ev-genericevent-craftsummarymsg"></a>
### GenericEvent_CraftSummaryMsg

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Crafting](../addons/Crafting.md), [CraftingGrid](../addons/CraftingGrid.md), [Runecrafting](../addons/Runecrafting.md), [Tradeskills](../addons/Tradeskills.md)

**Registered by:** [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md)

<a id="ev-genericevent-destroycircles"></a>
### GenericEvent_DestroyCircles

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [SocialPanel](../addons/SocialPanel.md)

**Registered by:** [Circles](../addons/Circles.md)

<a id="ev-genericevent-destroycommunities"></a>
### GenericEvent_DestroyCommunities

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [SocialPanel](../addons/SocialPanel.md)

**Registered by:** [Communities](../addons/Communities.md)

<a id="ev-genericevent-destroyfriends"></a>
### GenericEvent_DestroyFriends

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [SocialPanel](../addons/SocialPanel.md)

**Registered by:** [FriendsList](../addons/FriendsList.md)

<a id="ev-genericevent-destroyguild"></a>
### GenericEvent_DestroyGuild

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [SocialPanel](../addons/SocialPanel.md)

**Registered by:** [Guild](../addons/Guild.md)

<a id="ev-genericevent-destroyneighbors"></a>
### GenericEvent_DestroyNeighbors

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [SocialPanel](../addons/SocialPanel.md)

**Registered by:** [NeighborList](../addons/NeighborList.md)

<a id="ev-genericevent-destroyreputation"></a>
### GenericEvent_DestroyReputation

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Character](../addons/Character.md)

**Registered by:** [Reputation](../addons/Reputation.md)

<a id="ev-genericevent-genericerror"></a>
### GenericEvent_GenericError

*Not in the client's bundled docs.*

**Trigger:** inferred from naming
- probably `ServerGenericError` (0x106) (name match only; no handler path found)

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-genericevent-hideinteractprompt"></a>
### GenericEvent_HideInteractPrompt

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [CSI](../addons/CSI.md)

**Registered by:** [HUDAlerts](../addons/HUDAlerts.md)

<a id="ev-genericevent-hudalerts-toggleinteractpopouttext"></a>
### GenericEvent_HUDAlerts_ToggleInteractPopoutText

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [HUDAlerts](../addons/HUDAlerts.md)

**Registered by:** [HUDAlerts](../addons/HUDAlerts.md)

<a id="ev-genericevent-initializeachievementtree"></a>
### GenericEvent_InitializeAchievementTree

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Tradeskills](../addons/Tradeskills.md)

**Registered by:** [Tradeskills](../addons/Tradeskills.md)

<a id="ev-genericevent-initializecircles"></a>
### GenericEvent_InitializeCircles

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [SocialPanel](../addons/SocialPanel.md)

**Registered by:** [Circles](../addons/Circles.md)

<a id="ev-genericevent-initializecommunities"></a>
### GenericEvent_InitializeCommunities

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [SocialPanel](../addons/SocialPanel.md)

**Registered by:** [Communities](../addons/Communities.md)

<a id="ev-genericevent-initializefriends"></a>
### GenericEvent_InitializeFriends

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [SocialPanel](../addons/SocialPanel.md)

**Registered by:** [FriendsList](../addons/FriendsList.md)

<a id="ev-genericevent-initializegroupleaderoptions"></a>
### GenericEvent_InitializeGroupLeaderOptions

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [GroupFrame](../addons/GroupFrame.md)

**Registered by:** [GroupFrame](../addons/GroupFrame.md)

<a id="ev-genericevent-initializeguild"></a>
### GenericEvent_InitializeGuild

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [SocialPanel](../addons/SocialPanel.md)

**Registered by:** [Guild](../addons/Guild.md)

<a id="ev-genericevent-initializeneighbors"></a>
### GenericEvent_InitializeNeighbors

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [SocialPanel](../addons/SocialPanel.md)

**Registered by:** [NeighborList](../addons/NeighborList.md)

<a id="ev-genericevent-initializereputation"></a>
### GenericEvent_InitializeReputation

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Character](../addons/Character.md)

**Registered by:** [Reputation](../addons/Reputation.md)

<a id="ev-genericevent-initializeschematicstree"></a>
### GenericEvent_InitializeSchematicsTree

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Tradeskills](../addons/Tradeskills.md)

**Registered by:** [Tradeskills](../addons/Tradeskills.md)

<a id="ev-genericevent-initializetradeskilltalents"></a>
### GenericEvent_InitializeTradeskillTalents

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Tradeskills](../addons/Tradeskills.md)

**Registered by:** [Tradeskills](../addons/Tradeskills.md)

<a id="ev-genericevent-interfacemenu-opencontracts"></a>
### GenericEvent_InterfaceMenu_OpenContracts

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Contracts](../addons/Contracts.md)

<a id="ev-genericevent-interfacemenu-openengraving"></a>
### GenericEvent_InterfaceMenu_OpenEngraving

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [CraftingResume](../addons/CraftingResume.md)

<a id="ev-genericevent-interfacemenu-toggleengraving"></a>
### GenericEvent_InterfaceMenu_ToggleEngraving

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Runecrafting](../addons/Runecrafting.md)

<a id="ev-genericevent-linkitemtochat"></a>
### GenericEvent_LinkItemToChat

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ContextMenuItem](../addons/ContextMenuItem.md)

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-genericevent-loaddecorpreview"></a>
### GenericEvent_LoadDecorPreview

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ContextMenuItem](../addons/ContextMenuItem.md)

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-genericevent-loaditempreview"></a>
### GenericEvent_LoadItemPreview

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ContextMenuItem](../addons/ContextMenuItem.md)

**Registered by:** [Inventory](../addons/Inventory.md)

<a id="ev-genericevent-lootchannelmessage"></a>
### GenericEvent_LootChannelMessage

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [ChatLog](../addons/ChatLog.md), [Crafting](../addons/Crafting.md), [CraftingGrid](../addons/CraftingGrid.md), [CraftingResume](../addons/CraftingResume.md), [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md), [MarketplaceAuction](../addons/MarketplaceAuction.md), [MarketplaceListings](../addons/MarketplaceListings.md), [MasterLoot](../addons/MasterLoot.md), [NeedVsGreed](../addons/NeedVsGreed.md), [Vendor](../addons/Vendor.md)

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-genericevent-minimizezonecompletion"></a>
### GenericEvent_MinimizeZoneCompletion

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [ZoneCompletion](../addons/ZoneCompletion.md)

<a id="ev-genericevent-mountschecked"></a>
### GenericEvent_MountsChecked

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [MountCustomization](../addons/MountCustomization.md)

<a id="ev-genericevent-mountsunchecked"></a>
### GenericEvent_MountsUnchecked

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [MountCustomization](../addons/MountCustomization.md)

<a id="ev-genericevent-newcontextmenufriend"></a>
### GenericEvent_NewContextMenuFriend

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [FriendsList](../addons/FriendsList.md)

**Registered by:** [ContextMenuPlayer](../addons/ContextMenuPlayer.md)

<a id="ev-genericevent-newcontextmenuplayer"></a>
### GenericEvent_NewContextMenuPlayer

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [ChatLog](../addons/ChatLog.md), [Communities](../addons/Communities.md), [MasterLoot](../addons/MasterLoot.md), [NeighborList](../addons/NeighborList.md), [RaidFrameBase](../addons/RaidFrameBase.md)

**Registered by:** [ContextMenuPlayer](../addons/ContextMenuPlayer.md)

<a id="ev-genericevent-newcontextmenuplayerdetailed"></a>
### GenericEvent_NewContextMenuPlayerDetailed

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Circles](../addons/Circles.md), [GroupFrame](../addons/GroupFrame.md), [GuildContentRoster](../addons/GuildContentRoster.md), [MasterLoot](../addons/MasterLoot.md), [RaidFrameBase](../addons/RaidFrameBase.md), [TargetFrame](../addons/TargetFrame.md), [Who](../addons/Who.md)

**Registered by:** [ContextMenuPlayer](../addons/ContextMenuPlayer.md)

<a id="ev-genericevent-opencollectables"></a>
### GenericEvent_OpenCollectables

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ActionBarFrame](../addons/ActionBarFrame.md)

**Registered by:** [Collectables](../addons/Collectables.md)

<a id="ev-genericevent-opencostumes"></a>
### GenericEvent_OpenCostumes

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Character](../addons/Character.md)

**Registered by:** [Costumes](../addons/Costumes.md)

<a id="ev-genericevent-openeldanaugmentation"></a>
### GenericEvent_OpenEldanAugmentation

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Abilities](../addons/Abilities.md)

**Registered by:** [AbilityAMPs](../addons/AbilityAMPs.md)

<a id="ev-genericevent-openeventstats"></a>
### GenericEvent_OpenEventStats

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [MatchTracker](../addons/MatchTracker.md), [PubliceventTracker](../addons/PubliceventTracker.md)

**Registered by:** [PublicEventStats](../addons/PublicEventStats.md)

<a id="ev-genericevent-openeventstatszombie"></a>
### GenericEvent_OpenEventStatsZombie

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [PubliceventTracker](../addons/PubliceventTracker.md)

**Registered by:** [PublicEventStats](../addons/PublicEventStats.md)

<a id="ev-genericevent-openfriendspanel"></a>
### GenericEvent_OpenFriendsPanel

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [SocialPanel](../addons/SocialPanel.md)

<a id="ev-genericevent-openguildpanel"></a>
### GenericEvent_OpenGuildPanel

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [SocialPanel](../addons/SocialPanel.md)

<a id="ev-genericevent-openneighborspanel"></a>
### GenericEvent_OpenNeighborsPanel

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [SocialPanel](../addons/SocialPanel.md)

<a id="ev-genericevent-opennoncombatspellbook"></a>
### GenericEvent_OpenNonCombatSpellbook

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [NonCombatSpellbook](../addons/NonCombatSpellbook.md)

<a id="ev-genericevent-openreportplayerticket"></a>
### GenericEvent_OpenReportPlayerTicket

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ReportPlayer](../addons/ReportPlayer.md)

**Registered by:** `PlayerTicket/PlayerTicket.lua`

<a id="ev-genericevent-opento"></a>
### GenericEvent_OpenTo

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Collectables](../addons/Collectables.md)

<a id="ev-genericevent-opentosearchschematic"></a>
### GenericEvent_OpenToSearchSchematic

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Tradeskills](../addons/Tradeskills.md)

**Registered by:** [Tradeskills](../addons/Tradeskills.md)

<a id="ev-genericevent-opentospecificschematic"></a>
### GenericEvent_OpenToSpecificSchematic

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Tradeskills](../addons/Tradeskills.md)

<a id="ev-genericevent-opentospecifictechtree"></a>
### GenericEvent_OpenToSpecificTechTree

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [CraftingGrid](../addons/CraftingGrid.md), [Tradeskills](../addons/Tradeskills.md)

**Registered by:** [Tradeskills](../addons/Tradeskills.md)

<a id="ev-genericevent-opentutorialmenu"></a>
### GenericEvent_OpenTutorialMenu

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Tutorial](../addons/Tutorial.md)

**Registered by:** [Tutorial](../addons/Tutorial.md)

<a id="ev-genericevent-openzonecompletion"></a>
### GenericEvent_OpenZoneCompletion

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ZoneMap](../addons/ZoneMap.md)

**Registered by:** [ZoneCompletion](../addons/ZoneCompletion.md) (2)

<a id="ev-genericevent-playercampstart"></a>
### GenericEvent_PlayerCampStart

*flags: Deprecated*

Fired whenever the player starts to log off.

*Developer note (from the docs):* This does not appear to be fired from code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-genericevent-playerexitcancel"></a>
### GenericEvent_PlayerExitCancel

*flags: Deprecated*

Fires when the player cancels the log off timer.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-genericevent-questlink"></a>
### GenericEvent_QuestLink

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [ContractTracker](../addons/ContractTracker.md), [QuestLog](../addons/QuestLog.md), [QuestTracker](../addons/QuestTracker.md)

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-genericevent-questlog-trackbtnclicked"></a>
### GenericEvent_QuestLog_TrackBtnClicked

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [QuestLog](../addons/QuestLog.md)

**Registered by:** [QuestTracker](../addons/QuestTracker.md)

<a id="ev-genericevent-questtrackerrenumbered"></a>
### GenericEvent_QuestTrackerRenumbered

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [MiniMap](../addons/MiniMap.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-genericevent-raid-toggleleaderoptions"></a>
### GenericEvent_Raid_ToggleLeaderOptions

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [RaidFrameBase](../addons/RaidFrameBase.md)

**Registered by:** [RaidFrameLeaderOptions](../addons/RaidFrameLeaderOptions.md)

<a id="ev-genericevent-raid-togglemasterloot"></a>
### GenericEvent_Raid_ToggleMasterLoot

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [RaidFrameBase](../addons/RaidFrameBase.md)

**Registered by:** [RaidFrameMasterLoot](../addons/RaidFrameMasterLoot.md)

<a id="ev-genericevent-raid-uncheckleaderoptions"></a>
### GenericEvent_Raid_UncheckLeaderOptions

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [RaidFrameLeaderOptions](../addons/RaidFrameLeaderOptions.md)

**Registered by:** [RaidFrameBase](../addons/RaidFrameBase.md)

<a id="ev-genericevent-raid-uncheckmasterloot"></a>
### GenericEvent_Raid_UncheckMasterLoot

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [RaidFrameMasterLoot](../addons/RaidFrameMasterLoot.md)

**Registered by:** [RaidFrameBase](../addons/RaidFrameBase.md)

<a id="ev-genericevent-registerarenateam"></a>
### GenericEvent_RegisterArenaTeam

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [MatchMaker](../addons/MatchMaker.md)

**Registered by:** [ArenaTeam](../addons/ArenaTeam.md) (2)

<a id="ev-genericevent-registercollectablewindow"></a>
### GenericEvent_RegisterCollectableWindow

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [MountCustomization](../addons/MountCustomization.md), [VanityPets](../addons/VanityPets.md)

**Registered by:** [Collectables](../addons/Collectables.md)

<a id="ev-genericevent-registerwarparty"></a>
### GenericEvent_RegisterWarparty

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [MatchMaker](../addons/MatchMaker.md)

**Registered by:** [Warparty](../addons/Warparty.md) (2)

<a id="ev-genericevent-reportplayerarenainvite"></a>
### GenericEvent_ReportPlayerArenaInvite

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ArenaTeam](../addons/ArenaTeam.md)

**Registered by:** [ReportPlayer](../addons/ReportPlayer.md)

<a id="ev-genericevent-reportplayerchat"></a>
### GenericEvent_ReportPlayerChat

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ContextMenuPlayer](../addons/ContextMenuPlayer.md)

**Registered by:** [ReportPlayer](../addons/ReportPlayer.md)

<a id="ev-genericevent-reportplayercircleinvite"></a>
### GenericEvent_ReportPlayerCircleInvite

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Circles](../addons/Circles.md)

**Registered by:** [ReportPlayer](../addons/ReportPlayer.md)

<a id="ev-genericevent-reportplayercommunityinvite"></a>
### GenericEvent_ReportPlayerCommunityInvite

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Communities](../addons/Communities.md)

**Registered by:** no shipped addon

<a id="ev-genericevent-reportplayerfriendinvite"></a>
### GenericEvent_ReportPlayerFriendInvite

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [FriendsList](../addons/FriendsList.md)

**Registered by:** [ReportPlayer](../addons/ReportPlayer.md)

<a id="ev-genericevent-reportplayergroupinvite"></a>
### GenericEvent_ReportPlayerGroupInvite

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [GroupFrame](../addons/GroupFrame.md)

**Registered by:** [ReportPlayer](../addons/ReportPlayer.md)

<a id="ev-genericevent-reportplayerguildinvite"></a>
### GenericEvent_ReportPlayerGuildInvite

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Guild](../addons/Guild.md)

**Registered by:** [ReportPlayer](../addons/ReportPlayer.md)

<a id="ev-genericevent-reportplayermail"></a>
### GenericEvent_ReportPlayerMail

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Mail](../addons/Mail.md)

**Registered by:** [ReportPlayer](../addons/ReportPlayer.md)

<a id="ev-genericevent-reportplayerneighborinvite"></a>
### GenericEvent_ReportPlayerNeighborInvite

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [NeighborList](../addons/NeighborList.md)

**Registered by:** [ReportPlayer](../addons/ReportPlayer.md)

<a id="ev-genericevent-reportplayerpvp"></a>
### GenericEvent_ReportPlayerPvP

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [PublicEventStats](../addons/PublicEventStats.md)

**Registered by:** [ReportPlayer](../addons/ReportPlayer.md)

<a id="ev-genericevent-reportplayertrade"></a>
### GenericEvent_ReportPlayerTrade

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Trading](../addons/Trading.md)

**Registered by:** [ReportPlayer](../addons/ReportPlayer.md)

<a id="ev-genericevent-reportplayerunit"></a>
### GenericEvent_ReportPlayerUnit

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ContextMenuPlayer](../addons/ContextMenuPlayer.md)

**Registered by:** [ReportPlayer](../addons/ReportPlayer.md)

<a id="ev-genericevent-reportplayerwarpartyinvite"></a>
### GenericEvent_ReportPlayerWarpartyInvite

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Warparty](../addons/Warparty.md)

**Registered by:** [ReportPlayer](../addons/ReportPlayer.md)

<a id="ev-genericevent-requestcollectablesready"></a>
### GenericEvent_RequestCollectablesReady

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [MountCustomization](../addons/MountCustomization.md), [VanityPets](../addons/VanityPets.md)

**Registered by:** [Collectables](../addons/Collectables.md)

<a id="ev-genericevent-resetcachedamps"></a>
### GenericEvent_ResetCachedAMPs

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Abilities](../addons/Abilities.md)

**Registered by:** no shipped addon

<a id="ev-genericevent-restoredatachron"></a>
### GenericEvent_RestoreDatachron

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Housing](../addons/Housing.md)

**Registered by:** [Datachron](../addons/Datachron.md)

<a id="ev-genericevent-rightclick-openengraving"></a>
### GenericEvent_RightClick_OpenEngraving

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ContextMenuItem](../addons/ContextMenuItem.md)

**Registered by:** [Runecrafting](../addons/Runecrafting.md)

<a id="ev-genericevent-servicetokenprompt"></a>
### GenericEvent_ServiceTokenPrompt

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [CharacterCustomization](../addons/CharacterCustomization.md), [Costumes](../addons/Costumes.md), [GuildRegistration](../addons/GuildRegistration.md), [Housing](../addons/Housing.md), [PlayerPath](../addons/PlayerPath.md), [Runecrafting](../addons/Runecrafting.md)

**Registered by:** [ServiceTokenConfirmation](../addons/ServiceTokenConfirmation.md)

<a id="ev-genericevent-showconfirmleavedisband"></a>
### GenericEvent_ShowConfirmLeaveDisband

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [GroupFrame](../addons/GroupFrame.md)

**Registered by:** [GroupFrame](../addons/GroupFrame.md)

<a id="ev-genericevent-showgalacticarchive"></a>
### GenericEvent_ShowGalacticArchive

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ChatLog](../addons/ChatLog.md)

**Registered by:** [GalacticArchive](../addons/GalacticArchive.md)

<a id="ev-genericevent-showquestlog"></a>
### GenericEvent_ShowQuestLog

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [ChatLog](../addons/ChatLog.md), [QuestTracker](../addons/QuestTracker.md)

**Registered by:** [QuestLog](../addons/QuestLog.md)

<a id="ev-genericevent-splititemstack"></a>
### GenericEvent_SplitItemStack

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ContextMenuItem](../addons/ContextMenuItem.md)

**Registered by:** [Inventory](../addons/Inventory.md)

<a id="ev-genericevent-startcircuitcraft"></a>
### GenericEvent_StartCircuitCraft

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [CraftingResume](../addons/CraftingResume.md), [MasterCraftsman](../addons/MasterCraftsman.md)

**Registered by:** [Crafting](../addons/Crafting.md), [Trading](../addons/Trading.md)

<a id="ev-genericevent-startcraftcastbar"></a>
### GenericEvent_StartCraftCastBar

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Crafting](../addons/Crafting.md), [CraftingGrid](../addons/CraftingGrid.md), [Runecrafting](../addons/Runecrafting.md)

**Registered by:** [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md)

<a id="ev-genericevent-startcraftinggrid"></a>
### GenericEvent_StartCraftingGrid

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [CraftingGrid](../addons/CraftingGrid.md), [CraftingResume](../addons/CraftingResume.md)

**Registered by:** [CraftingGrid](../addons/CraftingGrid.md), [Trading](../addons/Trading.md)

<a id="ev-genericevent-stopcircuitcraft"></a>
### GenericEvent_StopCircuitCraft

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [CraftingResume](../addons/CraftingResume.md)

**Registered by:** [Crafting](../addons/Crafting.md)

<a id="ev-genericevent-stopcraftinggrid"></a>
### GenericEvent_StopCraftingGrid

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [CraftingResume](../addons/CraftingResume.md)

**Registered by:** [CraftingGrid](../addons/CraftingGrid.md)

<a id="ev-genericevent-stopplayingdatacube"></a>
### GenericEvent_StopPlayingDatacube

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [HUDAlerts](../addons/HUDAlerts.md)

**Registered by:** [LoreWindow](../addons/LoreWindow.md)

<a id="ev-genericevent-systemchannelmessage"></a>
### GenericEvent_SystemChannelMessage

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [AccountInventory](../addons/AccountInventory.md), [ContextMenuPlayer](../addons/ContextMenuPlayer.md), [FriendsList](../addons/FriendsList.md), [GroupFrame](../addons/GroupFrame.md), [MarketplaceCREDD](../addons/MarketplaceCREDD.md), [MarketplaceCommodity](../addons/MarketplaceCommodity.md), [NeighborList](../addons/NeighborList.md), [OptionsInterface](../addons/OptionsInterface.md), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md), [PublicEventStats](../addons/PublicEventStats.md), [ReportPlayer](../addons/ReportPlayer.md), [Trading](../addons/Trading.md), [Tutorial](../addons/Tutorial.md), [ZoneMap](../addons/ZoneMap.md), `PlayerTicket/PlayerTicket.lua`

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-genericevent-toggleaccountinventory"></a>
### GenericEvent_ToggleAccountInventory

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [MarketplaceCREDD](../addons/MarketplaceCREDD.md)

**Registered by:** [AccountInventory](../addons/AccountInventory.md)

<a id="ev-genericevent-togglecollectibleswindow"></a>
### GenericEvent_ToggleCollectiblesWindow

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Collectables](../addons/Collectables.md)

<a id="ev-genericevent-togglecostumes"></a>
### GenericEvent_ToggleCostumes

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Costumes](../addons/Costumes.md)

<a id="ev-genericevent-togglegroupbag"></a>
### GenericEvent_ToggleGroupBag

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [GroupFrame](../addons/GroupFrame.md), [RaidFrameBase](../addons/RaidFrameBase.md)

**Registered by:** [MasterLoot](../addons/MasterLoot.md)

<a id="ev-genericevent-togglenameplate-bdrawtot"></a>
### GenericEvent_ToggleNameplate_bDrawToT

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [OptionsInterface](../addons/OptionsInterface.md)

**Registered by:** no shipped addon

<a id="ev-genericevent-togglereputation"></a>
### GenericEvent_ToggleReputation

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Character](../addons/Character.md)

<a id="ev-genericevent-togglescanbotcustomize"></a>
### GenericEvent_ToggleScanBotCustomize

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [PathTracker](../addons/PathTracker.md)

**Registered by:** [PathScientistContent](../addons/PathScientistContent.md)

<a id="ev-genericevent-updategroupleaderoptions"></a>
### GenericEvent_UpdateGroupLeaderOptions

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [GroupFrame](../addons/GroupFrame.md)

**Registered by:** [GroupFrame](../addons/GroupFrame.md)

<a id="ev-genericevent-vanitypetschecked"></a>
### GenericEvent_VanityPetsChecked

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [VanityPets](../addons/VanityPets.md)

<a id="ev-genericevent-vanitypetsunchecked"></a>
### GenericEvent_VanityPetsUnchecked

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [VanityPets](../addons/VanityPets.md)

<a id="ev-genericevent-zonemap-setmapcompletionshown"></a>
### GenericEvent_ZoneMap_SetMapCompletionShown

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ZoneMap](../addons/ZoneMap.md)

**Registered by:** [ZoneCompletion](../addons/ZoneCompletion.md)

<a id="ev-genericevent-zonemap-zonechanged"></a>
### GenericEvent_ZoneMap_ZoneChanged

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ZoneMap](../addons/ZoneMap.md)

**Registered by:** [ZoneCompletion](../addons/ZoneCompletion.md)

<a id="ev-genericevent-zonemap-zoomlevelchanged"></a>
### GenericEvent_ZoneMap_ZoomLevelChanged

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ZoneMap](../addons/ZoneMap.md)

**Registered by:** [ZoneCompletion](../addons/ZoneCompletion.md)

<a id="ev-genericfloater"></a>
### GenericFloater

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `US` → (Unit, String)

**Trigger:** traced (direct)
- server message `ServerGenericFloaterLocalised` (0x723) — handler fires it directly
- server message `ServerGenericFloaterString` (0x724) — handler fires it directly
- server message `ServerGenericFloaterComplex` (0x738) — handler fires it directly
- also fired synchronously by Lua API calls: `Spell.ShowFloater`, `GameLib.ConfirmPartialUnlock`, `Contract.Accept`, `Contract.Complete`
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ContextMenuPlayer](../addons/ContextMenuPlayer.md)

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-genericmapnodechosen"></a>
### GenericMapNodeChosen

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-genericmapnodechosen)*

**Trigger:** inferred from naming
- probably `ServerGenericMapNode` (0x737) (name match only; no handler path found)

**Registered by:** no shipped addon

<a id="ev-genericmapnodedisabled"></a>
### GenericMapNodeDisabled

Fires whenever a GenericMapNode is disabled and hidden on the GenericMap.

| Parameter | Type | Description |
|---|---|---|
| `mapDisabled` | GenericMapNode | The GenericMapNode that was disabled. |

*Argument types passed by the client binary:* `R` → (GenericMapNode)

**Trigger:** traced (direct)
- server message `ServerGenericMapNode` (0x737) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-genericmapnodeenabled"></a>
### GenericMapNodeEnabled

Fires whenever a GenericMapNode becomes active and is shown on the GenericMap.

| Parameter | Type | Description |
|---|---|---|
| `mapEnabled` | GenericMapNode | The GenericMapNode that was enabled. |

*Argument types passed by the client binary:* `R` → (GenericMapNode)

**Trigger:** traced (direct)
- server message `ServerGenericMapNode` (0x737) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-genericmapshow"></a>
### GenericMapShow

*flags: NotStandard*

Fires when the generic map should be shown to the player.

| Parameter | Type | Description |
|---|---|---|
| `idZoneMap` | Integer | The zone map id that should be shown. |
| `arGenericMapNodeInfo` | Table[] |  Fields: `bEnabled` Boolean; `oNode` GenericMapNode |

*Developer note (from the docs):* Needs to be changed from oNode to mapNode

*Argument types passed by the client binary:* `iT` → (Integer, Table)

**Trigger:** inferred from naming
- probably `ServerGenericMapShow` (0x758) (name match only; no handler path found)

**Registered by:** no shipped addon

<a id="ev-gmchattellfailed"></a>
### GMChatTellFailed

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-griddoubleclick"></a>
### GridDoubleClick

*documented under [GridWindow](../libraries/GridWindow.md#ev-griddoubleclick); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `iRow` | Integer |  |
| `iCol` | Integer |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-gridselchange"></a>
### GridSelChange

*documented under [GridWindow](../libraries/GridWindow.md#ev-gridselchange); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `iRow` | Integer |  |
| `iCol` | Integer |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-gridselchanging"></a>
### GridSelChanging

*documented under [GridWindow](../libraries/GridWindow.md#ev-gridselchanging); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `iRow` | Integer |  |
| `iCol` | Integer |  |
| `iCurrRow` | Integer |  |
| `iCurrCol` | Integer |  |
| `bAllowChange` | Boolean |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-gridsort"></a>
### GridSort

*documented under [GridWindow](../libraries/GridWindow.md#ev-gridsort); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `iCol` | Integer |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-group-acceptinvite"></a>
### Group_AcceptInvite

*documented under [GroupLib](../libraries/GroupLib.md#ev-group-acceptinvite); flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `GroupLib.AcceptInvite`

**Registered by:** [GroupFrame](../addons/GroupFrame.md)

<a id="ev-group-add"></a>
### Group_Add

Fires whenever another player is added to a group that the current player is already part of.

| Parameter | Type | Description |
|---|---|---|
| `strName` | String | The name of the player that was added to the group. |

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** traced (direct)
- server message `ServerGroupMemberAdd` (0x405) — handler fires it directly

**Registered by:** [GroupFrame](../addons/GroupFrame.md), [MatchMaker](../addons/MatchMaker.md), [MiniMap](../addons/MiniMap.md), [RaidFrameBase](../addons/RaidFrameBase.md), [SuggestedMenu](../addons/SuggestedMenu.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-group-changed"></a>
### Group_Changed

*documented under [GroupLib](../libraries/GroupLib.md#ev-group-changed); flags: Deprecated, Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-group-declineinvite"></a>
### Group_DeclineInvite

*documented under [GroupLib](../libraries/GroupLib.md#ev-group-declineinvite); flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `GroupLib.DeclineInvite`

**Registered by:** [GroupFrame](../addons/GroupFrame.md)

<a id="ev-group-disbanded"></a>
### Group_Disbanded

*documented under [GroupLib](../libraries/GroupLib.md#ev-group-disbanded); flags: Deprecated, Incomplete*

Handles the output of a group leave and if the group empties and disbands.

| Parameter | Type | Description |
|---|---|---|
| `nReason` | Integer | The reason for the group leave. This can be a kick or a leave. |
| `nGroupMemberIndex` | Integer | The affected group member's index in the group. |
| `nGroupActorIndex` | Integer | The kicker actor member's index in the group. |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-group-flagschanged"></a>
### Group_FlagsChanged

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerGroupFlagsChanged` (0x410) — handler fires it directly

**Registered by:** [GroupFrame](../addons/GroupFrame.md), [QuestTracker](../addons/QuestTracker.md), [RaidFrameBase](../addons/RaidFrameBase.md), [Who](../addons/Who.md)

<a id="ev-group-invite-declined"></a>
### Group_Invite_Declined

*documented under [GroupLib](../libraries/GroupLib.md#ev-group-invite-declined); flags: Deprecated, Incomplete*

Outputs the refused invitation to a group invite.

| Parameter | Type | Description |
|---|---|---|
| `tTableRef` | Table | Table reference to the invited player from the current context. |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-group-invite-result"></a>
### Group_Invite_Result

*documented under [GroupLib](../libraries/GroupLib.md#ev-group-invite-result); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `nTableRef` | Lua Table |  |

*Argument types passed by the client binary:* `Si` → (String, Integer) — **differs from the documented parameters: docs list 1 parameter, client passes 2.**

**Trigger:** traced (direct)
- server message `ServerGroupInviteResult` (0x41D) — handler fires it directly

**Registered by:** [GroupFrame](../addons/GroupFrame.md)

<a id="ev-group-invited"></a>
### Group_Invited

*documented under [GroupLib](../libraries/GroupLib.md#ev-group-invited); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `nTableRef` | Lua Table |  |

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** traced (direct)
- server message `ServerGroupInviteReceived` (0x41F) — handler fires it directly

**Registered by:** [GroupFrame](../addons/GroupFrame.md)

<a id="ev-group-join"></a>
### Group_Join

Fires whenever the current player first joins a group.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerGroupJoin` (0x427) — handler fires it directly

**Registered by:** [ContextMenuPlayer](../addons/ContextMenuPlayer.md), [GroupFrame](../addons/GroupFrame.md), [MatchMaker](../addons/MatchMaker.md), [MiniMap](../addons/MiniMap.md), [QuestLog](../addons/QuestLog.md), [QuestTracker](../addons/QuestTracker.md), [RaidFrameBase](../addons/RaidFrameBase.md), [SuggestedMenu](../addons/SuggestedMenu.md), [Who](../addons/Who.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-group-joinrequest"></a>
### Group_JoinRequest

Fires whenever a player sends a request to join an existing party.

| Parameter | Type | Description |
|---|---|---|
| `strRequesterName` | String | The name of the player requesting to join the group. |

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** traced (direct)
- server message `ServerGroupRequestJoinResponse` (0x424) — handler fires it directly

**Registered by:** [GroupFrame](../addons/GroupFrame.md)

<a id="ev-group-left"></a>
### Group_Left

Fires whenever the player is no longer in the group. This only fires for the current player.

| Parameter | Type | Description |
|---|---|---|
| `eReason` | GroupLib.RemoveReason | The method used to remove the player from the group. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerGroupLeave` (0x42D) — handler fires it directly
- server message `ServerGroupJoin` (0x427) — handler fires it through 2 helper calls

**Registered by:** [ContextMenuPlayer](../addons/ContextMenuPlayer.md), [GroupFrame](../addons/GroupFrame.md), [MasterLoot](../addons/MasterLoot.md), [MatchMaker](../addons/MatchMaker.md), [MiniMap](../addons/MiniMap.md), [QuestLog](../addons/QuestLog.md), [QuestTracker](../addons/QuestTracker.md), [RaidFrameBase](../addons/RaidFrameBase.md), [SuggestedMenu](../addons/SuggestedMenu.md), [Who](../addons/Who.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-group-lootruleschanged"></a>
### Group_LootRulesChanged

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerGroupLootRulesChange` (0x42F) — handler fires it directly

**Registered by:** [GroupFrame](../addons/GroupFrame.md), [RaidFrameBase](../addons/RaidFrameBase.md)

<a id="ev-group-memberflagschanged"></a>
### Group_MemberFlagsChanged

*flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `nMemberIdx` | Integer | The member index of the character whose permissions changed. |
| `bIsFromPromotion` | boolean | Whether or not the change in permissions is due to the character being promoted. |
| `tFlags` | Table |  Fields: `bCanInvite` Boolean; `bCanKick` Boolean; `bDisconnected` Boolean; `bPending` Boolean; `bTank` Boolean; `bHealer` Boolean; `bDPS` Boolean; `bMainTank` Boolean; `bMainAssist` Boolean; `bRaidAssistant` Boolean; `bReady` Boolean; `bRoleLock` Boolean; `bCanMark` Boolean; `bHasSetReady` Boolean |

*Developer note (from the docs):* Not sure what Pending and HasSetReady are

*Argument types passed by the client binary:* `ibT` → (Integer, Boolean, Table)

**Trigger:** traced (direct)
- server message `ServerGroupMemberFlagsChanged` (0x437) — handler fires it directly

**Registered by:** [GroupFrame](../addons/GroupFrame.md), [RaidFrameBase](../addons/RaidFrameBase.md)

<a id="ev-group-memberorderchanged"></a>
### Group_MemberOrderChanged

*flags: Deprecated*

Fires whenever the group's order has changed.

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-group-memberpromoted"></a>
### Group_MemberPromoted

Fires whenever a group member is promoted to group leader

| Parameter | Type | Description |
|---|---|---|
| `strName` | String | The name of the player who was promoted to leader. |
| `bSelf` | Boolean | Whether the current player was promoted. |

*Argument types passed by the client binary:* `Sb` → (String, Boolean)

**Trigger:** traced (direct)
- server message `ServerGroupPromote` (0x447) — handler fires it directly

**Registered by:** [GroupFrame](../addons/GroupFrame.md)

<a id="ev-group-mentor"></a>
### Group_Mentor

*flags: NotStandard*

Fired whenever the player should be given the option to mentor another character and whenever they stop mentoring someone.

| Parameter | Type | Description |
|---|---|---|
| `arMentorTargets` | Table |  Fields: `unitMentee` Unit; `tMemberInfo` Table |

*Developer note (from the docs):* PlayerPathLib.PlayerPathType needs to be made into an enum. Need to find out how certain flags are toggled.

*Argument types passed by the client binary:* `Tbb` → (Table, Boolean, Boolean) — **differs from the documented parameters: docs list 1 parameter, client passes 3.**

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [GroupFrame](../addons/GroupFrame.md)

<a id="ev-group-mentorleftaoi"></a>
### Group_MentorLeftAOI

Fired whenever a pair of players using mentoring get too far apart, when the players move within range again, and when the timer to move within range runs out.

| Parameter | Type | Description |
|---|---|---|
| `nTimeUntilCanceled` | Integer | How long the players have (in seconds) to return to eachother's Area of Interest before the Mentoring status is canceled. |
| `bTimerStop` | Boolean | Whether or not the countdown timer has stopped. This can be because the players have moved within range of eachother or the timer has expired. |

*Argument types passed by the client binary:* `ib` → (Integer, Boolean)

**Trigger:** traced (direct)
- server message `Msg_0x43A` (0x43A) — handler fires it directly

**Registered by:** [GroupFrame](../addons/GroupFrame.md)

<a id="ev-group-mentorrelationship"></a>
### Group_MentorRelationship

Fires whenever a player begins mentoring another player. This event is passed to every member in the group.

| Parameter | Type | Description |
|---|---|---|
| `unitMentor` | Unit | The unit that is mentoring the other member. |
| `unitMentee` | Unit | The unit being mentored. |

*Argument types passed by the client binary:* `UU` → (Unit, Unit)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [XPBar](../addons/XPBar.md)

<a id="ev-group-operation-result"></a>
### Group_Operation_Result

Fires whenever an error occurs when attempting a group related action.

| Parameter | Type | Description |
|---|---|---|
| `strName` | String | The name of the player that the operation was attempted on. |
| `eResult` | GroupLib.ActionResult | The reason why the operation failed. |

*Argument types passed by the client binary:* `Si` → (String, Integer)

**Trigger:** traced (direct)
- server message `ServerGroupActionResult` (0x443) — handler fires it directly
- also fired synchronously by Lua API call: `GroupLib.CloseMentoringDialog`

**Registered by:** [GroupFrame](../addons/GroupFrame.md)

<a id="ev-group-other-joined"></a>
### Group_Other_Joined

*documented under [GroupLib](../libraries/GroupLib.md#ev-group-other-joined); flags: Deprecated, Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `nTableRef` | Lua Table |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-group-other-left"></a>
### Group_Other_Left

*documented under [GroupLib](../libraries/GroupLib.md#ev-group-other-left); flags: Deprecated, Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `nTableRef` | Lua Table |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-group-other-promoted"></a>
### Group_Other_Promoted

*documented under [GroupLib](../libraries/GroupLib.md#ev-group-other-promoted); flags: Deprecated, Incomplete*

Outputs the promotion of a group member.

| Parameter | Type | Description |
|---|---|---|
| `tTableRef` | Table | Table reference to the player from the current context. |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-group-player-joined"></a>
### Group_Player_Joined

*documented under [GroupLib](../libraries/GroupLib.md#ev-group-player-joined); flags: Deprecated, Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-group-player-left"></a>
### Group_Player_Left

*documented under [GroupLib](../libraries/GroupLib.md#ev-group-player-left); flags: Deprecated, Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-group-player-promoted"></a>
### Group_Player_Promoted

*documented under [GroupLib](../libraries/GroupLib.md#ev-group-player-promoted); flags: Deprecated, Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-group-questlist"></a>
### Group_QuestList

*documented under [GroupLib](../libraries/GroupLib.md#ev-group-questlist); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `unitId` | Unit |  |
| `nTableRef` | Lua Table |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-group-readycheck"></a>
### Group_ReadyCheck

Fires whenever a ready check is started.

| Parameter | Type | Description |
|---|---|---|
| `nMemberIdx` | Integer | The group index of the player who started the ready check. |
| `strMessage` | String | The message sent out with the ready check. |

*Argument types passed by the client binary:* `iS` → (Integer, String)

**Trigger:** traced (direct)
- server message `ServerGroupSendReadyCheck` (0x44C) — handler fires it directly

**Registered by:** [GroupFrame](../addons/GroupFrame.md), [RaidFrameReady](../addons/RaidFrameReady.md)

<a id="ev-group-readycheckcooldownexpired"></a>
### Group_ReadyCheckCooldownExpired

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** [RaidFrameReady](../addons/RaidFrameReady.md)

<a id="ev-group-referral"></a>
### Group_Referral

Fires whenever a group member referrs another player for an invitation to the group.

| Parameter | Type | Description |
|---|---|---|
| `nMemberIdx` | Integer | The group index of the member who sent the referral. |
| `strTargetName` | String | The name of the player that was referred to the group. |

*Argument types passed by the client binary:* `iS` → (Integer, String)

**Trigger:** traced (direct)
- server message `ServerGroupReferral` (0x44F) — handler fires it directly

**Registered by:** [GroupFrame](../addons/GroupFrame.md)

<a id="ev-group-remove"></a>
### Group_Remove

Fired whenever a player is removed from the group

| Parameter | Type | Description |
|---|---|---|
| `strMemberName` | String | The name of the player that was removed from the group. |
| `eReason` | GroupLib.RemoveReason | The method used to remove the player from the group. |

*Argument types passed by the client binary:* `Si` → (String, Integer)

**Trigger:** traced (direct)
- server message `ServerGroupRemove` (0x450) — handler fires it directly

**Registered by:** [GroupFrame](../addons/GroupFrame.md), [MatchMaker](../addons/MatchMaker.md), [MiniMap](../addons/MiniMap.md), [RaidFrameBase](../addons/RaidFrameBase.md), [RaidFrameLeaderOptions](../addons/RaidFrameLeaderOptions.md), [SuggestedMenu](../addons/SuggestedMenu.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-group-request-result"></a>
### Group_Request_Result

Fires whenever actions related to joining an existing group processed by the server.

| Parameter | Type | Description |
|---|---|---|
| `strPlayerName` | String | The name of the player whose group the player is attempting to join. |
| `eResult` | GroupLib.Result | The type of action that was processed. |
| `bIsJoin` | Boolean | Whether the message is an attempt to join the group or not. |

*Argument types passed by the client binary:* `Sib` → (String, Integer, Boolean)

**Trigger:** traced (direct)
- server message `ServerGroupRequestJoinResult` (0x456) — handler fires it directly

**Registered by:** [GroupFrame](../addons/GroupFrame.md)

<a id="ev-group-setmark"></a>
### Group_SetMark

Fires whenever a group member sets a target marker on a unit.

| Parameter | Type | Description |
|---|---|---|
| `idMarker` | Integer | The id number of the target marker that was placed on the unit. |
| `unitTarget` | Unit | The unit the marker was placed on. |

*Argument types passed by the client binary:* `iU` → (Integer, Unit)

**Trigger:** traced (direct)
- server message `Msg_0x431` (0x431) — handler fires it directly
- server message `ServerGroupJoin` (0x427) — handler fires it through 2 helper calls

**Registered by:** [RaidFrameBase](../addons/RaidFrameBase.md)

<a id="ev-group-updated"></a>
### Group_Updated

*flags: NotStandard*

Fires whenever the the number of players in a group change, the instance difficulty is changed,

*Developer note (from the docs):* Need more reasons why this fires. It seems to fire every second.

**Trigger:** unknown

**Registered by:** [GroupFrame](../addons/GroupFrame.md) (2), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-group-updateposition"></a>
### Group_UpdatePosition

*flags: NotStandard*

Fires at regular, 1 second intervals with updates to the player's positions in the world.

| Parameter | Type | Description |
|---|---|---|
| `arMemberPosInfo` | Table[] |  Fields: `nIndex` Integer; `idWorld` Integer; `bInCombatPvp` Boolean; `bInCombatPve` Boolean; `bInCombat` Boolean; `tZoneMap` Table; `tWorldLoc` Table |

*Developer note (from the docs):* There's some information being passed here that idk we want to expose, such as folders.

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** inferred from naming
- probably `ServerGroupPositionUpdate` (0x469) (name match only; no handler path found)

**Registered by:** [MiniMap](../addons/MiniMap.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-groupbag-changed"></a>
### GroupBag_Changed

*flags: Deprecated, NotStandard*

*Developer note (from the docs):* GroupBag is no longer a thing. There is one reference in code that needs to be cleaned up, but it is not firing the event.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-groupbag-itemdistributed"></a>
### GroupBag_ItemDistributed

*flags: Deprecated, NotStandard*

| Parameter | Type | Description |
|---|---|---|
| `idItem` | Integer |  |
| `idWinner` | Integer |  |

*Developer note (from the docs):* GroupBag is no longer a thing. There is one reference in code that needs to be cleaned up, but this event is not fired.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-groupbagitemadded"></a>
### GroupBagItemAdded

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [NeedVsGreed](../addons/NeedVsGreed.md)

<a id="ev-groupleaderphasechanged"></a>
### GroupLeaderPhaseChanged

*flags: NotTested, NotStandard*

Fires whenever the group leader moves in another phase.

| Parameter | Type | Description |
|---|---|---|
| `bJoinAllowed` | Boolean | Whether or not the player is allowed to join the group leader's phase. |
| `nReferenceType` | Integer |  |
| `nReferenceId` | Integer |  |

*Developer note (from the docs):* Too much unknown here. There's no instance of us using this in Lua, so...?

*Argument types passed by the client binary:* `bii` → (Boolean, Integer, Integer)

**Trigger:** traced (direct)
- server message `Msg_0x42A` (0x42A) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-guild-tabchanged"></a>
### Guild_TabChanged

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Guild](../addons/Guild.md)

**Registered by:** no shipped addon

<a id="ev-guild-toggleinfo"></a>
### Guild_ToggleInfo

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Guild](../addons/Guild.md)

**Registered by:** [GuildContentInfo](../addons/GuildContentInfo.md)

<a id="ev-guild-toggleperks"></a>
### Guild_TogglePerks

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Guild](../addons/Guild.md)

**Registered by:** [GuildContentPerks](../addons/GuildContentPerks.md)

<a id="ev-guild-toggleroster"></a>
### Guild_ToggleRoster

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Guild](../addons/Guild.md)

**Registered by:** [GuildContentRoster](../addons/GuildContentRoster.md)

<a id="ev-guild-windowloaded"></a>
### Guild_WindowLoaded

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Guild](../addons/Guild.md)

**Registered by:** no shipped addon

<a id="ev-guildbank-showpersonalinventory"></a>
### GuildBank_ShowPersonalInventory

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [GuildBank](../addons/GuildBank.md)

**Registered by:** [Inventory](../addons/Inventory.md)

<a id="ev-guildbankerclose"></a>
### GuildBankerClose

Fires whenever the player interacts with another target or moves away from a guild bank while interacting with it.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `GuildBank` (0x48) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [GuildBank](../addons/GuildBank.md), [WarpartyBank](../addons/WarpartyBank.md)

<a id="ev-guildbankeropen"></a>
### GuildBankerOpen

Fires whenever the player interacts with a guild bank.

| Parameter | Type | Description |
|---|---|---|
| `unitBank` | Unit | The unit that the player interacted with to open the guild bank. |

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `GuildBank` (0x48) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [GuildBank](../addons/GuildBank.md)

<a id="ev-guildbankitem"></a>
### GuildBankItem

Fires whenever an item is added or removed from the guild bank, or moved to a different slot within the bank.

| Parameter | Type | Description |
|---|---|---|
| `guildOwner` | Guild | The guild that owns the bank. |
| `eGuildType` | Integer | The type of guild that owns the bank. This should always be GuildLib.GuildType_Guild. |
| `nSlotIndex` | Integer | The bank slot where the item is placed. |
| `bRemoved` | Boolean | Whether the item was removed from the bank or not. |

*Argument types passed by the client binary:* `ZiiOb` → (Guild, Integer, Integer, Item, Boolean) — **differs from the documented parameters: docs list 4 parameters, client passes 5.**

**Trigger:** traced (indirect)
- server message `ServerGuildBankInventoryCount` (0x476) — handler fires it through 2 helper calls

**Registered by:** [GuildBank](../addons/GuildBank.md), [WarpartyBank](../addons/WarpartyBank.md)

<a id="ev-guildbanklog"></a>
### GuildBankLog

*flags: NotStandard*

Returns the results from Guild:RequestBankLogs(), Guild:RequestMoneyLogs(), and Guild:RequestRepairLogs().

| Parameter | Type | Description |
|---|---|---|
| `guildOwner` | Guild | The guild that owns the bank that the logs belong to. |
| `arLogs` | Table[] | Each log entry contains the name of the player who performed the action and the time since the action occurred. All other variables depend on the type of log entry. The different combinations are: uMoneyDeposit uMoneyWithdraw uRepairWithdraw nTab uItemDeposit nStack nTab uItemWithdraw nStack Fields: `strName` String; `fOccuredAgoDays` Float; `uMoneyDeposit` Money; `uMoneyWithdraw` Money; `uRepairWithdraw` Money; `nTab` Integer; `nStack` Integer; `uItemDeposit` Item; `uItemWithdraw` Item |

*Developer note (from the docs):* Lots of coding standard fixes needed.

*Argument types passed by the client binary:* `ZT` → (Guild, Table)

**Trigger:** traced (direct)
- server message `ServerGuildEventLog` (0x489) — handler fires it directly

**Registered by:** [GuildBank](../addons/GuildBank.md), [WarpartyBank](../addons/WarpartyBank.md)

<a id="ev-guildbanktab"></a>
### GuildBankTab

Fires in response to Guild:OpenBankTab(), verifying that the tab was successfully opened.

| Parameter | Type | Description |
|---|---|---|
| `guildOwner` | Guild | The guild who owns the bank that the player is interacting with. |
| `nTab` | Integer | The index of the tab that was opened. |

*Argument types passed by the client binary:* `Zi` → (Guild, Integer)

**Trigger:** inferred from naming
- probably `ServerGuildBankTabCount` (0x478), `ServerGuildBankTabRename` (0x479), `ServerGuildBankTabInventory` (0x47A) (name match only; no handler path found)
- also fired synchronously by Lua API calls: `HousingLib.RefreshUI`, `GuildTypeLib.OpenBankTab`

**Registered by:** [GuildBank](../addons/GuildBank.md), [WarpartyBank](../addons/WarpartyBank.md)

<a id="ev-guildbanktabcount"></a>
### GuildBankTabCount

Fires whenever a Bank Tab perk is purchased for the guild.

| Parameter | Type | Description |
|---|---|---|
| `guildOwner` | Guild | The guild who owns the bank that the tab was added to. |

*Argument types passed by the client binary:* `Z` → (Guild)

**Trigger:** traced (direct)
- server message `ServerGuildBankTabCount` (0x478) — handler fires it directly

**Registered by:** [GuildBank](../addons/GuildBank.md), [WarpartyBank](../addons/WarpartyBank.md)

<a id="ev-guildbanktabrename"></a>
### GuildBankTabRename

Fires whenever the player successfully renames a guild bank tab. To actually get the new tab names, Guild:GetBankTabName() will have to be called for each tab.

| Parameter | Type | Description |
|---|---|---|
| `guildOwner` | Guild | The guild who owns the bank that contains the renamed tab. |

*Argument types passed by the client binary:* `Z` → (Guild)

**Trigger:** traced (direct)
- server message `ServerGuildBankTabRename` (0x479) — handler fires it directly

**Registered by:** [GuildBank](../addons/GuildBank.md), [WarpartyBank](../addons/WarpartyBank.md)

<a id="ev-guildbankwithdraw"></a>
### GuildBankWithdraw

Fires whenever a player successfully withdraws money or items from the guild bank. This only fires for the player who performed the withdraw action.

| Parameter | Type | Description |
|---|---|---|
| `guildOwner` | Guild | The guild who owns the bank that the player withdrew from. |

*Argument types passed by the client binary:* `Z` → (Guild)

**Trigger:** traced (direct)
- server message `ServerGuildBankWithdraw` (0x4A1) — handler fires it directly

**Registered by:** [GuildBank](../addons/GuildBank.md), [Vendor](../addons/Vendor.md)

<a id="ev-guildchange"></a>
### GuildChange

Fired whenever the player is added to or removed from a guild, circle, arena team, or warparty.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerGuildRemove` (0x495) — handler fires it directly
- server message `ServerGuildJoin` (0x493) — handler fires it directly
- server message `ServerGuildInit` (0x497) — handler fires it directly

**Registered by:** [Character](../addons/Character.md), [Guild](../addons/Guild.md), [GuildBank](../addons/GuildBank.md), [Housing](../addons/Housing.md), [MatchMaker](../addons/MatchMaker.md), [Nameplates](../addons/Nameplates.md), [SocialPanel](../addons/SocialPanel.md), [Vendor](../addons/Vendor.md)

<a id="ev-guildclassification"></a>
### GuildClassification

*flags: Incomplete*

*Argument types passed by the client binary:* `Z` → (Guild)

**Trigger:** traced (direct)
- server message `ServerGuildClassification` (0x480) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-guildemblem"></a>
### GuildEmblem

*flags: Deprecated*

*Developer note (from the docs):* No references to this in code so far as I can tell.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-guildeventlogchange"></a>
### GuildEventLogChange

Fires whenever a player joins the guild, a player leaves the guild, the guild unlocks a perk, activates a perk, or calls Guild:RequestEventLogList()

| Parameter | Type | Description |
|---|---|---|
| `guildSource` | Guild | The guild whose logs have changed. |

*Argument types passed by the client binary:* `Z` → (Guild)

**Trigger:** traced (direct)
- server message `ServerGuildEventLogChange` (0x487) — handler fires it directly
- server message `ServerGuildEventLog` (0x489) — handler fires it directly
- server message `ServerGuildEventLogDeleteEntry` (0x48A) — handler fires it directly
- also fired synchronously by Lua API call: `GuildTypeLib.RequestEventLogList`

**Registered by:** [GuildContentInfo](../addons/GuildContentInfo.md)

<a id="ev-guildflags"></a>
### GuildFlags

Fires whenever the guild turns taxes or recruitment on or off.

| Parameter | Type | Description |
|---|---|---|
| `guildUpdated` | Guild | The guild whose flags have been updated. |

*Argument types passed by the client binary:* `Z` → (Guild)

**Trigger:** traced (direct)
- server message `ServerGuildFlagsUpdate` (0x48B) — handler fires it directly

**Registered by:** [GuildContentInfo](../addons/GuildContentInfo.md), [Warparty](../addons/Warparty.md)

<a id="ev-guildinfluenceandmoney"></a>
### GuildInfluenceAndMoney

Fires whenever a guild's credits or influence are gained, withdrawn, or spent.

| Parameter | Type | Description |
|---|---|---|
| `guildUpdated` | Guild | The guild whose influence or credits were updated. |
| `nInfluence` | Integer | The amount of influence the guild has after the update. |
| `monUpdated` | Money | The amount of money the guild has after the update. |
| `nBonusInfluenceRemaining` | Integer | The amount of bonus influence remaining after the update. |

**Trigger:** inferred from naming
- probably `ServerGuildInfluenceAndMoney` (0x48D) (name match only; no handler path found)

**Registered by:** [Circles](../addons/Circles.md), [Communities](../addons/Communities.md), [GuildBank](../addons/GuildBank.md), [GuildContentPerks](../addons/GuildContentPerks.md), [GuildDesigner](../addons/GuildDesigner.md), [WarpartyBank](../addons/WarpartyBank.md)

<a id="ev-guildinfomessage"></a>
### GuildInfoMessage

Fires whenever a guild's Info Message is updated.

| Parameter | Type | Description |
|---|---|---|
| `guildOwner` | Guild | The guild whose Info Message has changed. |

*Argument types passed by the client binary:* `Z` → (Guild)

**Trigger:** traced (direct)
- server message `ServerGuildInfoMessageUpdate` (0x48F) — handler fires it directly

**Registered by:** [GuildContentInfo](../addons/GuildContentInfo.md)

<a id="ev-guildinvite"></a>
### GuildInvite

*flags: NotStandard*

Fired whenever the player receives an invitation to a guild.

| Parameter | Type | Description |
|---|---|---|
| `strGuildName` | String | The name of the guild that the player is invited to join. |
| `strInvitorName` | String | The player who sent the invite. |
| `eGuildType` | Integer | An integer representing the type of guild that the player is invited to join. This lines up with the GuildLib.GuildType set of constants. |
| `tFlags` | Table |  Fields: `bTax` Boolean; `bRecruiting` Boolean |

*Developer note (from the docs):* GuildLib.GuildType needs to be made an enum

*Argument types passed by the client binary:* `SSiT` → (String, String, Integer, Table)

**Trigger:** traced (direct)
- server message `ServerGuildInvite` (0x491) — handler fires it directly

**Registered by:** [ArenaTeam](../addons/ArenaTeam.md), [Circles](../addons/Circles.md), [Communities](../addons/Communities.md), [Guild](../addons/Guild.md), [Warparty](../addons/Warparty.md)

<a id="ev-guildloaded"></a>
### GuildLoaded

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [ArenaTeam](../addons/ArenaTeam.md), [GuildContentInfo](../addons/GuildContentInfo.md)

<a id="ev-guildmainloaded"></a>
### GuildMainLoaded

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Guild](../addons/Guild.md)

**Registered by:** no shipped addon

<a id="ev-guildmemberchange"></a>
### GuildMemberChange

Fires whenever information about a guild member has changed. This includes coming online, going offline, leveling up, having their guild rank changed, joining or leaving the guild, or changing their guild note.

| Parameter | Type | Description |
|---|---|---|
| `guildUpdated` | Guild | The guild whose member's info changed. |

*Developer note (from the docs):* Would it be better to mention which guild member changed?

*Argument types passed by the client binary:* `Z` → (Guild)

**Trigger:** traced (direct)
- server message `ServerGuildMemberRemove` (0x4A2) — handler fires it directly
- server message `ServerGuildMemberChange` (0x4A3) — handler fires it directly

**Registered by:** [ArenaTeam](../addons/ArenaTeam.md), [Circles](../addons/Circles.md), [Communities](../addons/Communities.md), [GuildContentRoster](../addons/GuildContentRoster.md), [Housing](../addons/Housing.md), [Warparty](../addons/Warparty.md)

<a id="ev-guildmessageoftheday"></a>
### GuildMessageOfTheDay

Fires whenever the guild's Message of the Day has been updated and when the player logs in on a character.

| Parameter | Type | Description |
|---|---|---|
| `guildOwner` | Guild | The guild that the Message of the Day belongs to. |

*Argument types passed by the client binary:* `Z` → (Guild)

**Trigger:** traced (direct)
- server message `ServerGuildJoin` (0x493) — handler fires it directly
- server message `ServerGuildInit` (0x497) — handler fires it directly
- server message `ServerGuildMotdUpdate` (0x4A5) — handler fires it directly

**Registered by:** [GuildAlerts](../addons/GuildAlerts.md), [GuildContentInfo](../addons/GuildContentInfo.md)

<a id="ev-guildname"></a>
### GuildName

*flags: NotTested*

Fires whenever the guild's name is changed. This is only done when a player or GM sets up a new guild name after a forced name change.

| Parameter | Type | Description |
|---|---|---|
| `guildUpdated` | Guild | The guild whose name was updated. |

*Developer note (from the docs):* No clue how to force this. Probably needs testing.

*Argument types passed by the client binary:* `Z` → (Guild)

**Trigger:** traced (direct)
- server message `ServerGuildRename` (0x4AF) — handler fires it directly

**Registered by:** [GuildContentInfo](../addons/GuildContentInfo.md), [Housing](../addons/Housing.md), [SocialPanel](../addons/SocialPanel.md)

<a id="ev-guildnameplatechange"></a>
### GuildNameplateChange

Fires whenever a player changes the guild name on their nameplate. This event only fires for the character that changed the nameplate.

| Parameter | Type | Description |
|---|---|---|
| `guildShown` | Guild | The guild that the player selected to show on their nameplate. |

*Argument types passed by the client binary:* `Z` → (Guild)

**Trigger:** traced (direct)
- server message `ServerGuildNameplateChange` (0x4AC) — handler fires it directly

**Registered by:** [GuildContentInfo](../addons/GuildContentInfo.md)

<a id="ev-guildperkactivated"></a>
### GuildPerkActivated

Fires whenever a limited duration guild perk has been activated.

| Parameter | Type | Description |
|---|---|---|
| `guildActivated` | Guild | The guild that the perk was activated for. |
| `idGuildPerk` | Integer | The id number of the guild perk that was activated. |

*Argument types passed by the client binary:* `Zi` → (Guild, Integer)

**Trigger:** traced (direct)
- server message `ServerGuildPerkActivated` (0x4B6) — handler fires it directly

**Registered by:** [GuildContentPerks](../addons/GuildContentPerks.md)

<a id="ev-guildperkdeactivated"></a>
### GuildPerkDeactivated

Fires whenever a guild perk is turned off or runs out of time.

| Parameter | Type | Description |
|---|---|---|
| `guildUpdated` | Guild | The guild whose perk was turned off. |

*Argument types passed by the client binary:* `Zi` → (Guild, Integer) — **differs from the documented parameters: docs list 1 parameter, client passes 2.**

**Trigger:** traced (direct)
- server message `ServerGuildPerkDeactivated` (0x4BA) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-guildperkunlocked"></a>
### GuildPerkUnlocked

*flags: Incomplete*

*Argument types passed by the client binary:* `Zi` → (Guild, Integer)

**Trigger:** traced (direct)
- server message `ServerGuildPerkUnlocked` (0x4BD) — handler fires it directly

**Registered by:** [GuildBank](../addons/GuildBank.md), [GuildContentPerks](../addons/GuildContentPerks.md)

<a id="ev-guildpvp"></a>
### GuildPvp

Fires whenever an Arena Team's or Warparty's win/loss record or rating has updated.

| Parameter | Type | Description |
|---|---|---|
| `guildUpdated` | Guild |  |

**Trigger:** traced (direct)
- server message `ServerGuildPvpStatsUpdate` (0x4C1) — handler fires it directly

**Registered by:** [ArenaTeam](../addons/ArenaTeam.md), [Warparty](../addons/Warparty.md)

<a id="ev-guildqueuestatechanged"></a>
### GuildQueueStateChanged

Fires whenever the arena team's or warparty's enters a queue, leaves a queue, enters a match, or leaves a match.

| Parameter | Type | Description |
|---|---|---|
| `guildUpdated` | Guild | The guild who's queue state has updated. |
| `eOldState` | Integer | The guild's previous queue state. This lines up with the GuildLib.GuildQueueState set of constants. |
| `eNewState` | Integer | The guild's new queue state. This lines up with the GuildLib.GuildQueueState set of constants. |

*Argument types passed by the client binary:* `Zii` → (Guild, Integer, Integer)

**Trigger:** traced (direct)
- server message `ServerGuildQueueStateChanged` (0x4C3) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-guildrankchange"></a>
### GuildRankChange

Fires whenever a guild, circle, or warparty adds a rank, removes a rank, renames a rank, or changes a rank's permissions.

| Parameter | Type | Description |
|---|---|---|
| `guildUpdated` | Guild | The guild whose rank was updated. |

*Argument types passed by the client binary:* `Z` → (Guild)

**Trigger:** traced (direct)
- server message `ServerGuildRankChange` (0x4C5) — handler fires it directly

**Registered by:** [Circles](../addons/Circles.md), [Communities](../addons/Communities.md), [GuildBank](../addons/GuildBank.md), [GuildContentRoster](../addons/GuildContentRoster.md), [Housing](../addons/Housing.md), [Warparty](../addons/Warparty.md), [WarpartyBank](../addons/WarpartyBank.md)

<a id="ev-guildregistrarclose"></a>
### GuildRegistrarClose

Fires whenever the player was interacting with a Guild Registrar and either interacts with another NPC or moves too far from the Registrar

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `GuildRegistrar` (0x46) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [GuildDesigner](../addons/GuildDesigner.md), [GuildRegistration](../addons/GuildRegistration.md)

<a id="ev-guildregistraropen"></a>
### GuildRegistrarOpen

Fires whenever the player interacts with a Guild Registrar NPC.

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `GuildRegistrar` (0x46) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [GuildRegistration](../addons/GuildRegistration.md)

<a id="ev-guildregistrationwindowchange"></a>
### GuildRegistrationWindowChange

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ArenaTeam](../addons/ArenaTeam.md)

**Registered by:** no shipped addon

<a id="ev-guildresult"></a>
### GuildResult

*flags: NotStandard*

Fires the result of various guild operations. These can be error messages, operation types, or success messages

| Parameter | Type | Description |
|---|---|---|
| `guildSource` | Guild | The guild that the operation was performed on. |
| `strTarget` | String | The name of the target of the operation. This can be a character name or rank name. |
| `nRank` | Integer | If the operation was a rank update, then this value is the index of the rank that was updated. Otherwise, this can be 1 or 0. |
| `eResult` | Integer | The result of the operation. This value is pulled from the GuildLib.GuildResult set of constants. |

*Developer note (from the docs):* GuildLib.GuildResult needs to be an enum.

*Argument types passed by the client binary:* `ZSii` → (Guild, String, Integer, Integer)

**Trigger:** traced (direct)
- server message `ServerGuildBankTabInventory` (0x47A) — handler fires it directly
- server message `ServerGuildResult` (0x4C9) — handler fires it directly
- server message `ServerGuildResult2` (0x4CA) — handler fires it directly
- also fired synchronously by Lua API calls: `GuildTypeLib.EndBankItemTransfer`, `GuildTypeLib.MoveBankItemToInventory`

**Registered by:** [Warparty](../addons/Warparty.md) (2), [ArenaTeam](../addons/ArenaTeam.md), [Circles](../addons/Circles.md), [Communities](../addons/Communities.md), [Guild](../addons/Guild.md), [GuildAlerts](../addons/GuildAlerts.md), [RecallFrame](../addons/RecallFrame.md)

<a id="ev-guildresultinterceptrequest"></a>
### GuildResultInterceptRequest

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [ArenaTeam](../addons/ArenaTeam.md), [GuildDesigner](../addons/GuildDesigner.md), [GuildRegistration](../addons/GuildRegistration.md), [Warparty](../addons/Warparty.md)

**Registered by:** [GuildAlerts](../addons/GuildAlerts.md)

<a id="ev-guildresultinterceptresponse"></a>
### GuildResultInterceptResponse

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [GuildAlerts](../addons/GuildAlerts.md)

**Registered by:** [GuildRegistration](../addons/GuildRegistration.md) (3), [ArenaTeam](../addons/ArenaTeam.md), [GuildDesigner](../addons/GuildDesigner.md), [Warparty](../addons/Warparty.md)

<a id="ev-guildroster"></a>
### GuildRoster

Fires in response to Guild:RequestMembers(). This returns a list of the guild's members.

| Parameter | Type | Description |
|---|---|---|
| `arMembers` | Table[] |  Fields: `strName` String; `nRank` Integer; `strClass` String; `eClass` GameLib.CodeEnumClass; `ePathType` Integer; `nLevel` Integer; `fLastOnline` Float; `nPvPWins` Integer; `nPvPLosses` Integer; `nPvPDraws` Integer; `strNote` String |
| `guildSource` | Guild | The guild that is returning its member roster. |

*Argument types passed by the client binary:* `ZT` → (Guild, Table) — **differs from the documented parameters: parameter `arMembers` is documented as Table but the client passes Guild.**

**Trigger:** traced (indirect)
- server message `ServerGuildRoster` (0x4A0) — handler fires it through 2 helper calls

**Registered by:** [ArenaTeam](../addons/ArenaTeam.md), [Circles](../addons/Circles.md), [Communities](../addons/Communities.md), [GuildContentInfo](../addons/GuildContentInfo.md), [GuildContentRoster](../addons/GuildContentRoster.md), [Housing](../addons/Housing.md), [Warparty](../addons/Warparty.md)

<a id="ev-guildstandard"></a>
### GuildStandard

Fires whenever the guild's holomark is updated.

| Parameter | Type | Description |
|---|---|---|
| `guildOwner` | Guild | The guild that owns the holomark. |

**Trigger:** inferred from naming
- probably `ServerGuildStandard` (0x4D0) (name match only; no handler path found)

**Registered by:** [GuildDesigner](../addons/GuildDesigner.md)

<a id="ev-guildwarcoinschanged"></a>
### GuildWarCoinsChanged

Fires whenever the Warparty gains or spends warcoins.

| Parameter | Type | Description |
|---|---|---|
| `guildUpdated` | Guild | The Warparty whose warcoins were updated. |
| `nWarcoinsDelta` | Integer | The change in the number of warcoins that the guild has. |

*Argument types passed by the client binary:* `Zi` → (Guild, Integer)

**Trigger:** traced (direct)
- server message `ServerGuildInfluenceAndMoney` (0x48D) — handler fires it directly

**Registered by:** [PublicEventStats](../addons/PublicEventStats.md), [Vendor](../addons/Vendor.md)

<a id="ev-guildwindowhasbeenclosed"></a>
### GuildWindowHasBeenClosed

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Guild](../addons/Guild.md)

**Registered by:** [GuildContentInfo](../addons/GuildContentInfo.md), [GuildContentPerks](../addons/GuildContentPerks.md), [GuildContentRoster](../addons/GuildContentRoster.md)
