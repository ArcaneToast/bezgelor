# Dialog

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

NPC conversation UI: an NPC speech bubble with quest text and rewards, and player response buttons (quest accept or complete with reward choice, more info, vendor, goodbye).

*Files:* `Dialog.lua`, `Dialog.xml`, `DialogNPCBubble.lua`, `DialogSprites.xml`, `toc.xml` · 932 lines of Lua

## Server-driven state it needs

- Dialog_ShowState(eState, queCurrent) using the DialogSys.DialogState_* enum (Inactive, TopicChoice, QuestAccept, QuestComplete, QuestIncomplete, Vending, Training, TradeskillTraining, CraftingStation), and Dialog_Close
- DialogSys.GetResponses(idQuest), GetNPC, GetNPCText, GetResponseText, GetViewableQuest, IsItemQuestGiver, GetCommCreatureId
- Quest data: GetRewardData().arRewardChoices (idReward, eType Quest.Quest2RewardType_*), IsPvPQuest, GetConLevel

## Notable logic

- Dialog_ShowState with Vending, Training, TradeskillTraining, CraftingStation or Inactive closes the dialog because another window takes over. An empty response list also closes it.
- Responses are DialogResponse objects (DialogResponse.DialogResponseType_*). Every click goes through drResponse:Select(), which data.xml describes as telling the client the player chose this response. The client then builds the server message (traced: ClientQuestAccept, depth 2; ClientQuestComplete inferred).
- Reward choice: the first click on a QuestComplete response that has a non-zero GetRewardId() only marks it picked ('Take <item>'). A second click on the same response calls Select.
- Accepting a PvP quest (IsPvPQuest) shows a PvP-flag warning confirmation first, unless the player turned the warning off.
- Esc or window close calls DialogSys.End().
- Trace: 0x357 ServerDialogStart -> Dialog_Close (depth 2). 0x358 ServerDialogEnd -> Dialog_Close and also closes the current NPC interaction window. 0x755 ServerUnitInUse -> Dialog_Close.
- The NPC bubble follows the NPC's overhead anchor on a 50 ms timer. It is skipped for communicator dialogs (GetCommCreatureId non-nil).

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [Dialog_Close](../events/D.md#ev-dialog-close) | traced (direct) | NPC interaction: QuestReward close, QuestInstant close |
| [Dialog_ShowState](../events/D.md#ev-dialog-showstate) | client-internal |  |
| [KeyBindingKeyChanged](../events/K.md#ev-keybindingkeychanged) | client-internal |  |
| [OptionsInterface_ShowPvpFlagWarningChanged](../events/O.md#ev-optionsinterface-showpvpflagwarningchanged) | addon (Lua generic event) |  |
| [RequestShowPvpFlagWarningState](../events/R.md#ev-requestshowpvpflagwarningstate) | addon (Lua generic event) |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[Dialog_ShowPvpFlagWarningChanged](../events/D.md#ev-dialog-showpvpflagwarningchanged), [GenericEvent_ContextMenuItem](../events/G.md#ev-genericevent-contextmenuitem), [Test_MouseReturnSignal](../events/T.md#ev-test-mousereturnsignal), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetDisplaySize](../libraries/Apollo.md#fn-getdisplaysize) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 13 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 11 |  |
| [Apollo](../libraries/Apollo.md) | [LoadSprites](../libraries/Apollo.md#fn-loadsprites) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 2 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 10 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 2 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 2 |  |
| [CashWindow](../libraries/CashWindow.md) | [SetMoneySystem](../libraries/CashWindow.md#m-setmoneysystem) | 2 |  |
| [CommDialog](../libraries/CommDialog.md) | [HasVO](../libraries/CommDialog.md#m-hasvo) | 1 |  |
| [CommDialog](../libraries/CommDialog.md) | [PlayVO](../libraries/CommDialog.md#m-playvo) | 1 |  |
| [DialogResponse](../libraries/DialogResponse.md) | [GetQuestId](../libraries/DialogResponse.md#m-getquestid) | 2 |  |
| [DialogResponse](../libraries/DialogResponse.md) | [GetRewardId](../libraries/DialogResponse.md#m-getrewardid) | 6 |  |
| [DialogSys](../libraries/DialogSys.md) | [End](../libraries/DialogSys.md#fn-end) | 1 |  |
| [DialogSys](../libraries/DialogSys.md) | [GetCommCreatureId](../libraries/DialogSys.md#fn-getcommcreatureid) | 2 |  |
| [DialogSys](../libraries/DialogSys.md) | [GetNPC](../libraries/DialogSys.md#fn-getnpc) | 2 |  |
| [DialogSys](../libraries/DialogSys.md) | [GetNPCText](../libraries/DialogSys.md#fn-getnpctext) | 1 |  |
| [DialogSys](../libraries/DialogSys.md) | [GetResponseText](../libraries/DialogSys.md#fn-getresponsetext) | 1 |  |
| [DialogSys](../libraries/DialogSys.md) | [GetResponses](../libraries/DialogSys.md#fn-getresponses) | 1 |  |
| [DialogSys](../libraries/DialogSys.md) | [GetViewableQuest](../libraries/DialogSys.md#fn-getviewablequest) | 5 |  |
| [DialogSys](../libraries/DialogSys.md) | [IsItemQuestGiver](../libraries/DialogSys.md#fn-isitemquestgiver) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetKeyBindingByEnum](../libraries/GameLib.md#fn-getkeybindingbyenum) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 10 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 13 |  |
| [Item](../libraries/Item.md) | [CanEquip](../libraries/Item.md#fn-canequip) | 2 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 2 |  |
| [Item](../libraries/Item.md) | [GetItemCategoryName](../libraries/Item.md#fn-getitemcategoryname) | 4 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 2 |  |
| [Item](../libraries/Item.md) | [IsEquippable](../libraries/Item.md#fn-isequippable) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 5 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 4 |  |
| [Money](../libraries/Money.md) | [GetDenomInfo](../libraries/Money.md#m-getdenominfo) | 4 |  |
| [Money](../libraries/Money.md) | [GetMoneyString](../libraries/Money.md#m-getmoneystring) | 7 |  |
| [Money](../libraries/Money.md) | [SetAccountCurrencyType](../libraries/Money.md#m-setaccountcurrencytype) | 2 |  |
| [Money](../libraries/Money.md) | [SetMoneyType](../libraries/Money.md#m-setmoneytype) | 2 |  |
| [Money](../libraries/Money.md) | [new](../libraries/Money.md#fn-new) | 6 |  |
| [Quest](../libraries/Quest.md) | [CalcRewardXP](../libraries/Quest.md#m-calcrewardxp) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetOverheadAnchor](../libraries/Unit.md#m-getoverheadanchor) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 6 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 5 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 3 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 101 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 9 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 14 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 9 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 4 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 8 |  |
| [Window](../libraries/Window.md) | [GetTextColor](../libraries/Window.md#m-gettextcolor) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 2 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 3 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 4 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 11 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 8 |  |
| [Window](../libraries/Window.md) | [SetFont](../libraries/Window.md#m-setfont) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 5 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 12 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 6 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 16 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 4 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 27 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 2 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [StartTooltip](../libraries/XmlDoc.md#m-starttooltip) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 2 |  |

## Window events used in its forms

`ButtonSignal` (6), `WindowClosed` (2), `GenerateTooltip` (2), `MouseExit` (2), `MouseButtonUp` (2), `ButtonCheck` (1), `ButtonUncheck` (1)
