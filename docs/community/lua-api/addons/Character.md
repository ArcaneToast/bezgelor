# Character

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Character sheet: equipment and costume preview, attributes, titles, guild tag and holomark, entitlements list, and the reputation tab host.

*Files:* `Character.lua`, `Character.xml`, `toc.xml` · 1580 lines of Lua

## Server-driven state it needs

- CharacterTitle.GetAvailableTitles / CanUseTitle / IsActiveTitle; costume index and count; account and character entitlements; guilds; stats (PersonaUpdateCharacterStats)
- Events: PlayerTitleChange, PlayerTitleUpdate, CostumeSet, CostumeCooldownComplete, PremiumTierChanged, entitlement updates, LevelUpUnlock_* (gear slots, costume slots, path title)

## Notable logic

- Title select calls CharacterTitle.SetTitle(title) when CanUseTitle (ClientTitleSet per trace); clearing calls SetTitle(nil). A 1s timer then redraws the title list.
- Quick costume swap calls CostumesLib.SetCostumeIndex(id) and fires CostumeSet. Index 0 means 'no costume'.
- Holomark visibility is sent with GameLib.ShowGuildHolomark(left, right, back, near) (ClientGuildHolomarkUpdate per trace).

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [CharacterEntitlementUpdate](../events/C.md#ev-characterentitlementupdate) | traced (indirect) | ServerEntitlement, ServerPlayerCreate |
| [CostumeCooldownComplete](../events/C.md#ev-costumecooldowncomplete) | unknown |  |
| [CostumeSet](../events/C.md#ev-costumeset) | addon (Lua generic event) |  |
| [Death](../events/D.md#ev-death) | unknown |  |
| [GenericEvent_ToggleReputation](../events/G.md#ev-genericevent-togglereputation) | unknown |  |
| [GuildChange](../events/G.md#ev-guildchange) | traced (direct) | ServerGuildRemove, ServerGuildJoin, ServerGuildInit |
| [Inspect](../events/I.md#ev-inspect) | traced (direct) | ServerInspectPlayerResponse |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [ItemConfirmClearRestockOnEquip](../events/I.md#ev-itemconfirmclearrestockonequip) | client-internal |  |
| [ItemConfirmSoulboundOnEquip](../events/I.md#ev-itemconfirmsoulboundonequip) | client-internal |  |
| [ItemDurabilityUpdate](../events/I.md#ev-itemdurabilityupdate) | traced (direct) | Msg_0x1A7 |
| [LevelUpUnlock_Character_CostumeSlot2](../events/L.md#ev-levelupunlock-character-costumeslot2) | unknown |  |
| [LevelUpUnlock_Character_CostumeSlot3](../events/L.md#ev-levelupunlock-character-costumeslot3) | unknown |  |
| [LevelUpUnlock_Character_CostumeSlot4](../events/L.md#ev-levelupunlock-character-costumeslot4) | unknown |  |
| [LevelUpUnlock_Character_CostumeSlot5](../events/L.md#ev-levelupunlock-character-costumeslot5) | unknown |  |
| [LevelUpUnlock_Character_CostumeSlot6](../events/L.md#ev-levelupunlock-character-costumeslot6) | unknown |  |
| [LevelUpUnlock_Character_CostumeSystem](../events/L.md#ev-levelupunlock-character-costumesystem) | unknown |  |
| [LevelUpUnlock_Character_GearSlot_Gadgets](../events/L.md#ev-levelupunlock-character-gearslot-gadgets) | unknown |  |
| [LevelUpUnlock_Character_GearSlot_Gloves](../events/L.md#ev-levelupunlock-character-gearslot-gloves) | unknown |  |
| [LevelUpUnlock_Character_GearSlot_Helm](../events/L.md#ev-levelupunlock-character-gearslot-helm) | unknown |  |
| [LevelUpUnlock_Character_GearSlot_Implants](../events/L.md#ev-levelupunlock-character-gearslot-implants) | unknown |  |
| [LevelUpUnlock_Character_GearSlot_RaidKey](../events/L.md#ev-levelupunlock-character-gearslot-raidkey) | unknown |  |
| [LevelUpUnlock_Character_GearSlot_Shield](../events/L.md#ev-levelupunlock-character-gearslot-shield) | unknown |  |
| [LevelUpUnlock_Character_GearSlot_Shoulders](../events/L.md#ev-levelupunlock-character-gearslot-shoulders) | unknown |  |
| [LevelUpUnlock_Character_GearSlot_SupportSystem](../events/L.md#ev-levelupunlock-character-gearslot-supportsystem) | unknown |  |
| [LevelUpUnlock_Character_GearSlot_WeaponAttachment](../events/L.md#ev-levelupunlock-character-gearslot-weaponattachment) | unknown |  |
| [LevelUpUnlock_Class_Attribute](../events/L.md#ev-levelupunlock-class-attribute) | unknown |  |
| [LevelUpUnlock_Path_Title](../events/L.md#ev-levelupunlock-path-title) | unknown |  |
| [PersonaUpdateCharacterStats](../events/P.md#ev-personaupdatecharacterstats) | client-internal |  |
| [PlayerEquippedItemChanged](../events/P.md#ev-playerequippeditemchanged) | traced (direct) | ServerItemSwap |
| [PlayerLevelChange](../events/P.md#ev-playerlevelchange) | traced (direct) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [PlayerTitleChange](../events/P.md#ev-playertitlechange) | traced (direct) | ServerTitleSet, Msg_0x939 |
| [PlayerTitleUpdate](../events/P.md#ev-playertitleupdate) | traced (direct) | ServerTitles |
| [PremiumTierChanged](../events/P.md#ev-premiumtierchanged) | client-internal |  |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [ToggleCharacterWindow](../events/T.md#ev-togglecharacterwindow) | client-internal |  |
| [ToggleReputationInterface](../events/T.md#ev-togglereputationinterface) | client-internal |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [UI_EffectiveLevelChanged](../events/U.md#ev-ui-effectivelevelchanged) | traced (indirect) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[CharacterWindowHasBeenClosed](../events/C.md#ev-characterwindowhasbeenclosed), [CharacterWindowHasBeenToggled](../events/C.md#ev-characterwindowhasbeentoggled), [CostumeSet](../events/C.md#ev-costumeset), [GenericEvent_DestroyReputation](../events/G.md#ev-genericevent-destroyreputation), [GenericEvent_InitializeReputation](../events/G.md#ev-genericevent-initializereputation), [GenericEvent_OpenCostumes](../events/G.md#ev-genericevent-opencostumes), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout), [UpdateRuneSets](../events/U.md#ev-updaterunesets), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountEntitlements](../libraries/AccountItemLib.md#fn-getaccountentitlements) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetCharacterEntitlements](../libraries/AccountItemLib.md#fn-getcharacterentitlements) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetEntitlementCount](../libraries/AccountItemLib.md#fn-getentitlementcount) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPlayerRewardProperty](../libraries/AccountItemLib.md#fn-getplayerrewardproperty) | 1 |  |
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 132 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 150 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 12 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 42 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 4 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 8 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 10 |  |
| [CharacterTitle](../libraries/CharacterTitle.md) | [CanUseTitle](../libraries/CharacterTitle.md#fn-canusetitle) | 2 |  |
| [CharacterTitle](../libraries/CharacterTitle.md) | [GetAvailableTitles](../libraries/CharacterTitle.md#fn-getavailabletitles) | 2 |  |
| [CharacterTitle](../libraries/CharacterTitle.md) | [IsActiveTitle](../libraries/CharacterTitle.md#fn-isactivetitle) | 2 |  |
| [CharacterTitle](../libraries/CharacterTitle.md) | [SetTitle](../libraries/CharacterTitle.md#fn-settitle) | 3 | ClientTitleSet |
| [Costume](../libraries/Costume.md) | [GetSlotDyes](../libraries/Costume.md#m-getslotdyes) | 1 |  |
| [Costume](../libraries/Costume.md) | [GetSlotItem](../libraries/Costume.md#m-getslotitem) | 1 |  |
| [Costume](../libraries/Costume.md) | [IsSlotVisible](../libraries/Costume.md#m-isslotvisible) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [RemoveItem](../libraries/CostumeWindow.md#m-removeitem) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostume](../libraries/CostumeWindow.md#m-setcostume) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItemDye](../libraries/CostumeWindow.md#m-setitemdye) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetSheathed](../libraries/CostumeWindow.md#m-setsheathed) | 3 |  |
| [CostumesLib](../libraries/CostumesLib.md) | [GetCostume](../libraries/CostumesLib.md#fn-getcostume) | 1 |  |
| [CostumesLib](../libraries/CostumesLib.md) | [GetCostumeCount](../libraries/CostumesLib.md#fn-getcostumecount) | 1 |  |
| [CostumesLib](../libraries/CostumesLib.md) | [GetCostumeIndex](../libraries/CostumesLib.md#fn-getcostumeindex) | 1 |  |
| [CostumesLib](../libraries/CostumesLib.md) | [GetCostumeMaxCount](../libraries/CostumesLib.md#fn-getcostumemaxcount) | 1 |  |
| [CostumesLib](../libraries/CostumesLib.md) | [SetCostumeIndex](../libraries/CostumesLib.md#fn-setcostumeindex) | 2 | ClientCostumeSet |
| [GameLib](../libraries/GameLib.md) | [CanShowGuildHolomark](../libraries/GameLib.md#fn-canshowguildholomark) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetGuildHolomarkDistance](../libraries/GameLib.md#fn-getguildholomarkdistance) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetGuildHolomarkVisible](../libraries/GameLib.md#fn-getguildholomarkvisible) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 7 |  |
| [GameLib](../libraries/GameLib.md) | [ShowGuildHolomark](../libraries/GameLib.md#fn-showguildholomark) | 1 | ClientGuildHolomarkUpdate |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 13 |  |
| [Global](../libraries/Global.md) | [Event_ShowTutorial](../libraries/Global.md#fn-event-showtutorial) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 76 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetGuilds](../libraries/GuildLib.md#fn-getguilds) | 1 |  |
| [Item](../libraries/Item.md) | [GetDurability](../libraries/Item.md#fn-getdurability) | 2 |  |
| [Item](../libraries/Item.md) | [GetItemFamily](../libraries/Item.md#fn-getitemfamily) | 1 |  |
| [Item](../libraries/Item.md) | [GetMaxDurability](../libraries/Item.md#fn-getmaxdurability) | 1 |  |
| [Item](../libraries/Item.md) | [GetPropertyName](../libraries/Item.md#fn-getpropertyname) | 33 |  |
| [Item](../libraries/Item.md) | [GetSlot](../libraries/Item.md#fn-getslot) | 2 |  |
| [Item](../libraries/Item.md) | [GetSlotName](../libraries/Item.md#fn-getslotname) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 2 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPathLevel](../libraries/PlayerPathLib.md#fn-getpathlevel) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetBarColor](../libraries/ProgressBar.md#m-setbarcolor) | 4 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 3 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 3 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 2 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 2 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetArmorPierce](../libraries/Unit.md#m-getarmorpierce) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetAssaultPower](../libraries/Unit.md#m-getassaultpower) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetBasicStats](../libraries/Unit.md#m-getbasicstats) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetCCDurationModifier](../libraries/Unit.md#m-getccdurationmodifier) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetClassId](../libraries/Unit.md#m-getclassid) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetCooldownReductionModifier](../libraries/Unit.md#m-getcooldownreductionmodifier) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetCritChance](../libraries/Unit.md#m-getcritchance) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetCritSeverity](../libraries/Unit.md#m-getcritseverity) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetCriticalMitigation](../libraries/Unit.md#m-getcriticalmitigation) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetDamageReflectAmount](../libraries/Unit.md#m-getdamagereflectamount) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetDamageReflectChance](../libraries/Unit.md#m-getdamagereflectchance) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetDeflectChance](../libraries/Unit.md#m-getdeflectchance) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetDeflectCritChance](../libraries/Unit.md#m-getdeflectcritchance) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetDispositionTo](../libraries/Unit.md#m-getdispositionto) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetEffectiveItemLevel](../libraries/Unit.md#m-geteffectiveitemlevel) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetEquippedItems](../libraries/Unit.md#m-getequippeditems) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetFocusRegenInCombat](../libraries/Unit.md#m-getfocusregenincombat) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetGender](../libraries/Unit.md#m-getgender) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetGlanceAmount](../libraries/Unit.md#m-getglanceamount) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetGlanceChance](../libraries/Unit.md#m-getglancechance) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetGuildName](../libraries/Unit.md#m-getguildname) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetGuildType](../libraries/Unit.md#m-getguildtype) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetIntensity](../libraries/Unit.md#m-getintensity) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetLifesteal](../libraries/Unit.md#m-getlifesteal) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetMagicMitigation](../libraries/Unit.md#m-getmagicmitigation) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetMagicMitigationRating](../libraries/Unit.md#m-getmagicmitigationrating) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetMaxFocus](../libraries/Unit.md#m-getmaxfocus) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetMaxHealth](../libraries/Unit.md#m-getmaxhealth) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetMultiHitAmount](../libraries/Unit.md#m-getmultihitamount) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetMultiHitChance](../libraries/Unit.md#m-getmultihitchance) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetPhysicalMitigation](../libraries/Unit.md#m-getphysicalmitigation) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetPhysicalMitigationRating](../libraries/Unit.md#m-getphysicalmitigationrating) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetPlayerPathType](../libraries/Unit.md#m-getplayerpathtype) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetPvPDamageI](../libraries/Unit.md#m-getpvpdamagei) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetPvPDamageO](../libraries/Unit.md#m-getpvpdamageo) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetPvPDefenseI](../libraries/Unit.md#m-getpvpdefensei) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetPvPDefenseO](../libraries/Unit.md#m-getpvpdefenseo) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetPvPHealingI](../libraries/Unit.md#m-getpvphealingi) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetPvPHealingO](../libraries/Unit.md#m-getpvphealingo) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetRaceId](../libraries/Unit.md#m-getraceid) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetShieldCapacityMax](../libraries/Unit.md#m-getshieldcapacitymax) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetShieldMitigationPct](../libraries/Unit.md#m-getshieldmitigationpct) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetShieldRebootTime](../libraries/Unit.md#m-getshieldreboottime) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetShieldRegenPct](../libraries/Unit.md#m-getshieldregenpct) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetShieldTickTime](../libraries/Unit.md#m-getshieldticktime) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetStrikethroughChance](../libraries/Unit.md#m-getstrikethroughchance) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetSupportPower](../libraries/Unit.md#m-getsupportpower) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetTechMitigation](../libraries/Unit.md#m-gettechmitigation) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetTechMitigationRating](../libraries/Unit.md#m-gettechmitigationrating) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetTitleOrName](../libraries/Unit.md#m-gettitleorname) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetUnitProperty](../libraries/Unit.md#m-getunitproperty) | 96 |  |
| [Unit](../libraries/Unit.md) | [GetVigor](../libraries/Unit.md#m-getvigor) | 3 |  |
| [Unit](../libraries/Unit.md) | [IsMentoring](../libraries/Unit.md#m-ismentoring) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 8 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 7 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 4 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 3 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 14 |  |
| [Window](../libraries/Window.md) | [EnsureChildVisible](../libraries/Window.md#m-ensurechildvisible) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 173 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 13 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 3 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 5 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 3 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 14 |  |
| [Window](../libraries/Window.md) | [GetRadioSel](../libraries/Window.md#m-getradiosel) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 1 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 3 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 7 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 3 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 2 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 7 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 11 |  |
| [Window](../libraries/Window.md) | [SetName](../libraries/Window.md#m-setname) | 3 |  |
| [Window](../libraries/Window.md) | [SetRadioSel](../libraries/Window.md#m-setradiosel) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 5 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 29 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 13 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 56 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 1 |  |
| [Window](../libraries/Window.md) | [is](../libraries/Window.md#fn-is) | 1 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`GenerateTooltip` (28), `MouseButtonDown` (26), `ButtonSignal` (16), `ButtonCheck` (12), `ButtonUncheck` (7), `WindowClosed` (2), `EquipItemRequested` (1)
