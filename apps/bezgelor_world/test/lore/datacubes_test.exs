defmodule BezgelorWorld.Lore.DatacubesTest do
  @moduledoc """
  Datacubes, tales and journals as NexusForever's `DatacubeManager` keeps them,
  on real Datacube / DatacubeVolume / Creature2 rows from the Northern Wilds.
  """
  use ExUnit.Case, async: true

  alias BezgelorProtocol.Packets.World.Lore, as: P
  alias BezgelorWorld.Lore.Datacubes

  # Primal Disruptor (datacube 5, zone 35, Exile, no activate spell)
  @disruptor 11_098
  # Deployment Orders (volume 39: one entry, datacube 250)
  @orders 37_235
  # Adventure Awaits! (tale: datacube 828, two parts, 2 s activate cast)
  @tale 72_077
  # Galactic Explorer's Handbook (volume 415: entry 827)
  @handbook 72_061

  test "a plain activation of a datacube stores the whole word (NexusForever OnActivate)" do
    assert {:ok, state, [change]} = Datacubes.pickup(%{}, @disruptor, 0, :plain)
    assert change.kind == :datacube
    assert change.id == 5
    assert change.progress == 0x7FFF_FFFF
    assert change.complete? and change.newly_complete?
    assert state == %{{:datacube, 5} => 0x7FFF_FFFF}
  end

  test "a cast activation sets the object's checklist bit (NexusForever OnActivateCast)" do
    assert {:ok, state, [%{id: 5, progress: 4}]} = Datacubes.pickup(%{}, @disruptor, 2, :cast)
    assert state == %{{:datacube, 5} => 4}
  end

  test "picking the same thing up again changes nothing" do
    {:ok, state, _} = Datacubes.pickup(%{}, @disruptor, 0, :plain)
    assert Datacubes.pickup(state, @disruptor, 0, :plain) == :unchanged
    assert Datacubes.pickup(state, @disruptor, 1, :cast) == :unchanged
  end

  test "a creature that is not a datacube object" do
    assert Datacubes.pickup(%{}, 1, 0, :cast) == {:error, :not_a_datacube}
  end

  describe "tales (Datacube type 1) need all their parts" do
    test "the first part is progress, the second completes" do
      assert {:ok, state, [first]} = Datacubes.pickup(%{}, @tale, 1, :cast)
      assert first.id == 828
      assert first.progress == 2
      refute first.complete?

      assert {:ok, state, [second]} = Datacubes.pickup(state, @tale, 0, :cast)
      assert second.progress == 3
      assert second.complete? and second.newly_complete?
      assert second.previous == 2
      assert state == %{{:datacube, 828} => 3}
    end

    test "a tale object without a spell still counts part by part" do
      assert {:ok, _state, [%{progress: 2, complete?: false}]} = Datacubes.pickup(%{}, @tale, 1, :plain)
    end
  end

  describe "journals" do
    test "a journal object unlocks the volume's entry for its checklist index" do
      assert {:ok, state, [change]} = Datacubes.pickup(%{}, @orders, 0, :cast)
      assert change.kind == :volume
      assert change.id == 39
      assert change.progress == 1
      assert change.complete?
      assert Datacubes.unlocked_entries(39, 1) == [250]
      assert state == %{{:volume, 39} => 1}
    end

    test "a journal object without a spell sets its bit, not the whole word" do
      assert {:ok, _, [%{progress: 1}]} = Datacubes.pickup(%{}, @orders, 0, :plain)
    end

    test "a volume with entries missing is not complete" do
      # volume 1 lists three entries (53, 54, 55)
      refute Datacubes.complete?(:volume, 1, 0b101)
      assert Datacubes.complete?(:volume, 1, 0b111)
      assert Datacubes.unlocked_entries(1, 0b101) == [53, 55]
    end
  end

  describe "grants and revokes" do
    test "granting a tale sets every part; a volume every entry" do
      assert {:ok, state, %{progress: 3, complete?: true}} = Datacubes.grant(%{}, :datacube, 828)
      assert {:ok, state, %{progress: 7}} = Datacubes.grant(state, :volume, 1)
      assert Map.keys(state) |> Enum.sort() == [{:datacube, 828}, {:volume, 1}]
    end

    test "granting what is complete already, and what does not exist" do
      {:ok, state, _} = Datacubes.grant(%{}, :datacube, 5)
      assert Datacubes.grant(state, :datacube, 5) == :unchanged
      assert Datacubes.grant(%{}, :datacube, 999_999) == {:error, :unknown_datacube}
      assert Datacubes.grant(%{}, :volume, 999_999) == {:error, :unknown_datacube}
    end

    test "revoke forgets one" do
      {:ok, state, _} = Datacubes.grant(%{}, :datacube, 5)
      assert {:ok, %{}} = Datacubes.revoke(state, :datacube, 5)
      assert Datacubes.revoke(state, :datacube, 6) == {:error, :not_found}
    end
  end

  describe "zone counts (the client's zone completion numbers)" do
    test "a datacube, a tale and a journal entry each count in their zone" do
      {:ok, state, _} = Datacubes.grant(%{}, :datacube, 5)
      {:ok, state, _} = Datacubes.grant(state, :datacube, 828)
      {:ok, state, _} = Datacubes.grant(state, :volume, 39)

      # map zone 1 is the Northern Wilds; goals 5 datacubes, 1 tale, 8 journals
      assert Datacubes.zone_counts(state, 1, 1) == %{datacube: 1, tale: 1, journal: 1}
    end

    test "an unfinished tale doesn't count" do
      {:ok, state, _} = Datacubes.pickup(%{}, @tale, 1, :cast)
      assert Datacubes.zone_counts(state, 1, 1).tale == 0
    end

    test "other factions' datacubes don't count" do
      {:ok, state, _} = Datacubes.grant(%{}, :datacube, 5)
      assert Datacubes.zone_counts(state, 1, 2).datacube == 0
    end

    test "other zones are separate" do
      {:ok, state, _} = Datacubes.grant(%{}, :datacube, 5)
      assert Datacubes.zone_counts(state, 17, 1) == %{datacube: 0, tale: 0, journal: 0}
    end
  end

  describe "storage and packets" do
    test "rows round trip (kind 0 datacube, 2 volume)" do
      {:ok, state, _} = Datacubes.grant(%{}, :datacube, 5)
      {:ok, state, _} = Datacubes.grant(state, :volume, 39)
      rows = Datacubes.rows(state)
      assert rows == [%{kind: 0, datacube_id: 5, progress: 0x7FFF_FFFF}, %{kind: 2, datacube_id: 39, progress: 1}]
      assert Datacubes.new(rows) == state
    end

    test "the login list splits datacubes from volumes" do
      {:ok, state, _} = Datacubes.grant(%{}, :datacube, 5)
      {:ok, state, _} = Datacubes.grant(state, :volume, 39)

      assert %P.DatacubeList{datacubes: [%{datacube_id: 5}], volumes: [%{datacube_id: 39, progress: 1}]} =
               Datacubes.list_packet(state)
    end

    test "an update is a datacube or a volume packet" do
      assert %P.Datacube{datacube_id: 5, progress: 3} = Datacubes.update_packet(%{kind: :datacube, id: 5, progress: 3})
      assert %P.DatacubeVolume{datacube_id: 39, progress: 1} = Datacubes.update_packet(%{kind: :volume, id: 39, progress: 1})
    end

    test "totals for the portal" do
      {:ok, state, _} = Datacubes.grant(%{}, :datacube, 5)
      {:ok, state, _} = Datacubes.grant(state, :datacube, 828)
      {:ok, state, _} = Datacubes.pickup(state, @handbook, 0, :cast)
      assert %{datacubes: 1, tales: 1, volumes: 1, complete_volumes: 1} = Datacubes.totals(state)
    end
  end
end
