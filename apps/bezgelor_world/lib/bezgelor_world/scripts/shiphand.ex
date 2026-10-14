defmodule BezgelorWorld.Scripts.Shiphand do
  @moduledoc """
  What the shiphand missions have in common: the 1 to 5 player instanced missions the group finder runs (the final client
  calls them expeditions): They Came from Fragment Zero!, Infestation, Rage Logic, Space Madness, Deep Space Exploration and
  The Gauntlet. (Evil from the Ether and Outpost M-13 are the older scripts of the same shape.)

  NexusForever's script for each is an `EventBaseContentMapScript` with one line: create the map's public event on load, put
  every player on its team, finish the match when the event finishes. All the gameplay is in the event's objectives (client
  data) and the creatures of its phases. So here a shiphand is

    * its **event definition** (`public_event_expeditions.json`): the order of the objectives, which creature completes which,
      which phase begins when (`BezgelorWorld.PublicEvent`);
    * its **instance document** (`instances/<slug>.json`): the creatures of each phase, the bosses' encounter scripts, the
      entrance (`tools/research/shiphand_<name>.py` writes both);
    * a **map script** (one `use BezgelorWorld.Scripts.Shiphand, world: ..., event: ..., name: ...`): starts the event on load,
      reports its end to the group finder, counts the group's deaths, emits `instance.completed` per player;
    * an **event script** per mission for what the data cannot say: `phase/3` spawns a phase's creatures and the mission's own
      actions follow.

  Logging `[Shiphand]`; telemetry `[:bezgelor, :shiphand, :started | :finished]`; event stream `instance.completed`.
  """

  require Logger

  alias BezgelorWorld.Script.Context
  alias BezgelorWorld.Scripts.Expedition

  defmacro __using__(opts) do
    world = Keyword.fetch!(opts, :world)
    event = Keyword.fetch!(opts, :event)
    name = Keyword.fetch!(opts, :name)
    # the event started on load when it is not the mission's own (Rage Logic's vehicle choice, event 213, comes before event 214)
    start = Keyword.get(opts, :start, event)

    quote do
      use BezgelorWorld.Script, map: unquote(world)

      alias BezgelorWorld.Scripts.Shiphand

      @shiphand_world unquote(world)
      @shiphand_event unquote(event)
      @shiphand_name unquote(name)
      @shiphand_start unquote(start)

      @doc "The mission's public event."
      def public_event, do: @shiphand_event

      @impl true
      def on_load(ctx), do: Shiphand.load(ctx, @shiphand_world, @shiphand_start, @shiphand_name)

      @impl true
      def on_public_event_finish(@shiphand_event, result, ctx), do: Shiphand.finish(ctx, @shiphand_world, @shiphand_event, @shiphand_name, result)
      def on_public_event_finish(_event, _result, _ctx), do: :ok

      @impl true
      def on_unit_death(%{type: :player}, _killer, ctx), do: Shiphand.player_died(ctx)
      def on_unit_death(_unit, _killer, _ctx), do: :ok

      defoverridable on_load: 1, on_public_event_finish: 3, on_unit_death: 3
    end
  end

  @doc "On load: start the mission's public event; the state is the start time and the group's deaths."
  def load(ctx, world, event, name) do
    instance = Context.instance(ctx)
    Logger.info("[Shiphand] #{name} started (#{inspect(instance && instance.owner)})", zone_id: world)
    :telemetry.execute([:bezgelor, :shiphand, :started], %{count: 1}, %{world_id: world, event_id: event, name: name})
    {[{:public_event, :start, event}], %{started_at: Context.now(ctx), deaths: 0}}
  end

  @doc "A player died: counted (the medal and the completion event carry it)."
  def player_died(ctx) do
    s = Context.state(ctx) || %{}
    {[], Map.put(s, :deaths, (s[:deaths] || 0) + 1)}
  end

  @doc "The mission ended: the group finder is told, `instance.completed` goes out for each player."
  def finish(ctx, world, event, name, result) do
    s = Context.state(ctx) || %{}
    elapsed_s = div(max(Context.now(ctx) - (s[:started_at] || Context.now(ctx)), 0), 1000)
    pe = BezgelorWorld.Zone.PublicEvents.get(ctx.z).events[event]
    medal = if pe && result == :success, do: BezgelorWorld.PublicEvent.medal_tier(pe, 0), else: 0
    points = if pe, do: BezgelorWorld.PublicEvent.medal_points(pe), else: 0
    outcome = if result == :success, do: :success, else: :failure

    for p <- Context.players(ctx) do
      Bezgelor.Events.emit(:instance_completed, %{
        character_id: p.character_id,
        world_id: world,
        difficulty: BezgelorWorld.Script.Encounter.difficulty(ctx),
        duration_s: elapsed_s,
        medal: medal,
        medal_points: points,
        deaths: s[:deaths] || 0,
        outcome: to_string(outcome)
      })
    end

    :telemetry.execute([:bezgelor, :shiphand, :finished], %{duration_s: elapsed_s, deaths: s[:deaths] || 0, medal: medal}, %{world_id: world, event_id: event, name: name, outcome: outcome})
    Logger.info("[Shiphand] #{name} finished: #{outcome}, medal #{medal}, #{elapsed_s} s, #{s[:deaths] || 0} deaths", zone_id: world)
    [{:match, :finish, outcome}]
  end

  @doc """
  The actions that bring a phase's creatures in: the instance document's spawns of that phase at the instance's difficulty
  (`Scripts.Expedition.phase_actions/3`).
  """
  def phase(world, phase, ctx), do: Expedition.phase_actions(world, phase, difficulty(ctx))

  @doc "`:normal` or `:veteran`."
  def difficulty(ctx) do
    case BezgelorWorld.Script.Encounter.difficulty(ctx) do
      "veteran" -> :veteran
      _ -> :normal
    end
  end
end
