defmodule BezgelorWorld.Why.Chat do
  @moduledoc """
  The `/c why` chat command: glue between the chat handler, the zone's snapshot of the player
  (`BezgelorWorld.PlayerCommands.snapshot/2`) and the reasoning (`BezgelorWorld.Why`).

  Everyone can use it. The last answer's list, which `/c why <number>` refers to, lives in the
  connection's session data under `:why_offered`.
  """

  alias BezgelorWorld.{PlayerCommands, Why}

  require Logger

  @key :why_offered

  @doc """
  Run `/c why <text>`. Returns `{lines, session}`. `opts` (tests): `:snapshot` (replaces the zone
  call: `{:ok, snap}` or `{:error, _}`), `:item_ids`.
  """
  @spec run(String.t(), map(), keyword()) :: {[String.t()], map()}
  def run(text, session, opts \\ []) do
    text = String.trim(text)

    if String.downcase(text) in ["help", "?"] do
      {Why.help(), session}
    else
      answer(text, session, opts)
    end
  end

  defp answer(text, session, opts) do
    snapshot = Keyword.get_lazy(opts, :snapshot, fn -> PlayerCommands.snapshot(session) end)

    case snapshot do
      {:ok, snap} ->
        ctx = %{offered: Map.get(session, @key, []), item_ids: Keyword.get(opts, :item_ids, fn -> carried(session) end)}
        {lines, offered, meta} = Why.run(text, snap, ctx)

        Logger.info("[Why] character #{session[:character_id]} asked about #{meta.about}: #{meta.answer}")

        Bezgelor.Events.emit(:why_asked, %{
          character_id: session[:character_id],
          about: meta.about,
          answer: meta.answer,
          quest_id: meta[:quest_id],
          creature_id: meta[:creature_id]
        })

        {lines, put_offered(session, offered)}

      {:error, _} ->
        {["You can only use /c why in the world."], session}
    end
  end

  # The ids of the items the player carries (read only when an item might be meant).
  defp carried(session) do
    case session[:character_id] do
      id when is_integer(id) ->
        id |> BezgelorWorld.Inventory.load() |> BezgelorWorld.Inventory.items() |> Enum.map(& &1.item_id)

      _ ->
        []
    end
  rescue
    _ -> []
  end

  defp put_offered(session, []), do: Map.delete(session, @key)
  defp put_offered(session, offered), do: Map.put(session, @key, offered)
end
