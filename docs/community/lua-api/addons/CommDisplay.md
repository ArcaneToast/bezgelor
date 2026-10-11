# CommDisplay

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Communicator call window: an NPC portrait with dialogue text and rewards for quest and path communicator messages.

*Files:* `CommDisplay.lua`, `CommDisplay.xml`, `toc.xml` · 516 lines of Lua

## Server-driven state it needs

- CommDisplayQuestText(idState, idQuest, bIsCommCall, tLayout), CommDisplayRegularText(idMsg, idCreature, strText, tLayout), Communicator_ShowQueuedMsg(tMessage)
- CommunicatorLib.GetPathMissionDelivered(idMsg) and PlaySpamVO(idMsg)

## Notable logic

- Messages are queued with CommunicatorLib.QueueMessage; the layout (portrait placement, background, overlay) comes from data, not Lua

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [CloseCommDisplay](../events/C.md#ev-closecommdisplay) | addon (Lua generic event) |  |
| [CommDisplayQuestText](../events/C.md#ev-commdisplayquesttext) | addon (Lua generic event) |  |
| [CommDisplayRegularText](../events/C.md#ev-commdisplayregulartext) | addon (Lua generic event) |  |
| [Communicator_ShowQueuedMsg](../events/C.md#ev-communicator-showqueuedmsg) | client-internal |  |
| [HideCommDisplay](../events/H.md#ev-hidecommdisplay) | addon (Lua generic event) |  |
| [StopTalkingCommDisplay](../events/S.md#ev-stoptalkingcommdisplay) | addon (Lua generic event) |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[CommDisplay_Closed](../events/C.md#ev-commdisplay-closed), [GenericEvent_ContextMenuItem](../events/G.md#ev-genericevent-contextmenuitem), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 8 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 7 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 7 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 1 |  |
| [CashWindow](../libraries/CashWindow.md) | [GetCurrency](../libraries/CashWindow.md#m-getcurrency) | 2 |  |
| [CashWindow](../libraries/CashWindow.md) | [SetMoneySystem](../libraries/CashWindow.md#m-setmoneysystem) | 2 |  |
| [CommDialog](../libraries/CommDialog.md) | [HasVO](../libraries/CommDialog.md#m-hasvo) | 1 |  |
| [CommDialog](../libraries/CommDialog.md) | [PlayVO](../libraries/CommDialog.md#m-playvo) | 1 |  |
| [CommunicatorLib](../libraries/CommunicatorLib.md) | [GetPathMissionDelivered](../libraries/CommunicatorLib.md#fn-getpathmissiondelivered) | 1 |  |
| [CommunicatorLib](../libraries/CommunicatorLib.md) | [PlaySpamVO](../libraries/CommunicatorLib.md#fn-playspamvo) | 1 |  |
| [CommunicatorLib](../libraries/CommunicatorLib.md) | [QueueMessage](../libraries/CommunicatorLib.md#fn-queuemessage) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [PlayTalkSequence](../libraries/CostumeWindow.md#m-playtalksequence) | 4 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostumeToCreatureId](../libraries/CostumeWindow.md#m-setcostumetocreatureid) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [StopTalkSequence](../libraries/CostumeWindow.md#m-stoptalksequence) | 4 |  |
| [DialogSys](../libraries/DialogSys.md) | [GetCommCreatureId](../libraries/DialogSys.md#fn-getcommcreatureid) | 1 |  |
| [DialogSys](../libraries/DialogSys.md) | [GetNPCText](../libraries/DialogSys.md#fn-getnpctext) | 1 |  |
| [DialogSys](../libraries/DialogSys.md) | [GetViewableQuest](../libraries/DialogSys.md#fn-getviewablequest) | 1 |  |
| [Global](../libraries/Global.md) | [Creature_GetName](../libraries/Global.md#fn-creature-getname) | 2 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 4 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 4 |  |
| [Item](../libraries/Item.md) | [CanEquip](../libraries/Item.md#fn-canequip) | 1 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 2 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 1 |  |
| [Item](../libraries/Item.md) | [IsEquippable](../libraries/Item.md#fn-isequippable) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [GetContentSize](../libraries/MLWindow.md#m-getcontentsize) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 3 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 2 |  |
| [Money](../libraries/Money.md) | [GetMoneyString](../libraries/Money.md#m-getmoneystring) | 3 |  |
| [Quest](../libraries/Quest.md) | [CalcRewardXP](../libraries/Quest.md#m-calcrewardxp) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 2 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 3 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 2 |  |
| [Window](../libraries/Window.md) | [DetachAnim](../libraries/Window.md#m-detachanim) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 62 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 7 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 2 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 2 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [PauseAnim](../libraries/Window.md#m-pauseanim) | 1 |  |
| [Window](../libraries/Window.md) | [PlayAnim](../libraries/Window.md#m-playanim) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 7 |  |
| [Window](../libraries/Window.md) | [SetAnimElapsedTime](../libraries/Window.md#m-setanimelapsedtime) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 17 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 6 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 5 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 3 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 24 |  |
| [Window](../libraries/Window.md) | [UnpauseAnim](../libraries/Window.md#m-unpauseanim) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [StartTooltip](../libraries/XmlDoc.md#m-starttooltip) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 2 |  |

## Window events used in its forms

`MouseButtonUp` (4), `ButtonSignal` (1)
