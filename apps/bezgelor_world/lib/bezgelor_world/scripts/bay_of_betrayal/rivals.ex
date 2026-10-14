defmodule BezgelorWorld.Scripts.BayOfBetrayal.Rivals do
  @moduledoc """
  The rival acolytes of the Bay of Betrayal, pure: which two of the four teams a run meets, how the group's earlier medals tailor them, and the medal rules.
  The data is the `rivals` and `medals` blocks of the adventure (`tools/research/bay.py`); every rule here is designed and labelled in that data.
  """

  @doc """
  Two teams of the four, in order (Team Alpha first). `Application` env `:bay_teams` fixes them (tests, GM).
  """
  @spec draw(map()) :: [String.t()]
  def draw(rivals) do
    case Application.get_env(:bezgelor_world, :bay_teams) do
      [_, _] = fixed -> Enum.map(fixed, &to_string/1)
      _ -> rivals["teams"] |> Map.keys() |> Enum.take_random(rivals["draw"])
    end
  end

  @doc "The creature ids of a team."
  @spec members(map(), String.t()) :: [non_neg_integer()]
  def members(rivals, team), do: for(m <- rivals["teams"][team], do: m["creature"])

  @doc "The tailoring tier (1 to 3) for the best medal tier the group's characters have earned in the adventure (0 none, 1 bronze, 2 silver, 3 gold)."
  @spec tier(non_neg_integer()) :: 1..3
  def tier(best) when best >= 3, do: 3
  def tier(2), do: 2
  def tier(_), do: 1

  @doc "A rival's tuned health at a tier."
  @spec health(map(), integer(), 1..3) :: integer()
  def health(rivals, base, tier), do: round(base * rivals["tailoring"]["health"][to_string(tier)])

  @doc """
  The medals a run can no longer earn, from what happened: `%{killed: n teams killed, escaped: n teams that moved on unengaged, wipes: n}`.
  Bronze is for completing; silver wants a killed team and no wipe; gold both teams killed and no wipe. With `final?` (Calidor is down) a medal that
  needs a team that was not killed is lost.
  """
  @spec lost_medals(%{killed: non_neg_integer(), escaped: non_neg_integer(), wipes: non_neg_integer()}, boolean()) :: [:silver | :gold]
  def lost_medals(%{killed: killed, escaped: escaped, wipes: wipes}, final? \\ false) do
    silver_lost = wipes > 0 or (escaped >= 2 and killed == 0) or (final? and killed == 0)
    gold_lost = wipes > 0 or escaped > 0 or (final? and killed < 2)
    (if(silver_lost, do: [:silver], else: []) ++ if(gold_lost, do: [:gold], else: []))
  end

  @doc "The medal the run ends with."
  @spec medal(map(), [:silver | :gold]) :: :bronze | :silver | :gold
  def medal(%{killed: killed}, lost) do
    cond do
      :gold not in lost and killed >= 2 -> :gold
      :silver not in lost and killed >= 1 -> :silver
      true -> :bronze
    end
  end
end
