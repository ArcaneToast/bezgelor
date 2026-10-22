defmodule BezgelorWorld.GmActions do
  @moduledoc """
  Tester actions that both the typed commands (`BezgelorWorld.Handler.ClientChatHandler`) and the
  Field Kit addon (`BezgelorWorld.FieldKit`) run. Each returns a result, not text: the caller
  words it (a chat line, or a typed reply). Permission checks stay with the caller
  (`ClientChatHandler.authorize/5`).

  All of them run in the player's connection process: `session` is its `session_data`, `state` the
  whole connection state.
  """

  alias BezgelorProtocol.Teleport
  alias BezgelorWorld.Quest.Experience
  alias BezgelorWorld.Zone.Instance

  # ExpReason.Cheat
  @xp_reason_cheat 1
  @max_level 50

  @doc "The player's zone instance `{world_id, instance_id}` and guid, or `:error` outside the world."
  @spec zone(map()) :: {:ok, {non_neg_integer(), non_neg_integer()}, non_neg_integer()} | :error
  def zone(session) do
    with world_id when is_integer(world_id) <- session[:world_id],
         guid when is_integer(guid) <- session[:entity_guid] do
      {:ok, {world_id, session[:instance_id] || 1}, guid}
    else
      _ -> :error
    end
  end

  @doc """
  Raise (or set) the player's level: grant the experience the level needs, so the level-up path
  (stats, abilities) runs. NexusForever sets the level directly. `{:ok, level}`, or
  `{:error, :invalid_level | :not_in_world}`.
  """
  @spec set_level(map(), integer()) ::
          {:ok, pos_integer()} | {:error, :invalid_level | :not_in_world}
  def set_level(session, level) when is_integer(level) and level >= 1 and level <= @max_level do
    with {:ok, zone, guid} <- zone_or_error(session),
         min when is_integer(min) <- Experience.min_xp_for_level(level) do
      Instance.grant_xp_to(zone, guid, min, @xp_reason_cheat)
      {:ok, level}
    else
      {:error, _} = error -> error
      _ -> {:error, :invalid_level}
    end
  end

  def set_level(_session, _level), do: {:error, :invalid_level}

  @doc "Grant experience. `{:ok, amount}` or `{:error, :invalid_amount | :not_in_world}`."
  @spec grant_xp(map(), integer()) ::
          {:ok, pos_integer()} | {:error, :invalid_amount | :not_in_world}
  def grant_xp(session, amount) when is_integer(amount) and amount > 0 do
    with {:ok, zone, guid} <- zone_or_error(session) do
      Instance.grant_xp(zone, guid, amount, @xp_reason_cheat)
      {:ok, amount}
    end
  end

  def grant_xp(_session, _amount), do: {:error, :invalid_amount}

  @doc """
  Teleport the player as a GM command does (`BezgelorProtocol.Teleport.teleport_to/2` with source
  `:gm`): `{:ok, packets, state}` or `{:error, reason, packets, state}`.
  """
  @spec teleport(map(), map()) :: {:ok, list(), map()} | {:error, atom(), list(), map()}
  def teleport(state, location), do: Teleport.teleport_to(state, Map.put(location, :source, :gm))

  @doc "The plain-language reason a GM teleport was refused, or nil when there is nothing to say."
  @spec teleport_refusal(atom(), map()) :: String.t() | nil
  def teleport_refusal(:pending, _location),
    do: "You have a pending teleport! Please wait to use this command."

  def teleport_refusal(:dead, _location), do: "You can't teleport while dead."

  def teleport_refusal(:invalid_world, location),
    do: "#{location.world_id} is not a valid world id!"

  def teleport_refusal(_reason, _location), do: nil

  defp zone_or_error(session) do
    case zone(session) do
      {:ok, zone, guid} -> {:ok, zone, guid}
      :error -> {:error, :not_in_world}
    end
  end
end
