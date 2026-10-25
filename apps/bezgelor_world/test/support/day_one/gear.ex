defmodule BezgelorWorld.DayOne.Gear do
  @moduledoc """
  The gear mode of a day-one run (`DAY_ONE_GEAR`), so that two questions are never confused:

    * `levelling` (default): the character plays with what the game gives it. A death is a result.
      This is the mode of every full run and of every statement that a quest is doable at its level.
    * `overkill`: the character cannot be stopped by the creatures of the quest, so a run asks only
      whether the quest or mechanic can be done at all. Nothing the quest asks of the player is
      skipped or granted: the objectives, the spells, the targets and the waits are the same.

  Overkill is made through the zone instance's own state for the player, from the test process (the
  way `stormtalons_lair_session_test.exs` gives its clients 50 000 000 health), and touches no
  production path:

    * BaseHealth (property 7) is set to `health/0`, and the entity's health and maximum to the same,
      so a creature's swings cannot kill (armor mitigation is capped at 75%, so health is the lever
      that makes a death impossible, not defence);
    * Assault and Support Rating (properties 35 and 36) are multiplied by `power_factor/0`, so the
      character kills what the quest asks it to kill fast.

  A level-up or a change of gear recomputes the properties (`Zone.Instance`), so the bot calls `apply/2`
  again and again; the boost is idempotent.
  """

  alias BezgelorWorld.Zone.Instance

  @health 50_000_000
  @power_factor 10
  @base_health 7
  @power [35, 36]

  @doc "The health an overkill character has."
  def health, do: @health

  @doc "The factor on Assault and Support Rating in overkill."
  def power_factor, do: @power_factor

  @doc """
  `DAY_ONE_GEAR` as an atom: unset or empty is `levelling`; `overkill` and `levelling` (any case) are
  themselves; anything else is `:error`.
  """
  @spec parse(String.t() | nil) :: {:ok, :levelling | :overkill} | :error
  def parse(nil), do: {:ok, :levelling}

  def parse(text) when is_binary(text) do
    case text |> String.trim() |> String.downcase() do
      "" -> {:ok, :levelling}
      "levelling" -> {:ok, :levelling}
      "overkill" -> {:ok, :overkill}
      _ -> :error
    end
  end

  @doc "The gear mode as the report records it (`\"overkill\"` or `\"levelling\"`)."
  @spec label(atom() | nil) :: String.t()
  def label(:overkill), do: "overkill"
  def label(_), do: "levelling"

  @doc "A player's properties with the overkill boost on (unchanged when `boosted?/1`)."
  @spec boost(map()) :: map()
  def boost(properties) do
    if boosted?(properties) do
      properties
    else
      Enum.reduce(@power, Map.put(properties, @base_health, @health / 1), fn id, acc ->
        Map.update(acc, id, 0.0, &(&1 * @power_factor))
      end)
    end
  end

  @doc "Do these properties already carry the boost (BaseHealth is the overkill health)?"
  @spec boosted?(map()) :: boolean()
  def boosted?(properties), do: Map.get(properties, @base_health) == @health / 1

  @doc """
  The zone instance's state with the player `guid` boosted: its properties and its entity's health.
  A state without that player is returned as it is. Pure, for `:sys.replace_state/2`.
  """
  @spec boost_state(map(), non_neg_integer()) :: map()
  def boost_state(%{player_info: players, entities: entities} = state, guid) do
    case Map.fetch(players, guid) do
      {:ok, info} ->
        players = Map.put(players, guid, %{info | properties: boost(info.properties)})

        entities =
          case Map.fetch(entities, guid) do
            # A dead player stays dead (nothing in a quest kills an overkill character, but a
            # corpse is not healed behind the server's back).
            {:ok, %{is_dead: true} = entity} -> Map.put(entities, guid, %{entity | max_health: @health})
            {:ok, entity} -> Map.put(entities, guid, %{entity | health: @health, max_health: @health})
            :error -> entities
          end

        %{state | player_info: players, entities: entities}

      :error ->
        state
    end
  end

  def boost_state(state, _guid), do: state

  @doc """
  Make the player `guid` of the zone `{world, instance}` an overkill character (see the moduledoc).
  The change runs inside the zone process (`:sys.replace_state/2`), so it is cheap and repeating it is
  harmless. Returns `:ok` or `:error` (no such zone).
  """
  @spec apply({non_neg_integer(), non_neg_integer()}, non_neg_integer()) :: :ok | :error
  def apply({world, instance}, guid) do
    :sys.replace_state(Instance.via_tuple(world, instance), &boost_state(&1, guid), 5_000)
    :ok
  catch
    :exit, _ -> :error
  end
end
