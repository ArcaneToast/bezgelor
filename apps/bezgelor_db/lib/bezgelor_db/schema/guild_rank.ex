defmodule BezgelorDb.Schema.GuildRank do
  @moduledoc """
  A guild rank (NexusForever `guild_rank`). `index` 0-9, lower is higher;
  `permissions` is the 32-bit GuildRankPermission mask (bit n = GuildPermission
  row n); `bank_permissions` has 6 bits per bank tab (withdraw limit - 1 in 3
  bits, visible 8, deposit 16, authenticator 32); limits of -1 are unlimited.
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  @primary_key false
  schema "guild_ranks" do
    field :guild_id, :integer, primary_key: true
    field :index, :integer, primary_key: true
    field :name, :string, default: ""
    field :permissions, :integer, default: 0
    field :bank_permissions, :integer, default: 0
    field :money_withdrawal_limit, :integer, default: 0
    field :repair_limit, :integer, default: 0
  end

  @doc false
  def changeset(rank, attrs) do
    rank
    |> cast(attrs, [:guild_id, :index, :name, :permissions, :bank_permissions, :money_withdrawal_limit, :repair_limit])
    |> validate_required([:guild_id, :index])
    |> validate_inclusion(:index, 0..9)
    |> validate_length(:name, max: 16)
  end
end
