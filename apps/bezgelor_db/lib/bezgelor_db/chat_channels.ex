defmodule BezgelorDb.ChatChannels do
  @moduledoc """
  Persistence for server-side chat channels (custom channels, Trade, Nexus):
  the channel, its password and owner, and its members with their flags
  (NexusForever's Chat database). The rules are in
  `BezgelorWorld.Social.Chat.Core`.
  """

  import Ecto.Query

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.{ChatChannel, ChatChannelMember}

  @doc "Every channel with its members (loaded once when the chat service starts)."
  @spec list_all() :: [ChatChannel.t()]
  def list_all do
    members = from(m in ChatChannelMember, order_by: m.id)
    Repo.all(from c in ChatChannel, order_by: c.id, preload: [members: ^members])
  end

  @doc "Character names by id: `%{id => name}`."
  @spec names_for([integer()]) :: %{integer() => String.t()}
  def names_for([]), do: %{}

  def names_for(ids) do
    Repo.all(from c in BezgelorDb.Schema.Character, where: c.id in ^ids, select: {c.id, c.name})
    |> Map.new()
  end

  @doc "The channel of this type and name (case-insensitive)."
  @spec get_by_name(integer(), String.t()) :: ChatChannel.t() | nil
  def get_by_name(type, name) do
    lower = String.downcase(name)

    Repo.one(
      from c in ChatChannel, where: c.type == ^type and fragment("lower(?)", c.name) == ^lower
    )
  end

  @doc "Create a channel."
  @spec create(map()) :: {:ok, ChatChannel.t()} | {:error, Ecto.Changeset.t()}
  def create(attrs) do
    %ChatChannel{} |> ChatChannel.changeset(attrs) |> Repo.insert()
  end

  @doc "Change a channel (password, owner)."
  @spec change_channel(ChatChannel.t() | integer(), map()) ::
          {:ok, ChatChannel.t()} | {:error, Ecto.Changeset.t()}
  def change_channel(%ChatChannel{} = channel, attrs),
    do: channel |> ChatChannel.changeset(attrs) |> Repo.update()

  def change_channel(id, attrs) when is_integer(id), do: change_channel(Repo.get!(ChatChannel, id), attrs)

  @doc "Delete a channel and (by cascade) its members."
  @spec delete(integer()) :: :ok
  def delete(id) do
    Repo.delete_all(from c in ChatChannel, where: c.id == ^id)
    :ok
  end

  @doc "Add a member (no-op if it already is one)."
  @spec add_member(integer(), integer(), integer(), integer()) ::
          {:ok, ChatChannelMember.t()} | {:error, Ecto.Changeset.t()}
  def add_member(channel_id, character_id, flags \\ 0, position \\ 0) do
    %ChatChannelMember{}
    |> ChatChannelMember.changeset(%{
      chat_channel_id: channel_id,
      character_id: character_id,
      flags: flags,
      position: position
    })
    |> Repo.insert(
      on_conflict: {:replace, [:flags, :position, :updated_at]},
      conflict_target: [:chat_channel_id, :character_id]
    )
  end

  @doc "Remove a member."
  @spec remove_member(integer(), integer()) :: :ok
  def remove_member(channel_id, character_id) do
    Repo.delete_all(
      from m in ChatChannelMember,
        where: m.chat_channel_id == ^channel_id and m.character_id == ^character_id
    )

    :ok
  end

  @doc "Set a member's flags."
  @spec set_flags(integer(), integer(), integer()) :: :ok
  def set_flags(channel_id, character_id, flags) do
    Repo.update_all(
      from(m in ChatChannelMember,
        where: m.chat_channel_id == ^channel_id and m.character_id == ^character_id
      ),
      set: [flags: flags]
    )

    :ok
  end

  @doc "The channels a character belongs to, with its flags there (portal)."
  @spec for_character(integer()) :: [{ChatChannel.t(), ChatChannelMember.t()}]
  def for_character(character_id) do
    from(m in ChatChannelMember,
      join: c in ChatChannel,
      on: c.id == m.chat_channel_id,
      where: m.character_id == ^character_id,
      order_by: m.position,
      select: {c, m}
    )
    |> Repo.all()
  end
end
