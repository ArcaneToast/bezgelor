defmodule BezgelorWorld.PropBindings do
  @moduledoc """
  World props that captured units stand on, where the capture lacks the unit's ActivePropId
  (`apps/bezgelor_data/priv/data/prop_bindings.json`, written by
  `tools/research/npe/prop_bindings.py` from the layout's own prop records; derived).

  ServerEntityCreate sends a bound unit with WorldPlacement type 1, and the client draws the unit
  in place of that prop of its world; an unbound unit is drawn with the prop still there. The
  five wall screens of the New Player Experience's Exile docking bay (Creature2 74908) stand on
  PRP_DestinationScreen props: unbound, their picture showed for a moment and the prop's dark
  screen covered it. The nine Circuit units of the Solitude of Secrets (73737, 73738, 73739,
  75128) stand on its circuit floor props: unbound, each drew a loose walkway piece the player
  walked through.

  `apply/2` sets `active_prop_id` on the spawn definitions of a world that a binding names
  (same creature, within 0.05 m) and that have none. Missing file: no bindings.
  """

  require Logger

  @file_name "prop_bindings.json"
  @near 0.05

  @doc "The world's spawn definitions with the bound ones given their `active_prop_id`."
  @spec apply([map()], non_neg_integer()) :: [map()]
  def apply(defs, world_id) do
    case Map.get(all(), world_id, []) do
      [] -> defs
      bindings -> Enum.map(defs, &bind(&1, bindings))
    end
  end

  defp bind(%{creature_id: creature_id, position: position} = spawn_def, bindings)
       when is_list(position) do
    if (spawn_def[:active_prop_id] || 0) > 0 do
      spawn_def
    else
      case Enum.find(
             bindings,
             &(&1.creature_id == creature_id and distance(&1.position, position) <= @near)
           ) do
        nil -> spawn_def
        b -> Map.put(spawn_def, :active_prop_id, b.active_prop_id)
      end
    end
  end

  defp bind(spawn_def, _bindings), do: spawn_def

  defp distance(a, b) do
    a |> Enum.zip(b) |> Enum.map(fn {x, y} -> (x - y) * (x - y) end) |> Enum.sum() |> :math.sqrt()
  end

  @doc "Every world's bindings: `%{world_id => [%{creature_id, position, active_prop_id}]}`."
  @spec all() :: %{non_neg_integer() => [map()]}
  def all do
    case :persistent_term.get({__MODULE__, :all}, nil) do
      nil ->
        bindings = load()
        :persistent_term.put({__MODULE__, :all}, bindings)
        bindings

      bindings ->
        bindings
    end
  end

  @doc false
  def parse(%{"bindings" => bindings}) do
    bindings
    |> Enum.map(fn b ->
      %{
        world_id: b["world_id"],
        creature_id: b["creature_id"],
        position: Enum.map(b["position"], &(&1 * 1.0)),
        active_prop_id: b["active_prop_id"]
      }
    end)
    |> Enum.group_by(& &1.world_id)
  end

  def parse(_), do: %{}

  defp load do
    path = Path.join(:code.priv_dir(:bezgelor_data), "data/" <> @file_name)

    with {:ok, body} <- File.read(path),
         {:ok, json} <- Jason.decode(body) do
      parse(json)
    else
      error ->
        Logger.warning("[Spawns] No prop bindings (#{path}): #{inspect(error)}")
        %{}
    end
  end
end
