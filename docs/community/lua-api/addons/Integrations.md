# Integrations

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Alienware AlienFX lighting integration: tints keyboard LEDs by faction, with brightness scaled to player health.

*Files:* `AlienFx.lua`, `toc.xml` · 41 lines of Lua

## Notable logic

- Polls every 0.5 s with AlienFxLib.CanUse, IsReady and SetLocationColor; it is purely cosmetic

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AlienFxLib](../libraries/AlienFxLib.md) | [CanUse](../libraries/AlienFxLib.md#fn-canuse) | 1 |  |
| [AlienFxLib](../libraries/AlienFxLib.md) | [IsReady](../libraries/AlienFxLib.md#fn-isready) | 1 |  |
| [AlienFxLib](../libraries/AlienFxLib.md) | [SetLocationColor](../libraries/AlienFxLib.md#fn-setlocationcolor) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerBaseFaction](../libraries/GameLib.md#fn-getplayerbasefaction) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetHealth](../libraries/Unit.md#m-gethealth) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetMaxHealth](../libraries/Unit.md#m-getmaxhealth) | 1 |  |
