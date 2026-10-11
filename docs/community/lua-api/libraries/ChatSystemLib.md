# ChatSystemLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 8 | 0 | 0 | 0 | 184 | 20 |

## Functions

[JoinChannel](#fn-joinchannel) · [GetChannels](#fn-getchannels) · [PostOnChannel](#fn-postonchannel) · [SplitInput](#fn-splitinput) · [Command](#fn-command) · [GetEmotes](#fn-getemotes) · [GetCommands](#fn-getcommands) · [PrepareInfractionReport](#fn-prepareinfractionreport)

## Related global events

The client documents most events in a single global namespace. These are associated with ChatSystemLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [ChatMessage](../events/C.md#ev-chatmessage) | Fires when a message is sent on a chat channel | traced (indirect) | ServerChat |

## Function reference

<a id="fn-joinchannel"></a>
### JoinChannel

`ChatSystemLib.JoinChannel(eChannel, strChannelName, strPassword, nOrder)`

*Docs flags:* Incomplete

Attempts to join the specified channel.

| Parameter | Type | Description |
|---|---|---|
| `eChannel` | Integer | The channel that the player wants to join. This value lines up with the ChatSystemLib.ChatChannel set of constants and is only used if the player is trying to join a channel that was set up by the game. |
| `strChannelName` | String | The name of the custom channel that the player is trying to join. |
| `strPassword` | String | The password that is required to join the chat channel. |
| `nOrder` | Integer | The channel number assigned to the new channel. This will assign it to the next available channel number by default. |

*Client binary trace:* sends `ClientChatJoin` (0x1BA).

*Used by shipped addons:* 1 call site in 1 addon: [ChatLog](../addons/ChatLog.md) (1).

<a id="fn-getchannels"></a>
### GetChannels

`ChatSystemLib.GetChannels() → ChatChannel[]`

Gets a list of channels that the player is in.

**Returns** *ChatChannel[]* — An array of ChatChannels that the player is currently in.

*Used by shipped addons:* 7 call sites in 1 addon: [ChatLog](../addons/ChatLog.md) (7).

<a id="fn-postonchannel"></a>
### PostOnChannel

`ChatSystemLib.PostOnChannel(eChannelId, strMessage, strSenderName, unitSource, bBubble)`

Posts a text message to a specific chat channel.

| Parameter | Type | Description |
|---|---|---|
| `eChannelId` | Integer | The channel that the message will be posted to. This value lines up with the ChatSystemLib.ChatChannel set of constants. |
| `strMessage` | String | The message that will be sent via the channel. |
| `strSenderName` | String | The name of the player or NPC that the channel will say that the message came from. |
| `unitSource` | Unit | The unit that the message came from. |
| `bBubble` | Boolean | Whether the unit should show a speech bubble or not. |

*Client binary trace:* fires [ChatMessage](../events/C.md#ev-chatmessage).

*Used by shipped addons:* 166 call sites in 19 addons: [CombatLog](../addons/CombatLog.md) (89), [ChatLog](../addons/ChatLog.md) (30), [GroupFrame](../addons/GroupFrame.md) (15), [FriendsList](../addons/FriendsList.md) (9), [GuildRegistration](../addons/GuildRegistration.md) (5), [MatchMaker](../addons/MatchMaker.md) (3), [NeighborList](../addons/NeighborList.md) (3), [Death](../addons/Death.md) (1), [GuildAlerts](../addons/GuildAlerts.md) (1), [GuildBank](../addons/GuildBank.md) (1), [HousingAlerts](../addons/HousingAlerts.md) (1), [MatchTracker](../addons/MatchTracker.md) (1) …and 7 more.

<a id="fn-splitinput"></a>
### SplitInput

`ChatSystemLib.SplitInput(strInput) → Table`

Checks a string for a slash command and divides it into the command and its arguments.

| Parameter | Type | Description |
|---|---|---|
| `strInput` | String | The string that the function will split. |

**Returns** *Table*
  - `chatCommand` *ChatChannel* — The channel that the command was sent over.
  - `bValidCommand` *Boolean* — Whether the command is recognized by the game or not.
  - `strCommand` *String* — The slash command portion of the string.
  - `strMessage` *String* — The arguments that were sent along with the slash command.

*Used by shipped addons:* 5 call sites in 1 addon: [ChatLog](../addons/ChatLog.md) (5).

<a id="fn-command"></a>
### Command

`ChatSystemLib.Command(strCommand)`

Processes the slash command that is sent through the function.

| Parameter | Type | Description |
|---|---|---|
| `strCommand` | String | The command that the chat system will process, along with any parameters required by the command. |

*Remarks:* This function will process both commands that are built into the game and commands that are registered using Apollo.RegisterSlashCommand.

*Used by shipped addons:* 1 call site in 1 addon: [ChatLog](../addons/ChatLog.md) (1).

<a id="fn-getemotes"></a>
### GetEmotes

`ChatSystemLib.GetEmotes() → String[]`

Gets a list of all of the emote commands available to the player.

**Returns** *String[]* — An array of emote commands that the player can use.

*Used by shipped addons:* 2 call sites in 1 addon: [ChatLog](../addons/ChatLog.md) (2).

<a id="fn-getcommands"></a>
### GetCommands

`ChatSystemLib.GetCommands() → String[]`

Gets a list of commands that are available to the player.

**Returns** *String[]* — An array that contains the names of all of the commands that are available to the player.

*Remarks:* The command list contains both game commands and any command registered via Apollo.RegisterSlashCommand

*Used by shipped addons:* 1 call site in 1 addon: [ChatLog](../addons/ChatLog.md) (1).

<a id="fn-prepareinfractionreport"></a>
### PrepareInfractionReport

`ChatSystemLib.PrepareInfractionReport(idChatLine) → rptChat`

Creates an IncidentReport based on a specified chat line.

| Parameter | Type | Description |
|---|---|---|
| `idChatLine` | Integer | The id number for the chat line that the report will be created from. |

**Returns** *rptChat* — An IncidentReport that is populated with information pulled from the specified chat line.

*Used by shipped addons:* 1 call site in 1 addon: [ReportPlayer](../addons/ReportPlayer.md) (1).

## Constants

`ChatChannelResult_TooManyCustomChannels`, `ChatChannelAction_PassOwner`, `ChatChannelAction_AddModerator`, `ChatChannelAction_RemoveModerator`, `ChatChannelAction_Muted`, `ChatChannelAction_Unmuted`, `ChatChannelAction_Kicked`, `ChatChannelAction_AddPassword`, `ChatChannelAction_RemovePassword`, `ChatChannelResult_DoesntExist`, `ChatChannelResult_BadPassword`, `ChatChannelResult_NoPermissions`, `ChatChannelResult_NoSpeaking`, `ChatChannelResult_Muted`, `ChatChannelResult_Throttled`, `ChatChannelResult_NotInGroup`, `ChatChannelResult_NotInGuild`, `ChatChannelResult_NotInSociety`, `ChatChannelResult_NotGuildOfficer`, `ChatChannelResult_AlreadyMember`, `ChatChannelResult_BadName`, `ChatChannelResult_NotMember`, `ChatChannelResult_NotInWarParty`, `ChatChannelResult_NotWarPartyOfficer`, `ChatChannelResult_InvalidMessageText`, `ChatChannelResult_InvalidPasswordText`, `ChatChannelResult_TruncatedText`, `ChatChannelResult_InvalidCharacterName`, `ChatChannelResult_GMMuted`, `ChatChannelResult_MissingEntitlement`
