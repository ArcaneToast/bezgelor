defmodule BezgelorWorld.Instances.Admin do
  @moduledoc """
  The admin portal's view of instanced maps (F4), through `BezgelorWorld.Portal`:
  running instances with their owners, players and saved characters; a
  character's lockouts and where it is; resetting an instance or a lockout;
  sending an online player into an instance. The portal writes the audit log.
  """

  alias BezgelorWorld.{Instances, Services}
  alias BezgelorWorld.Instances.Rules

  require Logger

  @doc """
  Running instances: `%{key, world_id, instance_id, world_name, kind, owner
  (label), difficulty, prime_level, players: [%{id, name}], saved: [%{id,
  name}], defeated, max_players, empty_for_s}` by world then instance.
  """
  @spec list() :: [map()]
  def list do
    now = System.monotonic_time(:millisecond)

    Instances.list()
    |> Enum.map(fn i ->
      %{
        key: i.key,
        world_id: i.world_id,
        instance_id: i.instance_id,
        world_name: world_name(i.world_id),
        kind: i.kind,
        owner: owner_label(i.owner),
        difficulty: if(i.difficulty == 1, do: "Veteran", else: "Normal"),
        prime_level: i.prime_level,
        players: Enum.map(Map.keys(i.occupants), &%{id: &1, name: name(&1)}),
        loading: map_size(i.reserved),
        saved: saved(i.instance_id),
        defeated: i.defeated,
        max_players: i.max_players,
        lockout: i.lockout,
        empty_for_s: if(i.empty_since, do: div(now - i.empty_since, 1000))
      }
    end)
    |> Enum.sort_by(&{&1.world_id, &1.instance_id})
  end

  defp saved(instance_id) do
    for l <- safe(fn -> BezgelorDb.Instances.lockouts_for_instance(instance_id) end) || [],
        do: %{id: l.character_id, name: name(l.character_id)}
  end

  @doc """
  A character's instance state: its unexpired lockouts, its return location,
  and the instance it is in (online) or logged out in.
  """
  @spec character_state(integer()) :: map()
  def character_state(character_id) do
    lockouts =
      for l <- safe(fn -> BezgelorDb.Instances.lockouts(character_id) end) || [] do
        %{
          world_id: l.world_id,
          world_name: world_name(l.world_id),
          difficulty: l.difficulty,
          instance_id: l.instance_id,
          prime_level: l.prime_level,
          encounters: l.encounters,
          expires_at: l.expires_at
        }
      end

    ret = safe(fn -> BezgelorDb.Instances.get_return(character_id) end)

    current =
      case Instances.Manager.call({:instance_of, character_id}) do
        %{key: key, kind: kind} -> %{key: key, kind: kind, world_name: world_name(elem(key, 0))}
        _ -> nil
      end

    %{
      lockouts: lockouts,
      return: ret && %{world_id: ret.world_id, position: ret.position, logged_out_in: ret.instance_id && {ret.instance_world_id, ret.instance_id}},
      current: current,
      online?: Services.online?(character_id)
    }
  end

  @doc "Remove a character's lockout to a world (one difficulty, or all)."
  @spec reset_lockout(integer(), integer(), integer() | nil) :: {:ok, non_neg_integer()} | {:error, term()}
  def reset_lockout(character_id, world_id, difficulty \\ nil) do
    case safe(fn -> BezgelorDb.Instances.delete_lockout(character_id, world_id, difficulty) end) do
      n when is_integer(n) ->
        Logger.info("[Instance] admin removed #{n} lockout(s) of character #{character_id} to world #{world_id}")
        :telemetry.execute([:bezgelor, :instance, :lockout_reset], %{count: n}, %{world_id: world_id})
        {:ok, n}

      _ ->
        {:error, :database}
    end
  end

  @doc "Reset a running instance: its players go to their return locations; `lockouts: true` also clears its saves."
  @spec reset_instance({integer(), integer()}, keyword()) :: :ok | {:error, term()}
  def reset_instance(key, opts \\ []), do: Instances.force_reset(key, opts)

  @doc """
  Send an online character into an instance of `world_id` (its group's or its
  own; `instance_id` to join a given one), at the entrance. Runs in the
  character's connection.
  """
  @spec teleport_into(integer(), integer(), map()) :: :ok | {:error, term()}
  def teleport_into(character_id, world_id, opts \\ %{}) do
    cond do
      not Rules.instanced?(world_id) ->
        {:error, :not_instanced}

      not Services.online?(character_id) ->
        {:error, :offline}

      true ->
        Services.run(character_id, fn state ->
          {packets, state} = Instances.teleport_in(state, world_id, Map.put_new(opts, :bypass_limit, true))
          result = if state.session_data[:pending_teleport], do: :ok, else: {:error, :refused}
          {result, packets, state}
        end)
    end
  end

  defp owner_label({:group, gid}) do
    leader =
      case BezgelorWorld.Group.Manager.loot_settings(gid) do
        %{leader: cid} -> " (leader #{name(cid)})"
        _ -> ""
      end

    "Group #{gid}#{leader}"
  end

  defp owner_label({:solo, cid}), do: name(cid)
  defp owner_label(other), do: inspect(other)

  defp name(character_id) do
    case safe(fn -> BezgelorDb.Characters.get_character(character_id) end) do
      %{name: name} -> name
      _ -> "##{character_id}"
    end
  end

  @doc "A world's name (WorldZone/World text), or its asset name."
  @spec world_name(integer()) :: String.t()
  def world_name(world_id) do
    case BezgelorData.Instances.for_world(world_id) do
      %{"name" => name} ->
        name

      _ ->
        case BezgelorData.Store.get_world(world_id) do
          {:ok, %{assetPath: path}} -> path |> String.split(["\\", "/"]) |> List.last()
          _ -> "World #{world_id}"
        end
    end
  end

  defp safe(fun) do
    fun.()
  rescue
    _ -> nil
  catch
    :exit, _ -> nil
  end
end
