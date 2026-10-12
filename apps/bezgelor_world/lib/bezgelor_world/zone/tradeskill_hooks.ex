defmodule BezgelorWorld.Zone.TradeskillHooks do
  @moduledoc """
  Tradeskill effects that happen inside the zone: a GiveSchematic spell effect
  (a schematic item, a recipe bought from a vendor, a quest reward; Spell4Effects
  type 0x26, `dataBits00` the TradeskillSchematic2) teaches the player the
  schematic (`BezgelorWorld.Tradeskills.teach_schematic/3`) and sends
  ServerSchematicAddLearned. Gathering is `BezgelorWorld.Zone.Harvest`.
  """

  alias BezgelorProtocol.{Connection, PacketWriter}
  alias BezgelorWorld.Tradeskills

  require Logger

  @doc "A GiveSchematic effect hit player `guid`."
  @spec give_schematic(map(), non_neg_integer(), non_neg_integer()) :: map()
  def give_schematic(state, guid, schematic_id) do
    with %{character: %{id: cid}, connection: conn} <- state.player_info[guid],
         {:ok, packets} <- Tradeskills.teach_schematic(cid, schematic_id, :taught) do
      for %module{} = p <- packets do
        {:ok, w} = module.write(p, PacketWriter.new())
        Connection.send_packet(conn, module.opcode(), PacketWriter.to_binary(w))
      end
    else
      {:error, reason} -> Logger.warning("[Tradeskill] GiveSchematic #{schematic_id} for #{guid}: #{reason}")
      _ -> :ok
    end

    state
  rescue
    error ->
      Logger.error("[Tradeskill] GiveSchematic #{schematic_id} for #{guid} failed: #{Exception.message(error)}")
      state
  end
end
