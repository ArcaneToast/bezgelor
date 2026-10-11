# CommunicatorLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

A library that provides addons a way to manipulate communicator messages sent by NPCs.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 13 | 0 | 5 | 0 | 17 | 5 |

## Functions

[GetMessageLayoutForQuest](#fn-getmessagelayoutforquest) · [GetMessageLayoutForSpam](#fn-getmessagelayoutforspam) · [IsVisible](#fn-isvisible) · [CallContact](#fn-callcontact) · [CallbackLastContact](#fn-callbacklastcontact) · [IgnoreCallback](#fn-ignorecallback) · [PlaySpamVo](#fn-playspamvo) · [Close](#fn-close) · [QueueNextCall](#fn-queuenextcall) · [GetPathMissionDelivered](#fn-getpathmissiondelivered) · [CommunicatorBackground_TheEntity](#fn-communicatorbackground-theentity) · [QueueMessage](#fn-queuemessage) · [PlaySpamVO](#fn-playspamvo)

## Events fired by this library

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [Communicator_ShowSpamMsg](../events/C.md#ev-communicator-showspammsg) | Fires if a communicator message is sent to the player but does not have a valid Quest tied to it. | traced (indirect) | ServerCommunicatorMessage, ServerStoryTextCommunicator |
| [Communicator_ShowQuestMsg](../events/C.md#ev-communicator-showquestmsg) |  | client-internal |  |
| [Communicator_EndIncoming](../events/C.md#ev-communicator-endincoming) | Fires when an incoming communicator times out and becomes a "missed call" | client-internal |  |
| [Communicator_UpdateCallback](../events/C.md#ev-communicator-updatecallback) | Fires whenever a communicator message gets updated in response to a player abandoning, botching, or completing a quest. | traced (indirect) | ServerQuestStateChange, ServerCommunicatorMessage |
| [Communicator_SpamVOEnded](../events/C.md#ev-communicator-spamvoended) | Fires when a communicator's voice over ends. | client-internal |  |

## Function reference

<a id="fn-getmessagelayoutforquest"></a>
### GetMessageLayoutForQuest

`CommunicatorLib.GetMessageLayoutForQuest(queSource) → Table`

*Docs flags:* NotStandard

Gets information regarding the layout of the portrait portion of a communicator message that is tied to a quest.

| Parameter | Type | Description |
|---|---|---|
| `queSource` | Quest | The quest that the communicator message is tied to. |

**Returns** *Table*
  - `ePortraitPlacement` *Integer* — The location on the window that the portrait is assigned to. This value lines up with the CommunicatorLib.CommunicatorPortraitPlacement set of constants.
  - `eOverlay` *Integer* — The static overlay that should be placed over the portrait. This lines up with the CommunicatorLib.CommunicatorOverlay set of constants.
  - `eBackground` *Integer* — The background that should be used with the portrait. This value lines up with the CommunicatorLib.CommunicatorBackground set of constants.

*Developer note (from the docs):* Lots of constants being used here.

*Used by shipped addons:* 1 call site in 1 addon: [Datachron](../addons/Datachron.md) (1).

<a id="fn-getmessagelayoutforspam"></a>
### GetMessageLayoutForSpam

`CommunicatorLib.GetMessageLayoutForSpam(idMessage) → Table`

*Docs flags:* NotStandard

Gets information regarding how the background on a spam message should be layed out.

| Parameter | Type | Description |
|---|---|---|
| `idMessage` | Integer | The id number for the spam message being queried. |

**Returns** *Table*
  - `fDuration` *Float* — How long the message will remain on the screen, in seconds.
  - `ePortraitPlacement` *Integer* — Where the character portrait should appear on the communicator window. This value corresponds with the CommunicatorLib.CommunicatorPortraitPlacement set of constants.
  - `eOverlay` *Integer* — Indicated which overlay should be drawn over the portrait. This value corresponds with the CommunicatorLib.CommunicatorOverlay set of constants.
  - `eBackground` *Integer* — Indicated which background should be used with the portrait. This value corresponds with the CommunicatorLib.CommunicatorBackground set of constants.

*Developer note (from the docs):* Lots of constants to convert to enums.

*Used by shipped addons:* 1 call site in 1 addon: [Datachron](../addons/Datachron.md) (1).

<a id="fn-isvisible"></a>
### IsVisible

`CommunicatorLib.IsVisible() → Boolean`

Determines whether or not a communicator message is currently being displayed.

**Returns** *Boolean* — If the communicator message is being displayed, this value will be true.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-callcontact"></a>
### CallContact

`CommunicatorLib.CallContact(queCalling)`

Begin the communicator message with the NPC associated with the specified quest.

| Parameter | Type | Description |
|---|---|---|
| `queCalling` | Quest | The quest that the player is trying to accept or turn in via the communicator. |

*Client binary trace:* fires [Communicator_EndIncoming](../events/C.md#ev-communicator-endincoming).

*Used by shipped addons:* 5 call sites in 4 addons: [HUDAlerts](../addons/HUDAlerts.md) (2), [Datachron](../addons/Datachron.md) (1), [QuestLog](../addons/QuestLog.md) (1), [QuestTracker](../addons/QuestTracker.md) (1).

<a id="fn-callbacklastcontact"></a>
### CallbackLastContact

`CommunicatorLib.CallbackLastContact()`

Begin a communicator message with the NPC that sent the most recent message.

*Client binary trace:* fires [Communicator_EndIncoming](../events/C.md#ev-communicator-endincoming).

*Used by shipped addons:* 2 call sites in 2 addons: [Datachron](../addons/Datachron.md) (1), [HUDAlerts](../addons/HUDAlerts.md) (1).

<a id="fn-ignorecallback"></a>
### IgnoreCallback

`CommunicatorLib.IgnoreCallback()`

Cancel an incoming communicator message.

*Client binary trace:* fires [Communicator_EndIncoming](../events/C.md#ev-communicator-endincoming).

*Used by shipped addons:* 1 call site in 1 addon: [Datachron](../addons/Datachron.md) (1).

<a id="fn-playspamvo"></a>
### PlaySpamVo

`CommunicatorLib.PlaySpamVo(idMessage) → Boolean`

Plays the voice over for the specified communicator message.

| Parameter | Type | Description |
|---|---|---|
| `idMessage` | Integer | The id number for the communicator message that should play its Voice Over. |

**Returns** *Boolean* — Whether there was actually a voice over to play or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-close"></a>
### Close

`CommunicatorLib.Close()`

Closes the communicator message that is currently open.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-queuenextcall"></a>
### QueueNextCall

`CommunicatorLib.QueueNextCall(idMessage)`

Add the specified message to the message queue.

| Parameter | Type | Description |
|---|---|---|
| `idMessage` | Integer | The id number of the message that will be thrown on the queue. |

*Used by shipped addons:* 2 call sites in 1 addon: [Datachron](../addons/Datachron.md) (2).

<a id="fn-getpathmissiondelivered"></a>
### GetPathMissionDelivered

`CommunicatorLib.GetPathMissionDelivered(idMessage) → PathMission`

Gets the Path Mission that the player unlocks via the communicator message.

| Parameter | Type | Description |
|---|---|---|
| `idMessage` | Integer | The id number for the communicator message. |

**Returns** *PathMission* — The Path Mission that is unlocked for the player via the communicator message with the specified id.

*Developer note (from the docs):* May be depricated?

*Used by shipped addons:* 2 call sites in 2 addons: [CommDisplay](../addons/CommDisplay.md) (1), [Datachron](../addons/Datachron.md) (1).

<a id="fn-communicatorbackground-theentity"></a>
### CommunicatorBackground_TheEntity

`CommunicatorLib.CommunicatorBackground_TheEntity()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-queuemessage"></a>
### QueueMessage

`CommunicatorLib.QueueMessage()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [CommDisplay](../addons/CommDisplay.md) (2).

<a id="fn-playspamvo"></a>
### PlaySpamVO

`CommunicatorLib.PlaySpamVO()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [CommDisplay](../addons/CommDisplay.md) (1).

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-communicator-showspammsg"></a>
### Communicator_ShowSpamMsg

Fires if a communicator message is sent to the player but does not have a valid Quest tied to it.

- `idMsg` *Integer* The id number of the communicator message.
- `idCreature` *Integer* The id number of the creature that sent the message.
- `strText` *String* The text that should be shown in the message.
- `bPriorty` *Boolean* Whether the message should have priority over other messages.

[Full entry →](../events/C.md#ev-communicator-showspammsg)

<a id="ev-communicator-showquestmsg"></a>
### Communicator_ShowQuestMsg

- `idMsg` *Integer* The id number for the message.
- `idCreature` *Integer* The id number for the NPC that sent the communicator message.
- `queShown` *Quest* The quest that the message will offer the player.
- `strText` *String* The quest text that the message will show.

[Full entry →](../events/C.md#ev-communicator-showquestmsg)

<a id="ev-communicator-endincoming"></a>
### Communicator_EndIncoming

Fires when an incoming communicator times out and becomes a "missed call"


[Full entry →](../events/C.md#ev-communicator-endincoming)

<a id="ev-communicator-updatecallback"></a>
### Communicator_UpdateCallback

Fires whenever a communicator message gets updated in response to a player abandoning, botching, or completing a quest.

- `bHasCallback` *Boolean* Whether the player gets an immediate communicator message or not.
- `bRedeemsQuest` *Boolean* Whether the callback allows the player to turn in a quest or not.

[Full entry →](../events/C.md#ev-communicator-updatecallback)

<a id="ev-communicator-spamvoended"></a>
### Communicator_SpamVOEnded

Fires when a communicator's voice over ends.


[Full entry →](../events/C.md#ev-communicator-spamvoended)

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for CommunicatorLib or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`PlaySpamVO`](#fn-playspamvo)

## Constants

`CommunicatorPortraitPlacement_Left`, `CommunicatorPortraitPlacement_Right`, `CommunicatorOverlay_Default`, `CommunicatorOverlay_LightStatic`, `CommunicatorOverlay_HeavyStatic`, `CommunicatorBackground_Default`, `CommunicatorBackground_Exiles`, `CommunicatorBackground_Dominion`, `CommunicatorBackground_Drusera`, `CommunicatorBackground_TheEntity`
