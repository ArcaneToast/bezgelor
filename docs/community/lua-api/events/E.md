# Events: E

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · [D](D.md) · **E** · [F](F.md) · [G](G.md) · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · [P](P.md) · [Q](Q.md) · [R](R.md) · [S](S.md) · [T](T.md) · [U](U.md) · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-editboxchanged"></a>
### EditBoxChanged

*documented under [EditBox](../libraries/EditBox.md#ev-editboxchanged); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `strText` | String | The new text |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-editboxchanging"></a>
### EditBoxChanging

*documented under [EditBox](../libraries/EditBox.md#ev-editboxchanging); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `strNewText` | String |  |
| `strOldText` | String |  |
| `bAllowed` | Boolean |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-editboxescape"></a>
### EditBoxEscape

*documented under [EditBox](../libraries/EditBox.md#ev-editboxescape); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-editboxreturn"></a>
### EditBoxReturn

*documented under [EditBox](../libraries/EditBox.md#ev-editboxreturn); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `strText` | String |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-editboxtab"></a>
### EditBoxTab

*documented under [EditBox](../libraries/EditBox.md#ev-editboxtab); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `strText` | String |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-editboxtexttoolarge"></a>
### EditBoxTextTooLarge

*documented under [EditBox](../libraries/EditBox.md#ev-editboxtexttoolarge); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-eldanforgeclose"></a>
### EldanForgeClose

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-eldanforgeopen"></a>
### EldanForgeOpen

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-eldanforgerequested"></a>
### EldanForgeRequested

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-eldanforgerequested); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-eldanforgeresult"></a>
### EldanForgeResult

*flags: Incomplete*

*Argument types passed by the client binary:* `O` → (Item)

**Trigger:** traced (direct)
- server message `Msg_0x5A0` (0x5A0) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-elderpointsgained"></a>
### ElderPointsGained

Fires whenever the player gains elder points.

| Parameter | Type | Description |
|---|---|---|
| `nAmount` | Integer | The base number of elder points the player gained. |
| `nRested` | Integer | The number of elder points granted by the player's rested bonus. |

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** traced (direct)
- server message `Msg_0x1A4` (0x1A4) — handler fires it directly

**Registered by:** [FloatText](../addons/FloatText.md), [XPBar](../addons/XPBar.md)

<a id="ev-elderpointslimitreached"></a>
### ElderPointsLimitReached

Fires whenever the player reaches their daily elder point cap.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `Msg_0x0EE` (0x0EE) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-emailsent"></a>
### EmailSent

*documented under [SendEmailButton](../libraries/SendEmailButton.md#ev-emailsent); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-enteredcombat"></a>
### EnteredCombat

*documented under [OptionsScreen](../libraries/OptionsScreen.md#ev-enteredcombat); flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** inferred from naming
- probably `ServerUnitEnteredCombat` (0x89A) (name match only; no handler path found)

**Registered by:** [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md)

<a id="ev-episodestatechanged"></a>
### EpisodeStateChanged

*flags: NotStandard*

Fires whenever the episode becomes active or is completed.

| Parameter | Type | Description |
|---|---|---|
| `idEpisode` | Integer | The id number for the episode whose state changed. |
| `eOldState` | Integer | The episode's previous state. This lines up with the Episode.EpisodeState set of int constants. |
| `eNewState` | Integer | The episode's new state. This lines up with the Episode.EpisodeState set of int constants. |

*Developer note (from the docs):* Episode.EpisodeState needs to be converted to an enum.

*Argument types passed by the client binary:* `iii` → (Integer, Integer, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [FloatText](../addons/FloatText.md), [QuestLog](../addons/QuestLog.md), [QuestTracker](../addons/QuestTracker.md)

<a id="ev-equipitemrequested"></a>
### EquipItemRequested

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-equipitemrequested); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-errordialogsetselection"></a>
### ErrorDialogSetSelection

*flags: Deprecated, NotImplemented*

| Parameter | Type | Description |
|---|---|---|
| `index` | Integer |  |

*Developer note (from the docs):* Could not find any references to this in code.

**Trigger:** unknown

**Registered by:** [ErrorDialog](../addons/ErrorDialog.md)

<a id="ev-escapekeypressed-gacha"></a>
### EscapeKeyPressed_Gacha

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ProtectedAddons/Gacha](../addons/ProtectedAddons-Gacha.md)

<a id="ev-event-engageaccountwhisper"></a>
### Event_EngageAccountWhisper

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ContextMenuPlayer](../addons/ContextMenuPlayer.md)

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-event-engagewhisper"></a>
### Event_EngageWhisper

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-event-guilddesigneron"></a>
### Event_GuildDesignerOn

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [GuildRegistration](../addons/GuildRegistration.md)

**Registered by:** [GuildDesigner](../addons/GuildDesigner.md)

<a id="ev-event-showarenainfo"></a>
### Event_ShowArenaInfo

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [ArenaTeam](../addons/ArenaTeam.md), [MatchMaker](../addons/MatchMaker.md)

**Registered by:** [ArenaTeam](../addons/ArenaTeam.md) (2)

<a id="ev-event-showwarpartyinfo"></a>
### Event_ShowWarpartyInfo

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [MatchMaker](../addons/MatchMaker.md), [Warparty](../addons/Warparty.md)

**Registered by:** [Warparty](../addons/Warparty.md) (2)

<a id="ev-eventgeneric-confirmremoveaccountfriend"></a>
### EventGeneric_ConfirmRemoveAccountFriend

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ContextMenuPlayer](../addons/ContextMenuPlayer.md)

**Registered by:** [FriendsList](../addons/FriendsList.md)

<a id="ev-eventgeneric-friendinviteseen"></a>
### EventGeneric_FriendInviteSeen

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [FriendsList](../addons/FriendsList.md)

**Registered by:** [SocialPanel](../addons/SocialPanel.md)

<a id="ev-eventgeneric-opencircleregistrationpanel"></a>
### EventGeneric_OpenCircleRegistrationPanel

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [SocialPanel](../addons/SocialPanel.md)

**Registered by:** [GuildRegistration](../addons/GuildRegistration.md)

<a id="ev-eventgeneric-opensocialpanel"></a>
### EventGeneric_OpenSocialPanel

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [GuildContentPerks](../addons/GuildContentPerks.md)

**Registered by:** [SocialPanel](../addons/SocialPanel.md)

<a id="ev-exitwindow-requestcontent"></a>
### ExitWindow_RequestContent

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [WelcomeWindow](../addons/WelcomeWindow.md)

**Registered by:** [WelcomeWindow](../addons/WelcomeWindow.md) (2)

<a id="ev-exitwindow-requestparent"></a>
### ExitWindow_RequestParent

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [WelcomeWindow](../addons/WelcomeWindow.md)

**Registered by:** [WelcomeWindow](../addons/WelcomeWindow.md)

<a id="ev-experiencegained"></a>
### ExperienceGained

*documented under [Unit](../libraries/Unit.md#ev-experiencegained); flags: Incomplete*

An event fired when a unit gains experience

| Parameter | Type | Description |
|---|---|---|
| `eReason` | Integer |  |
| `unitTarget` | Unit | The unit that gained the experience |
| `strText` | String | A localized string containing the amount of XP gained and any relevant notes on why the unit gained the XP. Current modiefiers include "Bonus XP" for killing clusters of NPCs, "Explorer's XP" for discovering new areas for the first time, and Rested XP for XP gained while the user had the Rested bon… |
| `nDelay` | Integer | The delay before the unit gains XP from the event. This is usually set for some time during an NPC's death animation. |

*Argument types passed by the client binary:* `iUSii` → (Integer, Unit, String, Integer, Integer) — **differs from the documented parameters: docs list 4 parameters, client passes 5.**

**Trigger:** inferred from naming
- probably `ServerExperienceGained` (0x1AC) (name match only; no handler path found)

**Registered by:** [FloatText](../addons/FloatText.md)
