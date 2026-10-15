defmodule BezgelorWorld.Memory.Records do
  @moduledoc """
  Recording a memory (`/c remember`, docs/design/player-commands.md): the one place that checks
  the rate limit, captures the context, stores the row, emits `memory.recorded` and logs it.

  ## What is stored

  The text (up to 500 letters), the account and character, the world, zone, instance and
  position, the target (creature id and name), the nearest boss or encounter
  (`BezgelorWorld.Memory.Encounters`), the quest the player named, the server version and the
  light context of `BezgelorWorld.BugReport.Context.basics/2`. Not chat, e-mail or IP.

  ## Rate limit (designed values)

  Per account, counted from the stored rows so it survives restarts and several characters:
  at least `min_gap_s` seconds between two memories (default 20) and at most `max_per_hour`
  in any hour (default 10). `config :bezgelor_world, :memories, min_gap_s: .., max_per_hour: ..`.
  """

  alias BezgelorDb.PlayerMemories
  alias BezgelorDb.Schema.PlayerMemory
  alias BezgelorWorld.BugReport.Context
  alias BezgelorWorld.Memory.Encounters

  require Logger

  @default_min_gap_s 20
  @default_max_per_hour 10

  @doc "The rate limit in force: `%{min_gap_s: .., max_per_hour: ..}`."
  @spec limits() :: %{min_gap_s: pos_integer(), max_per_hour: pos_integer()}
  def limits do
    config = Application.get_env(:bezgelor_world, :memories, [])

    %{
      min_gap_s: Keyword.get(config, :min_gap_s, @default_min_gap_s),
      max_per_hour: Keyword.get(config, :max_per_hour, @default_max_per_hour)
    }
  end

  @doc "May an account record a memory now? `:ok` or `{:error, :too_soon | :rate_limited}`."
  @spec check_rate(integer(), DateTime.t()) :: :ok | {:error, :too_soon | :rate_limited}
  def check_rate(account_id, now \\ DateTime.utc_now()) do
    %{min_gap_s: gap, max_per_hour: per_hour} = limits()

    cond do
      PlayerMemories.count_since(account_id, DateTime.add(now, -3600, :second)) >= per_hour -> {:error, :rate_limited}
      too_soon?(PlayerMemories.last_recorded_at(account_id), now, gap) -> {:error, :too_soon}
      true -> :ok
    end
  end

  defp too_soon?(nil, _now, _gap), do: false
  defp too_soon?(last, now, gap), do: DateTime.diff(now, last, :second) < gap

  @doc """
  Record `attrs` (`:text`, optional `:quest_id`) for the player whose connection session is
  `session`. `opts` (tests): `:now`, `:context` (replaces the captured one), `:entity_lookup`.
  Returns `{:ok, memory}` or `{:error, :too_soon | :rate_limited | :empty | :too_long | :no_account | :invalid}`.
  """
  @spec record(map(), map(), keyword()) :: {:ok, PlayerMemory.t()} | {:error, atom()}
  def record(session, attrs, opts \\ []) do
    account_id = session[:account_id]
    text = attrs |> Map.get(:text, "") |> to_string() |> String.trim()

    with :ok <- check_account(account_id),
         :ok <- check_text(text),
         :ok <- check_rate(account_id, Keyword.get(opts, :now, DateTime.utc_now())) do
      store(session, attrs, text, opts)
    else
      {:error, reason} = error ->
        Logger.warning("[Memory] memory refused: #{reason}")
        Bezgelor.Events.emit(:memory_refused, %{account_id: account_id, character_id: session[:character_id], reason: reason})
        error
    end
  end

  defp check_account(account_id) when is_integer(account_id), do: :ok
  defp check_account(_), do: {:error, :no_account}

  defp check_text(""), do: {:error, :empty}
  defp check_text(text), do: if(String.length(text) > PlayerMemory.max_text(), do: {:error, :too_long}, else: :ok)

  defp store(session, attrs, text, opts) do
    context =
      Keyword.get_lazy(opts, :context, fn ->
        Context.basics(session, Keyword.take(opts, [:now, :entity_lookup]) ++ [quest_id: attrs[:quest_id]])
      end)
      |> with_places(session)

    target = context["target"] || %{}
    encounter = context["encounter"] || %{}
    {x, y, z} = split(context["position"])

    row = %{
      account_id: session[:account_id],
      character_id: session[:character_id],
      character_name: session[:character_name],
      text: text,
      world_id: get_in(context, ["world", "world_id"]) || session[:world_id],
      zone_id: get_in(context, ["world", "zone_id"]) || session[:zone_id],
      instance_id: session[:instance_id],
      position_x: x,
      position_y: y,
      position_z: z,
      target_creature_id: target["creature_id"],
      target_name: target["name"],
      encounter_id: encounter["id"],
      encounter_name: encounter["name"],
      encounter_creature_id: encounter["creature_id"],
      quest_id: attrs[:quest_id],
      server_version: get_in(context, ["server", "version"]),
      context: context
    }

    case PlayerMemories.create(row) do
      {:ok, memory} ->
        Logger.info(
          "[Memory] memory #{memory.id} recorded (zone #{memory.zone_id}" <>
            if(memory.target_creature_id, do: ", creature #{memory.target_creature_id}", else: "") <>
            if(memory.quest_id, do: ", quest #{memory.quest_id}", else: "") <> ")"
        )

        Bezgelor.Events.emit(:memory_recorded, %{
          account_id: memory.account_id,
          character_id: memory.character_id,
          memory_id: memory.id,
          zone_id: memory.zone_id,
          target_creature_id: memory.target_creature_id,
          quest_id: memory.quest_id,
          encounter_id: memory.encounter_id,
          length: String.length(text)
        })

        {:ok, memory}

      {:error, changeset} ->
        Logger.warning("[Memory] memory could not be stored: #{inspect(changeset.errors)}")
        {:error, :invalid}
    end
  end

  # The zone's name and the nearest boss, from the data.
  defp with_places(context, session) do
    zone_id = get_in(context, ["world", "zone_id"]) || session[:zone_id]
    world_id = get_in(context, ["world", "world_id"]) || session[:world_id]

    zone_name =
      case zone_id && BezgelorData.get_zone_with_name(zone_id) do
        {:ok, %{name: name}} when name != "" -> name
        _ -> nil
      end

    position = with [x, y, z] <- context["position"], do: {x, y, z}, else: (_ -> nil)
    encounter = Encounters.nearest(world_id, position, get_in(context, ["target", "creature_id"]))

    context
    |> Map.update("world", %{"zone_name" => zone_name}, &Map.put(&1, "zone_name", zone_name))
    |> Map.put("encounter", encounter && Map.new(encounter, fn {k, v} -> {to_string(k), v} end))
    |> Jason.encode!()
    |> Jason.decode!()
  end

  defp split([x, y, z]), do: {x, y, z}
  defp split(_), do: {nil, nil, nil}
end
