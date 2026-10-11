# QuestLog

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Quest log (codex). Server-facing parts: abandon, share and accept-share, hide/ignore, track, and quest state refreshes.

*Files:* `QuestLog.lua`, `QuestLog.xml`, `toc.xml` · 1588 lines of Lua

## Server-driven state it needs

- QuestLib.GetMaxCount, GetCount, GetKnownCategories, GetAllEpisodes. Quest:GetState() using Quest.QuestState_* (Accepted, Achieved, Botched, Completed, Abandoned, Ignored, Mentioned, Unknown). Quest:CanAbandon and Quest:CanShare.
- Events: QuestStateChanged, QuestObjectiveUpdated, QuestTrackedChanged, EpisodeStateChanged, Dialog_QuestShare(queToShare, unitTarget), Group_Join, Group_Left

## Notable logic

- Abandon calls quest:Abandon() (traced: ClientQuestAbandon). Hide/unhide calls quest:ToggleIgnored() (traced: ToggleIgnored -> ClientQuestSetIgnore). Track calls quest:SetTracked(bool) (traced: ClientQuestSetTracked).
- Share calls quest:Share() (traced: ClientQuestShare). It is enabled from CanShare and re-checked on Group_Join and Group_Left.
- Receiving a share: 0x363 ServerQuestShared -> Dialog_QuestShare. A notice appears with a Quest.kQuestShareAcceptTimeoutMs timer. Accept and Reject call quest:AcceptShare() / RejectShare() (traced: ClientQuestShareResult).
- The active-quest counter turns colour near QuestLib.GetMaxCount() (within 10, then within 3).
- The control buttons appear only for Accepted, Achieved and Botched states. Hide is offered for Abandoned and Mentioned.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [Dialog_QuestShare](../events/D.md#ev-dialog-questshare) | traced (direct) | ServerQuestShared |
| [EpisodeStateChanged](../events/E.md#ev-episodestatechanged) | client-internal |  |
| [GenericEvent_ShowQuestLog](../events/G.md#ev-genericevent-showquestlog) | addon (Lua generic event) |  |
| [Group_Join](../events/G.md#ev-group-join) | traced (direct) | ServerGroupJoin |
| [Group_Left](../events/G.md#ev-group-left) | traced (direct) | ServerGroupLeave, ServerGroupJoin |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [QuestObjectiveUpdated](../events/Q.md#ev-questobjectiveupdated) | traced (indirect) | ServerQuestSpellShortcut, ServerQuestObjectiveUpdate |
| [QuestStateChanged](../events/Q.md#ev-queststatechanged) | traced (indirect) | ServerQuestSpellShortcut, ServerQuestStateChange |
| [QuestTrackedChanged](../events/Q.md#ev-questtrackedchanged) | client-internal |  |
| [ShowQuestLog](../events/S.md#ev-showquestlog) | client-internal |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_ContextMenuItem](../events/G.md#ev-genericevent-contextmenuitem), [GenericEvent_QuestLink](../events/G.md#ev-genericevent-questlink), [GenericEvent_QuestLog_TrackBtnClicked](../events/G.md#ev-genericevent-questlog-trackbtnclicked), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [ToggleCodex](../events/T.md#ev-togglecodex)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 57 |  |
| [Apollo](../libraries/Apollo.md) | [IsShiftKeyDown](../libraries/Apollo.md#fn-isshiftkeydown) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 16 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 10 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 6 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 7 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 2 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 13 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 12 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PostOnChannel](../libraries/ChatSystemLib.md#fn-postonchannel) | 1 |  |
| [CommunicatorLib](../libraries/CommunicatorLib.md) | [CallContact](../libraries/CommunicatorLib.md#fn-callcontact) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostumeToCreatureId](../libraries/CostumeWindow.md#m-setcostumetocreatureid) | 1 |  |
| [Episode](../libraries/Episode.md) | [GetAllQuests](../libraries/Episode.md#m-getallquests) | 5 |  |
| [Episode](../libraries/Episode.md) | [GetDesc](../libraries/Episode.md#m-getdesc) | 2 |  |
| [Episode](../libraries/Episode.md) | [IsRegionalStory](../libraries/Episode.md#m-isregionalstory) | 5 |  |
| [Episode](../libraries/Episode.md) | [IsWorldStory](../libraries/Episode.md#m-isworldstory) | 14 |  |
| [Episode](../libraries/Episode.md) | [IsZoneStory](../libraries/Episode.md#m-iszonestory) | 5 |  |
| [GameLib](../libraries/GameLib.md) | [GetKeyBinding](../libraries/GameLib.md#fn-getkeybinding) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 7 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 18 |  |
| [Item](../libraries/Item.md) | [CanEquip](../libraries/Item.md#fn-canequip) | 1 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 1 |  |
| [Item](../libraries/Item.md) | [IsEquippable](../libraries/Item.md#fn-isequippable) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 17 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 11 |  |
| [Money](../libraries/Money.md) | [GetDenomInfo](../libraries/Money.md#m-getdenominfo) | 2 |  |
| [Money](../libraries/Money.md) | [GetMoneyString](../libraries/Money.md#m-getmoneystring) | 3 |  |
| [Money](../libraries/Money.md) | [SetAccountCurrencyType](../libraries/Money.md#m-setaccountcurrencytype) | 1 |  |
| [Money](../libraries/Money.md) | [SetMoneyType](../libraries/Money.md#m-setmoneytype) | 1 |  |
| [Money](../libraries/Money.md) | [new](../libraries/Money.md#fn-new) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [EnableGlow](../libraries/ProgressBar.md#m-enableglow) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 3 |  |
| [Quest](../libraries/Quest.md) | [Abandon](../libraries/Quest.md#m-abandon) | 1 | ClientQuestAbandon |
| [Quest](../libraries/Quest.md) | [AcceptShare](../libraries/Quest.md#m-acceptshare) | 1 | ClientQuestShareResult |
| [Quest](../libraries/Quest.md) | [CalcRewardXP](../libraries/Quest.md#m-calcrewardxp) | 1 |  |
| [Quest](../libraries/Quest.md) | [CanAbandon](../libraries/Quest.md#m-canabandon) | 1 |  |
| [Quest](../libraries/Quest.md) | [CanShare](../libraries/Quest.md#m-canshare) | 1 |  |
| [Quest](../libraries/Quest.md) | [DisplayObjectiveProgressBar](../libraries/Quest.md#m-displayobjectiveprogressbar) | 2 |  |
| [Quest](../libraries/Quest.md) | [GetCompletedSummary](../libraries/Quest.md#m-getcompletedsummary) | 4 |  |
| [Quest](../libraries/Quest.md) | [GetCompletionObjectiveText](../libraries/Quest.md#m-getcompletionobjectivetext) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetContactInfo](../libraries/Quest.md#m-getcontactinfo) | 3 |  |
| [Quest](../libraries/Quest.md) | [GetMoreInfoText](../libraries/Quest.md#m-getmoreinfotext) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetVisibleObjectiveData](../libraries/Quest.md#m-getvisibleobjectivedata) | 2 |  |
| [Quest](../libraries/Quest.md) | [IsInLog](../libraries/Quest.md#m-isinlog) | 1 |  |
| [Quest](../libraries/Quest.md) | [IsKnown](../libraries/Quest.md#m-isknown) | 1 |  |
| [Quest](../libraries/Quest.md) | [IsOptionalForEpisode](../libraries/Quest.md#m-isoptionalforepisode) | 3 |  |
| [Quest](../libraries/Quest.md) | [IsTracked](../libraries/Quest.md#m-istracked) | 1 |  |
| [Quest](../libraries/Quest.md) | [RejectShare](../libraries/Quest.md#m-rejectshare) | 1 | ClientQuestShareResult |
| [Quest](../libraries/Quest.md) | [SetTracked](../libraries/Quest.md#m-settracked) | 2 | ClientQuestSetTracked |
| [Quest](../libraries/Quest.md) | [Share](../libraries/Quest.md#m-share) | 1 | ClientQuestShare |
| [Quest](../libraries/Quest.md) | [ToggleIgnored](../libraries/Quest.md#m-toggleignored) | 1 | ClientQuestSetIgnore |
| [QuestCategory](../libraries/QuestCategory.md) | [GetEpisodes](../libraries/QuestCategory.md#m-getepisodes) | 1 |  |
| [QuestLib](../libraries/QuestLib.md) | [GetAllEpisodes](../libraries/QuestLib.md#fn-getallepisodes) | 5 |  |
| [QuestLib](../libraries/QuestLib.md) | [GetCount](../libraries/QuestLib.md#fn-getcount) | 1 |  |
| [QuestLib](../libraries/QuestLib.md) | [GetEpisode](../libraries/QuestLib.md#fn-getepisode) | 1 |  |
| [QuestLib](../libraries/QuestLib.md) | [GetKnownCategories](../libraries/QuestLib.md#fn-getknowncategories) | 5 |  |
| [QuestLib](../libraries/QuestLib.md) | [GetMaxCount](../libraries/QuestLib.md#fn-getmaxcount) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 10 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 14 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 9 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 6 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 198 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 16 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 15 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 26 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 17 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 47 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 2 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 1 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 8 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 27 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 3 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 14 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 8 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 8 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 24 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 17 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 3 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 38 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (10), `ButtonCheck` (7), `ButtonUncheck` (4), `MouseButtonDown` (1), `ButtonDown` (1), `MouseButtonUp` (1)
