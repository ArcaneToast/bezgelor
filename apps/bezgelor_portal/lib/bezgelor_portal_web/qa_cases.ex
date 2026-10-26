defmodule BezgelorPortalWeb.QaCases do
  @moduledoc """
  The test cases of the testing server's `/qa` page.

  The data is `priv/qa/cases.json`, a maintainer-only file read here at compile time (an
  `@external_resource`, so changing the file recompiles this module). The public tree does not
  contain it; then `available?/0` is false and `/qa` answers 404. Nothing here fails without the file.

  The page is shown only on the testing instance (`BezgelorCore.Realm.label/0` is `"testing"`).
  """

  @path Path.expand("../../priv/qa/cases.json", __DIR__)
  @external_resource @path

  @data (case File.read(@path) do
           {:ok, json} -> Jason.decode!(json)
           {:error, _} -> nil
         end)

  @doc "True when the test case data was present at compile time."
  @spec available?() :: boolean()
  def available?, do: match?(%{"cases" => [_ | _]}, @data)

  @doc "True when this node is the testing instance and has the data: the only case in which `/qa` exists."
  @spec enabled?() :: boolean()
  def enabled?, do: available?() and BezgelorCore.Realm.label() == "testing"

  @doc "Every test case, in document order."
  @spec cases() :: [map()]
  def cases, do: if(available?(), do: @data["cases"], else: [])

  @doc "The groups (a test case id with several parts has a group with shared notes)."
  @spec groups() :: [map()]
  def groups, do: if(available?(), do: @data["groups"], else: [])

  @doc "One test case by id, or nil."
  @spec get(String.t()) :: map() | nil
  def get(id), do: Enum.find(cases(), &(&1["id"] == id))

  @doc """
  The page in order: `{:group, group}` before the first test case of a group, then `{:case, case}`
  for each test case.
  """
  @spec sections() :: [{:group, map()} | {:case, map()}]
  def sections do
    {sections, _seen} =
      Enum.flat_map_reduce(cases(), MapSet.new(), fn c, seen ->
        group = c["group"] && Enum.find(groups(), &(&1["id"] == c["group"]))

        if group && not MapSet.member?(seen, group["id"]),
          do: {[{:group, group}, {:case, c}], MapSet.put(seen, group["id"])},
          else: {[{:case, c}], seen}
      end)

    sections
  end

  @doc "What the page's script needs to build the results report: id, title, attachments and item count."
  @spec index() :: [map()]
  def index do
    for c <- cases() do
      %{
        "id" => c["id"],
        "title" => c["title"],
        "failText" => c["fail_text"],
        "steps" => length(c["setup"]) + Enum.sum(for g <- c["stepgroups"], do: length(g["steps"]))
      }
    end
  end
end
