defmodule BezgelorProtocol.Handler.CastSpellHandler do
  @moduledoc """
  Handles ClientCastSpell (0x009A) and ClientCastSpellContinuous (0x04DB).

  Layouts (NexusForever):

  ```
  ClientCastSpell:           ClientSpellCastUniqueId uint32, BagIndex uint16,
                             TargetUnitId uint32, ButtonPressed bit
  ClientCastSpellContinuous: BagIndex uint16, TargetUnitId uint32, ButtonPressed bit
  ```

  The client never names a spell: BagIndex is a slot of the Ability inventory,
  whose item is the Spell4Base (see `BezgelorProtocol.AbilityPackets`). The cast
  itself runs in the player's zone instance (`Zone.Instance.cast_spell/3`).
  A ClientCastSpell's cast is answered with ServerSpellConfirmCast rather than
  ServerSpellStart (`confirm_cast`, see `confirm_cast?/1`).

  Like NexusForever, a release (ButtonPressed = false) doesn't cast; it goes to
  the zone as a release (`Zone.Instance.release_spell/3`), which fires a
  charging ChargeRelease spell (Charged Shot) and is otherwise ignored.
  """

  @behaviour BezgelorProtocol.Handler
  @compile {:no_warn_undefined, [BezgelorWorld.Zone.Instance, BezgelorWorld.BugReport.Activity]}

  alias BezgelorProtocol.{AbilityPackets, Opcode, PacketReader}
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  @impl true
  def handle(payload, state), do: handle_cast_packet(:client_cast_spell, payload, state)

  @doc "Parse a cast packet for the given opcode."
  @spec read(atom(), binary()) :: {:ok, map()} | {:error, term()}
  def read(:client_cast_spell, payload) do
    reader = PacketReader.new(payload)

    with {:ok, client_cast_id, reader} <- PacketReader.read_uint32(reader),
         {:ok, rest} <- read_common(reader) do
      {:ok, Map.put(rest, :client_cast_id, client_cast_id)}
    end
  end

  def read(:client_cast_spell_continuous, payload) do
    with {:ok, rest} <- read_common(PacketReader.new(payload)),
         do: {:ok, Map.put(rest, :client_cast_id, 0)}
  end

  defp read_common(reader) do
    with {:ok, bag_index, reader} <- PacketReader.read_uint16(reader),
         {:ok, target_id, reader} <- PacketReader.read_uint32(reader),
         {:ok, pressed, _reader} <- PacketReader.read_bit(reader) do
      {:ok, %{bag_index: bag_index, target_id: target_id, button_pressed: pressed == 1}}
    end
  end

  @doc false
  # Shared by CastSpellContinuousHandler (handlers aren't told their opcode).
  def handle_cast_packet(opcode, payload, state) do
    case read(opcode, payload) do
      {:ok, %{button_pressed: false} = cast} ->
        release(cast, state)

      {:ok, cast} ->
        dispatch(cast, state)

      {:error, reason} ->
        Logger.warning("[Cast] Failed to parse #{Opcode.name(opcode)}: #{inspect(reason)}")
        {:ok, state}
    end
  end

  defp release(cast, state) do
    session = state.session_data

    with base when is_integer(base) <- Enum.at(session[:abilities] || [], cast.bag_index),
         world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      ZoneInstance.release_spell({world_id, session[:instance_id] || 1}, guid, base)
    end

    {:ok, state}
  end

  defp dispatch(cast, state) do
    session = state.session_data

    with base when is_integer(base) <- ability_at(session, cast.bag_index),
         world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      # combat.cast: a per-minute rollup per character (a debug row while toggled on).
      Bezgelor.Events.emit(:combat_cast, %{
        character_id: session[:character_id],
        world_id: world_id,
        instance_id: session[:instance_id] || 1,
        spell4_base_id: base,
        target: cast.target_id
      })

      # The last casts, for a bug report's context (BezgelorWorld.BugReport.Activity).
      BezgelorWorld.BugReport.Activity.cast(session[:character_id], base, cast.target_id)

      ZoneInstance.cast_spell({world_id, session[:instance_id] || 1}, guid, %{
        spell4_base_id: base,
        tier: 1,
        target_id: cast.target_id,
        client_cast_id: cast.client_cast_id,
        confirm_cast: confirm_cast?(cast)
      })
    else
      _ -> Logger.debug("[Cast] Ignoring cast for unknown ability slot #{cast.bag_index}")
    end

    {:ok, state}
  end

  # The client made its own spell object for a ClientCastSpell (it carries the object's id,
  # ClientSpellCastUniqueId): the cast is answered with ServerSpellConfirmCast
  # (`BezgelorWorld.Spell.Caster`, #393). ClientCastSpellContinuous carries no id. Turned off
  # with `config :bezgelor_world, confirm_own_casts: false` (ServerSpellStart, as NexusForever).
  defp confirm_cast?(%{client_cast_id: id}) when is_integer(id) and id > 0,
    do: Application.get_env(:bezgelor_world, :confirm_own_casts, true) == true

  defp confirm_cast?(_cast), do: false

  # Class abilities fill the Ability slots from 0, mount spells from
  # AbilityPackets.mount_slot_base(), the recall spells (the Recall button, Recall: House,
  # the housing bar's Escape) from AbilityPackets.system_slot_base().
  defp ability_at(session, bag_index) do
    mount_base = AbilityPackets.mount_slot_base()
    system_base = AbilityPackets.system_slot_base()

    cond do
      bag_index >= system_base ->
        Enum.at(AbilityPackets.system_abilities(), bag_index - system_base)

      bag_index >= mount_base ->
        Enum.at(session[:mount_abilities] || [], bag_index - mount_base)

      true ->
        Enum.at(session[:abilities] || [], bag_index)
    end
  end
end
