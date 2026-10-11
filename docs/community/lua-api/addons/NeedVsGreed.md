# NeedVsGreed

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Need/Greed/Pass roll popup for group loot, plus loot-channel messages for roll results.

*Files:* `NeedVsGreed.lua`, `NeedVsGreed.xml`, `toc.xml` · 275 lines of Lua

## Server-driven state it needs

- GameLib.GetLootRolls() returns entries with nLootId, itemDrop, tModData, tSigilData and nTimeLeft (ms). GameLib.IsNeedRollAllowed(nLootId).
- Events: LootRollUpdate, LootRollSelected, LootRollPassed, LootRoll, LootRollWon, LootRollAllPassed. All are handled as a single table (itemLoot, strPlayer, bNeed, nRoll), not the separate parameters data.xml lists.

## Notable logic

- LootRollUpdate starts a 1-second polling timer that re-reads GetLootRolls and shows the entry with the lowest nTimeLeft.
- The popup reappears on the next tick for any nLootId still returned by GetLootRolls. After a roll the entry must leave the client list (through the server roll/remove messages) or the window keeps reopening.
- Need/Greed call GameLib.RollOnLoot(nLootId, bNeed). Pass calls GameLib.PassOnLoot(nLootId). Both are traced to ClientLootRollAction.
- The Need button is enabled from IsNeedRollAllowed. A queue-count badge shows when more than one roll is pending.
- Result events only produce chat text through GenericEvent_LootChannelMessage.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [GroupBagItemAdded](../events/G.md#ev-groupbagitemadded) | unknown |  |
| [LootRoll](../events/L.md#ev-lootroll) | inferred from naming | ServerLootRoll |
| [LootRollAllPassed](../events/L.md#ev-lootrollallpassed) | inferred from naming | ServerLootRoll |
| [LootRollPassed](../events/L.md#ev-lootrollpassed) | traced (indirect) | ServerLootRoll |
| [LootRollSelected](../events/L.md#ev-lootrollselected) | traced (indirect) | ServerLootRoll |
| [LootRollUpdate](../events/L.md#ev-lootrollupdate) | inferred from naming | ServerLootRoll |
| [LootRollWon](../events/L.md#ev-lootrollwon) | inferred from naming | ServerLootRoll |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_ContextMenuItem](../events/G.md#ev-genericevent-contextmenuitem), [GenericEvent_LootChannelMessage](../events/G.md#ev-genericevent-lootchannelmessage)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 13 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 7 |  |
| [GameLib](../libraries/GameLib.md) | [GetLootRolls](../libraries/GameLib.md#fn-getlootrolls) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [IsNeedRollAllowed](../libraries/GameLib.md#fn-isneedrollallowed) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [PassOnLoot](../libraries/GameLib.md#fn-passonloot) | 1 | ClientLootRollAction |
| [GameLib](../libraries/GameLib.md) | [RollOnLoot](../libraries/GameLib.md#fn-rollonloot) | 2 | ClientLootRollAction |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 6 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 7 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 1 |  |
| [Item](../libraries/Item.md) | [GetStackCount](../libraries/Item.md#fn-getstackcount) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 5 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 11 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 6 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetRect](../libraries/Window.md#m-getrect) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 3 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 3 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltipDocSecondary](../libraries/Window.md#m-settooltipdocsecondary) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (3), `MouseButtonUp` (1)
