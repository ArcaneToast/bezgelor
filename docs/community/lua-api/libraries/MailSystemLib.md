# MailSystemLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 15 | 12 | 0 | 0 | 54 | 2 |

## Functions

[Is](#fn-is) · [GetInbox](#fn-getinbox) · [GetItemFromInventoryId](#fn-getitemfrominventoryid) · [IsThereUnreadMail](#fn-isthereunreadmail) · [AtMailbox](#fn-atmailbox) · [GetMessageCharacterLimit](#fn-getmessagecharacterlimit) · [GetSubjectCharacterLimit](#fn-getsubjectcharacterlimit) · [GetNameCharacterLimit](#fn-getnamecharacterlimit) · [GetRealmCharacterLimit](#fn-getrealmcharacterlimit) · [GetAttachmentMaxCount](#fn-getattachmentmaxcount) · [GetSendCost](#fn-getsendcost) · [DeleteMultipleMessages](#fn-deletemultiplemessages) · [TakeAllAttachmentsFromMultipleMessages](#fn-takeallattachmentsfrommultiplemessages) · [MarkMultipleMessagesAsRead](#fn-markmultiplemessagesasread) · [is](#fn-is)

## Methods

[GetMessageInfo](#m-getmessageinfo) · [GetExpirationTime](#m-getexpirationtime) · [TakeAllAttachments](#m-takeallattachments) · [TakeAttachment](#m-takeattachment) · [MarkAsRead](#m-markasread) · [DeleteMessage](#m-deletemessage) · [GetIdStr](#m-getidstr) · [ReturnToSender](#m-returntosender) · [TakeMoney](#m-takemoney) · [PayCoD](#m-paycod) · [GetSenderType](#m-getsendertype) · [PrepareInfractionReport](#m-prepareinfractionreport)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with MailSystemLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [AlertMailInfo](../events/A.md#ev-alertmailinfo) | Fires when the player gets new mail. | client-internal |  |
| [AvailableMail](../events/A.md#ev-availablemail) | Fires mail is added to the player's inbox. | inferred from naming | (inferred) ServerMailAvailable |
| [GenericEvent_ReportPlayerMail](../events/G.md#ev-genericevent-reportplayermail) | *(not in the client docs)* | addon (Lua generic event) |  |
| [MailAddAttachment](../events/M.md#ev-mailaddattachment) | Fires whenever the player right clicks an item in their inventory to attach it to a mail message. | client-internal |  |
| [MailBoxActivate](../events/M.md#ev-mailboxactivate) | Fires whenever the player interacts with a mailbox. | client (NPC interaction) | NPC interaction Mail open |
| [MailBoxDeactivate](../events/M.md#ev-mailboxdeactivate) | Fires whenever the player is interacting with a mailbox and interacts with another targets or moves far enough away from the mailbox. | client (NPC interaction) | NPC interaction Mail close |
| [MailRead](../events/M.md#ev-mailread) | Fires whenever the player opens a piece of mail that was previously unread. | client-internal |  |
| [MailResult](../events/M.md#ev-mailresult) | Fires whenever an error is thrown when the player attempts to perform a mail action | traced (direct) | ServerMailResult, ServerMailTakeAttachment |
| [MailWindowHasBeenClosed](../events/M.md#ev-mailwindowhasbeenclosed) | *(not in the client docs)* | addon (Lua generic event) |  |
| [MailWindowHasBeenToggled](../events/M.md#ev-mailwindowhasbeentoggled) | *(not in the client docs)* | addon (Lua generic event) |  |
| [RefreshMail](../events/R.md#ev-refreshmail) | Fires whenever the player removes money or items attached to a piece of mail. | traced (indirect) | ServerMailResult, ServerMailTakeAttachment |
| [ToggleMailWindow](../events/T.md#ev-togglemailwindow) | Fires whenever the player presses the key bound to Mail. This event is only handled by the player who pressed the key. | client-internal |  |
| [UnavailableMail](../events/U.md#ev-unavailablemail) | Fires whenever a piece of mail is deleted or the player reports a piece of mail as spam. | traced (direct) | ServerMailUnavailable |

## Function reference

<a id="fn-is"></a>
### Is

`MailSystemLib.Is()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getinbox"></a>
### GetInbox

`MailSystemLib.GetInbox()`

*Docs flags:* Incomplete

Does a lua_newtable of the inbox contents.

*Used by shipped addons:* 2 call sites in 1 addon: [Mail](../addons/Mail.md) (2).

<a id="fn-getitemfrominventoryid"></a>
### GetItemFromInventoryId

`MailSystemLib.GetItemFromInventoryId(nSlot)`

*Docs flags:* Incomplete

Returns a new instance of an item that is a copy of an Inventory item specified by nSlot. // NOTE: This function should be moved to a LuaGameLibrary_InventorySystem

| Parameter | Type | Description |
|---|---|---|
| `nSlot` | Integer |  |

*Used by shipped addons:* 1 call site in 1 addon: [Mail](../addons/Mail.md) (1).

<a id="fn-isthereunreadmail"></a>
### IsThereUnreadMail

`MailSystemLib.IsThereUnreadMail()`

*Docs flags:* Incomplete

Does a lua_pushboolean if there is unread mail.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-atmailbox"></a>
### AtMailbox

`MailSystemLib.AtMailbox()`

*Docs flags:* Incomplete

Does a lua_pushboolean if CharacterUnit is in range of a mailbox.

*Used by shipped addons:* 5 call sites in 1 addon: [Mail](../addons/Mail.md) (5).

<a id="fn-getmessagecharacterlimit"></a>
### GetMessageCharacterLimit

`MailSystemLib.GetMessageCharacterLimit()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Mail](../addons/Mail.md) (2).

<a id="fn-getsubjectcharacterlimit"></a>
### GetSubjectCharacterLimit

`MailSystemLib.GetSubjectCharacterLimit()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Mail](../addons/Mail.md) (2).

<a id="fn-getnamecharacterlimit"></a>
### GetNameCharacterLimit

`MailSystemLib.GetNameCharacterLimit()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Mail](../addons/Mail.md) (2).

<a id="fn-getrealmcharacterlimit"></a>
### GetRealmCharacterLimit

`MailSystemLib.GetRealmCharacterLimit()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Mail](../addons/Mail.md) (2).

<a id="fn-getattachmentmaxcount"></a>
### GetAttachmentMaxCount

`MailSystemLib.GetAttachmentMaxCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Mail](../addons/Mail.md) (1).

<a id="fn-getsendcost"></a>
### GetSendCost

`MailSystemLib.GetSendCost()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [Mail](../addons/Mail.md) (4).

<a id="fn-deletemultiplemessages"></a>
### DeleteMultipleMessages

`MailSystemLib.DeleteMultipleMessages()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Mail](../addons/Mail.md) (1).

<a id="fn-takeallattachmentsfrommultiplemessages"></a>
### TakeAllAttachmentsFromMultipleMessages

`MailSystemLib.TakeAllAttachmentsFromMultipleMessages()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Mail](../addons/Mail.md) (1).

<a id="fn-markmultiplemessagesasread"></a>
### MarkMultipleMessagesAsRead

`MailSystemLib.MarkMultipleMessagesAsRead()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Mail](../addons/Mail.md) (3).

<a id="fn-is"></a>
### is

`MailSystemLib.is()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ReportPlayer](../addons/ReportPlayer.md) (1).

## Method reference

<a id="m-getmessageinfo"></a>
### GetMessageInfo

`MailSystemLib:GetMessageInfo(pEmail)`

*Docs flags:* Incomplete

Does a lua_newtable of the email's info, or nil if null.

| Parameter | Type | Description |
|---|---|---|
| `pEmail` | CClientEmail | (May be passed by default with : operator) |

*Used by shipped addons:* 10 call sites in 1 addon: [Mail](../addons/Mail.md) (10).

<a id="m-getexpirationtime"></a>
### GetExpirationTime

`MailSystemLib:GetExpirationTime(pEmail)`

*Docs flags:* Incomplete

Does a lua_pushnumber of the email's expiration time, or nil if null.

| Parameter | Type | Description |
|---|---|---|
| `pEmail` | CClientEmail | (May be passed by default with : operator) |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-takeallattachments"></a>
### TakeAllAttachments

`MailSystemLib:TakeAllAttachments(pEmail)`

*Docs flags:* Incomplete

Runs pEmail's TakeAllAttachments.

| Parameter | Type | Description |
|---|---|---|
| `pEmail` | CClientEmail | (May be passed by default with : operator) |

*Client binary trace:* fires [MailResult](../events/M.md#ev-mailresult).

*Used by shipped addons:* 1 call site in 1 addon: [Mail](../addons/Mail.md) (1).

<a id="m-takeattachment"></a>
### TakeAttachment

`MailSystemLib:TakeAttachment()`

*Docs flags:* Incomplete

// Currently has no implementation

*Client binary trace:* sends `ClientMailTakeAttachment` (0x126); fires [MailResult](../events/M.md#ev-mailresult).

*Used by shipped addons:* 1 call site in 1 addon: [Mail](../addons/Mail.md) (1).

<a id="m-markasread"></a>
### MarkAsRead

`MailSystemLib:MarkAsRead(pEmail)`

*Docs flags:* Incomplete

Runs pEmail's MarkAsRead.

| Parameter | Type | Description |
|---|---|---|
| `pEmail` | CClientEmail | (May be passed by default with : operator) |

*Client binary trace:* sends `ClientMailOpen` (0x122); fires [MailResult](../events/M.md#ev-mailresult), [MailRead](../events/M.md#ev-mailread).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-deletemessage"></a>
### DeleteMessage

`MailSystemLib:DeleteMessage(pEmail)`

*Docs flags:* Incomplete

Runs pEmail's DeleteMessage.

| Parameter | Type | Description |
|---|---|---|
| `pEmail` | CClientEmail | (May be passed by default with : operator) |

*Client binary trace:* fires [MailResult](../events/M.md#ev-mailresult).

*Used by shipped addons:* 1 call site in 1 addon: [Mail](../addons/Mail.md) (1).

<a id="m-getidstr"></a>
### GetIdStr

`MailSystemLib:GetIdStr()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 1 addon: [Mail](../addons/Mail.md) (6).

<a id="m-returntosender"></a>
### ReturnToSender

`MailSystemLib:ReturnToSender()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientMailReturn` (0x124); fires [MailResult](../events/M.md#ev-mailresult).

*Used by shipped addons:* 2 call sites in 1 addon: [Mail](../addons/Mail.md) (2).

<a id="m-takemoney"></a>
### TakeMoney

`MailSystemLib:TakeMoney()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientMailTakeCash` (0x127); fires [MailResult](../events/M.md#ev-mailresult).

*Used by shipped addons:* 1 call site in 1 addon: [Mail](../addons/Mail.md) (1).

<a id="m-paycod"></a>
### PayCoD

`MailSystemLib:PayCoD()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientMailPayCod` (0x123); fires [MailResult](../events/M.md#ev-mailresult).

*Used by shipped addons:* 1 call site in 1 addon: [Mail](../addons/Mail.md) (1).

<a id="m-getsendertype"></a>
### GetSenderType

`MailSystemLib:GetSenderType()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [Mail](../addons/Mail.md) (4).

<a id="m-prepareinfractionreport"></a>
### PrepareInfractionReport

`MailSystemLib:PrepareInfractionReport()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientPlayerInfoRequest` (0x597).

*Used by shipped addons:* not called by any shipped addon.

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for MailSystemLib or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`is`](#fn-is)

## Constants

`MailDeliverySpeed_Hour`, `EmailType_Character`, `EmailType_Creature`, `EmailType_GMMail`, `EmailType_CommodityAuction`, `EmailType_ItemAuction`, `MailDeliverySpeed_Instant`, `MailDeliverySpeed_Day`
