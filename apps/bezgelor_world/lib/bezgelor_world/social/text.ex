defmodule BezgelorWorld.Social.Text do
  @moduledoc """
  What the chat paths do with the text of a line before it goes out.

  The client does its own profanity filtering (the ChatLog addon's
  `chat.filter` console variable, `ChatChannel:SetProfanity`) and marks words
  with format type 7 for itself, so the server doesn't censor. Formats
  (item, quest and map links) are checked to lie inside the text, item links
  by guid become item ids (`Chat.Formats.relay/2`), anything the server can't
  resolve is dropped.
  """

  alias BezgelorProtocol.Packets.World.Chat.Formats
  alias BezgelorWorld.Social.Config

  @doc "Is the line empty or too long?"
  @spec invalid?(String.t()) :: boolean()
  def invalid?(text), do: String.trim(text) == "" or String.length(text) > Config.get(:max_text_length)

  @doc """
  The formats to send other players for the ones the client sent:
  invalid ones (out of range) are dropped, item guids turned into item ids.
  """
  @spec relay_formats(non_neg_integer(), list(), String.t()) :: list()
  def relay_formats(_character_id, [], _text), do: []

  def relay_formats(character_id, formats, text) do
    formats
    |> Enum.filter(&Formats.valid?([&1], text))
    |> Formats.relay(&item_id(character_id, &1))
  end

  @doc "The item2 id of the item with this guid in the character's inventory, or nil."
  @spec item_id(non_neg_integer(), non_neg_integer()) :: non_neg_integer() | nil
  def item_id(character_id, guid) do
    model = BezgelorWorld.Inventory.load(character_id)

    case BezgelorWorld.Inventory.get_item_by_guid(model, guid) do
      %{item_id: item_id} -> item_id
      _ -> nil
    end
  rescue
    _ -> nil
  end
end
