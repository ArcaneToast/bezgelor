# ChatChannel

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `chan`

*Flags:* Deprecated

One of the channels that chat messages can be sent to.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 1 | 28 | 0 | 0 | 0 | 0 |

## Functions

[is](#fn-is)

## Methods

[GetName](#m-getname) · [GetCommand](#m-getcommand) · [GetAbbreviation](#m-getabbreviation) · [GetAlternate](#m-getalternate) · [GetType](#m-gettype) · [IsCustom](#m-iscustom) · [IsOwner](#m-isowner) · [IsModerator](#m-ismoderator) · [IsMuted](#m-ismuted) · [CanSend](#m-cansend) · [Send](#m-send) · [SetData](#m-setdata) · [GetData](#m-getdata) · [SetProfanity](#m-setprofanity) · [GetProfanity](#m-getprofanity) · [GetMembers](#m-getmembers) · [GetBans](#m-getbans) · [RequestMembers](#m-requestmembers) · [SetModerator](#m-setmoderator) · [SetMute](#m-setmute) · [PassOwner](#m-passowner) · [Leave](#m-leave) · [CanLeave](#m-canleave) · [Kick](#m-kick) · [SetPassword](#m-setpassword) · [Post](#m-post) · [__eq](#m-eq) · [__gc](#m-gc)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Function reference

<a id="fn-is"></a>
### is

`ChatChannel.is(oVariable) → Boolean`

*Docs flags:* Deprecated

Checks whether a variable is a ChatChannel or not.

| Parameter | Type | Description |
|---|---|---|
| `oVariable` | Variable | The function will verify that this variable is a ChatChannel. |

**Returns** *Boolean* — Whether the variable is a ChatChannel or not.

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getname"></a>
### GetName

`ChatChannel:GetName() → String`

*Docs flags:* Deprecated, Incomplete

Gets the ChatChannel's name.

**Returns** *String* — The name of the ChatChannel.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcommand"></a>
### GetCommand

`ChatChannel:GetCommand() → String`

*Docs flags:* Deprecated

Gets the slash command used to select the ChatChannel.

**Returns** *String* — The command used to select the ChatChannel.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getabbreviation"></a>
### GetAbbreviation

`ChatChannel:GetAbbreviation() → String`

*Docs flags:* Deprecated

Gets an abbreviation for the ChatChannel that can be used in slash commands to quickly select the channel.

**Returns** *String* — The ChatChannel's abbreviation.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getalternate"></a>
### GetAlternate

`ChatChannel:GetAlternate(nIndex) → String`

*Docs flags:* Deprecated

Checks for alternate abbreviations for the ChatChannel.

| Parameter | Type | Description |
|---|---|---|
| `nIndex` | Integer | The index of the alternate abbreviation for the ChatChannel. |

**Returns** *String* — The alternate abbreviation for the ChatChannel.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettype"></a>
### GetType

`ChatChannel:GetType() → Integer`

*Docs flags:* Deprecated

Gets the ChatChannel's id number.

**Returns** *Integer* — The channel's id number.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-iscustom"></a>
### IsCustom

`ChatChannel:IsCustom() → Boolean`

*Docs flags:* Deprecated

Determines if the ChatChannel is a player made channel.

**Returns** *Boolean* — Whether the ChatChannel is a player made channel or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isowner"></a>
### IsOwner

`ChatChannel:IsOwner() → Boolean`

*Docs flags:* Deprecated

Determines if the player owns the ChatChannel.

**Returns** *Boolean* — Whether the player owns the ChatChannel.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-ismoderator"></a>
### IsModerator

`ChatChannel:IsModerator() → Boolean`

*Docs flags:* Deprecated

Checks if the player is a moderator of the ChatChannel.

**Returns** *Boolean* — Whether the player is a moderator of the ChatChannel.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-ismuted"></a>
### IsMuted

`ChatChannel:IsMuted() → Boolean`

*Docs flags:* Deprecated, Incomplete

Determines if the player is muted in the ChatChannel.

**Returns** *Boolean* — Whether the player is muted or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-cansend"></a>
### CanSend

`ChatChannel:CanSend() → Boolean`

*Docs flags:* Deprecated

Determines if the player is able to send messages on this ChatChannel.

**Returns** *Boolean* — Whether the player is able to send chat messages on this ChatChannel or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-send"></a>
### Send

`ChatChannel:Send(strMessage)`

*Docs flags:* Deprecated

Sends a message over the ChatChannel.

| Parameter | Type | Description |
|---|---|---|
| `strMessage` | String | The message that will be sent over the ChatChannel. |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setdata"></a>
### SetData

`ChatChannel:SetData(oVariable)`

*Docs flags:* Deprecated

Saves data in the ChatChannel. This data can be accessed again by calling the GetData function.

| Parameter | Type | Description |
|---|---|---|
| `oVariable` | Variable | The data that will be tied to the ChatChannel. |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdata"></a>
### GetData

`ChatChannel:GetData() → Variable`

*Docs flags:* Deprecated

Gets the data that was added to the channel with SetData()

**Returns** *Variable* — The data that was added to the ChatChannel with SetData.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setprofanity"></a>
### SetProfanity

`ChatChannel:SetProfanity(bProfanityFilterOn)`

*Docs flags:* Deprecated

Attempts to change the ChatChannel's Profanity Filter status.

| Parameter | Type | Description |
|---|---|---|
| `bProfanityFilterOn` | Boolean | Whether the Profanity Filter should be turned on or off for the channel. |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getprofanity"></a>
### GetProfanity

`ChatChannel:GetProfanity() → Boolean`

*Docs flags:* Deprecated

Checks whether the Profanity Filter is turned on for the ChatChannel.

**Returns** *Boolean* — Whether the Profanity Filter is turned on for the ChatChannel.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmembers"></a>
### GetMembers

`ChatChannel:GetMembers() → Table[]`

*Docs flags:* Deprecated

Gets a list of players that are in the ChatChannel.

**Returns** *Table[]* — An array that contains information on all of the players that are in the ChatChannel.
  - `strMemberName` *String* — The name of the player.
  - `bIsChannelOwner` *Boolean* — Whether the player owns the channel.
  - `bIsModerator` *Boolean* — Whether the player is a moderator of the channel.
  - `bIsMuted` *Boolean* — Whether the character has been muted.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbans"></a>
### GetBans

`ChatChannel:GetBans() → Table[]`

*Docs flags:* Deprecated

Gets a list of players who are banned in this ChatChannel.

**Returns** *Table[]* — An array of information about the players that have been banned from the channel.
  - `strMemberName` *String* — The player's name.
  - `bIsChannelOwner` *Boolean* — Whether the player owns the channel or not.
  - `bIsModerator` *Boolean* — Whether the player is a moderator of the channel or not.
  - `bIsMuted` *Boolean* — Whether the player is muted in the channel or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-requestmembers"></a>
### RequestMembers

`ChatChannel:RequestMembers()`

*Docs flags:* Deprecated

Requests a list of the players in the ChatChannel.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setmoderator"></a>
### SetModerator

`ChatChannel:SetModerator(strPlayerName, bMakeModerator)`

*Docs flags:* Deprecated

Attempts to set a player's Moderator status in the ChatChannel.

| Parameter | Type | Description |
|---|---|---|
| `strPlayerName` | String | The name of the player whose Moderator status will be updated by this function. |
| `bMakeModerator` | Boolean | Whether the player's Moderator flag should be granted (true) or removed (false). This defaults to false if no value is passed in. |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setmute"></a>
### SetMute

`ChatChannel:SetMute(strPlayerName, bMuted)`

*Docs flags:* Deprecated

Attempts to set a player's Mute status for the ChatChannel.

| Parameter | Type | Description |
|---|---|---|
| `strPlayerName` | String | The player whose Mute flag should be changed by the function. |
| `bMuted` | Boolean | Whether the Mute flag should be added to the player (true) or removed (false). This defaults to false if no value is passed in. |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-passowner"></a>
### PassOwner

`ChatChannel:PassOwner(strPlayerName)`

*Docs flags:* Deprecated

Attempts to make another player the owner of the ChatChannel.

| Parameter | Type | Description |
|---|---|---|
| `strPlayerName` | String | The name of the player that the function will attempt to transfer ownership to. |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-leave"></a>
### Leave

`ChatChannel:Leave()`

*Docs flags:* Deprecated

Attempts to remove the player from the ChatChannel.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-canleave"></a>
### CanLeave

`ChatChannel:CanLeave() → Boolean`

*Docs flags:* Deprecated

Checks if the player is able to leave the ChatChannel.

**Returns** *Boolean* — Whether the player is able to leave the ChatChannel or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-kick"></a>
### Kick

`ChatChannel:Kick(strPlayerName)`

*Docs flags:* Deprecated

Attempts to remove a player from the ChatChannel.

| Parameter | Type | Description |
|---|---|---|
| `strPlayerName` | String | The name of the player that the function will attempt to remove from the ChatChannel. |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setpassword"></a>
### SetPassword

`ChatChannel:SetPassword(strPassword)`

*Docs flags:* Deprecated, Incomplete

Attempts to add a password to the ChatChannel or modify an existing one.

| Parameter | Type | Description |
|---|---|---|
| `strPassword` | String | The ChatChannel's new password. |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-post"></a>
### Post

`ChatChannel:Post(strMessage, strSenderName, unitSpeaker, bTextBubble)`

*Docs flags:* Deprecated

Attempts to send a string to all members of the ChatChannel.

| Parameter | Type | Description |
|---|---|---|
| `strMessage` | String | The message that will be sent through the ChatChannel. |
| `strSenderName` | String | The name of the player that sent the message. This value defaults to an empty string. |
| `unitSpeaker` | Unit | The unit that entered the message. |
| `bTextBubble` | Boolean | Whether a text bubble should be shown for this piece of text. |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`ChatChannel:__eq(chanComparison) → Boolean`

*Docs flags:* Deprecated

Checks whether a ChatChannel is equal to the ChatChannel that called this function.

| Parameter | Type | Description |
|---|---|---|
| `chanComparison` | ChatChannel | The ChatChannel that will be compared to the one that called this function. |

**Returns** *Boolean* — Whether the two ChatChannels are equal or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`ChatChannel:__gc()`

*Docs flags:* Deprecated

ChatChannel's garbage collection function. This will delete the ChatChannel from memory.

*Used by shipped addons:* not called by any shipped addon.
