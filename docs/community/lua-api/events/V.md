# Events: V

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · [D](D.md) · [E](E.md) · [F](F.md) · [G](G.md) · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · [P](P.md) · [Q](Q.md) · [R](R.md) · [S](S.md) · [T](T.md) · [U](U.md) · **V** · [W](W.md) · [Z](Z.md)

<a id="ev-vacuum"></a>
### Vacuum

Fires whenever the player press the key bound to vacuum looting.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-vanitypetunlocked"></a>
### VanityPetUnlocked

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerUnlockVanityPet` (0x1AE) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-varchange-zonename"></a>
### VarChange_ZoneName

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [MiniMap](../addons/MiniMap.md)

<a id="ev-vendorinvokedwindow"></a>
### VendorInvokedWindow

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Vendor](../addons/Vendor.md)

**Registered by:** no shipped addon

<a id="ev-vendoritemsupdated"></a>
### VendorItemsUpdated

Fires whenever the player opens the Vendor UI, any player purchases a limited supply item while the player is interacting with the vendor, or the vendor restocks a limited supply item while the player is interacting with it.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** inferred from naming
- probably `ServerVendorItemsUpdated` (0x90B) (name match only; no handler path found)

**Registered by:** [Vendor](../addons/Vendor.md)
