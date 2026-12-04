defmodule BezgelorWorld.Zone.SpeedPads do
  @moduledoc """
  Hoverboard speed pads and holorings: the pad's boost, cast on a rider who
  crosses it.

  The pads are ordinary captured creatures (Creature2 73461 "Extra Booster -
  NPEU - Part 1 - Coralus" x31 in the New Player Experience, 71695 / 72038 /
  72039 in Deradune, 75868 on the Lifty course, the holoring 73416 x22 in the
  NPE, ...). None of them has an activate spell, and the client has no
  touch/collide message: retail detected the crossing on the server, as it did
  for the Eldan Teleporters (`docs/research/2026-10-14-exo-lab-teleporters.md`).
  The pad -> boost pairing is designed data
  (`apps/bezgelor_data/priv/data/speed_pads.json`, provenance `derived`; each
  record's basis is the shared tag in the pad's and the spell's names) and is
  described in docs/design/designed-values.md, "Speed pads".

  ## The rule

  A mounted player's movement update moves it from A to B; a pad fires when
  the segment A-B passes within the pad's radius of the pad's trigger centre,
  so a boosted board that crosses a 2 m pad in about 0.1 s still hits it
  (`crossed/3`). The trigger is a sphere. By default it is centred on the
  spawn point and its radius is the pad creature's model hit radius times its
  model scale (Creature2ModelInfo.hitRadius x Creature2.modelScale, as
  `BezgelorWorld.Spell.Unit` reads a creature; a creature with no model uses
  the unit default of 1.0, scaled). A record's `trigger` (`radius`,
  `center_height`, the centre's height above the spawn point) overrides that
  where the generic model value is not the size the player sees: the
  holoring's model is a generic 1 m, its ring 17.6 m across.

  A mounted rider whose segment passes within 3 times a pad's radius
  without firing it logs a `[SpeedPad] ... near miss` debug line with the
  closest distance, the player's position after the move and the trigger's
  centre, once per `cooldown/1` per pad, so a client test can tune a radius
  (or place a miss) from the log.

  The pad's spell is cast by the rider on itself: the boost spells target the
  caster (targetFlags 1: 82500, 88618, the holoring tiers) or the caster as
  primary target (targetFlags 2: 85424's MountSpeedMultiplier row), so the
  rider is the caster of the pad's own spell. It goes through the ordinary
  cast path, and the spell's UnitPropertyModifier on MountSpeedMultiplier
  (191) reaches the client as the usual property update
  (`Zone.Instance.send_modified_property/3`). The holoring's tier proxy
  (85483) casts the highest Power Boost tier whose prerequisite the rider
  meets, as the spell data says.

  **On foot.** A pad whose record says `on_foot: true` fires for a player who is not mounted too:
  the Loftite Crystals of Algoroc's Loftite Cliffs (Creature2 13120), which give the cliffs' jump
  buff (Spell4 29931, JumpHeight) to a player who jumps through one (a guess, see the record's
  basis). Every other pad needs a mount.

  A pad fires at most once per `cooldown/1` per player, so one crossing casts
  once (a player who stops on a pad doesn't get a cast per movement packet).
  """

  require Logger

  alias BezgelorCore.AI
  alias BezgelorData.Store
  alias BezgelorWorld.Spell.Unit
  alias BezgelorWorld.Zone.Creatures

  # The shortest interval between two casts of one pad on one player, for a
  # spell whose own effects name no duration (the holoring's tier proxy).
  @default_cooldown_ms 1_000
  # A segment within this many radii of a pad, not firing it, is a near miss.
  @near_miss_factor 3

  @type pad :: %{
          guid: non_neg_integer(),
          creature_id: non_neg_integer(),
          spell4_id: non_neg_integer(),
          position: {float(), float(), float()},
          radius: float(),
          cooldown_ms: non_neg_integer(),
          kind: String.t() | nil,
          on_foot: boolean()
        }

  @doc "Is the feature on? `config :bezgelor_world, :speed_pads, false` turns it off."
  @spec enabled?() :: boolean()
  def enabled?, do: Application.get_env(:bezgelor_world, :speed_pads, true)

  @doc """
  The live pads of a zone's creatures: one entry per spawned pad creature, with
  its guid, spell, position and radius. Empty when the feature is off or the
  zone has none.
  """
  @spec index(Creatures.t()) :: [pad()]
  def index(%Creatures{} = creatures) do
    if enabled?() do
      for creature <- Creatures.list(creatures), pad = pad_of(creature), pad != nil, do: pad
    else
      []
    end
  end

  @doc "The boost record of pad creature `creature_id` (the designed data), or nil."
  @spec record(non_neg_integer()) :: map() | nil
  def record(creature_id) do
    case Store.get_speed_pad(creature_id) do
      {:ok, pad} -> pad
      :error -> nil
    end
  end

  @doc """
  The trigger radius of pad creature `creature_id`: its record's
  `trigger.radius` when the record names one, else its model hit radius times
  its model scale, or `1.0` (the unit default) scaled when the creature names
  no model.
  """
  @spec radius(non_neg_integer()) :: float()
  def radius(creature_id) do
    case trigger(creature_id, :radius) do
      radius when is_number(radius) and radius > 0 -> radius / 1
      _ -> model_radius(creature_id)
    end
  end

  @doc """
  How far above the spawn point the trigger sphere of pad creature
  `creature_id` is centred: its record's `trigger.center_height`, else 0.0.
  """
  @spec center_height(non_neg_integer()) :: float()
  def center_height(creature_id) do
    case trigger(creature_id, :center_height) do
      height when is_number(height) -> height / 1
      _ -> 0.0
    end
  end

  defp trigger(creature_id, key) do
    case record(creature_id) do
      %{trigger: %{} = trigger} -> Map.get(trigger, key)
      _ -> nil
    end
  end

  # The unit's hit radius (BezgelorWorld.Spell.Unit.hit_radius/1), the one rule for every creature.
  defp model_radius(creature_id), do: Unit.hit_radius(creature_id)

  @doc """
  The shortest interval between two casts of the pad's spell on one player: the
  longest Spell4Effects duration the spell puts on the rider, at least
  `#{@default_cooldown_ms}` ms. A boost that lasts 3 s can't be stacked by
  stopping on its pad; the holoring's tier proxy has no duration of its own, so
  a rider who crosses it again after the tiers' 6 s can raise the tier.
  """
  @spec cooldown(non_neg_integer()) :: non_neg_integer()
  def cooldown(spell4_id) do
    spell4_id
    |> Store.get_spell4_effects()
    |> Enum.map(&(Map.get(&1, :durationTime) || 0))
    |> Enum.max(fn -> 0 end)
    |> max(@default_cooldown_ms)
  end

  @doc """
  The pads the segment from `from` to `to` passes within their radius of
  (3D distance from the point to the segment; `to` alone counts too, so a move
  of length 0 on a pad still fires).
  """
  @spec crossed([pad()], tuple(), tuple()) :: [pad()]
  def crossed(pads, from, to) do
    Enum.filter(pads, &(segment_distance(from, to, &1.position) <= &1.radius))
  end

  @doc """
  The pads the segment from `from` to `to` passes near without crossing:
  `{pad, closest distance}` for each pad farther than its radius and within
  #{@near_miss_factor} times it.
  """
  @spec near_misses([pad()], tuple(), tuple()) :: [{pad(), float()}]
  def near_misses(pads, from, to) do
    for pad <- pads,
        distance = segment_distance(from, to, pad.position),
        distance > pad.radius and distance <= @near_miss_factor * pad.radius,
        do: {pad, distance}
  end

  @doc """
  Player `guid` moved from `from` to `to`: each live pad the segment crosses
  casts its spell on the player (`cast.(state, spell4_id)`), at most once per
  `cooldown/1` per pad. The pads it fired and their cooldowns are kept in the
  player's info (`:speed_pads`, `%{pad_guid => until}`), and dropped when the
  player leaves it with the rest of its zone state. A live pad the segment
  passes near without crossing logs a near-miss debug line, rate-limited the
  same way (`:speed_pad_near_misses`).
  """
  @spec moved(map(), non_neg_integer(), tuple(), tuple(), (map(), non_neg_integer() -> map())) ::
          map()
  def moved(state, guid, from, to, cast) do
    case state.player_info[guid] do
      # Carried here by a teleport (`arrived/2`): the straight line from where it was is not a path it took.
      %{speed_pad_arrived: true} = info ->
        state = put_in(state.player_info[guid], Map.delete(info, :speed_pad_arrived))
        check_move(state, guid, to, to, cast)

      _ ->
        check_move(state, guid, from, to, cast)
    end
  end

  @doc """
  Player `guid` was carried within the zone (an in-world teleport): its next move (the arrival) is
  checked at the place it lands only, not along the straight line from where it stood, which could cross
  a pad anywhere between the two (round 11: a teleport in Celestion logged a near miss on a Jumpshroom
  it passed over).
  """
  @spec arrived(map(), non_neg_integer()) :: map()
  def arrived(state, guid) do
    case state.player_info[guid] do
      %{} = info -> put_in(state.player_info[guid], Map.put(info, :speed_pad_arrived, true))
      _ -> state
    end
  end

  @doc "The arrival's move is done (or there was none): the mark `arrived/2` set goes."
  @spec landed(map(), non_neg_integer()) :: map()
  def landed(state, guid) do
    case state.player_info[guid] do
      %{speed_pad_arrived: _} = info ->
        put_in(state.player_info[guid], Map.delete(info, :speed_pad_arrived))

      _ ->
        state
    end
  end

  defp check_move(state, guid, from, to, cast) do
    with [_ | _] = pads <- Map.get(state, :speed_pads, []),
         %{ghost: nil} = info <- Map.get(state.player_info, guid),
         [_ | _] = pads <- usable(pads, info) do
      now = System.monotonic_time(:millisecond)
      state = log_near_misses(state, guid, info, pads, from, to, now)
      info = state.player_info[guid]

      fired =
        crossed(pads, from, to) |> Enum.filter(&live?(state, &1)) |> due(info, :speed_pads, now)

      if fired == [], do: state, else: fire(state, guid, info, fired, cast)
    else
      _ -> state
    end
  end

  # A rider may use every pad; a player on foot only the pads whose record says `on_foot` (the
  # Loftite Crystals of the Loftite Cliffs).
  defp usable(pads, info) do
    if Map.get(info, :mount) != nil,
      do: pads,
      else: Enum.filter(pads, &Map.get(&1, :on_foot, false))
  end

  defp fire(state, guid, info, fired, cast) do
    fired_pads = Enum.map(fired, & &1.pad)

    Logger.debug(
      "[SpeedPad] #{guid} crosses #{Enum.map_join(fired_pads, ", ", & &1.creature_id)} " <>
        "in world #{state.zone_id}"
    )

    :telemetry.execute([:bezgelor, :speed_pad, :crossed], %{count: length(fired_pads)}, %{
      creature_ids: Enum.map(fired_pads, & &1.creature_id),
      spell4_ids: Enum.map(fired_pads, & &1.spell4_id),
      world_id: state.zone_id
    })

    state = put_in(state.player_info[guid], remember(info, :speed_pads, fired))

    Enum.reduce(fired_pads, state, fn pad, state -> cast.(state, pad.spell4_id) end)
  end

  # A debug line for each live pad the rider passed near without firing, at
  # most once per the pad's cooldown per player.
  defp log_near_misses(state, guid, info, pads, from, to, now) do
    near =
      for {pad, distance} <- near_misses(pads, from, to), live?(state, pad), do: {pad, distance}

    distances = Map.new(near, fn {pad, distance} -> {pad.guid, distance} end)

    case near |> Enum.map(&elem(&1, 0)) |> due(info, :speed_pad_near_misses, now) do
      [] ->
        state

      logged ->
        for %{pad: pad} <- logged do
          Logger.debug(
            "[SpeedPad] #{guid} near miss #{pad.creature_id} at " <>
              "#{Float.round(distances[pad.guid] / 1, 2)} m (radius #{pad.radius}) " <>
              "in world #{state.zone_id}: player at #{point(to)}, trigger at #{point(pad.position)}"
          )
        end

        put_in(state.player_info[guid], remember(info, :speed_pad_near_misses, logged))
    end
  end

  defp point({x, y, z}),
    do: "(#{Float.round(x / 1, 1)}, #{Float.round(y / 1, 1)}, #{Float.round(z / 1, 1)})"

  defp remember(info, key, entries) do
    Map.put(
      info,
      key,
      Enum.reduce(entries, Map.get(info, key, %{}), fn %{pad: pad, until: until}, acc ->
        Map.put(acc, pad.guid, until)
      end)
    )
  end

  defp live?(state, pad) do
    case Creatures.get(state.zone_creatures, pad.guid, System.monotonic_time(:millisecond)) do
      nil -> false
      creature -> not AI.dead?(creature.ai) and not Map.get(creature, :despawned, false)
    end
  end

  # Pads not on cooldown (in the player's info under `key`) for this player,
  # with when each may fire again.
  defp due(pads, info, key, now) do
    cooldowns = Map.get(info, key, %{})

    for pad <- pads,
        not (is_integer(Map.get(cooldowns, pad.guid)) and Map.get(cooldowns, pad.guid) > now),
        do: %{pad: pad, until: now + pad.cooldown_ms}
  end

  defp pad_of(creature) do
    creature_id = creature.entity.creature_id

    with record when record != nil <- record(creature_id) do
      %{
        guid: creature.entity.guid,
        creature_id: creature_id,
        spell4_id: record[:spell4_id] || record[:spell4Id],
        position: pad_position(creature, center_height(creature_id)),
        radius: radius(creature_id),
        cooldown_ms: cooldown(record[:spell4_id] || record[:spell4Id]),
        kind: Map.get(record, :kind),
        on_foot: Map.get(record, :on_foot) == true
      }
    else
      _ -> nil
    end
  end

  # The trigger's centre: the spawn point, raised by the record's `center_height`.
  defp pad_position(creature, height) do
    {x, y, z} = Map.get(creature, :spawn_position) || creature.entity.position
    {x, y + height, z}
  end

  # Distance from `point` to the segment `from`-`to` (0 when the segment has no length).
  defp segment_distance({x1, y1, z1}, {x2, y2, z2}, {px, py, pz}) do
    dx = x2 - x1
    dy = y2 - y1
    dz = z2 - z1
    length2 = dx * dx + dy * dy + dz * dz

    t =
      if length2 == 0 do
        0.0
      else
        (((px - x1) * dx + (py - y1) * dy + (pz - z1) * dz) / length2)
        |> max(0.0)
        |> min(1.0)
      end

    distance({x1 + t * dx, y1 + t * dy, z1 + t * dz}, {px, py, pz})
  end

  defp distance({x1, y1, z1}, {x2, y2, z2}),
    do: :math.sqrt((x1 - x2) * (x1 - x2) + (y1 - y2) * (y1 - y2) + (z1 - z2) * (z1 - z2))
end
