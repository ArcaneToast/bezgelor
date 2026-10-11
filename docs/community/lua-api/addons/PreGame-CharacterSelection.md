# PreGame/CharacterSelection

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Character select screen: list with portraits, enter world, delete (type the name to confirm), forced rename, realm button, store and entitlement-based slot counts.

*Files:* `CharacterSelect.lua`, `CharacterSelection.xml`, `toc.xml` · 1164 lines of Lua

## Server-driven state it needs

- Reads g_arCharacters entries: strName, nLevel, idClass, idPath, idFaction, strZone, bDisabled, bRequiresRename, fLastLoggedOutDays
- CharacterDelete(eResult, nData) with DeleteOk/DeleteFailed/DeleteFailed_GuildMaster/DeleteFailed_CharacterOnline; CharacterRename(eResult, strName)
- CharacterSelectFail(nResult) with FailedRename/FailedDisabled/FailedCharacterInWorld; CharacterDisabled(idx, bDisabled)
- Entitlements and premium tier (AccountItemLib) set character slot counts beyond GetBaseCharacterSlots

## Notable logic

- Entering the world calls CharacterScreenLib.SelectCharacter(index); characters flagged bRequiresRename get a rename prompt first
- The delete button is disabled while g_arCharacterInWorld.nCharacterIndex is set (a character still logged in); a countdown re-enables it
- Faction-restricted realms (GetFactionRestriction) and China PvP rules show an extra confirmation

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountCurrencyChanged](../events/A.md#ev-accountcurrencychanged) | unknown |  |
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [AnimationFinished](../events/A.md#ev-animationfinished) | client-internal |  |
| [ApplicationWindowSizeChanged](../events/A.md#ev-applicationwindowsizechanged) | unknown |  |
| [CharacterDelete](../events/C.md#ev-characterdelete) | inferred from naming | ServerCharacterDeleteResult, ServerCharacterDeletedInfo |
| [CharacterDisabled](../events/C.md#ev-characterdisabled) | inferred from naming | ServerCharacterDisabled |
| [CharacterEntitlementUpdate](../events/C.md#ev-characterentitlementupdate) | traced (indirect) | ServerEntitlement, ServerPlayerCreate |
| [CharacterRename](../events/C.md#ev-characterrename) | inferred from naming | ServerCharacterRenameResult |
| [CharacterSelectFail](../events/C.md#ev-characterselectfail) | inferred from naming | ServerCharacterSelectFail |
| [LoadFromCharacter](../events/L.md#ev-loadfromcharacter) | addon (Lua generic event) |  |
| [ResolutionChanged](../events/R.md#ev-resolutionchanged) | client-internal |  |
| [SelectCharacter](../events/S.md#ev-selectcharacter) | addon (Lua generic event) |  |
| [StoreCatalogReady](../events/S.md#ev-storecatalogready) | traced (direct) | ServerStoreFinalise |

## Events it fires (Event_FireGenericEvent)

[CloseAllOpenAccountWindows](../events/C.md#ev-closeallopenaccountwindows), [CloseStore](../events/C.md#ev-closestore), [OpenCharacterCreate50Btn](../events/O.md#ev-opencharactercreate50btn), [OpenCharacterCreateBtn](../events/O.md#ev-opencharactercreatebtn), [OpenStoreLinkSingle](../events/O.md#ev-openstorelinksingle), [Pregame_CharacterSelected](../events/P.md#ev-pregame-characterselected), [Select_SetModel](../events/S.md#ev-select-setmodel)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 3 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountEntitlement](../libraries/AccountItemLib.md#fn-getaccountentitlement) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetEntitlementCount](../libraries/AccountItemLib.md#fn-getentitlementcount) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumSystem](../libraries/AccountItemLib.md#fn-getpremiumsystem) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumTier](../libraries/AccountItemLib.md#fn-getpremiumtier) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetStaticRewardPropertyForTier](../libraries/AccountItemLib.md#fn-getstaticrewardpropertyfortier) | 2 |  |
| [AlienFxLib](../libraries/AlienFxLib.md) | [CanUse](../libraries/AlienFxLib.md#fn-canuse) | 2 |  |
| [AlienFxLib](../libraries/AlienFxLib.md) | [IsReady](../libraries/AlienFxLib.md#fn-isready) | 2 |  |
| [AlienFxLib](../libraries/AlienFxLib.md) | [SetLocationColor](../libraries/AlienFxLib.md#fn-setlocationcolor) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 40 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 13 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 13 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [StringToLower](../libraries/Apollo.md#fn-stringtolower) | 2 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 13 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 2 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 5 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 8 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [ApplyCharacterToCostumeWindow](../libraries/CharacterScreenLib.md#fn-applycharactertocostumewindow) | 1 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [DeleteCharacter](../libraries/CharacterScreenLib.md#fn-deletecharacter) | 1 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [ExitToRealmSelect](../libraries/CharacterScreenLib.md#fn-exittorealmselect) | 1 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [GetBaseCharacterSlots](../libraries/CharacterScreenLib.md#fn-getbasecharacterslots) | 1 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [GetFactionRestriction](../libraries/CharacterScreenLib.md#fn-getfactionrestriction) | 1 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [GetFreeLevel50sRemaining](../libraries/CharacterScreenLib.md#fn-getfreelevel50sremaining) | 1 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [GetGameMode](../libraries/CharacterScreenLib.md#fn-getgamemode) | 1 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [GetRealmInfo](../libraries/CharacterScreenLib.md#fn-getrealminfo) | 4 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [HasReceivedCharacterList](../libraries/CharacterScreenLib.md#fn-hasreceivedcharacterlist) | 1 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [IsCharacterNamePartValid](../libraries/CharacterScreenLib.md#fn-ischaracternamepartvalid) | 2 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [IsCharacterNameValid](../libraries/CharacterScreenLib.md#fn-ischaracternamevalid) | 1 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [RenameCharacter](../libraries/CharacterScreenLib.md#fn-renamecharacter) | 1 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [SelectCharacter](../libraries/CharacterScreenLib.md#fn-selectcharacter) | 1 |  |
| [EditBox](../libraries/EditBox.md) | [SetMaxTextLength](../libraries/EditBox.md#m-setmaxtextlength) | 3 |  |
| [EditBox](../libraries/EditBox.md) | [SetPrompt](../libraries/EditBox.md#m-setprompt) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 12 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 2 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [Event_FireGenericEvent](../libraries/PreGameLib.md#fn-event-firegenericevent) | 9 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [GetRandomName](../libraries/PreGameLib.md#fn-getrandomname) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [HideCredits](../libraries/PreGameLib.md#fn-hidecredits) | 3 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [SetMusic](../libraries/PreGameLib.md#fn-setmusic) | 2 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [String_GetWeaselString](../libraries/PreGameLib.md#fn-string-getweaselstring) | 11 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [Animate](../libraries/ScreenModelActor.md#m-animate) | 12 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [AttachToActor](../libraries/ScreenModelActor.md#m-attachtoactor) | 1 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [FollowActor](../libraries/ScreenModelActor.md#m-followactor) | 4 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [SetWeaponSheath](../libraries/ScreenModelActor.md#m-setweaponsheath) | 1 |  |
| [ScreenModelManager](../libraries/ScreenModelManager.md) | [AddActorByFile](../libraries/ScreenModelManager.md#m-addactorbyfile) | 3 |  |
| [ScreenModelManager](../libraries/ScreenModelManager.md) | [AddActorByRaceGenderClass](../libraries/ScreenModelManager.md#m-addactorbyracegenderclass) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetLinkInfo](../libraries/StorefrontLib.md#fn-getlinkinfo) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 2 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 21 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 233 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 25 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 11 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 2 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 3 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 8 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 5 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 11 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 1 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 6 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 12 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 11 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 5 |  |
| [Window](../libraries/Window.md) | [SetName](../libraries/Window.md#m-setname) | 5 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 31 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 9 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 91 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |

## Window events used in its forms

`ButtonSignal` (15), `ButtonCheck` (3), `EditBoxChanged` (3), `WindowKeyEscape` (3), `WindowKeyReturn` (1)
