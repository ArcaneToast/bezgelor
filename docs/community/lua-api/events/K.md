# Events: K

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · [D](D.md) · [E](E.md) · [F](F.md) · [G](G.md) · [H](H.md) · [I](I.md) · **K** · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · [P](P.md) · [Q](Q.md) · [R](R.md) · [S](S.md) · [T](T.md) · [U](U.md) · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-keybindingkeychanged"></a>
### KeyBindingKeyChanged

Fires whenever a player saves changes to their keybindings. The event is fired once for each keybinding that was changed.

| Parameter | Type | Description |
|---|---|---|
| `strKeybinding` | String | The name of the keybinding that was changed. |

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Abilities](../addons/Abilities.md), [Dialog](../addons/Dialog.md), [HUDAlerts](../addons/HUDAlerts.md), [QuestTracker](../addons/QuestTracker.md), [RewardIcons](../addons/RewardIcons.md), [TargetFrame](../addons/TargetFrame.md), [XPBar](../addons/XPBar.md)

<a id="ev-keybindingsaved"></a>
### KeyBindingSaved

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-keybindingsaved)*

Fired when when keybinding is saved after clicking the ActionConfirmButton

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-keybindingupdated"></a>
### KeyBindingUpdated

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `BiInputKeySet` (0x56F) — handler fires it directly

**Registered by:** [Keybinding](../addons/Keybinding.md), [PathTracker](../addons/PathTracker.md)

<a id="ev-keybindinterfaceclosed"></a>
### KeybindInterfaceClosed

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Keybinding](../addons/Keybinding.md)

**Registered by:** no shipped addon

<a id="ev-keydown"></a>
### KeyDown

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [PreGame/Credits](../addons/PreGame-Credits.md), `Houston/LuaTemplate.lua`
