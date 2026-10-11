# PreGame/Character

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

The core front-end controller: realm queue screen, character list reception, the character creation wizard (race, class, path, faction, gender, customization, name), and the 3D scene and actors shared with CharacterSelection.

*Files:* `Character.lua`, `Character.xml`, `toc.xml` · 4552 lines of Lua

## Server-driven state it needs

- CharacterList(nMaxNumCharacters, arCharacters, arCharacterInWorld, eFactionRestriction) fills the globals g_arCharacters and g_arCharacterInWorld that other pregame addons read
- QueueStatus(nPosition, nEstimatedWaitSeconds, bIsGuest) and QueueFinished for the realm login queue
- CharacterCreateFailed(nReason) with CreateFailed_UniqueName/CharacterOnline/AccountFull/InvalidName/Faction/Internal; RealmBroadcast(str, nTier)
- CharacterScreenLib.GetCharacterCreation(start) builds options from the CharacterCreation table

## Notable logic

- Create resolves the CharacterCreation table id with GetCharacterCreationIdsByValues(start, faction, class, race, gender).arEnabledIds[1], then calls CreateCharacter(name, creationId, actor, path); the server receives a creation-table id, not raw race/class values
- Creation start options are PreTutorial (novice), Nexus (expert) and Level50; Level50 uses free level-50 tokens (GetFreeLevel50sRemaining) or a promotion token cost
- The CharacterList can arrive while the queue screen is showing; character select opens only after QueueFinished
- A subscription-expired flag (GetSubscriptionExpired) blocks entering the world

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [ActorClicked](../events/A.md#ev-actorclicked) | client-internal |  |
| [ActorMouseEnter](../events/A.md#ev-actormouseenter) | client-internal |  |
| [ActorMouseExit](../events/A.md#ev-actormouseexit) | client-internal |  |
| [AnimationFinished](../events/A.md#ev-animationfinished) | client-internal |  |
| [CharacterBack](../events/C.md#ev-characterback) | client-internal |  |
| [CharacterCreateFailed](../events/C.md#ev-charactercreatefailed) | inferred from naming | ServerCharacterCreate |
| [CharacterList](../events/C.md#ev-characterlist) | inferred from naming | ServerCharacterList, ServerGenericUnlockCharacterList |
| [OpenCharacterCreate50Btn](../events/O.md#ev-opencharactercreate50btn) | addon (Lua generic event) |  |
| [OpenCharacterCreateBtn](../events/O.md#ev-opencharactercreatebtn) | addon (Lua generic event) |  |
| [QueueFinished](../events/Q.md#ev-queuefinished) | inferred from naming | ServerQueueFinish |
| [QueueStatus](../events/Q.md#ev-queuestatus) | inferred from naming | ServerMatchingQueueStatus, ServerQueueStatus |
| [RealmBroadcast](../events/R.md#ev-realmbroadcast) | inferred from naming | ServerRealmBroadcast |
| [Select_SetModel](../events/S.md#ev-select-setmodel) | addon (Lua generic event) |  |
| [StoreCatalogReady](../events/S.md#ev-storecatalogready) | traced (direct) | ServerStoreFinalise |

## Events it fires (Event_FireGenericEvent)

[CloseStore](../events/C.md#ev-closestore), [LoadFromCharacter](../events/L.md#ev-loadfromcharacter), [OpenStoreLinkSingle](../events/O.md#ev-openstorelinksingle), [Pregame_CreationToSelection](../events/P.md#ev-pregame-creationtoselection), [SelectCharacter](../events/S.md#ev-selectcharacter)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 1 |  |
| [AlienFxLib](../libraries/AlienFxLib.md) | [CanUse](../libraries/AlienFxLib.md#fn-canuse) | 1 |  |
| [AlienFxLib](../libraries/AlienFxLib.md) | [IsReady](../libraries/AlienFxLib.md#fn-isready) | 1 |  |
| [AlienFxLib](../libraries/AlienFxLib.md) | [SetLocationColor](../libraries/AlienFxLib.md#fn-setlocationcolor) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetConsoleVariable](../libraries/Apollo.md#fn-getconsolevariable) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 122 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 15 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 15 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 4 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 12 |  |
| [BinkWindow](../libraries/BinkWindow.md) | [SetMovie](../libraries/BinkWindow.md#m-setmovie) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 7 |  |
| [Button](../libraries/Button.md) | [ChangeArt](../libraries/Button.md#m-changeart) | 7 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 27 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 71 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [ApplyCharacterToActor](../libraries/CharacterScreenLib.md#fn-applycharactertoactor) | 1 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [CreateCharacter](../libraries/CharacterScreenLib.md#fn-createcharacter) | 3 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [ExitToLogin](../libraries/CharacterScreenLib.md#fn-exittologin) | 3 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [ExitToRealmSelect](../libraries/CharacterScreenLib.md#fn-exittorealmselect) | 2 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [GetCharacterCreation](../libraries/CharacterScreenLib.md#fn-getcharactercreation) | 3 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [GetCharacterCreationById](../libraries/CharacterScreenLib.md#fn-getcharactercreationbyid) | 1 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [GetCharacterCreationIdsByValues](../libraries/CharacterScreenLib.md#fn-getcharactercreationidsbyvalues) | 4 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [GetFreeLevel50sRemaining](../libraries/CharacterScreenLib.md#fn-getfreelevel50sremaining) | 2 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [GetPlayerPaths](../libraries/CharacterScreenLib.md#fn-getplayerpaths) | 1 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [GetRealmInfo](../libraries/CharacterScreenLib.md#fn-getrealminfo) | 3 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [GetSubscriptionExpired](../libraries/CharacterScreenLib.md#fn-getsubscriptionexpired) | 3 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [HasReceivedCharacterList](../libraries/CharacterScreenLib.md#fn-hasreceivedcharacterlist) | 1 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [IsCharacterCreationStartAllowed](../libraries/CharacterScreenLib.md#fn-ischaractercreationstartallowed) | 1 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [IsCharacterNamePartValid](../libraries/CharacterScreenLib.md#fn-ischaracternamepartvalid) | 4 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [IsCharacterNameValid](../libraries/CharacterScreenLib.md#fn-ischaracternamevalid) | 2 |  |
| [CharacterScreenLib](../libraries/CharacterScreenLib.md) | [WasDisconnectedForLag](../libraries/CharacterScreenLib.md#fn-wasdisconnectedforlag) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostumeToActor](../libraries/CostumeWindow.md#m-setcostumetoactor) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetModelSequence](../libraries/CostumeWindow.md#m-setmodelsequence) | 1 |  |
| [EditBox](../libraries/EditBox.md) | [SetMaxTextLength](../libraries/EditBox.md#m-setmaxtextlength) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 14 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 14 |  |
| [Money](../libraries/Money.md) | [GetAccountCurrencyType](../libraries/Money.md#m-getaccountcurrencytype) | 1 |  |
| [Money](../libraries/Money.md) | [GetMoneyString](../libraries/Money.md#m-getmoneystring) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [Event_FireGenericEvent](../libraries/PreGameLib.md#fn-event-firegenericevent) | 9 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [GetGameMode](../libraries/PreGameLib.md#fn-getgamemode) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [GetLastRealmMessages](../libraries/PreGameLib.md#fn-getlastrealmmessages) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [GetRandomName](../libraries/PreGameLib.md#fn-getrandomname) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [GetTextTypeMaxLength](../libraries/PreGameLib.md#fn-gettexttypemaxlength) | 2 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [GetTextTypeMinLength](../libraries/PreGameLib.md#fn-gettexttypeminlength) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [GetTimeBasedSeed](../libraries/PreGameLib.md#fn-gettimebasedseed) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [InvokeOptions](../libraries/PreGameLib.md#fn-invokeoptions) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [OnCredits](../libraries/PreGameLib.md#fn-oncredits) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [OnEULA](../libraries/PreGameLib.md#fn-oneula) | 1 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [SetMusic](../libraries/PreGameLib.md#fn-setmusic) | 2 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [String_GetWeaselString](../libraries/PreGameLib.md#fn-string-getweaselstring) | 21 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFloor](../libraries/ProgressBar.md#m-setfloor) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 5 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [Animate](../libraries/ScreenModelActor.md#m-animate) | 26 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [AttachCamera](../libraries/ScreenModelActor.md#m-attachcamera) | 1 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [AttachToActor](../libraries/ScreenModelActor.md#m-attachtoactor) | 2 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [FollowActor](../libraries/ScreenModelActor.md#m-followactor) | 15 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [Remove](../libraries/ScreenModelActor.md#m-remove) | 1 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [SetFaction](../libraries/ScreenModelActor.md#m-setfaction) | 3 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [SetHighlightColor](../libraries/ScreenModelActor.md#m-sethighlightcolor) | 1 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [SetItemsByCreationGearSet](../libraries/ScreenModelActor.md#m-setitemsbycreationgearset) | 1 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [SetMouseInteraction](../libraries/ScreenModelActor.md#m-setmouseinteraction) | 1 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [SetWeaponSheath](../libraries/ScreenModelActor.md#m-setweaponsheath) | 1 |  |
| [ScreenModelManager](../libraries/ScreenModelManager.md) | [AddActorByFile](../libraries/ScreenModelManager.md#m-addactorbyfile) | 9 |  |
| [ScreenModelManager](../libraries/ScreenModelManager.md) | [AddActorByRaceGenderClass](../libraries/ScreenModelManager.md#m-addactorbyracegenderclass) | 3 |  |
| [ScreenModelManager](../libraries/ScreenModelManager.md) | [SetCameraFoVNearFar](../libraries/ScreenModelManager.md#m-setcamerafovnearfar) | 1 |  |
| [ScreenModelManager](../libraries/ScreenModelManager.md) | [SetMap](../libraries/ScreenModelManager.md#m-setmap) | 1 |  |
| [ScreenModelManager](../libraries/ScreenModelManager.md) | [SetMapTimeOfDay](../libraries/ScreenModelManager.md#m-setmaptimeofday) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 5 |  |
| [Unit](../libraries/Unit.md) | [GetFaction](../libraries/Unit.md#m-getfaction) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetGender](../libraries/Unit.md#m-getgender) | 1 |  |
| [Vector3](../libraries/Vector3.md) | [New](../libraries/Vector3.md#fn-new) | 2 |  |
| [Vector3](../libraries/Vector3.md) | [Zero](../libraries/Vector3.md#fn-zero) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 3 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 6 |  |
| [Window](../libraries/Window.md) | [ContainsMouse](../libraries/Window.md#m-containsmouse) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 4 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 2 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 26 |  |
| [Window](../libraries/Window.md) | [EnsureChildVisible](../libraries/Window.md#m-ensurechildvisible) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 691 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 18 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 28 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 64 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 23 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 11 |  |
| [Window](../libraries/Window.md) | [GetPixieInfo](../libraries/Window.md#m-getpixieinfo) | 1 |  |
| [Window](../libraries/Window.md) | [GetRect](../libraries/Window.md#m-getrect) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 8 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 10 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 6 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 3 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 2 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 14 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 84 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 5 |  |
| [Window](../libraries/Window.md) | [SetName](../libraries/Window.md#m-setname) | 1 |  |
| [Window](../libraries/Window.md) | [SetOpacity](../libraries/Window.md#m-setopacity) | 4 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 44 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 64 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 16 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 12 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 264 |  |
| [Window](../libraries/Window.md) | [UpdatePixie](../libraries/Window.md#m-updatepixie) | 1 |  |
| [Window](../libraries/Window.md) | [is](../libraries/Window.md#fn-is) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |

## Window events used in its forms

`ButtonCheck` (64), `ButtonUncheck` (55), `ButtonSignal` (38), `MouseEnter` (19), `MouseExit` (19), `MouseButtonUp` (10), `WindowKeyEscape` (4), `WindowClosed` (4), `EditBoxChanged` (3), `SliderBarChanged` (1), `SliderBarChanging` (1), `MouseButtonDown` (1), `MouseMove` (1), `MouseWheel` (1), `WindowTransitionComplete` (1)
