# PreGame/AccountServices

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Character-select account services: paid rename, realm transfer (free and paid), PTR character copy, CREDD redemption, trusted-IP management and claiming escrowed account items.

*Files:* `AccountServices.lua`, `AccountServices.xml`, `toc.xml` · 957 lines of Lua

## Server-driven state it needs

- CharacterRename(eResult, strName), RealmTransferResult(eResult), TransferDestinationRealmList(tRealmList), PTRCharacterCopyQueued, CREDDRedeemResult(eResult)
- TrustedIPListReady (AccountItemLib.GetTrustedIPList and RevokeTrustedIP); AccountItemLib.GetPendingAccountItemGroups and ClaimPendingItemGroup
- CharacterList and QueueStatus hide the UI while queued

## Notable logic

- Requests go through CharacterScreenLib.RenameCharacter, RealmTransfer, GetRealmTransferDestinations and InitiatePTRCharacterCopy; names are pre-validated client-side with IsCharacterNameValid and IsCharacterNamePartValid

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountItemUpdate](../events/A.md#ev-accountitemupdate) | traced (direct) | ServerAccountItemInProgressUpdate, ServerAccountItems, ServerAccountItemAdd |
| [CREDDRedeemResult](../events/C.md#ev-creddredeemresult) | traced (direct) | ServerCreddRedeemResult |
| [CharacterList](../events/C.md#ev-characterlist) | inferred from naming | ServerCharacterList, ServerGenericUnlockCharacterList |
| [CharacterRename](../events/C.md#ev-characterrename) | inferred from naming | ServerCharacterRenameResult |
| [CloseAllOpenAccountWindows](../events/C.md#ev-closeallopenaccountwindows) | addon (Lua generic event) |  |
| [OpenCharacterCreateBtn](../events/O.md#ev-opencharactercreatebtn) | addon (Lua generic event) |  |
| [PTRCharacterCopyQueued](../events/P.md#ev-ptrcharactercopyqueued) | inferred from naming | ServerPtrCharacterCopyQueued |
| [Pregame_CharacterSelected](../events/P.md#ev-pregame-characterselected) | addon (Lua generic event) |  |
| [Pregame_CreationToSelection](../events/P.md#ev-pregame-creationtoselection) | addon (Lua generic event) |  |
| [QueueStatus](../events/Q.md#ev-queuestatus) | inferred from naming | ServerMatchingQueueStatus, ServerQueueStatus |
| [RealmTransferResult](../events/R.md#ev-realmtransferresult) | inferred from naming | ServerRealmTransferResult |
| [SubscriptionExpired](../events/S.md#ev-subscriptionexpired) | client-internal |  |
| [TransferDestinationRealmList](../events/T.md#ev-transferdestinationrealmlist) | inferred from naming | ServerRealmList, ServerTransferDestinationRealmList |
| [TrustedIPListReady](../events/T.md#ev-trustediplistready) | client-internal |  |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [ClaimPendingItemGroup](../libraries/AccountItemLib.md#fn-claimpendingitemgroup) | 3 | ClientPendingAccountItemClaim |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 3 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPendingAccountItemGroups](../libraries/AccountItemLib.md#fn-getpendingaccountitemgroups) | 2 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetTrustedIPList](../libraries/AccountItemLib.md#fn-gettrustediplist) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [RedeemCREDD](../libraries/AccountItemLib.md#fn-redeemcredd) | 1 | ClientCreddRedeem |
| [AccountItemLib](../libraries/AccountItemLib.md) | [RequestTrustedIPList](../libraries/AccountItemLib.md#fn-requesttrustediplist) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [RevokeTrustedIP](../libraries/AccountItemLib.md#fn-revoketrustedip) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 43 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 10 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 14 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StringToLower](../libraries/Apollo.md#fn-stringtolower) | 4 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 11 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 5 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 6 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 4 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [GetRealmInfo](../libraries/CharacterScreenLib.md#fn-getrealminfo) | 3 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [GetRealmTransferDestinations](../libraries/CharacterScreenLib.md#fn-getrealmtransferdestinations) | 2 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [InitiatePTRCharacterCopy](../libraries/CharacterScreenLib.md#fn-initiateptrcharactercopy) | 1 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [IsCharacterNamePartValid](../libraries/CharacterScreenLib.md#fn-ischaracternamepartvalid) | 2 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [IsCharacterNameValid](../libraries/CharacterScreenLib.md#fn-ischaracternamevalid) | 1 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [RealmTransfer](../libraries/CharacterScreenLib.md#fn-realmtransfer) | 3 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [RenameCharacter](../libraries/CharacterScreenLib.md#fn-renamecharacter) | 2 |  |
| [EditBox](../libraries/EditBox.md) | [SetMaxTextLength](../libraries/EditBox.md#m-setmaxtextlength) | 1 |  |
| [EditBox](../libraries/EditBox.md) | [SetPrompt](../libraries/EditBox.md#m-setprompt) | 3 |  |
| [GridWindow](../libraries/GridWindow.md) | [AddRow](../libraries/GridWindow.md#m-addrow) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [DeleteRow](../libraries/GridWindow.md#m-deleterow) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCellData](../libraries/GridWindow.md#m-getcelldata) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCellLuaData](../libraries/GridWindow.md#m-getcellluadata) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCellText](../libraries/GridWindow.md#m-getcelltext) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCurrentRow](../libraries/GridWindow.md#m-getcurrentrow) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellDoc](../libraries/GridWindow.md#m-setcelldoc) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellLuaData](../libraries/GridWindow.md#m-setcellluadata) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellSortText](../libraries/GridWindow.md#m-setcellsorttext) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetColumnText](../libraries/GridWindow.md#m-setcolumntext) | 4 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCurrentRow](../libraries/GridWindow.md#m-setcurrentrow) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetSortColumn](../libraries/GridWindow.md#m-setsortcolumn) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [GetRandomName](../libraries/PreGameLib.md#fn-getrandomname) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [String_GetWeaselString](../libraries/PreGameLib.md#fn-string-getweaselstring) | 13 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 2 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 15 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 16 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 20 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 114 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 22 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 5 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 6 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 23 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 4 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 14 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 25 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 8 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 16 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (24), `ButtonCheck` (4), `EditBoxChanged` (3), `WindowKeyEscape` (2), `WindowKeyReturn` (2), `GridSelChange` (2), `ButtonUncheck` (1)
