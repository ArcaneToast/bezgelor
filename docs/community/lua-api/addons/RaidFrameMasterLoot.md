# RaidFrameMasterLoot

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Raid loot-rules editor: normal and threshold distribution rules, quality threshold and harvest rule.

*Files:* `RaidFrameMasterLoot.lua`, `RaidFrameMasterLoot.xml`, `toc.xml` · 199 lines of Lua

## Server-driven state it needs

- GroupLib.GetLootRules() returns eNormalRule and eThresholdRule (GroupLib.LootRule Master/RoundRobin/FreeForAll/NeedBeforeGreed), eThresholdQuality (Item.CodeEnumItemQuality) and eHarvestRule (GroupLib.HarvestLootRule RoundRobin/FirstTagger)

## Notable logic

- Each change re-sends the full rule set with GroupLib.SetLootRules(eNormalRule, eThresholdRule, eThresholdQuality, eHarvestRule), copying the other fields from GetLootRules (traced: ClientGroupLootRulesChange).
- Trace: 0x42f ServerGroupLootRulesChange -> Group_LootRulesChanged.
- The window is opened by GenericEvent_Raid_ToggleMasterLoot from the raid frame.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [GenericEvent_Raid_ToggleMasterLoot](../events/G.md#ev-genericevent-raid-togglemasterloot) | addon (Lua generic event) |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_Raid_UncheckMasterLoot](../events/G.md#ev-genericevent-raid-uncheckmasterloot), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 2 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 4 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 3 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetLootRules](../libraries/GroupLib.md#fn-getlootrules) | 5 |  |
| [GroupLib](../libraries/GroupLib.md) | [SetLootRules](../libraries/GroupLib.md#fn-setlootrules) | 4 | ClientGroupLootRulesChange |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 4 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 8 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [Window](../libraries/Window.md) | [SetSizingMaximum](../libraries/Window.md#m-setsizingmaximum) | 1 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (16), `ButtonSignal` (1)
