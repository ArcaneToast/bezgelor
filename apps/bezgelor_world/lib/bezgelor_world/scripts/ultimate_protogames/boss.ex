defmodule BezgelorWorld.Scripts.UltimateProtogames.Boss do
  @moduledoc """
  What the bosses and kits of the Ultimate Protogames (`ultimate-protogames.json`) share beyond the data-driven
  runner (`Script.Encounter`): casts with interrupt armor, and a damage burst. Research and the label of every
  value: `docs/research/2026-10-12-ultimate-protogames.md`, `docs/dungeons/ultimate-protogames.md`.

  Bound by `script.module: "UltimateProtogames.Boss"` (Bev-O-Rage, Mondo's Monstrosity, the Squirg Belcher) or used
  by the bespoke bosses (`use BezgelorWorld.Scripts.UltimateProtogames.Boss`, which makes every hook delegate here and
  stay overridable).

  ## `extra.armored`

  A list of casts that carry interrupt armor, written as data:

      {"spells": [79320], "armor": 0, "window_ms": 10300, "moo": 79329, "shield": false,
       "event": "carbonated_destruction", "name": "Carbonated Destruction",
       "fail": {"hurt_share": 0.5, "ability": "Pound"}}

  When the boss casts one of `spells` (an ability's cast), `armor` points of interrupt armor open (the spell's own
  "InterruptArmor" effect: 0 means the first interrupt gets through), `moo` becomes the Moment of Opportunity he gives
  when it does, and with `shield` he cannot be hurt while it lasts. `window_ms` is the cast (plus a little):

    * an interrupt that gets through stops the cast, closes the armor and tells the map script
      (`"mechanic"`, `%{"event" => event, "boss" => id}`) - challenges count these;
    * a cast that completes costs every player `hurt_share` of their health (the retail damage is the spell's own;
      this is what is left when it completes in a test zone) and/or starts the ability named by `fail.ability`
      (Bubbles' ground pounds), and tells the map script `event <> "_failed"`.

  ## `extra.burst`

  `{"pct": 20, "ms": 15000, "event": "burst_20"}`: when his health drops by `pct` within `ms` the map script is told
  (once per fight) - the client objective 3210 "Out of Order".

  Events (F12): `encounter.mechanic` (`name`, `mechanic`: the cast's name, `outcome`: up / interrupted / failed).
  """
  use BezgelorWorld.Script.Encounter

  alias BezgelorWorld.Script.{Context, Encounter}

  @doc "The hooks of a boss that builds on this one: each delegates here and can be overridden."
  defmacro __using__(_opts) do
    quote do
      use BezgelorWorld.Script.Encounter

      @impl true
      def on_load(ctx), do: BezgelorWorld.Scripts.UltimateProtogames.Boss.on_load(ctx)
      @impl true
      def on_enter_combat(target, ctx), do: BezgelorWorld.Scripts.UltimateProtogames.Boss.on_enter_combat(target, ctx)
      @impl true
      def on_damaged(attacker, amount, ctx), do: BezgelorWorld.Scripts.UltimateProtogames.Boss.on_damaged(attacker, amount, ctx)
      @impl true
      def on_timer(name, data, ctx), do: BezgelorWorld.Scripts.UltimateProtogames.Boss.on_timer(name, data, ctx)
      @impl true
      def on_interrupted(spell4_ids, ctx), do: BezgelorWorld.Scripts.UltimateProtogames.Boss.on_interrupted(spell4_ids, ctx)
      @impl true
      def on_evade(ctx), do: BezgelorWorld.Scripts.UltimateProtogames.Boss.on_evade(ctx)
      @impl true
      def on_death(killer, ctx), do: BezgelorWorld.Scripts.UltimateProtogames.Boss.on_death(killer, ctx)
      @impl true
      def on_signal(name, data, ctx), do: BezgelorWorld.Scripts.UltimateProtogames.Boss.on_signal(name, data, ctx)

      defoverridable on_load: 1, on_enter_combat: 2, on_damaged: 3, on_timer: 3, on_interrupted: 2, on_evade: 1, on_death: 2, on_signal: 3
    end
  end

  @doc "The state a boss of this family keeps."
  def fresh, do: %{armored: nil, damage: [], burst_fired: false}

  @impl true
  def on_load(ctx), do: Encounter.chain(super(ctx), ctx, fn ctx -> {[], Map.merge(state(ctx), fresh())} end)

  @impl true
  def on_enter_combat(target, ctx), do: super(target, ctx)

  @impl true
  def on_damaged(attacker, amount, ctx), do: Encounter.chain(super(attacker, amount, ctx), ctx, &burst/1)

  @impl true
  def on_timer({:ability, _index} = name, data, ctx) do
    result = super(name, data, ctx)

    case Enum.find_value(actions_of(result), &armored_entry(&1, ctx)) do
      nil -> result
      entry -> Encounter.chain(result, ctx, &open(&1, entry))
    end
  end

  def on_timer(:armor_end, _data, ctx), do: close(ctx)
  def on_timer(name, data, ctx), do: super(name, data, ctx)

  @impl true
  def on_interrupted(spell4_ids, ctx) do
    case state(ctx).armored do
      %{entry: entry} ->
        if Enum.any?(spell4_ids, &(&1 in entry["spells"])) do
          mechanic(ctx, entry, "interrupted")

          {[{:cancel_timer, :armor_end}, {:set_interrupt_armor, :self, -1}] ++ shield(entry, false) ++ [map_event(ctx, entry["event"])],
           %{state(ctx) | armored: nil}}
        else
          :ok
        end

      _ ->
        :ok
    end
  end

  @impl true
  def on_evade(ctx), do: Encounter.chain(super(ctx), ctx, fn ctx -> {[], Map.merge(state(ctx), fresh())} end)

  @impl true
  def on_death(killer, ctx), do: Encounter.chain(super(killer, ctx), ctx, fn ctx -> {[], Map.merge(state(ctx), fresh())} end)

  @impl true
  def on_signal(name, data, ctx), do: super(name, data, ctx)

  # -- casts with interrupt armor -------------------------------------------------------------------

  @doc "Cast `spell` now as one of the `armored` entries (a cast the module starts itself): its actions."
  def cast_armored(ctx, spell, target \\ :self) do
    case Enum.find(armored(ctx), &(spell in &1["spells"])) do
      nil -> {[{:cast, :self, spell, target}], state(ctx)}
      entry -> Encounter.chain([{:cast, :self, spell, target}], ctx, &open(&1, entry))
    end
  end

  defp armored(ctx), do: Map.get(args(ctx).extra || %{}, "armored", [])

  defp armored_entry({:cast, :self, spell, _target}, ctx), do: Enum.find(armored(ctx), &(spell in &1["spells"]))
  defp armored_entry(_action, _ctx), do: nil

  defp open(ctx, entry) do
    mechanic(ctx, entry, "up")

    moo = if entry["moo"], do: [{:set_flags, :self, %{moo_spell: entry["moo"]}}], else: []

    {[{:set_interrupt_armor, :self, entry["armor"] || 0}] ++ moo ++ shield(entry, true) ++ [{:timer, :armor_end, entry["window_ms"] || 5000}],
     %{state(ctx) | armored: %{entry: entry, since: now(ctx)}}}
  end

  # The cast completed (the window ended with the armor still up).
  defp close(ctx) do
    case state(ctx).armored do
      %{entry: entry} ->
        mechanic(ctx, entry, "failed")
        fail = entry["fail"] || %{}

        hurt =
          case fail["hurt_share"] do
            share when is_number(share) ->
              for p <- Enum.filter(Context.players(ctx), & &1.alive?), p.max_health do
                amount = if share >= 1.0, do: max(p.health || p.max_health, 1), else: max(trunc(p.max_health * share), 1)
                {:hurt, p.guid, amount, nil}
              end

            _ ->
              []
          end

        {[{:set_interrupt_armor, :self, -1}] ++ shield(entry, false) ++ hurt ++ [map_event(ctx, to_string(entry["event"]) <> "_failed")],
         %{state(ctx) | armored: nil}}
        |> then(fn {actions, s} -> trigger(fail["ability"], actions, s, ctx) end)

      _ ->
        :ok
    end
  end

  # An ability that starts when a cast completes (Bubbles' ground pounds).
  defp trigger(nil, actions, s, _ctx), do: {actions, s}

  defp trigger(name, actions, s, ctx) do
    case Enum.find(args(ctx).abilities, &(&1.name == name)) do
      nil ->
        {actions, s}

      ability ->
        more = Encounter.on_timer({:ability, ability.index}, nil, %{ctx | state: s})
        {more_actions, s} = normalize(more, s)
        {actions ++ more_actions, s}
    end
  end

  defp shield(%{"shield" => true}, on?), do: [{:set_flags, :self, %{invulnerable: on?}}]
  defp shield(_entry, _on?), do: []

  defp mechanic(ctx, entry, outcome),
    do: Bezgelor.Events.emit(:encounter_mechanic, %{character_id: nil, name: args(ctx).name, mechanic: entry["name"] || to_string(entry["event"]), outcome: outcome})

  @doc "A message to the map script: the dungeon's challenges count these."
  def map_event(ctx, event), do: {:signal, :map, "mechanic", %{"event" => to_string(event), "boss" => args(ctx).encounter_id}}

  # -- the damage burst -----------------------------------------------------------------------------

  defp burst(ctx) do
    s = state(ctx)

    with %{"pct" => pct, "ms" => ms, "event" => event} <- Map.get(args(ctx).extra || %{}, "burst"),
         false <- s.burst_fired,
         %{health_pct: health} <- owner(ctx) do
      t = now(ctx)
      log = [{t, health} | Enum.filter(s.damage, fn {at, _} -> t - at <= ms end)]
      top = log |> Enum.map(&elem(&1, 1)) |> Enum.max()

      if top - health >= pct do
        {[map_event(ctx, event)], %{s | damage: log, burst_fired: true}}
      else
        {[], %{s | damage: log}}
      end
    else
      _ -> :ok
    end
  end

  defp actions_of({actions, _state}) when is_list(actions), do: actions
  defp actions_of(actions) when is_list(actions), do: actions
  defp actions_of(_), do: []

  defp normalize(nil, s), do: {[], s}
  defp normalize(:ok, s), do: {[], s}
  defp normalize(actions, s) when is_list(actions), do: {actions, s}
  defp normalize({actions, s}, _old) when is_list(actions), do: {actions, s}
end
