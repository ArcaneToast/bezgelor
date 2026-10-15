defmodule BezgelorWorld.Lore.Commands do
  @moduledoc """
  The GM chat commands for lore, exploration and tutorials (cinematics: `/c script cinematic <name>`)
  (`ClientChatHandler` checks the permission and sends the reply):

      /c datacube grant <id> | volume <id> | revoke <id> | revokevolume <id> | list
      /c archive unlock <entryId> | revoke <articleId> | list
      /c map reveal [mapZoneId] | hide [mapZoneId|all] | info
      /c tutorial send <id> | reset [id] | list
      /c zonecompletion

  Each returns the text for the reply (one chat line). They act on the
  player's own character through `BezgelorWorld.Progress.command/2`, like the
  portal does.
  """

  alias BezgelorData.Lore, as: Data
  alias BezgelorWorld.Lore.{Archive, Datacubes, ZoneCompletion, ZoneMap}
  alias BezgelorWorld.Progress

  @spec run(String.t(), [String.t()], map(), pid()) :: String.t()
  def run(category, args, session, connection)

  def run(_category, _args, %{character_id: nil}, _conn), do: "No character."

  def run("datacube", ["grant", id], s, _c), do: with_int(id, "datacube", &cmd(s, {:grant_datacube, :datacube, &1}, "Granted datacube #{&1}."))
  def run("datacube", ["volume", id], s, _c), do: with_int(id, "volume", &cmd(s, {:grant_datacube, :volume, &1}, "Granted journal volume #{&1}."))
  def run("datacube", ["revoke", id], s, _c), do: with_int(id, "datacube", &cmd(s, {:revoke_datacube, :datacube, &1}, "Revoked datacube #{&1}."))
  def run("datacube", ["revokevolume", id], s, _c), do: with_int(id, "volume", &cmd(s, {:revoke_datacube, :volume, &1}, "Revoked journal volume #{&1}."))

  def run("datacube", ["list"], s, _c) do
    with_lore(s, fn lore ->
      t = Datacubes.totals(lore.datacubes)

      "Datacubes: #{t.datacubes}, tales: #{t.tales}, journal volumes: #{t.volumes} (#{t.complete_volumes} complete). " <>
        "Ids: #{lore.datacubes |> Map.keys() |> Enum.sort() |> Enum.take(30) |> Enum.map_join(", ", fn {k, id} -> "#{k}:#{id}" end)}"
    end)
  end

  def run("datacube", _, _s, _c), do: "Usage: /c datacube grant <id> | volume <id> | revoke <id> | revokevolume <id> | list"

  def run("archive", ["unlock", id], s, _c), do: with_int(id, "entry", &cmd(s, {:unlock_archive_entry, &1}, "Unlocked archive entry #{&1}."))
  def run("archive", ["revoke", id], s, _c), do: with_int(id, "article", &cmd(s, {:revoke_archive_article, &1}, "Revoked archive article #{&1}."))

  def run("archive", ["list"], s, _c) do
    with_lore(s, fn lore ->
      t = Archive.totals(lore.archive)
      "Galactic Archive: #{t.articles} articles, #{t.entries} entries."
    end)
  end

  def run("archive", _, _s, _c), do: "Usage: /c archive unlock <entryId> | revoke <articleId> | list"

  def run("map", ["reveal"], s, _c), do: with_current_map(s, &cmd(s, {:reveal_map, &1}, "Revealed zone map #{&1}."))
  def run("map", ["reveal", id], s, _c), do: with_int(id, "map zone", &cmd(s, {:reveal_map, &1}, "Revealed zone map #{&1}."))
  def run("map", ["hide"], s, _c), do: with_current_map(s, &cmd(s, {:hide_map, &1}, "Hid zone map #{&1}."))
  def run("map", ["hide", "all"], s, _c), do: cmd(s, {:hide_map, :all}, "Hid every zone map.")
  def run("map", ["hide", id], s, _c), do: with_int(id, "map zone", &cmd(s, {:hide_map, &1}, "Hid zone map #{&1}."))

  def run("map", ["info"], s, _c) do
    with_lore(s, fn lore ->
      case current_map(s) do
        nil -> "No zone map for this place."
        map -> "Zone map #{map}: #{ZoneMap.percent(lore.zone_map, map)}% revealed. Maps explored: #{lore.zone_map |> Map.keys() |> Enum.sort() |> Enum.join(", ")}."
      end
    end)
  end

  def run("map", _, _s, _c), do: "Usage: /c map reveal [mapZoneId] | hide [mapZoneId|all] | info"

  def run("tutorial", ["send", id], s, _c), do: with_int(id, "tutorial", &cmd(s, {:send_tutorial, &1}, "Sent tutorial #{&1}."))
  def run("tutorial", ["reset"], s, _c), do: cmd(s, {:reset_tutorials, :all}, "The server will send zone tutorials again.")
  def run("tutorial", ["reset", id], s, _c), do: with_int(id, "tutorial", &cmd(s, {:reset_tutorials, &1}, "Tutorial #{&1} forgotten."))

  def run("tutorial", ["list"], s, _c) do
    with_lore(s, fn lore -> "Tutorials sent: #{lore.tutorials |> Enum.sort() |> Enum.join(", ")}" end)
  end

  def run("tutorial", _, _s, _c), do: "Usage: /c tutorial send <id> | reset [id] | list"

  def run("zonecompletion", _args, s, _c) do
    with_lore(s, fn lore ->
      faction = Data.faction_enum(s.faction_id)

      case current_map(s) do
        nil ->
          "No zone map for this place."

        map ->
          row = ZoneCompletion.all(lore, faction) |> Enum.find(&(&1.map_zone_id == map))

          case row do
            nil ->
              "Zone map #{map} has no zone completion."

            r ->
              "Zone #{map}: #{r.percent}% - datacubes #{r.done.datacubes}/#{r.goals.datacubes}, tales #{r.done.tales}/#{r.goals.tales}, " <>
                "journals #{r.done.journals}/#{r.goals.journals}, explored #{r.done.exploration}%"
          end
      end
    end)
  end

  # -- helpers ---------------------------------------------------------------------

  defp cmd(%{character_id: cid}, command, ok_text) do
    case Progress.command(cid, command) do
      :ok -> ok_text
      {:error, reason} -> "Refused: #{reason_text(reason)}"
    end
  end

  defp with_lore(%{character_id: cid}, fun) do
    case Progress.state(cid) do
      {:ok, state} -> fun.(state.lore)
      _ -> "No character."
    end
  end

  defp current_map(s), do: ZoneMap.map_zone_for(s.zone_id, s.world_id)

  defp with_current_map(s, fun) do
    case current_map(s) do
      nil -> "No zone map for this place."
      map -> fun.(map)
    end
  end

  defp with_int(text, what, fun) do
    case Integer.parse(text) do
      {n, ""} when n >= 0 -> fun.(n)
      _ -> "#{what} id must be a number."
    end
  end

  defp reason_text(:unknown_datacube), do: "no such datacube or volume"
  defp reason_text(:unknown_entry), do: "no such archive entry"
  defp reason_text(:unknown_map_zone), do: "no such zone map"
  defp reason_text(:unknown_tutorial), do: "no such tutorial"
  defp reason_text(:not_found), do: "nothing to remove"
  defp reason_text(other), do: inspect(other)
end
