defmodule BezgelorWorld.BugReport.ReleaseNotes.Parser do
  @moduledoc """
  Reads and checks `priv/release_notes.json` (`BezgelorWorld.BugReport.ReleaseNotes`). Used at compile
  time for the shipped file and by the tests for malformed files, so it depends on nothing else of
  the server.
  """

  @keys ~w(date title server field_kit)
  @field_kit_keys ~w(version items)
  @max_text 240
  @max_items 12

  @doc "Parses the JSON text of a release notes file: `{:ok, entries}` (checked, newest first) or `{:error, reason}`."
  def parse(json) when is_binary(json) do
    case Jason.decode(json) do
      {:ok, list} when is_list(list) -> check_all(list)
      {:ok, _not_a_list} -> {:error, "the file must hold a JSON array of entries"}
      {:error, %Jason.DecodeError{} = e} -> {:error, "not JSON: #{Exception.message(e)}"}
    end
  end

  defp check_all(list) do
    with {:ok, entries} <- check_entries(list, 1, []),
         :ok <- check_order(entries) do
      {:ok, entries}
    end
  end

  defp check_entries([], _n, acc), do: {:ok, Enum.reverse(acc)}

  defp check_entries([raw | rest], n, acc) do
    case check_entry(raw) do
      {:ok, entry} -> check_entries(rest, n + 1, [entry | acc])
      {:error, reason} -> {:error, "entry #{n}: #{reason}"}
    end
  end

  defp check_order(entries) do
    dates = Enum.map(entries, & &1.date)

    if dates == Enum.sort(dates, :desc) and dates == Enum.uniq(dates) do
      :ok
    else
      {:error, "the entries must be newest first, one per date"}
    end
  end

  defp check_entry(%{} = raw) do
    with :ok <- known_keys(raw, @keys, "entry"),
         {:ok, date} <- check_date(raw["date"]),
         {:ok, title} <- check_text(raw["title"], "title"),
         {:ok, server} <- check_items(Map.get(raw, "server", []), "server"),
         {:ok, field_kit, version} <- check_field_kit(Map.get(raw, "field_kit")),
         :ok <- at_least_one(server, field_kit) do
      {:ok,
       %{
         date: date,
         title: title,
         server: server,
         field_kit: field_kit,
         field_kit_version: version
       }}
    end
  end

  defp check_entry(_), do: {:error, "an entry must be a JSON object"}

  defp known_keys(map, allowed, where) do
    case Map.keys(map) -- allowed do
      [] -> :ok
      unknown -> {:error, "#{where} has unknown keys #{Enum.join(unknown, ", ")}"}
    end
  end

  defp check_date(date) when is_binary(date) do
    case Date.from_iso8601(date) do
      {:ok, _} -> {:ok, date}
      _ -> bad_date(date)
    end
  end

  defp check_date(date), do: bad_date(date)

  defp bad_date(date), do: {:error, "date #{inspect(date)} is not an ISO 8601 date (YYYY-MM-DD)"}

  defp check_field_kit(nil), do: {:ok, [], nil}

  defp check_field_kit(%{} = part) do
    with :ok <- known_keys(part, @field_kit_keys, "field_kit"),
         {:ok, version} <- check_version(part["version"]),
         {:ok, items} <- check_items(Map.get(part, "items", []), "field_kit items") do
      {:ok, items, version}
    end
  end

  defp check_field_kit(_), do: {:error, "field_kit must be an object"}

  defp check_version(version) when is_binary(version) do
    if version =~ ~r/\A\d+\.\d+\.\d+\z/,
      do: {:ok, version},
      else: {:error, "field_kit version #{inspect(version)} is not x.y.z"}
  end

  defp check_version(version), do: {:error, "field_kit version #{inspect(version)} is not x.y.z"}

  defp check_items(items, _where) when not is_list(items), do: {:error, "items must be a list"}

  defp check_items(items, _where) when length(items) > @max_items,
    do: {:error, "more than #{@max_items} items"}

  defp check_items(items, where) do
    items
    |> Enum.reduce_while({:ok, []}, fn item, {:ok, acc} ->
      case check_text(item, where) do
        {:ok, text} -> {:cont, {:ok, [text | acc]}}
        error -> {:halt, error}
      end
    end)
    |> case do
      {:ok, acc} -> {:ok, Enum.reverse(acc)}
      error -> error
    end
  end

  defp at_least_one([], []), do: {:error, "an entry needs a server or a field_kit item"}
  defp at_least_one(_, _), do: :ok

  @doc """
  Plain text for players: non-empty, one line, no markup, no issue ids, no commit hashes and no
  names we do not publish. Returns `{:ok, text}` or `{:error, reason}`.
  """
  def check_text(text, where) when is_binary(text) do
    cond do
      String.trim(text) == "" ->
        {:error, "empty text in #{where}"}

      text != String.trim(text) ->
        {:error, "text with surrounding spaces in #{where}: #{inspect(text)}"}

      String.length(text) > @max_text ->
        {:error, "text longer than #{@max_text} characters in #{where}"}

      String.contains?(text, ["\n", "\r", "\t"]) ->
        {:error, "text with a line break in #{where}"}

      String.match?(text, ~r/[<>&]/) ->
        {:error, "markup characters in #{where}: #{inspect(text)}"}

      String.match?(text, ~r/\b(bez|bz)-[0-9a-z]+\b/i) ->
        {:error, "an issue id in #{where}: #{inspect(text)}"}

      hash_like?(text) ->
        {:error, "a commit hash in #{where}: #{inspect(text)}"}

      String.match?(text, ~r/\b([c]laude|[a]nthropic|ai|llm|llms)\b/i) ->
        {:error, "a name we do not publish in #{where}: #{inspect(text)}"}

      true ->
        {:ok, text}
    end
  end

  def check_text(text, where), do: {:error, "#{where} must be text, got #{inspect(text)}"}

  # A word of 7 to 40 lowercase hex digits with both a digit and a letter (a commit abbreviation).
  defp hash_like?(text) do
    text
    |> String.split(~r/[^0-9A-Za-z]+/, trim: true)
    |> Enum.any?(fn w ->
      String.match?(w, ~r/\A[0-9a-f]{7,40}\z/) and String.match?(w, ~r/\d/) and
        String.match?(w, ~r/[a-f]/)
    end)
  end
end
