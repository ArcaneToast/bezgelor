# Mail

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Inbox list, read-message windows and the compose window. Handles taking attachments and money, paying or refusing COD, returning, deleting and replying.

*Files:* `Mail.lua`, `MailForms.xml`, `toc.xml` · 1847 lines of Lua

## Server-driven state it needs

- MailSystemLib.GetInbox() must return messages; each message is keyed by msg:GetIdStr(). The server must have sent the mail list (ServerMailAvailable). The client then fires AvailableMail(arMail, bIsNewMail) (inferred: trace shows only ItemDeprecationAlert, depth 3, for ServerMailAvailable).
- msg:GetMessageInfo() fields used: strSenderName, eSenderType (MailSystemLib.EmailType_GMMail / EmailType_Creature / EmailType_Character), strSubject, strBody, bIsRead, bIsGift, bNoExpiry, fExpirationTime (days, float; < 0 means expired), monGift, monCod, bIsReturnable, and arAttachments[] {itemAttached, nStackCount, nServerIndex, itemModData}
- MailSystemLib.AtMailbox() must be true (a mailbox interaction is active) before the UI allows taking attachments or money, paying COD, or attaching items and money to new mail
- ServerMailUnavailable -> UnavailableMail(arMailIds) removes rows; ServerMailResult and ServerMailTakeAttachment -> MailResult(eResult) plus RefreshMail(strMailId) (traced)
- MailBoxActivate is fired by the client itself when it interacts with an NPC of interaction type 0x44 Mail. MailBoxDeactivate fires when the server sends ServerInteractionChange (traced).

## Notable logic

- MailBoxActivate opens the window and calls PopulateList(). ToggleMailWindow (keybind) also opens it from anywhere, read-only in practice because AtMailbox() is false.
- The list sorts GM mail first, then by GetExpirationTime(). Rows refresh on a timer in batches limited to 100 ms each. Opened messages are sent to MarkMultipleMessagesAsRead in batches.
- The unread count (bIsRead == false) drives the InterfaceMenuList alert. It is recalculated on SubZoneChanged, AvailableMail and UnavailableMail even when the window is closed.
- Bulk actions: Take is enabled only at a mailbox with gift money or attachments. Delete is enabled only when the mail has no gift, no attachments and no COD. Both bulk actions show a confirm dialog first.
- Compose: Send requires non-empty To, Realm, Subject AND Body, IsTextValid(MailSubject/MailBody, Strict), no Chat privilege restriction, and money >= GetSendCost(speed, attachments). Attachments additionally require AtMailbox().
- Attachments are limited to 10 (knMaxAttachments / GetAttachmentMaxCount()). Items must be IsAlwaysTradeable() or IsAccountTradeable(); otherwise the UI shows Mail_CannotTransferItem locally. Attached inventory slots are locked with LockInventorySlot and unlocked when the window closes.
- COD is only possible with attachments at a mailbox. Delivery speed defaults to MailDeliverySpeed_Hour (Instant/Hour/Day selectable only with attachments). VIP accounts are capped by GameLib.GetMoneyTradeLimit().
- Reading a mail: Delete needs 0 attachments and no gift. Reply only works for EmailType_Character. Return/ReportSpam need bIsReturnable. Accepting COD needs enough cash and AtMailbox(); refusing COD calls ReturnToSender.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountPrivilegeRestrictionUpdate](../events/A.md#ev-accountprivilegerestrictionupdate) | traced (direct) | ServerAccountPrivilegeRestrictionUpdate |
| [AvailableMail](../events/A.md#ev-availablemail) | inferred from naming | ServerMailAvailable |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [MailAddAttachment](../events/M.md#ev-mailaddattachment) | client-internal |  |
| [MailBoxActivate](../events/M.md#ev-mailboxactivate) | client (NPC interaction) | NPC interaction: Mail open |
| [MailBoxDeactivate](../events/M.md#ev-mailboxdeactivate) | client (NPC interaction) | NPC interaction: Mail close |
| [MailRead](../events/M.md#ev-mailread) | client-internal |  |
| [MailResult](../events/M.md#ev-mailresult) | traced (direct) | ServerMailResult, ServerMailTakeAttachment |
| [MoneyTradeLimitChanged](../events/M.md#ev-moneytradelimitchanged) | unknown |  |
| [PlayerCurrencyChanged](../events/P.md#ev-playercurrencychanged) | unknown |  |
| [PlayerLevelChange](../events/P.md#ev-playerlevelchange) | traced (direct) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [PremiumTierChanged](../events/P.md#ev-premiumtierchanged) | client-internal |  |
| [RefreshMail](../events/R.md#ev-refreshmail) | traced (indirect) | ServerMailResult, ServerMailTakeAttachment |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [SubZoneChanged](../events/S.md#ev-subzonechanged) | client-internal |  |
| [SuggestedMenuResult](../events/S.md#ev-suggestedmenuresult) | addon (Lua generic event) |  |
| [ToggleMailWindow](../events/T.md#ev-togglemailwindow) | client-internal |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [UnavailableMail](../events/U.md#ev-unavailablemail) | traced (direct) | ServerMailUnavailable |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_ReportPlayerMail](../events/G.md#ev-genericevent-reportplayermail), [InterfaceMenuList_AlertAddOn](../events/I.md#ev-interfacemenulist-alertaddon), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [MailWindowHasBeenClosed](../events/M.md#ev-mailwindowhasbeenclosed), [MailWindowHasBeenToggled](../events/M.md#ev-mailwindowhasbeentoggled), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPlayerRewardProperty](../libraries/AccountItemLib.md#fn-getplayerrewardproperty) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumSystem](../libraries/AccountItemLib.md#fn-getpremiumsystem) | 2 |  |
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetDisplaySize](../libraries/Apollo.md#fn-getdisplaysize) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 22 |  |
| [Apollo](../libraries/Apollo.md) | [LinkAddon](../libraries/Apollo.md#fn-linkaddon) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 20 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterSlashCommand](../libraries/Apollo.md#fn-registerslashcommand) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [UnlinkAddon](../libraries/Apollo.md#fn-unlinkaddon) | 2 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 10 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 14 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 5 |  |
| [CashWindow](../libraries/CashWindow.md) | [SetAmountLimit](../libraries/CashWindow.md#m-setamountlimit) | 1 |  |
| [CashWindow](../libraries/CashWindow.md) | [SetMoneySystem](../libraries/CashWindow.md#m-setmoneysystem) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 5 |  |
| [EditBox](../libraries/EditBox.md) | [SetSel](../libraries/EditBox.md#m-setsel) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetMoneyTradeLimit](../libraries/GameLib.md#fn-getmoneytradelimit) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetRealmName](../libraries/GameLib.md#fn-getrealmname) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetTickCount](../libraries/GameLib.md#fn-gettickcount) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [IsPrivilegeRestricted](../libraries/GameLib.md#fn-isprivilegerestricted) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [IsTextValid](../libraries/GameLib.md#fn-istextvalid) | 2 |  |
| [Global](../libraries/Global.md) | [Event_CancelMail](../libraries/Global.md#fn-event-cancelmail) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 10 |  |
| [Global](../libraries/Global.md) | [Event_ShowTutorial](../libraries/Global.md#fn-event-showtutorial) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 8 |  |
| [Item](../libraries/Item.md) | [GetItemFromInventoryLoc](../libraries/Item.md#fn-getitemfrominventoryloc) | 3 |  |
| [Item](../libraries/Item.md) | [GetStackCount](../libraries/Item.md#fn-getstackcount) | 1 |  |
| [Item](../libraries/Item.md) | [IsAlwaysTradeable](../libraries/Item.md#m-isalwaystradeable) | 5 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [AtMailbox](../libraries/MailSystemLib.md#fn-atmailbox) | 5 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [DeleteMessage](../libraries/MailSystemLib.md#m-deletemessage) | 1 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [DeleteMultipleMessages](../libraries/MailSystemLib.md#fn-deletemultiplemessages) | 1 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [GetAttachmentMaxCount](../libraries/MailSystemLib.md#fn-getattachmentmaxcount) | 1 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [GetIdStr](../libraries/MailSystemLib.md#m-getidstr) | 6 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [GetInbox](../libraries/MailSystemLib.md#fn-getinbox) | 2 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [GetItemFromInventoryId](../libraries/MailSystemLib.md#fn-getitemfrominventoryid) | 1 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [GetMessageCharacterLimit](../libraries/MailSystemLib.md#fn-getmessagecharacterlimit) | 2 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [GetMessageInfo](../libraries/MailSystemLib.md#m-getmessageinfo) | 10 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [GetNameCharacterLimit](../libraries/MailSystemLib.md#fn-getnamecharacterlimit) | 2 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [GetRealmCharacterLimit](../libraries/MailSystemLib.md#fn-getrealmcharacterlimit) | 2 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [GetSendCost](../libraries/MailSystemLib.md#fn-getsendcost) | 4 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [GetSenderType](../libraries/MailSystemLib.md#m-getsendertype) | 4 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [GetSubjectCharacterLimit](../libraries/MailSystemLib.md#fn-getsubjectcharacterlimit) | 2 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [MarkMultipleMessagesAsRead](../libraries/MailSystemLib.md#fn-markmultiplemessagesasread) | 3 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [PayCoD](../libraries/MailSystemLib.md#m-paycod) | 1 | ClientMailPayCod |
| [MailSystemLib](../libraries/MailSystemLib.md) | [ReturnToSender](../libraries/MailSystemLib.md#m-returntosender) | 2 | ClientMailReturn |
| [MailSystemLib](../libraries/MailSystemLib.md) | [TakeAllAttachments](../libraries/MailSystemLib.md#m-takeallattachments) | 1 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [TakeAllAttachmentsFromMultipleMessages](../libraries/MailSystemLib.md#fn-takeallattachmentsfrommultiplemessages) | 1 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [TakeAttachment](../libraries/MailSystemLib.md#m-takeattachment) | 1 | ClientMailTakeAttachment |
| [MailSystemLib](../libraries/MailSystemLib.md) | [TakeMoney](../libraries/MailSystemLib.md#m-takemoney) | 1 | ClientMailTakeCash |
| [Money](../libraries/Money.md) | [GetMoneyType](../libraries/Money.md#m-getmoneytype) | 2 |  |
| [Money](../libraries/Money.md) | [IsZero](../libraries/Money.md#m-iszero) | 3 |  |
| [P2PTrading](../libraries/P2PTrading.md) | [GetMinimumTradeLevel](../libraries/P2PTrading.md#fn-getminimumtradelevel) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 5 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 3 |  |
| [Unit](../libraries/Unit.md) | [LockInventorySlot](../libraries/Unit.md#m-lockinventoryslot) | 1 |  |
| [Unit](../libraries/Unit.md) | [UnlockInventorySlot](../libraries/Unit.md#m-unlockinventoryslot) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 4 |  |
| [Window](../libraries/Window.md) | [ClearFocus](../libraries/Window.md#m-clearfocus) | 2 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 19 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 6 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 30 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 105 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 14 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 2 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 1 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 2 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 9 |  |
| [Window](../libraries/Window.md) | [GetRect](../libraries/Window.md#m-getrect) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 9 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 7 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 5 |  |
| [Window](../libraries/Window.md) | [IsEnabled](../libraries/Window.md#m-isenabled) | 1 |  |
| [Window](../libraries/Window.md) | [IsMouseTarget](../libraries/Window.md#m-ismousetarget) | 2 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 7 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 3 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 1 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 2 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 3 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 6 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 5 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 21 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 25 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 7 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 4 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 53 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 3 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (31), `GenerateTooltip` (21), `MouseButtonDown` (21), `ButtonCheck` (11), `ButtonUncheck` (8), `ButtonUp` (5), `EditBoxChanged` (4), `WindowClosed` (3), `MouseMove` (3), `WindowGainedFocus` (3), `CashWindowAmountChanged` (2), `AmountChanged` (2), `QueryDragDrop` (1), `DragDrop` (1), `EmailSent` (1), `WindowMove` (1), `WindowToFront` (1), `MouseExit` (1)
