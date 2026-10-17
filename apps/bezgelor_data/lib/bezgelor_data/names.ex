defmodule BezgelorData.Names do
  @moduledoc """
  The one way to name a thing by its id.

  The data files committed to this repository carry ids, not the client's text
  (`apps/bezgelor_data/priv/provenance.json`, "client text in committed files"): a creature id,
  an item id, a zone id, and for records whose name has no table id a
  `*_text_id`. The text itself is in the extracted `texts.json`; this module
  looks it up and falls back to a neutral placeholder when it is absent.

  `name/2` reads the id's own table to find its text id (`Creature2`'s
  `localizedTextIdName`, `Item2`'s, `WorldZone`'s, ...), so a caller needs to
  know only the kind and the id. `text/1` resolves a text id a record already
  holds. Neither raises: without the extracted client data every call returns a
  placeholder such as `"creature 12345"`.

  Readers that once showed a name copied into a data file call `name/2` when
  they load that file (or when they show it), so the file and the display agree
  whether or not the client data is present.
  """

  # Store's named ETS tables (:bezgelor_data_<table>, store.ex table_name/1).
  @store_table_prefix "bezgelor_data_"

  @type kind ::
          :creature
          | :item
          | :zone
          | :world
          | :path_mission
          | :affiliation
          | :housing_plug
          | :spell
          | :quest

  @doc """
  The English name of `id` of `kind`, or a placeholder (`"creature 12345"`)
  when the client data does not have it.
  """
  @spec name(kind(), non_neg_integer() | nil) :: String.t()
  def name(kind, id)

  def name(_kind, nil), do: ""
  def name(_kind, id) when not is_integer(id), do: ""

  def name(kind, id) do
    case text_id(kind, id) do
      nil -> placeholder(kind, id)
      text_id -> text(text_id) || placeholder(kind, id)
    end
  end

  @doc """
  The text `text_id` names, or nil when the text table has no entry (including
  when the extracted client data is absent).
  """
  @spec text(non_neg_integer() | nil) :: String.t() | nil
  def text(nil), do: nil
  def text(0), do: nil

  def text(text_id) when is_integer(text_id) do
    case table(:texts) do
      nil ->
        nil

      ets ->
        case :ets.lookup(ets, text_id) do
          [{^text_id, value}] when is_binary(value) and value != "" -> value
          _ -> nil
        end
    end
  rescue
    _ -> nil
  end

  def text(_text_id), do: nil

  @doc """
  The name a record holds: its `text_id` when it has one, else `fallback` (an
  own label), else nil.
  """
  @spec text_or(non_neg_integer() | nil, String.t() | nil) :: String.t() | nil
  def text_or(text_id, fallback) do
    case text(text_id) do
      nil -> fallback
      value -> value
    end
  end

  @doc "The text id a row of `kind` names itself with, or nil."
  @spec text_id(kind(), non_neg_integer()) :: non_neg_integer() | nil
  def text_id(kind, id) when is_integer(id) do
    with table when not is_nil(table) <- table(table_of(kind)),
         [{^id, row}] <- :ets.lookup(table, id) do
      text_field(kind, row)
    else
      _ -> nil
    end
  rescue
    _ -> nil
  end

  def text_id(_kind, _id), do: nil

  @doc "The kinds `name/2` knows (the data files use these)."
  @spec kinds() :: [kind()]
  def kinds,
    do: [
      :creature,
      :item,
      :zone,
      :world,
      :path_mission,
      :affiliation,
      :housing_plug,
      :spell,
      :quest
    ]

  defp text_field(:creature, row), do: Map.get(row, :name_text_id)
  defp text_field(:item, row), do: Map.get(row, :name_text_id)
  defp text_field(:zone, row), do: Map.get(row, :name_text_id)
  defp text_field(:quest, row), do: Map.get(row, :name_text_id)
  defp text_field(:world, row), do: Map.get(row, :localizedTextIdName)
  defp text_field(:path_mission, row), do: Map.get(row, :localizedTextIdName)
  defp text_field(:affiliation, row), do: Map.get(row, :localizedTextIdTitle)
  defp text_field(:housing_plug, row), do: Map.get(row, :localizedTextIdName)
  defp text_field(:spell, row), do: Map.get(row, :localizedTextIdName)
  defp text_field(_kind, _row), do: nil

  defp table_of(:creature), do: :creatures
  defp table_of(:item), do: :items
  defp table_of(:zone), do: :zones
  defp table_of(:quest), do: :quests
  defp table_of(:world), do: :worlds
  defp table_of(:path_mission), do: :path_missions
  defp table_of(:affiliation), do: :creature_affiliations
  defp table_of(:housing_plug), do: :housing_plug_items
  defp table_of(:spell), do: :spell4_bases
  defp table_of(_kind), do: nil

  # The named ETS table of a Store table, when the Store has created it. The
  # Store names them :bezgelor_data_<table> (store.ex table_name/1).
  defp table(store_table) do
    name = String.to_atom(@store_table_prefix <> Atom.to_string(store_table))

    if :ets.whereis(name) != :undefined, do: name, else: nil
  rescue
    _ -> nil
  end

  defp placeholder(kind, id), do: "#{kind} #{id}"
end
