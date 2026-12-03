defmodule BezgelorWorld.Spell.HeldCastZoneTest do
  @moduledoc """
  A held ability key through a zone. The client sends ClientCastSpellContinuous once
  when the key goes down and once when it comes up; the zone repeats the press in
  between (`Zone.Instance`, `:held_cast`), so the ability is cast again as soon as it
  can be. A tap casts once.
  """
  use BezgelorDb.DataCase

  import BezgelorWorld.CombatCase

  alias BezgelorWorld.Zone.Instance

  # Relentless Strikes (RapidTap: each press is the next tap, a global cooldown apart).
  @relentless_strikes 18_309

  setup do
    {zone, _world_id} = start_zone()
    guid = enter_player(zone, 81, class: 1, level: 10)
    collect(300)
    {:ok, zone: zone, guid: guid}
  end

  @request %{spell4_base_id: @relentless_strikes, tier: 1, target_id: 0, client_cast_id: 0}

  # The key goes down (a ClientCastSpellContinuous press, `CastSpellHandler`).
  defp key_down(zone, guid), do: Instance.cast_spell(zone, guid, Map.put(@request, :hold, true))
  defp key_up(zone, guid), do: Instance.release_spell(zone, guid, @relentless_strikes)

  defp starts(packets), do: Enum.count(packets, &match?({:server_spell_start, _}, &1))
  defp refusals(packets), do: Enum.count(packets, &match?({:server_spell_cast_result, _}, &1))

  # The ServerSpellStart count of one press (the spell and the spell it proxies).
  defp one_press(zone, guid) do
    Instance.cast_spell(zone, guid, @request)
    n = starts(collect(2_500))
    assert n > 0
    n
  end

  test "a tap casts once", %{zone: zone, guid: guid} do
    one = one_press(zone, guid)

    key_down(zone, guid)
    Process.sleep(60)
    key_up(zone, guid)

    packets = collect(2_500)
    assert starts(packets) == one
    assert refusals(packets) == 0
  end

  test "a held key casts again and again until it is released", %{zone: zone, guid: guid} do
    one = one_press(zone, guid)

    key_down(zone, guid)
    held = collect(3_000)
    assert starts(held) >= 3 * one
    assert refusals(held) == 0

    key_up(zone, guid)
    # Whatever was already under way ends; nothing new starts after the release.
    collect(300)
    assert starts(collect(2_000)) == 0
  end
end
