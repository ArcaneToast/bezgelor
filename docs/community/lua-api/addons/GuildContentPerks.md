# GuildContentPerks

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Guild Perks sub-tab: perk tiers and bank-tab perks, unlock and activate perks with influence, influence and daily bonus display.

*Files:* `GuildPerks.lua`, `GuildPerks.xml`, `toc.xml` · 998 lines of Lua

## Server-driven state it needs

- guild:GetPerks() entries include idPerk, strTitle, nPurchaseInfluenceCost, nActivateInfluenceCost, arRequiredIds and achRequired. guild:GetInfluence(), GetBonusInfluenceRemaining(), GuildLib.GetGuildInfluenceLimit() and GetGuildInfluenceDailyBonus() are also used.
- ServerGuildPerkUnlocked -> GuildPerkUnlocked and ServerGuildPerkActivated -> GuildPerkActivated(guild, idPerk) (traced). GuildInfluenceAndMoney refreshes costs.

## Notable logic

- The buttons are enabled only if the rank has bSpendInfluence and influence >= the cost, checked client-side.
- guild:PurchasePerk(idPerk) unlocks a perk and guild:ActivatePerk(idPerk) activates a timed perk. PurchasePerk sends ClientGuildOperation op 25 (PurchasePerk) and ActivatePerk sends ClientGuildPerkActivate (both traced).
- AchievementUpdated re-checks perks that require an achievement.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AchievementUpdated](../events/A.md#ev-achievementupdated) | traced (direct) | ServerAchievementUpdate |
| [GuildInfluenceAndMoney](../events/G.md#ev-guildinfluenceandmoney) | inferred from naming | ServerGuildInfluenceAndMoney |
| [GuildPerkActivated](../events/G.md#ev-guildperkactivated) | traced (direct) | ServerGuildPerkActivated |
| [GuildPerkUnlocked](../events/G.md#ev-guildperkunlocked) | traced (direct) | ServerGuildPerkUnlocked |
| [GuildWindowHasBeenClosed](../events/G.md#ev-guildwindowhasbeenclosed) | addon (Lua generic event) |  |
| [Guild_TogglePerks](../events/G.md#ev-guild-toggleperks) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[EventGeneric_OpenSocialPanel](../events/E.md#ev-eventgeneric-opensocialpanel)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 19 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 21 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 7 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 8 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 4 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 5 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetGuildInfluenceDailyBonus](../libraries/GuildLib.md#fn-getguildinfluencedailybonus) | 1 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetGuildInfluenceLimit](../libraries/GuildLib.md#fn-getguildinfluencelimit) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFullSprite](../libraries/ProgressBar.md#m-setfullsprite) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 4 |  |
| [Window](../libraries/Window.md) | [ContainsMouse](../libraries/Window.md#m-containsmouse) | 2 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 3 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 2 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 9 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 226 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 6 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 13 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 1 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 3 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 7 |  |
| [Window](../libraries/Window.md) | [GetRect](../libraries/Window.md#m-getrect) | 3 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 1 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 3 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 5 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 4 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 10 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 13 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 29 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 34 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 4 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 68 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (14), `MouseEnter` (1), `MouseExit` (1), `MouseWheel` (1)
