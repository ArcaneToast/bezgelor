defmodule BezgelorWorld.Housing.Props do
  @moduledoc """
  The creatures of usable decor (HousingDecorInfo.`creature2IdActiveProp`) with
  their display info, from `apps/bezgelor_data/priv/data/housing_props.json`
  (`tools/housing/generate_props.py`). Loaded once into `:persistent_term`; a
  missing file means no usable decor spawns anything.
  """

  require Logger

  @file_name "housing_props.json"

  @doc "The display info of an active prop creature, or nil when it isn't a known one."
  @spec display_info(non_neg_integer()) :: non_neg_integer() | nil
  def display_info(creature_id) do
    case Map.get(all(), creature_id) do
      %{display_info: info} when info > 0 -> info
      _ -> nil
    end
  end

  @doc "Every active prop: `%{creature_id => %{display_info, name_text_id}}`."
  @spec all() :: %{non_neg_integer() => map()}
  def all do
    case :persistent_term.get({__MODULE__, :all}, nil) do
      nil ->
        props = load()
        :persistent_term.put({__MODULE__, :all}, props)
        props

      props ->
        props
    end
  end

  defp load do
    path = Path.join(:code.priv_dir(:bezgelor_data), "data/#{@file_name}")

    with {:ok, body} <- File.read(path),
         {:ok, %{"props" => props}} <- Jason.decode(body) do
      Map.new(props, fn {id, p} ->
        {String.to_integer(id), %{display_info: p["display_info"] || 0, name_text_id: p["name_text_id"] || 0}}
      end)
    else
      error ->
        Logger.warning("[Housing] #{@file_name} not loaded (#{inspect(error)}): usable decor spawns nothing")
        %{}
    end
  end
end
