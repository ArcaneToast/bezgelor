defmodule BezgelorWorld.Tutorial.DestinationTexts do
  @moduledoc """
  What the New Player Experience docking bay's "Read ... Description" consoles say (designed,
  not retail): `apps/bezgelor_data/priv/data/designed_destination_texts.json`, one text per
  destination keyed by the console's Creature2 (74922 Northern Wilds, 74923 Everstar Grove; the
  Dominion consoles 74920 Levian Bay and 74921 Crimson Isle, not placed yet). The console's
  activate spell (52152) has no effect of its own beyond the 1 s Reading cast and no client text
  exists for it; `BezgelorWorld.Tutorial.activated/5` sends the text as a System chat line when
  the read completes. docs/design/designed-values.md, "Docking bay destination texts".
  """

  require Logger

  @file_name "designed_destination_texts.json"

  @doc "`%{console creature id => text}`."
  @spec by_creature() :: %{non_neg_integer() => String.t()}
  def by_creature do
    case :persistent_term.get({__MODULE__, :texts}, nil) do
      nil ->
        texts = load()
        :persistent_term.put({__MODULE__, :texts}, texts)
        texts

      texts ->
        texts
    end
  end

  @doc false
  def parse(%{"texts" => texts}),
    do: Map.new(texts, &{&1["creature_id"], &1["text"]})

  def parse(_), do: %{}

  defp load do
    path = Path.join(:code.priv_dir(:bezgelor_data), "data/" <> @file_name)

    with {:ok, body} <- File.read(path),
         {:ok, json} <- Jason.decode(body) do
      parse(json)
    else
      error ->
        Logger.warning("[Tutorial] No destination texts (#{path}): #{inspect(error)}")
        %{}
    end
  end
end
