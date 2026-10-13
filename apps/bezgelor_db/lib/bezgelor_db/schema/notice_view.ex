defmodule BezgelorDb.Schema.NoticeView do
  @moduledoc "Which version of a window notice an account has seen (`BezgelorDb.Notices`)."
  use Ecto.Schema

  schema "notice_views" do
    field :notice_id, :integer
    field :account_id, :integer
    field :version, :integer
    field :seen_at, :utc_datetime_usec
  end

  @type t :: %__MODULE__{}
end
