# ChatLog

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

The chat window system: tabs, channel subscriptions, slash-command dispatch, whispers, item/quest/article links, and loot/crafting/progress channel text.

*Files:* `ChatLog.lua`, `ChatLog.xml`, `toc.xml` · 2942 lines of Lua

## Server-driven state it needs

- ChatMessage(channel, tMessage) with fields strSender, strRealmName, bGM, bSelf, bCrossFaction, bAutoResponse, nPresenceState, nReportId, unitSource, bShowChatBubble, and arMessageSegments (strText, bAlien, bProfanity, bRolePlay, uItem, uQuest, uArchiveArticle, tNavPoint)
- ChatJoin, ChatLeave(channel, bKicked, bBanned), ChatList, ChatResult, ChatJoinResult, ChatAction, ChatFlag, ChatTellFailed, ChatAccountTellFailed
- ChannelUpdate_Loot/Crafting/Progress(eType, tEventArgs), ItemSentToCrate, HarvestItemsSentToOwner, PlayedTime(...)
- ChatSystemLib.GetChannels, GetCommands and GetEmotes

## Notable logic

- Input is parsed with ChatSystemLib.SplitInput; a valid command channel calls ChatSystemLib.Command(text), and other text goes to channel:Send
- The client refuses to send on a channel that no chat window is viewing and prints a local error, so the server never sees that message
- Whisper targets are parsed client-side: a character name is taken as two words (first and last), an account whisper as one word
- Many system messages are local: ChatSystemLib.PostOnChannel writes to the Command, System, Loot or Debug channels without a server round trip

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountCurrencyChanged](../events/A.md#ev-accountcurrencychanged) | unknown |  |
| [AccountSupportTicketResult](../events/A.md#ev-accountsupportticketresult) | traced (direct) | ServerSupportTicketResult |
| [ChannelUpdate_Crafting](../events/C.md#ev-channelupdate-crafting) | traced (indirect) | ServerItemAdd, ServerItemStackCountUpdate |
| [ChannelUpdate_Loot](../events/C.md#ev-channelupdate-loot) | traced (indirect) | ServerChannelUpdateLoot, ServerItemAdd, ServerItemStackCountUpdate |
| [ChannelUpdate_Progress](../events/C.md#ev-channelupdate-progress) | traced (indirect) | Msg_0x1A4, ServerRewardTrackUpdate |
| [ChatAccountTellFailed](../events/C.md#ev-chataccounttellfailed) | client-internal |  |
| [ChatAction](../events/C.md#ev-chataction) | traced (direct) | ServerChatAction |
| [ChatFlag](../events/C.md#ev-chatflag) | traced (direct) | ServerChatFlag |
| [ChatJoin](../events/C.md#ev-chatjoin) | traced (direct) | ServerChatJoin |
| [ChatJoinResult](../events/C.md#ev-chatjoinresult) | traced (direct) | ServerChatJoinResult |
| [ChatLeave](../events/C.md#ev-chatleave) | traced (direct) | ServerChatLeave |
| [ChatList](../events/C.md#ev-chatlist) | traced (direct) | ServerChatList |
| [ChatMessage](../events/C.md#ev-chatmessage) | traced (indirect) | ServerChat |
| [ChatReply](../events/C.md#ev-chatreply) | client-internal |  |
| [ChatResult](../events/C.md#ev-chatresult) | traced (direct) | ServerChatResult |
| [ChatTellFailed](../events/C.md#ev-chattellfailed) | traced (direct) | ServerChatWhisperFail |
| [ChatZone](../events/C.md#ev-chatzone) | unknown |  |
| [CombatLogDatacube](../events/C.md#ev-combatlogdatacube) | traced (indirect) | ServerCombatLog |
| [CombatLogModifying](../events/C.md#ev-combatlogmodifying) | traced (indirect) | ServerCombatLog |
| [Event_EngageAccountWhisper](../events/E.md#ev-event-engageaccountwhisper) | addon (Lua generic event) |  |
| [Event_EngageWhisper](../events/E.md#ev-event-engagewhisper) | unknown |  |
| [GenericEvent_ArchiveArticleLink](../events/G.md#ev-genericevent-archivearticlelink) | addon (Lua generic event) |  |
| [GenericEvent_ChatLogWhisper](../events/G.md#ev-genericevent-chatlogwhisper) | addon (Lua generic event) |  |
| [GenericEvent_LinkItemToChat](../events/G.md#ev-genericevent-linkitemtochat) | addon (Lua generic event) |  |
| [GenericEvent_LootChannelMessage](../events/G.md#ev-genericevent-lootchannelmessage) | addon (Lua generic event) |  |
| [GenericEvent_QuestLink](../events/G.md#ev-genericevent-questlink) | addon (Lua generic event) |  |
| [GenericEvent_SystemChannelMessage](../events/G.md#ev-genericevent-systemchannelmessage) | addon (Lua generic event) |  |
| [HarvestItemsSentToOwner](../events/H.md#ev-harvestitemssenttoowner) | inferred from naming | ServerHousingHarvestItemsSentToOwner |
| [ItemSentToCrate](../events/I.md#ev-itemsenttocrate) | traced (indirect) | ServerItemDelete, ServerItemStackCountUpdate, ServerItemAdd |
| [LuaChatLogMessage](../events/L.md#ev-luachatlogmessage) | unknown |  |
| [NextFrame](../events/N.md#ev-nextframe) | client-internal |  |
| [PlayedTime](../events/P.md#ev-playedtime) | client-internal |  |
| [SuggestedMenuResult](../events/S.md#ev-suggestedmenuresult) | addon (Lua generic event) |  |
| [TradeSkillSigilResult](../events/T.md#ev-tradeskillsigilresult) | traced (direct) | ServerTradeskillSigilResult |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |
| [WindowManagementUpdate](../events/W.md#ev-windowmanagementupdate) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_LootChannelMessage](../events/G.md#ev-genericevent-lootchannelmessage), [GenericEvent_NewContextMenuPlayer](../events/G.md#ev-genericevent-newcontextmenuplayer), [GenericEvent_ShowGalacticArchive](../events/G.md#ev-genericevent-showgalacticarchive), [GenericEvent_ShowQuestLog](../events/G.md#ev-genericevent-showquestlog), [HudAlert_ToggleLoreWindow](../events/H.md#ev-hudalert-togglelorewindow), [ShowQuestLog](../events/S.md#ev-showquestlog), [UpdateRecent](../events/U.md#ev-updaterecent), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister), [WindowManagementRegisterd](../events/W.md#ev-windowmanagementregisterd)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 2 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumCurrency](../libraries/AccountItemLib.md#fn-getpremiumcurrency) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [GetConsoleVariable](../libraries/Apollo.md#fn-getconsolevariable) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 164 |  |
| [Apollo](../libraries/Apollo.md) | [IsShiftKeyDown](../libraries/Apollo.md#fn-isshiftkeydown) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 15 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 36 |  |
| [Apollo](../libraries/Apollo.md) | [SetConsoleVariable](../libraries/Apollo.md#fn-setconsolevariable) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StringToLower](../libraries/Apollo.md#fn-stringtolower) | 18 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 53 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 4 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 11 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 36 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 9 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [Command](../libraries/ChatSystemLib.md#fn-command) | 1 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [GetChannels](../libraries/ChatSystemLib.md#fn-getchannels) | 7 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [GetCommands](../libraries/ChatSystemLib.md#fn-getcommands) | 1 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [GetEmotes](../libraries/ChatSystemLib.md#fn-getemotes) | 2 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [JoinChannel](../libraries/ChatSystemLib.md#fn-joinchannel) | 1 | ClientChatJoin |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PostOnChannel](../libraries/ChatSystemLib.md#fn-postonchannel) | 30 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [SplitInput](../libraries/ChatSystemLib.md#fn-splitinput) | 5 |  |
| [EditBox](../libraries/EditBox.md) | [AddHistoryString](../libraries/EditBox.md#m-addhistorystring) | 1 |  |
| [EditBox](../libraries/EditBox.md) | [AddLink](../libraries/EditBox.md#m-addlink) | 1 |  |
| [EditBox](../libraries/EditBox.md) | [GetAllLinks](../libraries/EditBox.md#m-getalllinks) | 1 |  |
| [EditBox](../libraries/EditBox.md) | [GetHistoryStrings](../libraries/EditBox.md#m-gethistorystrings) | 1 |  |
| [EditBox](../libraries/EditBox.md) | [GetSel](../libraries/EditBox.md#m-getsel) | 1 |  |
| [EditBox](../libraries/EditBox.md) | [SetPrompt](../libraries/EditBox.md#m-setprompt) | 14 |  |
| [EditBox](../libraries/EditBox.md) | [SetPromptColor](../libraries/EditBox.md#m-setpromptcolor) | 11 |  |
| [EditBox](../libraries/EditBox.md) | [SetSel](../libraries/EditBox.md#m-setsel) | 13 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetAccountList](../libraries/FriendshipLib.md#fn-getaccountlist) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetGameMode](../libraries/GameLib.md#fn-getgamemode) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetGameTime](../libraries/GameLib.md#fn-getgametime) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetLocalTime](../libraries/GameLib.md#fn-getlocaltime) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetServerTime](../libraries/GameLib.md#fn-getservertime) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [IsTextValid](../libraries/GameLib.md#fn-istextvalid) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SetNavPoint](../libraries/GameLib.md#fn-setnavpoint) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [ShowNavPointHintArrow](../libraries/GameLib.md#fn-shownavpointhintarrow) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 14 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 65 |  |
| [GroupLib](../libraries/GroupLib.md) | [InGroup](../libraries/GroupLib.md#fn-ingroup) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [InInstance](../libraries/GroupLib.md#fn-ininstance) | 1 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetDoc](../libraries/MLWindow.md#m-setdoc) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [Money](../libraries/Money.md) | [GetMoneyString](../libraries/Money.md#m-getmoneystring) | 5 |  |
| [Money](../libraries/Money.md) | [SetAccountCurrencyType](../libraries/Money.md#m-setaccountcurrencytype) | 1 |  |
| [Money](../libraries/Money.md) | [new](../libraries/Money.md#fn-new) | 1 |  |
| [Quest](../libraries/Quest.md) | [is](../libraries/Quest.md#fn-is) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 3 |  |
| [TabWindow](../libraries/TabWindow.md) | [AttachTab](../libraries/TabWindow.md#m-attachtab) | 5 |  |
| [TabWindow](../libraries/TabWindow.md) | [Detach](../libraries/TabWindow.md#m-detach) | 2 |  |
| [TabWindow](../libraries/TabWindow.md) | [IsAttachedToTab](../libraries/TabWindow.md#m-isattachedtotab) | 2 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 2 |  |
| [Unit](../libraries/Unit.md) | [AddTextBubble](../libraries/Unit.md#m-addtextbubble) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 7 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 11 |  |
| [Window](../libraries/Window.md) | [ContainsMouse](../libraries/Window.md#m-containsmouse) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 5 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 9 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 188 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 55 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 1 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 1 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 22 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 60 |  |
| [Window](../libraries/Window.md) | [GetRadioSel](../libraries/Window.md#m-getradiosel) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 19 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 3 |  |
| [Window](../libraries/Window.md) | [GetVScrollRange](../libraries/Window.md#m-getvscrollrange) | 3 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 2 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 4 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 9 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 3 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 4 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 2 |  |
| [Window](../libraries/Window.md) | [SendChildToBottom](../libraries/Window.md#m-sendchildtobottom) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 3 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 9 |  |
| [Window](../libraries/Window.md) | [SetBGOpacity](../libraries/Window.md#m-setbgopacity) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 32 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 13 |  |
| [Window](../libraries/Window.md) | [SetNCOpacity](../libraries/Window.md#m-setncopacity) | 2 |  |
| [Window](../libraries/Window.md) | [SetOpacity](../libraries/Window.md#m-setopacity) | 5 |  |
| [Window](../libraries/Window.md) | [SetRadioSel](../libraries/Window.md#m-setradiosel) | 1 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 1 |  |
| [Window](../libraries/Window.md) | [SetStyle](../libraries/Window.md#m-setstyle) | 6 |  |
| [Window](../libraries/Window.md) | [SetStyleEx](../libraries/Window.md#m-setstyleex) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 31 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 11 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 36 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [AppendImage](../libraries/XmlDoc.md#m-appendimage) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [AppendText](../libraries/XmlDoc.md#m-appendtext) | 9 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 2 |  |

## Window events used in its forms

`ButtonCheck` (28), `ButtonSignal` (16), `ButtonUncheck` (15), `WindowClosed` (5), `EditBoxChanged` (3), `EditBoxReturn` (2), `WindowKeyDown` (1), `WindowGainedFocus` (1), `MLNodeClick` (1), `WindowMove` (1), `MouseEnter` (1), `EditBoxChanging` (1), `SliderBarChanged` (1)
