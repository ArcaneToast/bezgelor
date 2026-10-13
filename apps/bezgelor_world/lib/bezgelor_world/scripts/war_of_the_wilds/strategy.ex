defmodule BezgelorWorld.Scripts.WarOfTheWilds.Strategy do
  @moduledoc """
  The optional strategy objectives of War of the Wilds (events 175 and 176) and the medals, as pure functions.

  **When.** The first comes when the group has captured 10 control points (5 on veteran), the second at 15 (10) ([AW]); or ten minutes after the last
  one ([OC]): whichever comes first (designed: the two sources cannot both be the final rule). **Which.** One of seven, never twice; "Capture 3 Energy Nodes"
  and "Capture an Ancient Shrine" only as the first ([OC]).

  **Medals** ([OC]): bronze for completing; silver for 5 more champion kills than the team's deaths, all 13 control points and one optional; gold the same with two.
  """

  @doc "Is a new strategy objective due? `st` is `%{done: n, captures: n, since_ms: ms, running: bool}`."
  def due?(cfg, difficulty, %{running: false} = st) do
    ts = cfg["thresholds"][difficulty]

    st.done < cfg["max"] and
      case Enum.at(ts, st.done) do
        nil -> false
        t -> st.captures >= t or st.since_ms >= cfg["fallback_ms"]
      end
  end

  def due?(_cfg, _difficulty, _st), do: false

  @doc "Pick the next objective key given the ones used; `rand` picks one of a list."
  def pick(cfg, used, rand \\ &Enum.random/1) do
    first? = used == []
    pool = for k <- cfg["pool"], k not in used, first? or k not in cfg["first_only"], do: k
    if pool == [], do: nil, else: rand.(pool)
  end

  @doc "The medal tiers earned: `%{bronze: true, silver: bool, gold: bool}`. `st`: `kills`, `deaths`, `held`, `optionals`."
  def medal_tiers(cfg, st) do
    silver = st.kills >= st.deaths + cfg["kills_over_deaths"] and st.held >= cfg["totems"] and st.optionals >= cfg["silver_optionals"]
    %{"bronze" => true, "silver" => silver, "gold" => silver and st.optionals >= cfg["gold_optionals"]}
  end

  @doc "The medal carriers (objective ids) that cannot be earned, from the tiers."
  def failed_carriers(cfg, tiers) do
    for {tier, obj} <- cfg["carriers"], not Map.get(tiers, tier, true), do: obj
  end
end
