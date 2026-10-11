defmodule BezgelorWorld.Teleport do
  @moduledoc """
  Teleporting a player from outside its connection process (a zone instance
  performing a spell's Teleport/RapidTransport effect, a quest script, ...).

  The teleport itself runs in the player's connection
  (`BezgelorProtocol.Teleport`, NexusForever `Player.TeleportTo`): these
  functions send it `{:teleport_to, location}`.

  ## World locations

  WorldLocation2 entries (`world_locations.json`) give a world, WorldZone,
  position and facing quaternion; `BezgelorProtocol.Teleport.world_location/1`
  turns one into a location (facing via NexusForever `ToEuler`).
  """

  alias BezgelorProtocol.Teleport, as: Flow

  @type location :: Flow.location()

  @doc "Ask the player's connection to teleport to `location`."
  @spec request(pid(), location()) :: :ok
  def request(connection, location) when is_pid(connection) do
    send(connection, {:teleport_to, location})
    :ok
  end

  @doc "Teleport to WorldLocation2 `id` (facing as the entry says)."
  @spec to_world_location(pid(), non_neg_integer()) :: :ok | {:error, :invalid_location}
  def to_world_location(connection, id) do
    case Flow.world_location(id) do
      {:ok, location} -> request(connection, location)
      :error -> {:error, :invalid_location}
    end
  end

  @doc "Teleport to a position; `rotation` nil keeps the player's facing."
  @spec to_position(pid(), non_neg_integer(), {float(), float(), float()}, tuple() | nil) ::
          :ok | {:error, :invalid_world}
  def to_position(connection, world_id, position, rotation \\ nil) do
    if Flow.valid_world?(world_id),
      do: request(connection, %{world_id: world_id, position: position, rotation: rotation}),
      else: {:error, :invalid_world}
  end
end
