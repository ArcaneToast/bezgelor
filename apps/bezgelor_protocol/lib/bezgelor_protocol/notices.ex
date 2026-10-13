defmodule BezgelorProtocol.Notices do
  @moduledoc """
  Login notices as client packets (pure; docs/design/login-notices.md).

  The client's Welcome window cannot show server text: its Live Events box lists LiveEvent
  table rows with their own localised text (docs/research/2026-10-13-welcome-window.md). The
  notices go where the client does show server text:

  * **Character select:** ServerRealmMessages (0x0763), sent by the realm server after
    authentication. The client keeps them (`PreGameLib.GetLastRealmMessages`) and the character
    select screen lists them in its realm message box at the top left (Character.lua
    `HelperServerMessages`: one line per message, BurntYellow, the box at most 75 pixels high).
    One message per notice, the title only.
  * **In game:** ServerRealmBroadcast (0x03E1). Tier Low is a chat line; tier High opens the
    client's realm broadcast window (FloatTextPanel.lua `OnRealmBroadcastTierHigh`: a window with
    a close button, one per message) and adds the chat line.
  """

  alias BezgelorDb.Schema.Notice
  alias BezgelorProtocol.Packets.Realm.ServerRealmMessages
  alias BezgelorProtocol.Packets.World.ServerRealmBroadcast

  # The character select box shows about five lines before it cuts off (75 pixels of
  # CRB_Interface10_B); three titles leave room for a title that wraps.
  @character_select_limit 3
  # At most this many notices in game per login, so a long list never floods the chat.
  @in_world_limit 5

  def character_select_limit, do: @character_select_limit
  def in_world_limit, do: @in_world_limit

  @doc "ServerRealmMessages for the character select box: the titles of the first notices that ask for it."
  @spec realm_messages([Notice.t()]) :: ServerRealmMessages.t()
  def realm_messages(notices) do
    messages =
      notices
      |> Enum.filter(& &1.show_at_character_select)
      |> Enum.take(@character_select_limit)
      |> Enum.with_index()
      |> Enum.map(fn {n, i} -> %ServerRealmMessages.Message{index: i, message: n.title} end)

    %ServerRealmMessages{messages: messages}
  end

  @doc """
  What to send in game at login, in order: `{notice, tier}` with tier `:high` (the window) for a
  window notice whose current version the account has not seen, else `:low` (a chat line).
  `seen` maps notice ids to the version the account saw (`BezgelorDb.Notices.seen_versions/2`).
  """
  @spec in_world([Notice.t()], %{integer() => integer()}) :: [{Notice.t(), :high | :low}]
  def in_world(notices, seen) do
    notices
    |> Enum.take(@in_world_limit)
    |> Enum.map(fn n -> {n, tier(n, Map.get(seen, n.id))} end)
  end

  defp tier(%Notice{delivery: "window", version: v}, seen) when is_nil(seen) or seen < v, do: :high
  defp tier(%Notice{}, _seen), do: :low

  @doc "The notice as one ServerRealmBroadcast at `tier`."
  @spec broadcast(Notice.t(), :high | :low) :: struct()
  def broadcast(%Notice{} = n, tier), do: ServerRealmBroadcast.new(tier, text(n))

  @doc "The notice's in-game text: `Title: body link`."
  @spec text(Notice.t()) :: String.t()
  def text(%Notice{title: title, body: body, link: link}) do
    [title <> if(blank?(body), do: "", else: ": " <> body), link]
    |> Enum.reject(&blank?/1)
    |> Enum.join(" ")
  end

  defp blank?(s), do: s in [nil, ""]
end
