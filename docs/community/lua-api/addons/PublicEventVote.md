# PublicEventVote

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Popup for group votes during public events, with a countdown, the options, the tally and the winning choice.

*Files:* `PublicEventVote.lua`, `PublicEventVote.xml`, `toc.xml` · 242 lines of Lua

## Server-driven state it needs

- PublicEvent.GetActiveVote() returns strTitle, strDescription, fTimeRemaining and arOptions (nChoice, nTally, strLabel, strChoiceDescription)
- PublicEvent.CanVote()
- Events: PublicEventInitiateVote, PublicEventVoteTallied(nChoice), PublicEventVoteEnded(nWinner)

## Notable logic

- PublicEventInitiateVote with GetActiveVote() == nil closes the window. The addon also re-checks this way 5 seconds after a vote ends.
- Clicking an option calls PublicEvent.CastVote(nChoice) (traced: ClientPublicEventVote) and disables the other options locally.
- Tallies are counted client-side: each PublicEventVoteTallied adds 1 to the matching option's count (traced: 0x6ff ServerPublicEventVoteTally).
- PublicEventVoteEnded(nWinner) keeps only the winning option with its vote count. If nWinner matches no option it shows 'none picked'.
- The countdown title is refreshed every second from fTimeRemaining.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [PublicEventInitiateVote](../events/P.md#ev-publiceventinitiatevote) | traced (direct) | ServerPublicEventVoteInitate, ServerPublicEventDetailedVoteInitiate |
| [PublicEventVoteEnded](../events/P.md#ev-publiceventvoteended) | traced (direct) | ServerPublicEventVoteEnd |
| [PublicEventVoteTallied](../events/P.md#ev-publiceventvotetallied) | traced (direct) | ServerPublicEventVoteTally |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 4 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [CanVote](../libraries/PublicEvent.md#fn-canvote) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [CastVote](../libraries/PublicEvent.md#fn-castvote) | 1 | ClientPublicEventVote |
| [PublicEvent](../libraries/PublicEvent.md) | [GetActiveVote](../libraries/PublicEvent.md#fn-getactivevote) | 2 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 3 |  |
| [Window](../libraries/Window.md) | [ClearInterrupt](../libraries/Window.md#m-clearinterrupt) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 4 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 3 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 33 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 4 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 7 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 4 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 6 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 3 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 6 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (1)
