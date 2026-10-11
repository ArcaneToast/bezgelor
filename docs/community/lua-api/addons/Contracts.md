# Contracts

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Contract board window with PvE and PvP sections: periodic available contracts, active contract slots, contract details with accept/abandon/turn-in, and each section's contract reward track with milestone claims.

*Files:* `Contracts.lua`, `Contracts.xml`, `toc.xml` · 1330 lines of Lua

## Server-driven state it needs

- ContractsLib.GetPeriodicContracts(), GetActiveContracts() (both keyed by ContractsLib.ContractType), GetMaxActiveContracts(), IsAtContractBoard()
- Contract objects: GetId, GetType, GetQuality (ContractsLib.ContractQuality), GetQuest, GetRewardTrackValue, IsAvailable/IsAccepted/IsAchieved/IsCompleted
- Reward tracks RewardTrackLib.GetActiveRewardTrackByType(RewardTrackLib.RewardTrackType.Contract_Pve / Contract_Pvp)
- Unlock level from GameLib.GetLevelUpUnlock(GameLib.LevelUpUnlock.Contracts).nLevel
- Events: ContractBoardOpen/Close, ContractStateChanged(contract, eState), ContractObjectiveUpdated, ContractGoodQualityChanged, RewardTrackUpdated, RewardTrackActive, LevelUpUnlock_PvE_Contracts

## Notable logic

- ContractBoardOpen comes from NPC interaction 0x55 ContractBoard (the client fires it after ClientEntityInteract, per trace); closing calls Event_CancelContractBoard(). The window can also be opened anywhere for browsing, but Accept and Turn-in buttons only show when ContractsLib.IsAtContractBoard().
- Accept calls contract:Accept(). The button is shown only if at the board, IsAvailable() and player level >= unlock level. Available slots draw as locked when active count == GetMaxActiveContracts().
- Turn-in calls contract:Complete() only if IsAchieved().
- Abandon passes the contract's Quest to the confirm. If any objective has nCompleted > 0 it asks for confirmation, else abandons immediately (Abandon()).
- ContractStateChanged redraws that contract type's section and flashes Accepted, Abandoned or Completed entries (Quest.QuestState_*).
- Reward track: progress bar = GetRewardPointsEarned(); a teaser bar adds the sum of active contracts' GetRewardTrackValue(). Milestone claim calls rt:ClaimRewardPoint(nRewardIdx, nChoiceIdx).
- OnRewardTrackUpdated indexes arRewards[#arRewards].nCost, so a contract track with no rewards errors.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ContractBoardClose](../events/C.md#ev-contractboardclose) | client (NPC interaction) | NPC interaction: ContractBoard close |
| [ContractBoardOpen](../events/C.md#ev-contractboardopen) | client (NPC interaction) | NPC interaction: ContractBoard open |
| [ContractGoodQualityChanged](../events/C.md#ev-contractgoodqualitychanged) | traced (direct) | ServerQuestContractGoodQualityChanged |
| [ContractObjectiveUpdated](../events/C.md#ev-contractobjectiveupdated) | traced (direct) | ServerQuestSpellShortcut, ServerQuestObjectiveUpdate |
| [ContractStateChanged](../events/C.md#ev-contractstatechanged) | traced (direct) | ServerQuestSpellShortcut, ServerQuestStateChange |
| [GenericEvent_InterfaceMenu_OpenContracts](../events/G.md#ev-genericevent-interfacemenu-opencontracts) | unknown |  |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [LevelUpUnlock_PvE_Contracts](../events/L.md#ev-levelupunlock-pve-contracts) | unknown |  |
| [RewardTrackActive](../events/R.md#ev-rewardtrackactive) | traced (direct) | ServerRewardTrackUpdate |
| [RewardTrackUpdated](../events/R.md#ev-rewardtrackupdated) | traced (indirect) | ServerRewardTrackUpdate |
| [ToggleContractsWindow](../events/T.md#ev-togglecontractswindow) | client-internal |  |

## Events it fires (Event_FireGenericEvent)

[InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 53 |  |
| [Apollo](../libraries/Apollo.md) | [GetTextWidth](../libraries/Apollo.md#fn-gettextwidth) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 16 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 11 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterSlashCommand](../libraries/Apollo.md#fn-registerslashcommand) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 6 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [is](../libraries/ApolloTimer.md#fn-is) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [ChangeArt](../libraries/Button.md#m-changeart) | 11 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 2 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 20 |  |
| [Contract](../libraries/Contract.md) | [Accept](../libraries/Contract.md#m-accept) | 1 | ClientQuestAccept |
| [Contract](../libraries/Contract.md) | [Complete](../libraries/Contract.md#m-complete) | 1 | ClientQuestComplete |
| [Contract](../libraries/Contract.md) | [GetQuality](../libraries/Contract.md#m-getquality) | 6 |  |
| [Contract](../libraries/Contract.md) | [GetRewardTrackValue](../libraries/Contract.md#m-getrewardtrackvalue) | 7 |  |
| [Contract](../libraries/Contract.md) | [IsAccepted](../libraries/Contract.md#m-isaccepted) | 7 |  |
| [Contract](../libraries/Contract.md) | [IsAchieved](../libraries/Contract.md#m-isachieved) | 12 |  |
| [Contract](../libraries/Contract.md) | [IsAvailable](../libraries/Contract.md#m-isavailable) | 5 |  |
| [Contract](../libraries/Contract.md) | [IsCompleted](../libraries/Contract.md#m-iscompleted) | 5 |  |
| [Contract](../libraries/Contract.md) | [is](../libraries/Contract.md#fn-is) | 3 |  |
| [ContractsLib](../libraries/ContractsLib.md) | [GetActiveContracts](../libraries/ContractsLib.md#fn-getactivecontracts) | 3 |  |
| [ContractsLib](../libraries/ContractsLib.md) | [GetMaxActiveContracts](../libraries/ContractsLib.md#fn-getmaxactivecontracts) | 3 |  |
| [ContractsLib](../libraries/ContractsLib.md) | [GetPeriodicContracts](../libraries/ContractsLib.md#fn-getperiodiccontracts) | 2 |  |
| [ContractsLib](../libraries/ContractsLib.md) | [IsAtContractBoard](../libraries/ContractsLib.md#fn-isatcontractboard) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 5 |  |
| [GameLib](../libraries/GameLib.md) | [GetLevelUpUnlock](../libraries/GameLib.md#fn-getlevelupunlock) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerLevel](../libraries/GameLib.md#fn-getplayerlevel) | 1 |  |
| [Global](../libraries/Global.md) | [Event_CancelContractBoard](../libraries/Global.md#fn-event-cancelcontractboard) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 21 |  |
| [Item](../libraries/Item.md) | [CanEquip](../libraries/Item.md#fn-canequip) | 5 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [IsEquippable](../libraries/Item.md#fn-isequippable) | 5 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [Money](../libraries/Money.md) | [GetDenomInfo](../libraries/Money.md#m-getdenominfo) | 4 |  |
| [Money](../libraries/Money.md) | [GetMoneyString](../libraries/Money.md#m-getmoneystring) | 5 |  |
| [Money](../libraries/Money.md) | [SetAccountCurrencyType](../libraries/Money.md#m-setaccountcurrencytype) | 1 |  |
| [Money](../libraries/Money.md) | [SetMoneyType](../libraries/Money.md#m-setmoneytype) | 1 |  |
| [Money](../libraries/Money.md) | [new](../libraries/Money.md#fn-new) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 12 |  |
| [Quest](../libraries/Quest.md) | [Abandon](../libraries/Quest.md#m-abandon) | 1 | ClientQuestAbandon |
| [Quest](../libraries/Quest.md) | [GetVisibleObjectiveData](../libraries/Quest.md#m-getvisibleobjectivedata) | 4 |  |
| [RewardTrack](../libraries/RewardTrack.md) | [ClaimRewardPoint](../libraries/RewardTrack.md#m-claimrewardpoint) | 1 | ClientRewardTrackClaimRewardPoint |
| [RewardTrack](../libraries/RewardTrack.md) | [GetAllRewards](../libraries/RewardTrack.md#m-getallrewards) | 3 |  |
| [RewardTrack](../libraries/RewardTrack.md) | [GetNumRewards](../libraries/RewardTrack.md#m-getnumrewards) | 1 |  |
| [RewardTrack](../libraries/RewardTrack.md) | [GetRewardPointsEarned](../libraries/RewardTrack.md#m-getrewardpointsearned) | 4 |  |
| [RewardTrackLib](../libraries/RewardTrackLib.md) | [GetActiveRewardTrackByType](../libraries/RewardTrackLib.md#fn-getactiverewardtrackbytype) | 2 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 11 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [AddEventHandler](../libraries/Window.md#m-addeventhandler) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 4 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 2 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 2 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 3 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 6 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 5 |  |
| [Window](../libraries/Window.md) | [EnsureChildVisible](../libraries/Window.md#m-ensurechildvisible) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 196 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 13 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 38 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 6 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 9 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 5 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 3 |  |
| [Window](../libraries/Window.md) | [IsEnabled](../libraries/Window.md#m-isenabled) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 5 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 12 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 26 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 35 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 30 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 9 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 13 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 75 |  |
| [Window](../libraries/Window.md) | [TransitionMove](../libraries/Window.md#m-transitionmove) | 1 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [IsLoaded](../libraries/XmlDoc.md#m-isloaded) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 2 |  |

## Window events used in its forms

`ButtonSignal` (10), `ButtonCheck` (5), `ButtonUncheck` (4), `WindowClosed` (3), `MouseEnter` (3), `MouseExit` (3), `GenerateTooltip` (2), `MouseButtonUp` (1)
