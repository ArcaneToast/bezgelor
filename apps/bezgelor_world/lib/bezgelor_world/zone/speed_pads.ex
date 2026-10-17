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
  the segment A-B passes within the pad's radius of the pad, so a boosted board
  that crosses a 2 m pad in about 0.1 s still hits it (`crossed/3`). The
  radius is the pad creature's model hit radius times its model scale
  (Creature2ModelInfo.hitRadius x Creature2.modelScale, as
  `BezgelorWorld.Spell.Unit` reads a creature; a creature with no model uses
  the unit default of 1.0, scaled).

  The pad's spell is cast by the rider on itself: the boost spells target the
  caster (targetFlags 1: 82500, 88618, the holoring tiers) or the caster as
  primary target (targetFlags 2: 85424's MountSpeedMultiplier row), so the
  rider is the caster of the pad's own spell. It goes through the ordinary
  cast path, and the spell's UnitPropertyModifier on MountSpeedMultiplier
  (191) reaches the client as the usual property update
  (`Zone.Instance.send_modified_property/3`). The holoring's tier proxy
  (85483) casts the highest Power Boost tier whose prerequisite the rider
  meets, as the spell data says.

  A pad fires at most once per `cooldown/1` per player, so one crossing casts
  once (a player who stops on a pad doesn't get a cast per movement packet).
  """

  require Logger

  alias BezgelorCore.AI
  alias BezgelorData.Store
  alias BezgelorWorld.Zone.Creatures

  # `Spell.Unit`'s default hit radius for a creature whose model is unknown.
  @default_hit_radius 1.0
  # The shortest interval between two casts of one pad on one player, for a
  # spell whose effects name no duration (the holoring's tier proxy).
  @default_cooldown_ms 1_000

  @type pad :: %{
          guid: non_neg_integer(),
          creature_id: non_neg_integer(),
          spell4_id: non_neg_integer(),
          position: {float(), float(), float()},
          radius: float(),
          cooldown_ms: non_neg_integer(),
          name: String.t() | nil,
          kind: String.t() | nil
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
  The trigger radius of pad creature `creature_id`: its model hit radius times
  its model scale, or `1.0` (the unit default) scaled when the creature names
  no model.
  """
  @spec radius(non_neg_integer()) :: float()
  def radius(creature_id) do
    with {:ok, creature} <- Store.get(:creatures, creature_id) do
      scale = (Map.get(creature, :model_scale) || 1.0) / 1

      hit_radius =
        with model when is_integer(model) and model > 0 <- Map.get(creature, :model_info_id),
             radius when is_number(radius) <- Store.get_model_hit_radius(model) do
          radius / 1
        else
          _ -> @default_hit_radius
        end

      hit_radius * scale
    else
      _ -> @default_hit_radius
    end
  end

  @doc """
  The shortest interval between two casts of the pad's spell on one player: the
  longest Spell4Effects duration of the spell (its proxy spells' too: the
  holoring's tier proxy has no duration of its own), at least
  `#{@default_cooldown_ms}` ms (a boost that lasts 3 s can't be stacked by
  stopping on its pad).
  """
  @spec cooldown(non_neg_integer()) :: non_neg_integer()
  def cooldown(spell4_id),
    do: spell4_id |> durations(MapSet.new()) |> Enum.max(fn -> 0 end) |> max(@default_cooldown_ms)

  # The effect durations of a spell and of every spell it proxies.
  defp durations(spell4_id, seen) do
    if MapSet.member?(seen, spell4_id) do
      []
    else
      seen = MapSet.put(seen, spell4_id)
      effects = Store.get_spell4_effects(spell4_id)

      own = Enum.map(effects, &(Map.get(&1, :durationTime) || 0))

      proxied =
        for effect <- effects,
            Map.get(effect, :effectType) == 0x1A,
            id = Map.get(effect, :dataBits00),
            is_integer(id) and id > 0,
            duration <- durations(id, seen),
            do: duration

      own ++ proxied
    end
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
  Player `guid` moved from `from` to `to`: each live pad the segment crosses
  casts its spell on the player (`cast.(state, spell4_id)`), at most once per
  `cooldown/1` per pad. The pads it fired and their cooldowns are kept in the
  player's info (`:speed_pads`, `%{pad_guid => until}`), and dropped when the
  player leaves it with the rest of its zone state.
  """
  @spec moved(map(), non_neg_integer(), tuple(), tuple(), (map(), non_neg_integer() -> map())) ::
          map()
  def moved(state, guid, from, to, cast) do
    with [_ | _] = pads <- Map.get(state, :speed_pads, []),
         %{mount: mount, ghost: nil} = info when mount != nil <- Map.get(state.player_info, guid),
         now = System.monotonic_time(:millisecond),
         fired when fired != [] <-
           crossed(pads, from, to) |> Enum.filter(&live?(state, &1)) |> due(info, now) do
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

      speed_pads =
        Enum.reduce(fired, Map.get(info, :speed_pads, %{}), fn %{pad: pad, until: until}, acc ->
          Map.put(acc, pad.guid, until)
        end)

      state = put_in(state.player_info[guid], Map.put(info, :speed_pads, speed_pads))

      Enum.reduce(fired_pads, state, fn pad, state -> cast.(state, pad.spell4_id) end)
    else
      _ -> state
    end
  end

  defp live?(state, pad) do
    case Creatures.get(state.zone_creatures, pad.guid, System.monotonic_time(:millisecond)) do
      nil -> false
      creature -> not AI.dead?(creature.ai) and not Map.get(creature, :despawned, false)
    end
  end

  # Pads not on cooldown for this player, with when each may fire again.
  defp due(pads, info, now) do
    cooldowns = Map.get(info, :speed_pads, %{})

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
        position: pad_position(creature),
        radius: radius(creature_id),
        cooldown_ms: cooldown(record[:spell4_id] || record[:spell4Id]),
        name: Map.get(record, :name),
        kind: Map.get(record, :kind)
      }
    else
      _ -> nil
    end
  end

  defp pad_position(creature), do: Map.get(creature, :spawn_position) || creature.entity.position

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
