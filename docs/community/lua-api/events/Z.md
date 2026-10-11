# Events: Z

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · [D](D.md) · [E](E.md) · [F](F.md) · [G](G.md) · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · [P](P.md) · [Q](Q.md) · [R](R.md) · [S](S.md) · [T](T.md) · [U](U.md) · [V](V.md) · [W](W.md) · **Z**

<a id="ev-zonecompletionupdated"></a>
### ZoneCompletionUpdated

Fires whenever the player enters a zone, explores a new part of the zone, or completes a challenge, task, datacube, or path mission

| Parameter | Type | Description |
|---|---|---|
| `idZone` | Integer | The id number for the zone whose completion percentage was updated. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerPlayerEnteredWorld` (0x061) — handler fires it directly
- server message `ServerChallengeUpdate` (0x0C7) — handler fires it through 2 helper calls
- server message `ServerDatacubeUpdateList` (0x0E0) — handler fires it through 2 helper calls
- server message `ServerDatacubeUpdate` (0x0E1) — handler fires it through 2 helper calls
- server message `ServerDatacubeVolumeUpdate` (0x0E2) — handler fires it through 2 helper calls

**Registered by:** no shipped addon

<a id="ev-zonemap-openmaptopublicevent"></a>
### ZoneMap_OpenMapToPublicEvent

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [MatchMaker](../addons/MatchMaker.md)

**Registered by:** [ZoneMap](../addons/ZoneMap.md)

<a id="ev-zonemap-openmaptoquest"></a>
### ZoneMap_OpenMapToQuest

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [QuestTracker](../addons/QuestTracker.md)

**Registered by:** [ZoneMap](../addons/ZoneMap.md)

<a id="ev-zonemap-timeoutcitydirectionevent"></a>
### ZoneMap_TimeOutCityDirectionEvent

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ZoneMap](../addons/ZoneMap.md)

**Registered by:** [MiniMap](../addons/MiniMap.md)

<a id="ev-zonemapping"></a>
### ZoneMapPing

Fires whenever the player or a group member clicks the minimap.

| Parameter | Type | Description |
|---|---|---|
| `idUnit` | Integer | The id number of the unit that pinged the map. |
| `tPos` | Vector3 | The coordinates that were pinged. |

*Developer note (from the docs):* idUnit should be changed to a Unit

*Argument types passed by the client binary:* `iv` → (Integer, Vector3)

**Trigger:** traced (direct)
- server message `Msg_0x45A` (0x45A) — handler fires it directly

**Registered by:** [MiniMap](../addons/MiniMap.md)

<a id="ev-zonemapplayerindicatorupdated"></a>
### ZoneMapPlayerIndicatorUpdated

Fires whenever a player is added or removed from the Zone Map.

| Parameter | Type | Description |
|---|---|---|
| `bVisible` | Boolean | Whether the player is visible on the map or not. |

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** client-internal
- fired from client code in 4 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API calls: `ZoneMapWindow.SetZone`, `ZoneMapWindow.SetDisplayMode`

**Registered by:** [BuildMap](../addons/BuildMap.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-zonemapupdatehexgroup"></a>
### ZoneMapUpdateHexGroup

Fires when a hex group is added or removed from the zone map.

| Parameter | Type | Description |
|---|---|---|
| `hexUpdated` | HexGroups | The hex group that was shown or hidden. |

*Argument types passed by the client binary:* `h` → (HexGroups)

**Trigger:** traced (direct)
- server message `ServerMapUpdateHexGroup` (0x965) — handler fires it directly

**Registered by:** [ZoneMap](../addons/ZoneMap.md)

<a id="ev-zonemapwindowchange"></a>
### ZoneMapWindowChange

*documented under [ZoneMapWindow](../libraries/ZoneMapWindow.md#ev-zonemapwindowchange); flags: Incomplete*

*Argument types passed by the client binary:* `Si` → (String, Integer)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-zonemapwindowmodechange"></a>
### ZoneMapWindowModeChange

*documented under [ZoneMapWindow](../libraries/ZoneMapWindow.md#ev-zonemapwindowmodechange); flags: Incomplete*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [TaxiMap](../addons/TaxiMap.md), [ZoneMap](../addons/ZoneMap.md)
