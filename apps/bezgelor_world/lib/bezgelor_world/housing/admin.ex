defmodule BezgelorWorld.Housing.Admin do
  @moduledoc """
  The admin portal's view of housing, through `BezgelorWorld.Portal`:
  residences, one residence's detail (decor counts, plugs, privacy,
  neighbours, who is inside), and the GM actions: send an online character
  into a residence, reset a residence, add or remove decor in its crate, set
  its privacy. Changes go through the residence's zone when it runs (the
  players inside see them at once), else to the database. The portal writes
  the audit log.
  """

  alias BezgelorData.Housing, as: Data
  alias BezgelorDb.Housing, as: Db
  alias BezgelorWorld.{Housing, Services}
  alias BezgelorWorld.Housing.{Exterior, Plugs, Residence, Rules}

  require Logger

  @privacy_names %{0 => "Public", 1 => "Neighbours only", 2 => "Roommates only", 3 => "Private"}

  @doc "A privacy level's name."
  def privacy_name(level), do: Map.get(@privacy_names, level, "#{level}")

  @doc "Privacy levels and names (for a select)."
  def privacy_levels, do: Enum.sort(@privacy_names)

  @doc "Residences (`BezgelorDb.Housing.list/1`) with their privacy name and whether they are loaded."
  @spec list(keyword()) :: [map()]
  def list(opts \\ []) do
    loaded =
      for %{owner: {:residence, rid}, occupants: o} <- BezgelorWorld.Instances.list(),
          into: %{},
          do: {rid, map_size(o)}

    for r <- safe(fn -> Db.list(opts) end) || [] do
      Map.merge(r, %{privacy: privacy_name(r.privacy_level), players: Map.get(loaded, r.id)})
    end
  end

  @doc """
  One residence: `%{id, name, owner_id, owner_name, privacy_level, privacy,
  placed, crated, plots: [%{index, plot_info_id, plug_item_id, plug_name,
  build_state}], neighbours, decor: [%{id, decor_info_id, name, decor_type,
  placed?}], exterior (what ServerHousingResidences sends: `Exterior.parts/1`
  with names), remodel (the stored columns), loaded?, players}`, or nil.
  """
  @spec show(integer()) :: map() | nil
  def show(residence_id) do
    case safe(fn -> Db.load(residence_id) end) do
      nil ->
        nil

      row ->
        running =
          case Housing.call_zone(residence_id, :summary) do
            {:ok, summary} -> summary
            _ -> nil
          end

        decor =
          row.decor
          |> Enum.map(fn d ->
            %{
              id: d.id,
              decor_info_id: d.decor_info_id,
              name: Data.name(Data.decor(d.decor_info_id)),
              decor_type: d.decor_type,
              placed?: d.decor_type != 0
            }
          end)

        %{
          id: row.id,
          name: row.name,
          owner_id: row.owner_id,
          owner_name: row.owner && row.owner.name,
          privacy_level: row.privacy_level,
          privacy: privacy_name(row.privacy_level),
          placed: Enum.count(decor, & &1.placed?),
          crated: Enum.count(decor, &(not &1.placed?)),
          decor: decor,
          plots:
            for p <- row.plots do
              %{
                index: p.index,
                plot_info_id: p.plot_info_id,
                plug_item_id: p.plug_item_id,
                plug_name:
                  if(p.plug_item_id > 0, do: Data.name(Data.plug(p.plug_item_id)), else: ""),
                build_state: p.build_state,
                upkeep: upkeep(p)
              }
            end,
          neighbours:
            for(
              n <- row.neighbours,
              do: %{
                character_id: n.character_id,
                name: n.character && n.character.name,
                permission: n.permission
              }
            ),
          exterior: exterior(row),
          remodel:
            Map.take(row, [
              :wallpaper_id,
              :roof_decor_info_id,
              :entryway_decor_info_id,
              :door_decor_info_id,
              :ground_wallpaper_id,
              :music_id,
              :sky_wallpaper_id
            ]),
          loaded?: running != nil,
          players: (running && running.players) || []
        }
    end
  end

  @doc "A character's residence summary (the character pages' Housing tab), or nil."
  @spec character_residence(integer()) :: map() | nil
  def character_residence(character_id) do
    case Housing.residence_of(character_id) do
      nil -> nil
      r -> show(r.id)
    end
  end

  @doc "Add `count` decor of `decor_info_id` to a residence's crate."
  @spec grant_decor(integer(), integer(), pos_integer()) ::
          {:ok, non_neg_integer()} | {:error, term()}
  def grant_decor(residence_id, decor_info_id, count) do
    result = Housing.add_decor(residence_id, decor_info_id, count, :admin)

    Logger.info(
      "[Housing] admin granted #{count} x decor #{decor_info_id} to residence #{residence_id}: #{inspect(result)}"
    )

    result
  end

  @doc "Remove a decor (crated or placed) from a residence."
  @spec remove_decor(integer(), integer()) :: :ok | {:error, term()}
  def remove_decor(residence_id, decor_id) do
    case Housing.call_zone(residence_id, {:remove_decor, decor_id}) do
      {:error, :not_running} ->
        safe(fn -> Db.delete_decor(residence_id, [decor_id]) end) || {:error, :database}

      other ->
        other
    end
  end

  @doc "Reset a residence (decor deleted, or crated with `keep_decor: true`; default remodel, name and plots)."
  @spec reset(integer(), keyword()) :: :ok | {:error, term()}
  def reset(residence_id, opts \\ []) do
    case Housing.call_zone(residence_id, {:reset, opts}) do
      {:error, :not_running} ->
        owner =
          case safe(fn -> Db.load(residence_id) end) do
            %{owner: %{name: name}} -> name
            _ -> nil
          end

        Housing.reset_rows(residence_id, owner, opts)

      other ->
        other
    end
  end

  @doc "Set a residence's privacy (0 public .. 3 private)."
  @spec set_privacy(integer(), 0..3) :: :ok | {:error, term()}
  def set_privacy(residence_id, level) do
    cond do
      not Rules.privacy_level?(level) ->
        {:error, :invalid_level}

      true ->
        case Housing.call_zone(residence_id, {:privacy, level}) do
          {:error, :not_running} ->
            case safe(fn -> Db.update(residence_id, %{privacy_level: level}) end) do
              {:ok, _} -> :ok
              _ -> {:error, :database}
            end

          other ->
            other
        end
    end
  end

  @doc """
  A plot's plug upkeep for the portal: `:none` (no plug or no upkeep), `{:running,
  seconds_left}` or `:decayed` (it needs repair).
  """
  @spec upkeep(map()) :: :none | :decayed | {:running, non_neg_integer()}
  def upkeep(%{plug_item_id: plug} = plot) when plug > 0 do
    cond do
      Plugs.upkeep(Data.plug(plug)) == nil -> :none
      not Rules.built?(plot.build_state) -> :none
      match?(%DateTime{}, Map.get(plot, :upkeep_expires_at)) ->
        left = DateTime.diff(plot.upkeep_expires_at, DateTime.utc_now())
        if left > 0, do: {:running, left}, else: :decayed

      true ->
        :none
    end
  end

  def upkeep(_plot), do: :none

  @doc """
  Repair a plot's plug without its upkeep cost (a GM action): the plug's upkeep
  period starts again. Through the residence's zone when it runs, else in the
  database.
  """
  @spec repair_plug(integer(), non_neg_integer()) :: :ok | {:error, term()}
  def repair_plug(residence_id, index) do
    case Housing.call_zone(residence_id, {:admin_repair, index}) do
      {:error, :not_running} ->
        with %{} = plot <- safe(fn -> Db.load(residence_id) end) |> plot_of(index),
             %{} = plug <- Data.plug(plot.plug_item_id),
             %{seconds: seconds} <- Plugs.upkeep(plug),
             at = DateTime.utc_now() |> DateTime.add(seconds, :second) |> DateTime.truncate(:second),
             :ok <- Db.put_plot(residence_id, index, %{upkeep_expires_at: at}) do
          :ok
        else
          _ -> {:error, :no_upkeep}
        end

      other ->
        other
    end
  end

  defp plot_of(%{plots: plots}, index), do: Enum.find(plots, &(&1.index == index))
  defp plot_of(_, _), do: nil

  @doc "Send an online character (a GM) into a residence, at its entrance, whatever its privacy."
  @spec teleport_into(integer(), integer()) :: :ok | {:error, term()}
  def teleport_into(character_id, residence_id) do
    cond do
      not Services.online?(character_id) ->
        {:error, :offline}

      safe(fn -> Db.get(residence_id) end) == nil ->
        {:error, :not_found}

      true ->
        Services.run(character_id, fn state ->
          {packets, state} = Housing.enter(state, residence_id, :admin)
          result = if state.session_data[:pending_teleport], do: :ok, else: {:error, :refused}
          {result, Enum.map(packets, &encoded/1), state}
        end)
    end
  end

  defp encoded({opcode, payload} = p) when is_atom(opcode) and is_binary(payload), do: p
  defp encoded(packet), do: Housing.encode(packet)

  # The house as the client is told about it: the plug's HousingResidenceInfo
  # row and the roof, entryway, door (with names) and wallpaper.
  defp exterior(row) do
    parts = row |> Residence.from_db() |> Exterior.parts()

    names =
      Map.new([:roof, :entryway, :door], fn k ->
        {k, if(parts[k] > 0, do: Data.name(Data.decor(parts[k])), else: "")}
      end)

    Map.put(parts, :names, names)
  end

  defp safe(fun) do
    fun.()
  rescue
    _ -> nil
  catch
    :exit, _ -> nil
  end
end
