# Events: H

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · [D](D.md) · [E](E.md) · [F](F.md) · [G](G.md) · **H** · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · [P](P.md) · [Q](Q.md) · [R](R.md) · [S](S.md) · [T](T.md) · [U](U.md) · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-harvestitemssenttoowner"></a>
### HarvestItemsSentToOwner

Fires whenever the player harvests resources on a neighbor's housing plot while the plot's Resource Sharing returns more than 0% to the owner.

| Parameter | Type | Description |
|---|---|---|
| `arItemsSent` | Table |  Fields: `item` Item; `nCount` Integer |

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** inferred from naming
- probably `ServerHousingHarvestItemsSentToOwner` (0x4FE) (name match only; no handler path found)

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-hazardenabled"></a>
### HazardEnabled

Fires whenever a hazard is activated for the player. This can be triggered by entering a hazard area or by a quest/event starting a hazard for the player.

| Parameter | Type | Description |
|---|---|---|
| `idHazard` | Integer | The hazard's id number. |
| `strDisplayText` | String | The string associated with the hazard. This is displayed next to the hazard bar in the base UI. |

*Argument types passed by the client binary:* `iS` → (Integer, String)

**Trigger:** traced (direct)
- server message `ServerHazardAction` (0x109) — handler fires it directly

**Registered by:** [Hazards](../addons/Hazards.md)

<a id="ev-hazardremoved"></a>
### HazardRemoved

Fires whenever a the conditions for a hazard are removed from the player.

| Parameter | Type | Description |
|---|---|---|
| `idHazard` | Integer | The hazard's id number. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerHazardAction` (0x109) — handler fires it directly
- server message `ServerChangeWorld` (0x0AD) — handler fires it through 2 helper calls

**Registered by:** [Hazards](../addons/Hazards.md)

<a id="ev-hazardremoveminimapunit"></a>
### HazardRemoveMinimapUnit

Fires whenever a hazard that is currently shown on the Minimap should be removed.

| Parameter | Type | Description |
|---|---|---|
| `idHazard` | Integer | The id number for the hazard that should be removed. |
| `unitRemoved` | Unit | The unit used to represent the hazard on the minimap. |

*Argument types passed by the client binary:* `iU` → (Integer, Unit)

**Trigger:** traced (direct)
- server message `ServerHazardAction` (0x109) — handler fires it directly
- server message `ServerChangeWorld` (0x0AD) — handler fires it through 2 helper calls

**Registered by:** [MiniMap](../addons/MiniMap.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-hazardshowminimapunit"></a>
### HazardShowMinimapUnit

Fires whenever a hazard should be displayed on the minimap.

| Parameter | Type | Description |
|---|---|---|
| `idHazard` | Integer | The hazard's id number. |
| `unitMarker` | Unit | The unit used to mark the hazard on the minimap. |
| `bBeneficial` | Boolean | Whether or not the hazard is helpful to the player. |

*Argument types passed by the client binary:* `iUb` → (Integer, Unit, Boolean)

**Trigger:** traced (direct)
- server message `ServerHazardAction` (0x109) — handler fires it directly

**Registered by:** [MiniMap](../addons/MiniMap.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-hazardupdated"></a>
### HazardUpdated

Fires whenever information about the hazard has been updated.

**Trigger:** unknown

**Registered by:** [Hazards](../addons/Hazards.md)

<a id="ev-healthygamingupdate"></a>
### HealthyGamingUpdate

*flags: Incomplete*

*Argument types passed by the client binary:* `iS` → (Integer, String)

**Trigger:** traced (indirect)
- server message `ServerHealthyGamingUpdate` (0x4DA) — handler fires it through 2 helper calls

**Registered by:** no shipped addon

<a id="ev-hidealltutorials"></a>
### HideAllTutorials

*Not in the client's bundled docs.*

**Trigger:** inferred from naming
- probably `ServerTutorial` (0x179) (name match only; no handler path found)

**Registered by:** [Tutorial](../addons/Tutorial.md)

<a id="ev-hidebank"></a>
### HideBank

Fires whenever the player is interacting with a Bank NPC and either interacts with another unit or moves too far from the NPC.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `Bank` (0x42) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- also fired synchronously by Lua API call: `Global.Event_CloseBankWindow`

**Registered by:** [BankViewer](../addons/BankViewer.md)

<a id="ev-hideclueui"></a>
### HideClueUI

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **31** (row of `LuaEvent.tbl`, argument types `-`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureClueTracker](../addons/AdventureClueTracker.md)

<a id="ev-hidecommdisplay"></a>
### HideCommDisplay

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Datachron](../addons/Datachron.md)

**Registered by:** [CommDisplay](../addons/CommDisplay.md)

<a id="ev-hidecredits"></a>
### HideCredits

*documented under [PreGameLib](../libraries/PreGameLib.md#ev-hidecredits); flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 4 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API calls: `PreGameLib.OnLoginOptions`, `PreGameLib.OnEULA`, `PreGameLib.InvokeOptions`, `PreGameLib.HideCredits`

**Registered by:** [PreGame/Credits](../addons/PreGame-Credits.md)

<a id="ev-hidedye"></a>
### HideDye

Fires whenever the player is interacting with a Stylist NPC and either interacts with another unit or moves too far from the NPC.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `Dye` (0x45) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [CharacterCustomization](../addons/CharacterCustomization.md)

<a id="ev-hidefulldialog"></a>
### HideFullDialog

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

**Registered by:** [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-hidegachaui"></a>
### HideGachaUI

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-hideincapacitationbar"></a>
### HideIncapacitationBar

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Death](../addons/Death.md)

<a id="ev-hideinstancegamemodedialog"></a>
### HideInstanceGameModeDialog

Fires whenever the the player moves away from an instance portal or teleporter after receiving a ShowInstanceGameModeDialog event.

| Parameter | Type | Description |
|---|---|---|
| `bNeedToNotifyServer` | Boolean | Whether or not the server needs to be notified of the window closing. This should be passed into GameLib.OnClosedInstanceSettings(). |

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** traced (direct)
- server message `ServerHideInstanceGameModeDialog` (0x0D3) — handler fires it directly
- fired by the client when an NPC interaction of type `InstancePortal` (0x24) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- also fired synchronously by Lua API call: `GroupLib.AcceptInvite`

**Registered by:** [InstanceSettings](../addons/InstanceSettings.md)

<a id="ev-hidepremiumpage"></a>
### HidePremiumPage

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-hidequestlog"></a>
### HideQuestLog

Fires in response to the Event_HideQuestLog() function that can be called from Lua.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `Global.Event_HideQuestLog`

**Registered by:** no shipped addon

<a id="ev-hiderealmbank"></a>
### HideRealmBank

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `SharedRealmBank` (0x43) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- also fired synchronously by Lua API call: `Global.Event_CloseRealmBankWindow`

**Registered by:** [RealmBankViewer](../addons/RealmBankViewer.md)

<a id="ev-highlightprogressoption"></a>
### HighlightProgressOption

Fires whenever a button flashes during Memory CSIs.

| Parameter | Type | Description |
|---|---|---|
| `nButton` | Integer | The button that should be highlighted. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [CSI](../addons/CSI.md)

<a id="ev-hintarrowdistanceupdate"></a>
### HintArrowDistanceUpdate

*flags: Incomplete, NotTested*

*Developer note (from the docs):* Unable to get this to fire.

*Argument types passed by the client binary:* `f` → (Float)

**Trigger:** client-internal
- fired from client code in 3 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-housingactivatedecoricon"></a>
### HousingActivateDecorIcon

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Housing](../addons/Housing.md)

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingbasicsupdated"></a>
### HousingBasicsUpdated

Fires whenever the player changes the visitor rules for their housing plot.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerHousingBasics` (0x10E) — handler fires it directly

**Registered by:** [SocialPanel](../addons/SocialPanel.md)

<a id="ev-housingbuildcomplete"></a>
### HousingBuildComplete

Fires whenever a housing plug starts building.

| Parameter | Type | Description |
|---|---|---|
| `nSocketUpdated` | Integer | The socket that was updated. |

*Developer note (from the docs):* Event name seems different than when it fires.

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingbuildstarted"></a>
### HousingBuildStarted

Fires whenever the player starts to build a plug on a housing plot.

| Parameter | Type | Description |
|---|---|---|
| `nSocket` | Integer | The socket number where the plug is being built. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (indirect)
- server message `ServerHousingBuildState` (0x53B) — handler fires it through 2 helper calls
- also fired synchronously by Lua API calls: `HousingPlot.PlacePlug`, `HousingPlot.SetPlugRotation`

**Registered by:** [Housing](../addons/Housing.md) (4)

<a id="ev-housingbuttoncrate"></a>
### HousingButtonCrate

*flags: Incomplete*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Warparty](../addons/Warparty.md)

**Registered by:** [Housing](../addons/Housing.md) (4)

<a id="ev-housingbuttonlandscape"></a>
### HousingButtonLandscape

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** [Housing](../addons/Housing.md) (4)

<a id="ev-housingbuttonlist"></a>
### HousingButtonList

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** [Housing](../addons/Housing.md) (4)

<a id="ev-housingbuttonremodel"></a>
### HousingButtonRemodel

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** [Housing](../addons/Housing.md) (4)

<a id="ev-housingbuttonvendor"></a>
### HousingButtonVendor

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** [Housing](../addons/Housing.md) (4)

<a id="ev-housingcommunityplacedresidenceslistrecieved"></a>
### HousingCommunityPlacedResidencesListRecieved

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingconfirmreplace"></a>
### HousingConfirmReplace

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingcontributionsopen"></a>
### HousingContributionsOpen

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-housingdeactivatedecoricon"></a>
### HousingDeactivateDecorIcon

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Housing](../addons/Housing.md)

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingdestroydecorcontrolopen"></a>
### HousingDestroyDecorControlOpen

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Housing](../addons/Housing.md) (2)

<a id="ev-housingdestroydecorcontrolopen2"></a>
### HousingDestroyDecorControlOpen2

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Housing](../addons/Housing.md)

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingeditmodechanged"></a>
### HousingEditModeChanged

*flags: Incomplete*

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `HousingLib.SetEditMode`

**Registered by:** no shipped addon

<a id="ev-housingentereditmode"></a>
### HousingEnterEditMode

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Housing](../addons/Housing.md), [Warparty](../addons/Warparty.md)

**Registered by:** [Housing](../addons/Housing.md), [Warparty](../addons/Warparty.md)

<a id="ev-housingexiteditmode"></a>
### HousingExitEditMode

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Housing](../addons/Housing.md), [Warparty](../addons/Warparty.md)

**Registered by:** [Housing](../addons/Housing.md) (2), [Warparty](../addons/Warparty.md)

<a id="ev-housingfreeplacecontrolclose"></a>
### HousingFreePlaceControlClose

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Housing](../addons/Housing.md)

**Registered by:** [Housing](../addons/Housing.md) (2)

<a id="ev-housingfreeplacedecorcancelled"></a>
### HousingFreePlaceDecorCancelled

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `j` → (?j)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingfreeplacedecormovebegin"></a>
### HousingFreePlaceDecorMoveBegin

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `j` → (?j)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingfreeplacedecormoveend"></a>
### HousingFreePlaceDecorMoveEnd

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `j` → (?j)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingfreeplacedecormoving"></a>
### HousingFreePlaceDecorMoving

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `j` → (?j)

**Trigger:** client-internal
- fired from client code in 3 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingfreeplacedecorplaced"></a>
### HousingFreePlaceDecorPlaced

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `j` → (?j)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingfreeplacedecorquery"></a>
### HousingFreePlaceDecorQuery

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingfreeplacedecorselected"></a>
### HousingFreePlaceDecorSelected

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `j` → (?j)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingguildneighborhoodbrokerclose"></a>
### HousingGuildNeighborhoodBrokerClose

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `HousingGuildBroker` (0x08) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** no shipped addon

<a id="ev-housingguildneighborhoodbrokeropen"></a>
### HousingGuildNeighborhoodBrokerOpen

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-housinghookdecorplaced"></a>
### HousingHookDecorPlaced

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `j` → (?j)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingmannequinclose"></a>
### HousingMannequinClose

Fires when the player is interacting with a mannequin and either interacts with another NPC or moves too far away from the mannequin.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `HousingMannequin` (0x50) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [Costumes](../addons/Costumes.md)

<a id="ev-housingmannequinopen"></a>
### HousingMannequinOpen

Fires whenever the player interacts with a Mannequin.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `HousingMannequin` (0x50) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [Costumes](../addons/Costumes.md)

<a id="ev-housingmyresidencedecorchanged"></a>
### HousingMyResidenceDecorChanged

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `j` → (?j)

**Trigger:** client-internal
- fired from client code in 6 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `Decor.Place`

**Registered by:** [Housing](../addons/Housing.md) (3)

<a id="ev-housingnamepropertyopen"></a>
### HousingNamePropertyOpen

Fires when a player enters their housing plot when it does not have a name. It is meant to inform the UI that the player needs to name their home.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingneighborhoodrecieved"></a>
### HousingNeighborhoodRecieved

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerHousingNeighbourhoods` (0x506) — handler fires it directly

**Registered by:** [RecallFrame](../addons/RecallFrame.md)

<a id="ev-housingneighborinviteaccepted"></a>
### HousingNeighborInviteAccepted

Fires whenever a player is added to the Neighbors list.

| Parameter | Type | Description |
|---|---|---|
| `strName` | String | The new neighbor's name. |

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** traced (direct)
- server message `ServerHousingResult` (0x536) — handler fires it directly

**Registered by:** [NeighborList](../addons/NeighborList.md)

<a id="ev-housingneighborinvitedeclined"></a>
### HousingNeighborInviteDeclined

Fired whenever a player declines a neighbor invite that they received. This event is sent to both the person who sent the invite and the person who declined the invite.

| Parameter | Type | Description |
|---|---|---|
| `strName` | String | The name of the player who declined the invite. |

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** traced (direct)
- server message `ServerHousingResult` (0x536) — handler fires it directly

**Registered by:** [NeighborList](../addons/NeighborList.md)

<a id="ev-housingneighborinviterecieved"></a>
### HousingNeighborInviteRecieved

Fires whenever a player is sent an invite from another player.

| Parameter | Type | Description |
|---|---|---|
| `strInvitorName` | String | The name of the player that sent the neighbor invite. |

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** traced (direct)
- server message `ServerHousingNeighbourInviteReceived` (0x514) — handler fires it directly

**Registered by:** [NeighborList](../addons/NeighborList.md)

<a id="ev-housingneighborsloaded"></a>
### HousingNeighborsLoaded

Fires whenever a player is removed from the Neighbors list.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerHousingNeighbours` (0x507) — handler fires it directly
- server message `ServerHousingNeighbourUpdate` (0x519) — handler fires it directly

**Registered by:** [NeighborList](../addons/NeighborList.md), [SuggestedMenu](../addons/SuggestedMenu.md)

<a id="ev-housingneighborupdate"></a>
### HousingNeighborUpdate

Fires whenever a player is added as a neighbor, a neighbor goes offline or comes online, or a player is set as a roommate.

| Parameter | Type | Description |
|---|---|---|
| `idNeighbor` | Integer | The neighbor id of the player that was updated. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerHousingNeighbourUpdate` (0x519) — handler fires it directly

**Registered by:** [NeighborList](../addons/NeighborList.md), [SuggestedMenu](../addons/SuggestedMenu.md)

<a id="ev-housingownershiprecieved"></a>
### HousingOwnershipRecieved

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** inferred from naming
- probably `ServerHousingOwnership` (0x533) (name match only; no handler path found)

**Registered by:** no shipped addon

<a id="ev-housingpanelcontrolclose"></a>
### HousingPanelControlClose

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerHousingOwnership` (0x533) — handler fires it directly
- server message `ServerChangeWorld` (0x0AD) — handler fires it through 2 helper calls
- server message `ServerHousingNeighbourUpdate` (0x519) — handler fires it through 2 helper calls
- also fired synchronously by Lua API call: `HousingLib.RefreshUI`

**Registered by:** [Housing](../addons/Housing.md) (5)

<a id="ev-housingpanelcontrolopen"></a>
### HousingPanelControlOpen

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `iib` → (Integer, Integer, Boolean)

**Trigger:** traced (indirect)
- server message `ServerHousingOwnership` (0x533) — handler fires it through 2 helper calls
- server message `ServerHousingNeighbourUpdate` (0x519) — handler fires it through 3 helper calls
- also fired synchronously by Lua API call: `HousingLib.RefreshUI`

**Registered by:** [Housing](../addons/Housing.md) (5)

<a id="ev-housingplotsrecieved"></a>
### HousingPlotsRecieved

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerHousingPlots` (0x4E1) — handler fires it directly

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingprivacyupdated"></a>
### HousingPrivacyUpdated

Fires whenever a player changes their housing plot's visiter rules to or from Private.

| Parameter | Type | Description |
|---|---|---|
| `bIsPrivate` | Boolean | Determines whether or not the building is private. |

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** traced (direct)
- server message `ServerHousingBasics` (0x10E) — handler fires it directly

**Registered by:** [NeighborList](../addons/NeighborList.md)

<a id="ev-housingpropertiesrecieved"></a>
### HousingPropertiesRecieved

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerHousingResidences` (0x4DF) — handler fires it directly

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingpropertyupkeepopen"></a>
### HousingPropertyUpkeepOpen

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-housingrandomcommunitylistreceived"></a>
### HousingRandomCommunityListReceived

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerHousingRandomCommunityList` (0x526) — handler fires it directly

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingrandomresidencelistrecieved"></a>
### HousingRandomResidenceListRecieved

Fires in response to HousingLib.RequestRandomResidenceList().

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerHousingRandomResidenceList` (0x527) — handler fires it directly

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingrealtoropen"></a>
### HousingRealtorOpen

*flags: Deprecated*

*Developer note (from the docs):* This is no longer being used so far as I know.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-housingresult"></a>
### HousingResult

Fires whenever an error is thrown due to a housing operation.

| Parameter | Type | Description |
|---|---|---|
| `strName` | String | The name of the player who caused the error. |
| `eResult` | Integer | The error message sent. These are found in the HousingLib.HousingResult set of constants. |

*Argument types passed by the client binary:* `Si` → (String, Integer)

**Trigger:** traced (direct)
- server message `ServerHousingResult` (0x536) — handler fires it directly
- also fired synchronously by Lua API calls: `HousingLib.RequestRandomVisit`, `HousingLib.RequestRandomCommunityVisit`, `HousingLib.RequestVisitPlayer`, `HousingLib.RequestVisitCommunityByName`, `HousingLib.NeighborEvict`, `HousingLib.NeighborSetPermission`

**Registered by:** [Housing](../addons/Housing.md) (2), [HousingAlerts](../addons/HousingAlerts.md)

<a id="ev-housingresultinterceptrequest"></a>
### HousingResultInterceptRequest

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [NeighborList](../addons/NeighborList.md)

**Registered by:** [HousingAlerts](../addons/HousingAlerts.md)

<a id="ev-housingresultinterceptresponse"></a>
### HousingResultInterceptResponse

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [HousingAlerts](../addons/HousingAlerts.md)

**Registered by:** [NeighborList](../addons/NeighborList.md)

<a id="ev-housingselecthook"></a>
### HousingSelectHook

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingselectivalidhook"></a>
### HousingSelectIvalidHook

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingstoragelistrecieved"></a>
### HousingStorageListRecieved

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-housingtheseresourcesrequired"></a>
### HousingTheseResourcesRequired

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `HousingPlot.RemovePlug`

**Registered by:** no shipped addon

<a id="ev-housingvendorlistrecieved"></a>
### HousingVendorListRecieved

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerHousingVendorList` (0x508) — handler fires it directly

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-hudalert-togglelorewindow"></a>
### HudAlert_ToggleLoreWindow

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [ChatLog](../addons/ChatLog.md), [HUDAlerts](../addons/HUDAlerts.md)

**Registered by:** [LoreWindow](../addons/LoreWindow.md)
