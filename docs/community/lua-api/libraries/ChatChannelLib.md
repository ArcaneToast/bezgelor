# ChatChannelLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object

*Flags:* Deprecated

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 1 | 29 | 0 | 0 | 0 | 0 |

## Functions

[is](#fn-is)

## Methods

[GetName](#m-getname) · [GetCommand](#m-getcommand) · [GetAbbreviation](#m-getabbreviation) · [GetAlternate](#m-getalternate) · [GetType](#m-gettype) · [IsCustom](#m-iscustom) · [IsOwner](#m-isowner) · [IsModerator](#m-ismoderator) · [IsMuted](#m-ismuted) · [CanSend](#m-cansend) · [Send](#m-send) · [SetData](#m-setdata) · [GetData](#m-getdata) · [SetProfanity](#m-setprofanity) · [GetProfanity](#m-getprofanity) · [GetMembers](#m-getmembers) · [GetBans](#m-getbans) · [RequestMembers](#m-requestmembers) · [SetModerator](#m-setmoderator) · [SetMute](#m-setmute) · [PassOwner](#m-passowner) · [Leave](#m-leave) · [CanLeave](#m-canleave) · [Kick](#m-kick) · [SetPassword](#m-setpassword) · [Post](#m-post) · [__eq](#m-eq) · [__gc](#m-gc) · [GetUniqueId](#m-getuniqueid)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with ChatChannelLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [ChatAccountTellFailed](../events/C.md#ev-chataccounttellfailed) | Fires whenever the player tries to send an account whisper to an invalid player. | client-internal |  |
| [ChatMessage](../events/C.md#ev-chatmessage) | Fires when a message is sent on a chat channel | traced (indirect) | ServerChat |
| [ChatResult](../events/C.md#ev-chatresult) | Fires when there is an error with a chat message that the player tried to send. | traced (direct) | ServerChatResult |

## Function reference

<a id="fn-is"></a>
### is

`ChatChannelLib.is()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getname"></a>
### GetName

`ChatChannelLib:GetName()`

*Docs flags:* Deprecated

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcommand"></a>
### GetCommand

`ChatChannelLib:GetCommand()`

*Docs flags:* Deprecated

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getabbreviation"></a>
### GetAbbreviation

`ChatChannelLib:GetAbbreviation()`

*Docs flags:* Deprecated

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getalternate"></a>
### GetAlternate

`ChatChannelLib:GetAlternate()`

*Docs flags:* Deprecated

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettype"></a>
### GetType

`ChatChannelLib:GetType()`

*Docs flags:* Deprecated

*Used by shipped addons:* not called by any shipped addon.

<a id="m-iscustom"></a>
### IsCustom

`ChatChannelLib:IsCustom()`

*Docs flags:* Deprecated

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isowner"></a>
### IsOwner

`ChatChannelLib:IsOwner()`

*Docs flags:* Deprecated

*Used by shipped addons:* not called by any shipped addon.

<a id="m-ismoderator"></a>
### IsModerator

`ChatChannelLib:IsModerator()`

*Docs flags:* Deprecated

*Used by shipped addons:* not called by any shipped addon.

<a id="m-ismuted"></a>
### IsMuted

`ChatChannelLib:IsMuted()`

*Docs flags:* Deprecated

*Used by shipped addons:* not called by any shipped addon.

<a id="m-cansend"></a>
### CanSend

`ChatChannelLib:CanSend()`

*Docs flags:* Deprecated

*Used by shipped addons:* not called by any shipped addon.

<a id="m-send"></a>
### Send

`ChatChannelLib:Send()`

*Docs flags:* Deprecated

*Client binary trace:* sends `ClientChat` (0x1C3), `ClientChatWhisper` (0x1D4); fires [ChatResult](../events/C.md#ev-chatresult), [ChatAccountTellFailed](../events/C.md#ev-chataccounttellfailed).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setdata"></a>
### SetData

`ChatChannelLib:SetData()`

*Docs flags:* Deprecated

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdata"></a>
### GetData

`ChatChannelLib:GetData()`

*Docs flags:* Deprecated

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setprofanity"></a>
### SetProfanity

`ChatChannelLib:SetProfanity()`

*Docs flags:* Deprecated

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getprofanity"></a>
### GetProfanity

`ChatChannelLib:GetProfanity()`

*Docs flags:* Deprecated

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmembers"></a>
### GetMembers

`ChatChannelLib:GetMembers()`

*Docs flags:* Deprecated

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbans"></a>
### GetBans

`ChatChannelLib:GetBans()`

*Docs flags:* Deprecated

*Used by shipped addons:* not called by any shipped addon.

<a id="m-requestmembers"></a>
### RequestMembers

`ChatChannelLib:RequestMembers()`

*Docs flags:* Deprecated

*Client binary trace:* sends `ClientChatList` (0x1D2).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setmoderator"></a>
### SetModerator

`ChatChannelLib:SetModerator()`

*Docs flags:* Deprecated

*Client binary trace:* sends `ClientChatModerator` (0x1CD).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setmute"></a>
### SetMute

`ChatChannelLib:SetMute()`

*Docs flags:* Deprecated

*Client binary trace:* sends `ClientChatMute` (0x1CE).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-passowner"></a>
### PassOwner

`ChatChannelLib:PassOwner()`

*Docs flags:* Deprecated

*Client binary trace:* sends `ClientChatOwner` (0x1CF).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-leave"></a>
### Leave

`ChatChannelLib:Leave()`

*Docs flags:* Deprecated

*Client binary trace:* sends `ClientChatLeave` (0x1BE).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-canleave"></a>
### CanLeave

`ChatChannelLib:CanLeave()`

*Docs flags:* Deprecated

*Used by shipped addons:* not called by any shipped addon.

<a id="m-kick"></a>
### Kick

`ChatChannelLib:Kick()`

*Docs flags:* Deprecated

*Client binary trace:* sends `ClientChatKick` (0x1BD).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setpassword"></a>
### SetPassword

`ChatChannelLib:SetPassword()`

*Docs flags:* Deprecated

*Client binary trace:* sends `ClientChatPassword` (0x1D0).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-post"></a>
### Post

`ChatChannelLib:Post()`

*Docs flags:* Deprecated

*Client binary trace:* fires [ChatMessage](../events/C.md#ev-chatmessage).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`ChatChannelLib:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`ChatChannelLib:__gc()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getuniqueid"></a>
### GetUniqueId

`ChatChannelLib:GetUniqueId()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.
