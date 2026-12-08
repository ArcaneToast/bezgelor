defmodule BezgelorWorld.Zone.HoverboardSprintTest do
  @moduledoc """
  Sprint on a hoverboard (`Zone.Mobility` with `board?: true`) and the riding
  spells of a board (`Zone.Mounts`). The client takes the second column of
  GameFormula 415 / 1227 when the ridden UnitVehicle's type is 4
  (WildStar64.exe 0x1403982a0, 0x14047be40).
  """
  use ExUnit.Case, async: false

  alias BezgelorWorld.Zone.{Mobility, Mounts}

  @board %{in_combat?: false, mounted?: true, board?: true, dead?: false}
  @board_fight %{@board | in_combat?: true}
  @mounted %{in_combat?: false, mounted?: true, dead?: false}

  defp info(auras \\ [], mobility \\ nil) do
    %{
      guid: 7,
      mobility: mobility,
      auras: Map.new(Enum.with_index(auras, 1), fn {id, i} -> {i, %{spell4_id: id, cast_id: i}} end)
    }
  end

  describe "the sprint key on a board" do
    test "out of combat in Run mode casts Hoverboard Sprint Tier 2, in combat Tier 1" do
      run = %{mode: Mobility.run(), held: nil}

      assert {_, [{:cast, 80_531}]} = Mobility.request(info([], run), @board, {:sprint, true})
      assert {_, [{:cast, 56_621}]} = Mobility.request(info([], run), @board_fight, {:sprint, true})
    end

    test "letting go removes the board's sprint" do
      held = %{mode: Mobility.run(), held: 80_531}

      # (As on foot, a second remove of the free sprint may follow.)
      assert {_, [{:remove, removed} | _]} = Mobility.request(info([80_531], held), @board, {:sprint, false})
      assert 80_531 in removed and 56_621 in removed
      assert {_, [{:remove, _} | _]} = Mobility.request(info([80_531], held), @board, {:stop_cast, 1})
    end

    test "a mount that is no board still ignores the key" do
      assert {_, []} = Mobility.request(info(), @mounted, {:sprint, true})
    end
  end

  describe "movement mode and combat on a board" do
    test "boarding in Sprint mode out of combat starts the free board sprint" do
      sprint = %{mode: Mobility.sprint(), held: nil}

      assert {_, [{:cast, 80_531}]} = Mobility.request(info([], sprint), @board, :boarded)
    end

    test "boarding drops the foot sprint, which must not carry onto the board" do
      run = %{mode: Mobility.run(), held: 80_529}

      assert {after_info, [{:remove, removed}]} = Mobility.request(info([80_529], run), @board, :boarded)
      assert 80_529 in removed and 1316 in removed
      assert Mobility.mobility(after_info).held == nil
    end

    test "entering combat ends the free board sprint" do
      sprint = %{mode: Mobility.sprint(), held: nil}

      assert {_, [{:remove, [80_531]}]} = Mobility.request(info([80_531], sprint), @board_fight, {:combat, true})
    end
  end

  describe "riding spells" do
    setup do
      before = Application.get_env(:bezgelor_world, :hoverboard_sprint, false)
      on_exit(fn -> Application.put_env(:bezgelor_world, :hoverboard_sprint, before) end)
    end

    test "with the switch on, a board gets no Mount Sprint; a ground mount keeps it" do
      Application.put_env(:bezgelor_world, :hoverboard_sprint, true)

      assert Mounts.riding_spells_for(%{vehicle_id: 411}, []) == [52_539]
      assert Mounts.riding_spells_for(%{vehicle_id: 0}, []) == [52_539, 80_530]
    end

    test "with the switch off, a board is as before" do
      Application.put_env(:bezgelor_world, :hoverboard_sprint, false)

      assert Mounts.riding_spells_for(%{vehicle_id: 411}, []) == [52_539, 80_530]
      refute Mounts.board_sprint?(%{vehicle_id: 411})
    end
  end
end
