defmodule BezgelorWorld.Scripts.CrimelordsOfWhitevale.Flow do
  @moduledoc """
  The adventure's flow as pure functions over the `adventure` block of `crimelords-of-whitevale.json`
  (written by `tools/research/crimelords.py`; every rule in it is labelled and explained there):
  which gang the retaliation vote names, which categories the next "What's Next?" vote offers, which
  event a category brings, and which interludes follow it.

  State (a map the map script keeps): `gang`, `rounds` (events played), `vengeance` (steps done),
  `counts` (`%{category => rounds}`), `levels` (`%{alliance gang => events done}`), `used` (events played).
  """

  @categories ~w(vengeance alliance criminal war)

  @doc "The categories."
  def categories, do: @categories

  @doc "A fresh state."
  def new,
    do: %{gang: nil, rounds: 0, vengeance: 0, counts: %{"vengeance" => 0, "alliance" => 0, "criminal" => 0, "war" => 0}, levels: %{}, used: [], failed: []}

  @doc "The gang of option `winner` of the retaliation vote."
  def retaliation_gang(adv, winner), do: Enum.at(adv["retaliation"]["options"], winner) || adv["retaliation"]["default"]

  @doc "The option index of the default gang (what nobody voting gives)."
  def retaliation_default(adv), do: Enum.find_index(adv["retaliation"]["options"], &(&1 == adv["retaliation"]["default"])) || 0

  @doc "Rounds still to play."
  def rounds_left(adv, state), do: adv["rounds"]["count"] - state.rounds

  @doc "Vengeance steps still to play."
  def vengeance_left(adv, state), do: adv["rounds"]["vengeance_steps"] - state.vengeance

  @doc """
  The categories the group may pick for the next round: vengeance while its line has steps left, the others up to
  `per_category_max` times and while they have an event left; when the rounds left equal the vengeance steps left
  only vengeance is possible.
  """
  def candidates(adv, state) do
    left = rounds_left(adv, state)
    v_left = vengeance_left(adv, state)

    cond do
      left <= 0 -> []
      v_left >= left -> ["vengeance"]
      true -> Enum.filter(@categories, &available?(adv, state, &1))
    end
  end

  defp available?(adv, state, "vengeance"), do: vengeance_left(adv, state) > 0 and vengeance_event(adv, state) != nil
  defp available?(adv, state, "alliance"), do: state.counts["alliance"] < adv["rounds"]["per_category_max"] and alliance_gangs(adv, state) != []
  defp available?(adv, state, "criminal"), do: state.counts["criminal"] < adv["rounds"]["per_category_max"] and pool(adv, state, "criminal") != []
  defp available?(adv, state, "war"), do: state.counts["war"] < adv["rounds"]["per_category_max"] and pool(adv, state, "war") != []

  @doc "The next event of the chosen gang's vengeance line."
  def vengeance_event(adv, state), do: state.gang && Enum.at(adv["vengeance"][state.gang], state.vengeance)

  @doc "Gangs of the alliance that still have an event (each has three)."
  def alliance_gangs(adv, state),
    do: for({gang, events} <- Enum.sort(adv["alliances"]), Map.get(state.levels, gang, 0) < length(events), do: gang)

  @doc "The next event of an alliance."
  def alliance_event(adv, state, gang), do: Enum.at(adv["alliances"][gang], Map.get(state.levels, gang, 0))

  @doc "Events of a pool (`criminal` or `war`) not played yet."
  def pool(adv, state, category), do: Enum.reject(adv[category], &(&1 in state.used))

  @doc """
  The vote that offers `pair` (two categories): `{vote_id, [first, second]}` in the order of the vote's options.
  """
  def next_vote(adv, [a, b]) do
    Enum.find_value(adv["next_votes"], fn {id, [x, y] = options} ->
      if Enum.sort([x, y]) == Enum.sort([a, b]), do: {String.to_integer(id), options}
    end)
  end

  @doc "A random pair of the candidate categories (`pick` chooses an element: `Enum.random/1` in play, fixed in tests)."
  def pair(candidates, pick \\ &Enum.random/1) do
    first = pick.(candidates)
    second = pick.(List.delete(candidates, first))
    [first, second]
  end

  @doc "The vote that offers alliance gangs `gangs` (2 or 3 of them): `{vote_id, options}`."
  def alliance_vote(adv, gangs) do
    Enum.find_value(adv["alliance_votes"], fn {id, options} ->
      if Enum.sort(options) == Enum.sort(gangs), do: {String.to_integer(id), options}
    end)
  end

  @doc "The event a category brings, given what the group chose (`gang` for an alliance); `pick` chooses among a pool."
  def event_for(adv, state, "vengeance", _gang, _pick), do: vengeance_event(adv, state)
  def event_for(adv, state, "alliance", gang, _pick), do: alliance_event(adv, state, gang)
  def event_for(adv, state, category, _gang, pick) when category in ["criminal", "war"], do: pick.(pool(adv, state, category))

  @doc "The state after an event of `category` (and `gang` for an alliance) was played; `result` is `:success` or `:failure`."
  def played(state, event_id, category, gang, result) do
    state = %{state | rounds: state.rounds + 1, used: [event_id | state.used], counts: Map.update!(state.counts, category, &(&1 + 1))}
    state = if category == "vengeance", do: %{state | vengeance: state.vengeance + 1}, else: state
    state = if category == "alliance", do: %{state | levels: Map.update(state.levels, gang, 1, &(&1 + 1))}, else: state
    if result == :success, do: state, else: %{state | failed: [event_id | state.failed]}
  end

  @doc "The interludes that follow a played event: the data's `after_criminal`, `after_alliance:<gang>` and `after_round:<n>` lists, in that order."
  def interludes(adv, state, category, gang, pick \\ &Enum.random/1) do
    ins = adv["interludes"]

    fresh = fn events -> Enum.reject(events, &(&1 in state.used)) end

    by_category =
      case category do
        "criminal" -> fresh.(Map.get(ins, "after_criminal", []))
        "alliance" -> fresh.(Map.get(ins, "after_alliance:" <> to_string(gang), []))
        _ -> []
      end

    by_round =
      case fresh.(Map.get(ins, "after_round:#{state.rounds}", [])) do
        [] -> []
        pool -> [pick.(pool)]
      end

    by_category ++ by_round
  end

  @doc "An interlude was played: it does not come again."
  def interlude_played(state, event_id), do: %{state | used: [event_id | state.used]}

  @doc "The sub-event variants that belong to `gang` (war events carry one variant per gang); every variant when none does."
  def variants_for(event_spec, gang) do
    variants = event_spec["variants"]
    indexed = Enum.with_index(variants)
    matching = for {v, i} <- indexed, v["gang"] == gang, do: i
    if matching == [], do: Enum.to_list(0..(length(variants) - 1)), else: matching
  end
end
