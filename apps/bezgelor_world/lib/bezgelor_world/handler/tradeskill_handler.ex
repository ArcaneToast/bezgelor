defmodule BezgelorWorld.Handler.TradeskillHandler.Macros do
  @moduledoc false

  defmacro message(name, opcode) do
    quote do
      defmodule unquote(name) do
        @moduledoc false
        @behaviour BezgelorProtocol.Handler

        @impl true
        def handle(payload, state),
          do: BezgelorWorld.Handler.TradeskillHandler.handle(unquote(opcode), payload, state)
      end
    end
  end
end

defmodule BezgelorWorld.Handler.TradeskillHandler do
  @moduledoc """
  The client's tradeskill, crafting and supply satchel messages (none handled
  by NexusForever except the satchel moves). Each is parsed by
  `Packets.World.ClientTradeskills`, checked for a player in the world, and
  run in the player's connection process (so one player's crafts are
  serial):

  - learning at a trainer: `BezgelorWorld.Tradeskills.learn/3`;
  - crafting: `BezgelorWorld.Crafting` (auto-craft, start, additive,
    complete, abandon);
  - the supply satchel: `BezgelorWorld.SupplySatchel.Moves`;
  - talents (ClientTradeskillPickTalent / ResetTalents): refused and logged,
    the talent tree is not built yet.
  """

  import BezgelorWorld.Handler.TradeskillHandler.Macros

  alias BezgelorProtocol.Packets.World.ClientTradeskills
  alias BezgelorWorld.{Crafting, Housing, Tradeskills}
  alias BezgelorWorld.SupplySatchel.Moves

  require Logger

  message(Learn, :client_tradeskill_learn)
  message(PickTalent, :client_tradeskill_pick_talent)
  message(ResetTalents, :client_tradeskill_reset_talents)
  message(AutoCraft, :client_crafting_craft_item_auto_craft)
  message(CraftItem, :client_crafting_craft_item)
  message(Additive, :client_crafting_additive)
  message(SimpleCraft, :client_crafting_simple_craft)
  message(ComplexCraft, :client_crafting_complex_craft)
  message(Abandon, :client_crafting_abandon)
  message(MoveToSatchel, :client_item_move_to_supply_satchel)
  message(MoveFromSatchel, :client_item_move_from_supply_satchel)

  @doc "Every opcode this handler serves, with its module (for HandlerRegistration)."
  def registrations do
    [
      {:client_tradeskill_learn, Learn},
      {:client_tradeskill_pick_talent, PickTalent},
      {:client_tradeskill_reset_talents, ResetTalents},
      {:client_crafting_craft_item_auto_craft, AutoCraft},
      {:client_crafting_craft_item, CraftItem},
      {:client_crafting_additive, Additive},
      {:client_crafting_simple_craft, SimpleCraft},
      {:client_crafting_complex_craft, ComplexCraft},
      {:client_crafting_abandon, Abandon},
      {:client_item_move_to_supply_satchel, MoveToSatchel},
      {:client_item_move_from_supply_satchel, MoveFromSatchel}
    ]
  end

  @doc false
  def handle(opcode, payload, state) do
    with {:ok, message} <- ClientTradeskills.read(opcode, payload),
         %{id: cid} = stored when is_integer(cid) <- state.session_data[:character],
         true <- state.session_data[:entity_guid] != nil do
      # The session's character may be a schema struct: a plain map for the rest.
      character = %{id: cid, name: Map.get(stored, :name), level: Map.get(stored, :level, 1)}
      Logger.metadata(character_id: cid, character: character.name)
      Logger.debug("[Tradeskill] #{opcode} from #{character.name}: #{inspect(message, limit: 12)}")
      ctx = %{character: character, session: state.session_data}
      ctx |> run(opcode, message) |> reply(state)
    else
      {:error, reason} ->
        Logger.warning("[Tradeskill] could not read #{opcode}: #{inspect(reason)}")
        {:ok, state}

      _ ->
        Logger.warning("[Tradeskill] #{opcode} outside the world")
        {:ok, state}
    end
  end

  @doc false
  def run(ctx, :client_tradeskill_learn, %{learn: learn, drop: drop}),
    do: Tradeskills.learn(ctx.character, learn, drop)

  def run(ctx, opcode, message) when opcode in [:client_tradeskill_pick_talent, :client_tradeskill_reset_talents] do
    Logger.warning("[Tradeskill] #{ctx.character[:name]} #{opcode} #{inspect(message)}: refused, the talent tree is not built yet")
    Bezgelor.Events.emit(:tradeskill_refused, %{character_id: ctx.character.id, reason: :talents_not_built})
    {:error, :talents_not_built}
  end

  def run(ctx, :client_crafting_craft_item_auto_craft, message), do: Crafting.auto_craft(ctx, message)
  def run(ctx, :client_crafting_craft_item, message), do: Crafting.start(ctx, message)
  def run(ctx, :client_crafting_additive, message), do: Crafting.add_additive(ctx, message)
  def run(ctx, :client_crafting_simple_craft, message), do: ctx |> Crafting.complete(:grid, station(message)) |> or_fail(ctx, message)
  def run(ctx, :client_crafting_complex_craft, message), do: ctx |> Crafting.complete(:circuit, station(message)) |> or_fail(ctx, message)
  def run(ctx, :client_crafting_abandon, _message), do: Crafting.abandon(ctx)
  def run(ctx, :client_item_move_to_supply_satchel, message), do: Moves.to_satchel(ctx.character, message)
  def run(ctx, :client_item_move_from_supply_satchel, message), do: Moves.from_satchel(ctx.character, message)

  # A refused completion still ends the client's craft (its window waits for
  # ServerCraftingFinish): a fail with no item and no XP (designed).
  defp or_fail({:ok, _} = ok, _ctx, _message), do: ok

  defp or_fail({:error, _reason}, ctx, message) do
    BezgelorDb.Tradeskills.put_current_craft(ctx.character.id, nil)
    {:ok, [%BezgelorProtocol.Packets.World.Tradeskills.ServerCraftingFinish{pass: false, schematic_id: message.schematic_id}]}
  end

  # A station unit id of 0 means "the one the craft started at".
  defp station(%{station_unit_id: 0} = m), do: %{m | station_unit_id: nil}
  defp station(m), do: m

  defp reply({:ok, []}, state), do: {:ok, state}
  defp reply({:ok, packets}, state), do: {:reply_multi_world_encrypted, Enum.map(packets, &Housing.encode/1), state}
  defp reply({:error, _reason}, state), do: {:ok, state}
end
