# Events: B

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · **B** · [C](C.md) · [D](D.md) · [E](E.md) · [F](F.md) · [G](G.md) · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · [P](P.md) · [Q](Q.md) · [R](R.md) · [S](S.md) · [T](T.md) · [U](U.md) · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-bankslotpurchased"></a>
### BankSlotPurchased

*flags: Deprecated*

Fires when the player successfully purchases a bank slot.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-barberclose"></a>
### BarberClose

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `Barber` (0x56) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** no shipped addon

<a id="ev-barberopen"></a>
### BarberOpen

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `Barber` (0x56) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** no shipped addon

<a id="ev-bonuseventschanged"></a>
### BonusEventsChanged

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** [WelcomeWindow](../addons/WelcomeWindow.md)

<a id="ev-breath-flashevent"></a>
### Breath_FlashEvent

Fires when the player has run out of breath and starts taking damage.

| Parameter | Type | Description |
|---|---|---|
| `fHealthPercentRemaining` | Float | The percentage of remaining health the player has. |

*Argument types passed by the client binary:* `f` → (Float)

**Trigger:** traced (direct)
- server message `ServerPlayerHealthUpdate` (0x92F) — handler fires it directly

**Registered by:** [Hazards](../addons/Hazards.md)

<a id="ev-breathchanged"></a>
### BreathChanged

Fires whenever the player's breath meter should change value.

| Parameter | Type | Description |
|---|---|---|
| `nCurrentBreath` | Integer | The player's current breath. |
| `nMaxBreath` | Integer | The maximum amount of breath the character can have. |

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Hazards](../addons/Hazards.md)

<a id="ev-buffadded"></a>
### BuffAdded

*flags: Incomplete*

*Argument types passed by the client binary:* `UT` → (Unit, Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-buffremoved"></a>
### BuffRemoved

*documented under [BuffWindow](../libraries/BuffWindow.md#ev-buffremoved); flags: Incomplete*

*Argument types passed by the client binary:* `UT` → (Unit, Table)

**Trigger:** traced (indirect)
- server message `ServerSpellBuffRemoveSingle` (0x813) — handler fires it through 3 helper calls

**Registered by:** no shipped addon

<a id="ev-buffupdated"></a>
### BuffUpdated

*flags: Incomplete*

*Argument types passed by the client binary:* `UT` → (Unit, Table)

**Trigger:** traced (indirect)
- server message `ServerSpellBuffRemoveSingle` (0x813) — handler fires it through 2 helper calls
- server message `ServerSpellAuraCancel` (0x819) — handler fires it through 3 helper calls

**Registered by:** no shipped addon

<a id="ev-buttoncheck"></a>
### ButtonCheck

*documented under [Button](../libraries/Button.md#ev-buttoncheck); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `eMouseButton` | EMouseButton | The mouse button being clicked. |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-buttondown"></a>
### ButtonDown

*documented under [Button](../libraries/Button.md#ev-buttondown); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `eMouseButton` | EMouseButton | The mouse button being clicked. |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-buttonholdbegin"></a>
### ButtonHoldBegin

*documented under [Button](../libraries/Button.md#ev-buttonholdbegin); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `eMouseButton` | EMouseButton | The mouse button being clicked. |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-buttonsignal"></a>
### ButtonSignal

*documented under [Button](../libraries/Button.md#ev-buttonsignal); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `eMouseButton` | EMouseButton | The mouse button being clicked. |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-buttonuncheck"></a>
### ButtonUncheck

*documented under [Button](../libraries/Button.md#ev-buttonuncheck); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `eMouseButton` | EMouseButton | The mouse button being clicked. |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-buttonup"></a>
### ButtonUp

*documented under [Button](../libraries/Button.md#ev-buttonup); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `eMouseButton` | EMouseButton | The mouse button being clicked. |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-buttonupcancel"></a>
### ButtonUpCancel

*documented under [Button](../libraries/Button.md#ev-buttonupcancel); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `eMouseButton` | EMouseButton | The mouse button being clicked. |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-buybackitemsupdated"></a>
### BuybackItemsUpdated

Fires when there is a change in the list of Buyback items at a vendor.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerBuybackItemUpdated` (0x0BA) — handler fires it directly
- server message `ServerBuybackItems` (0x0BC) — handler fires it directly
- server message `ServerBuybackItemRemoved` (0x0BD) — handler fires it directly

**Registered by:** [Vendor](../addons/Vendor.md)
