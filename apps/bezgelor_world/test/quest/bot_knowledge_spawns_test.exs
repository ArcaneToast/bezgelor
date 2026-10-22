defmodule BezgelorWorld.DayOne.KnowledgeSpawnsTest do
  @moduledoc """
  The day-one bot's spawn records (`BezgelorWorld.DayOne.Knowledge.spawns/1`) have the same keys
  whatever their source: the capture, the designed spawns, the tutorial spec or an instance file.
  The instance and tutorial records had no respawn_ms or difficulty_id, and five Exile runs of
  bot revision 5 crashed at level 6 on the missing key.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Knowledge

  @keys [:difficulty_id, :position, :respawn_ms, :area_id, :entity_type, :live]

  test "every spawn of every instance world has the keys the respawn and reuse windows read" do
    worlds =
      BezgelorData.Instances.all()
      |> Enum.flat_map(fn i -> List.wrap(i["world_id"]) end)
      |> Enum.filter(&is_integer/1)
      |> Enum.uniq()

    assert 1537 in worlds

    for world_id <- worlds, {cid, records} <- Knowledge.spawns(world_id), record <- records do
      missing = Enum.reject(@keys, &Map.has_key?(record, &1))
      assert missing == [], "world #{world_id} creature #{cid} lacks #{inspect(missing)}"
    end

    for world_id <- worlds do
      cids = Map.keys(Knowledge.spawns(world_id))
      assert is_integer(Knowledge.respawn_window(world_id, cids))
      for cid <- cids, do: assert(is_integer(Knowledge.unit_reuse_window(world_id, cid)))
    end
  end
end
