# RewardIcons

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Shared helper that draws the unit reward icons (quest, challenge, path, public event, rival/friend) used by Nameplates and TargetFrame.

*Files:* `RewardIcons.lua`, `RewardIcons.xml`, `toc.xml` · 506 lines of Lua

## Server-driven state it needs

- unit:GetRewardInfo() entries keyed by Unit.CodeEnumRewardInfoType

## Notable logic

- Publishes the global RewardIcons.GetUnitRewardIconsForm(...) for other addons; keybind hints for Path Action and Cast Objective Ability

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [KeyBindingKeyChanged](../events/K.md#ev-keybindingkeychanged) | client-internal |  |
| [PublicEventObjectiveUpdate](../events/P.md#ev-publiceventobjectiveupdate) | inferred from naming | ServerPublicEventObjectiveUpdate |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 25 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 2 |  |
| [Challenges](../libraries/Challenges.md) | [GetCurrentCount](../libraries/Challenges.md#m-getcurrentcount) | 1 |  |
| [Challenges](../libraries/Challenges.md) | [GetTotalCount](../libraries/Challenges.md#m-gettotalcount) | 1 |  |
| [Challenges](../libraries/Challenges.md) | [IsActivated](../libraries/Challenges.md#m-isactivated) | 1 |  |
| [Challenges](../libraries/Challenges.md) | [IsInCooldown](../libraries/Challenges.md#m-isincooldown) | 1 |  |
| [Challenges](../libraries/Challenges.md) | [ShouldDisplayPercentProgress](../libraries/Challenges.md#m-shoulddisplaypercentprogress) | 1 |  |
| [ChallengesLib](../libraries/ChallengesLib.md) | [GetActiveChallengeList](../libraries/ChallengesLib.md#fn-getactivechallengelist) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetKeyBinding](../libraries/GameLib.md#fn-getkeybinding) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 16 |  |
| [PathMission](../libraries/PathMission.md) | [GetMissionState](../libraries/PathMission.md#m-getmissionstate) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetScientistFieldStudy](../libraries/PathMission.md#m-getscientistfieldstudy) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPlayerPathType](../libraries/PlayerPathLib.md#fn-getplayerpathtype) | 1 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetObjectiveType](../libraries/PublicEventObjective.md#m-getobjectivetype) | 2 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetRequiredCount](../libraries/PublicEventObjective.md#m-getrequiredcount) | 1 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [ShowPercent](../libraries/PublicEventObjective.md#m-showpercent) | 2 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSpellTooltipForm](../libraries/Tooltip.md#fn-getspelltooltipform) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetRewardInfo](../libraries/Unit.md#m-getrewardinfo) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsFriend](../libraries/Unit.md#m-isfriend) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsRival](../libraries/Unit.md#m-isrival) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 2 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 14 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 2 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 15 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 4 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 2 |  |
| [Window](../libraries/Window.md) | [SetName](../libraries/Window.md#m-setname) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 3 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 10 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 9 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 6 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [IsLoaded](../libraries/XmlDoc.md#m-isloaded) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
