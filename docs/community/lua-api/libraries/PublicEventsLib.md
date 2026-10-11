# PublicEventsLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 1 | 0 | 0 | 0 | 2 | 1 |

## Functions

[GetActivePublicEventList](#fn-getactivepubliceventlist)

## Related global events

The client documents most events in a single global namespace. These are associated with PublicEventsLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [PublicEventBombDropped](../events/P.md#ev-publiceventbombdropped) |  | traced (direct) | ServerPublicEventBombDropped |
| [PublicEventBombStatus](../events/P.md#ev-publiceventbombstatus) |  | traced (direct) | ServerPublicEventBombStatus |
| [PublicEventCleared](../events/P.md#ev-publiceventcleared) | Fires whenever a PublicEvent is removed from the player's list of active events. | client-internal |  |
| [PublicEventEnd](../events/P.md#ev-publiceventend) | Fires when a public event ends. | inferred from naming | (inferred) ServerPublicEventEnd |
| [PublicEventInitiateVote](../events/P.md#ev-publiceventinitiatevote) | Fires whenever the public event requires the group to vote on a decision before progressing. | traced (direct) | ServerPublicEventVoteInitate, ServerPublicEventDetailedVoteInitiate |
| [PublicEventLeave](../events/P.md#ev-publiceventleave) | Fires whenever the player leaves a public event area or zone. | inferred from naming | (inferred) ServerPublicEventLeave |
| [PublicEventLiveStatsUpdate](../events/P.md#ev-publiceventlivestatsupdate) | Fires once per second during events with live stats, such as PvP matches. | client-internal |  |
| [PublicEventLocationAdded](../events/P.md#ev-publiceventlocationadded) | Fires whenever a new location is added to a public event. | client-internal |  |
| [PublicEventLocationRemoved](../events/P.md#ev-publiceventlocationremoved) | Fires whenever a location is removed from the public event. | client-internal |  |
| [PublicEventObjectiveJoinedMessage](../events/P.md#ev-publiceventobjectivejoinedmessage) | *(not in the client docs)* | client-internal |  |
| [PublicEventObjectiveLocationAdded](../events/P.md#ev-publiceventobjectivelocationadded) | Fires whenever a location is added to a public event objective. | client-internal |  |
| [PublicEventObjectiveLocationRemoved](../events/P.md#ev-publiceventobjectivelocationremoved) | Fires whenever a location is removed from an objective. | client-internal |  |
| [PublicEventObjectiveStartMessage](../events/P.md#ev-publiceventobjectivestartmessage) | *(not in the client docs)* | traced (direct) | ServerPublicEventObjectiveStart |
| [PublicEventObjectiveUpdate](../events/P.md#ev-publiceventobjectiveupdate) | Fires whenever a player progresses a public event objective. | inferred from naming | (inferred) ServerPublicEventObjectiveUpdate |
| [PublicEventStart](../events/P.md#ev-publiceventstart) | Fires whenever a public event begins. | inferred from naming | (inferred) ServerPublicEventStart |
| [PublicEventStatsUpdate](../events/P.md#ev-publiceventstatsupdate) | Fires whenever players' public event stats update. | inferred from naming | (inferred) ServerPublicEventStatsUpdate |
| [PublicEventUnitUpdate](../events/P.md#ev-publiceventunitupdate) |  | traced (direct) | ServerPublicEventUnitAdd, ServerPublicEventUnitUpdate |
| [PublicEventUpdate](../events/P.md#ev-publiceventupdate) | Fires whenever a public event updates. | client-internal |  |
| [PublicEventVoteEnded](../events/P.md#ev-publiceventvoteended) | Fires when every member of a group has voted when the public event requires it, or when the voting timer runs out. | traced (direct) | ServerPublicEventVoteEnd |
| [PublicEventVoteTallied](../events/P.md#ev-publiceventvotetallied) | Fires whenever a group member selections an option during a public event vote. | traced (direct) | ServerPublicEventVoteTally |
| [ToggleShowPublicEvents](../events/T.md#ev-toggleshowpublicevents) | *(not in the client docs)* | unknown |  |
| [ZoneMap_OpenMapToPublicEvent](../events/Z.md#ev-zonemap-openmaptopublicevent) | *(not in the client docs)* | addon (Lua generic event) |  |

## Function reference

<a id="fn-getactivepubliceventlist"></a>
### GetActivePublicEventList

`PublicEventsLib.GetActivePublicEventList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [ZoneMap](../addons/ZoneMap.md) (2).
