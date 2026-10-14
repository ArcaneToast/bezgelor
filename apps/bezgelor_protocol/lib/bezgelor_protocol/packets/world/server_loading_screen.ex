defmodule BezgelorProtocol.Packets.World.ServerLoadingScreen do
  @moduledoc """
  ServerLoadingScreen (0x083C): show the loading screen for the world the player is
  already in. No fields.

  The client's handler (0x14043e580, dispatched from 0x1403ec8ea) pushes the same loading
  state that ends a ServerChangeWorld (0x1403b6de0), for the current world, with a
  minimum of 1000 ms, but without ServerChangeWorld's teardown: no `ChangeWorld` Lua
  event, the inventory and the player unit are kept, so no ServerPlayerCreate (and no
  `CharacterCreated`) has to follow. `BezgelorProtocol.Teleport` sends it for a teleport
  within the same open world. NexusForever has the model and never sends it.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  defstruct []

  @impl true
  def opcode, do: :server_loading_screen

  @impl true
  def write(%__MODULE__{}, writer), do: {:ok, writer}
end
