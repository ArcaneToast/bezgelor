defmodule BezgelorWorld.Quest.ZoneAbilities do
  @moduledoc """
  Quest abilities a zone calls for: objectives done with a spell that no client table gives the
  player, linked by `tools/quest_zone_abilities.py` (its docstring has the rule) into
  `apps/bezgelor_data/priv/data/quest_zone_abilities.json`. One across all quests: "Call a
  Greenbough Guardian in Point Firestorm to destroy Firestorm Flingatron catapults" (Greenbough
  Guardian 6672, QuestObjective 10392) with Spell4 34493 "Call of the Guardian", whose cast
  prerequisite is InSubZone Point Firestorm and whose only effect is a RavelSignal.

  `BezgelorWorld.Quest.Abilities` puts the spell on the quest tracker for the objective while it
  is unfinished. A successful cast stands for what retail's script did: the guardian destroys the
  nearest of the objective's units around the player, which counts as using it
  (`BezgelorWorld.Zone.Instance`; designed, docs/design/designed-values.md, "Quest abilities").
  """

  require Logger

  @file_name "quest_zone_abilities.json"

  @doc "`%{objective_id => spell4_id}` for every linked objective."
  @spec all() :: %{non_neg_integer() => non_neg_integer()}
  def all do
    case :persistent_term.get({__MODULE__, :all}, nil) do
      nil ->
        links = load()
        :persistent_term.put({__MODULE__, :all}, links)
        links

      links ->
        links
    end
  end

  @doc "The ability of QuestObjective `objective_id`, or nil."
  @spec spell_for(non_neg_integer()) :: non_neg_integer() | nil
  def spell_for(objective_id), do: Map.get(all(), objective_id)

  @doc "The objectives Spell4 `spell4_id` is the ability of."
  @spec objectives_of(non_neg_integer()) :: [non_neg_integer()]
  def objectives_of(spell4_id), do: for({o, ^spell4_id} <- all(), do: o)

  @doc false
  def parse(%{"abilities" => abilities}),
    do: Map.new(abilities, fn a -> {a["objective_id"], a["spell4_id"]} end)

  def parse(_), do: %{}

  defp load do
    path = Path.join(:code.priv_dir(:bezgelor_data), "data/" <> @file_name)

    with {:ok, body} <- File.read(path),
         {:ok, json} <- Jason.decode(body) do
      parse(json)
    else
      error ->
        Logger.warning("[Quest] No zone abilities (#{path}): #{inspect(error)}")
        %{}
    end
  end
end
