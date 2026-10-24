defmodule BezgelorDb.Notices do
  @moduledoc """
  Login notices (`BezgelorDb.Schema.Notice`): short server messages staff edit in the portal and
  the game shows at login (docs/design/login-notices.md). The realm server reads the active ones
  for the character select box, the world server for the in-game lines and windows.
  """

  import Ecto.Query

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.{Notice, NoticeView}

  @doc "Every notice, in display order (drafts included)."
  @spec list() :: [Notice.t()]
  def list, do: Notice |> order_by(asc: :position, asc: :id) |> Repo.all()

  @spec get(integer()) :: Notice.t() | nil
  def get(id), do: Repo.get(Notice, id)

  @spec create(map()) :: {:ok, Notice.t()} | {:error, Ecto.Changeset.t()}
  def create(attrs), do: %Notice{} |> Notice.changeset(attrs) |> Repo.insert()

  @spec update(Notice.t(), map()) :: {:ok, Notice.t()} | {:error, Ecto.Changeset.t()}
  def update(%Notice{} = notice, attrs), do: notice |> Notice.changeset(attrs) |> Repo.update()

  @spec delete(Notice.t()) :: {:ok, Notice.t()} | {:error, Ecto.Changeset.t()}
  def delete(%Notice{} = notice), do: Repo.delete(notice)

  @doc "A blank changeset for a form."
  @spec change(Notice.t(), map()) :: Ecto.Changeset.t()
  def change(%Notice{} = notice, attrs \\ %{}), do: Notice.changeset(notice, attrs)

  @doc """
  The notices shown at `now`: published, inside their dates and for this realm (or every realm), in
  display order.
  """
  @spec active(DateTime.t()) :: [Notice.t()]
  def active(%DateTime{} = now \\ DateTime.utc_now()) do
    realm_id = BezgelorCore.Realm.id()

    Notice
    |> where([n], n.status == "published")
    |> where([n], is_nil(n.realm_id) or n.realm_id == ^realm_id)
    |> where([n], is_nil(n.starts_at) or n.starts_at <= ^now)
    |> where([n], is_nil(n.ends_at) or n.ends_at > ^now)
    |> order_by(asc: :position, asc: :id)
    |> Repo.all()
  end

  @doc "The version of each of `notice_ids` that `account_id` has seen as a window: `%{id => version}`."
  @spec seen_versions(integer(), [integer()]) :: %{integer() => integer()}
  def seen_versions(_account_id, []), do: %{}

  def seen_versions(account_id, notice_ids) do
    from(v in NoticeView,
      where: v.account_id == ^account_id and v.notice_id in ^notice_ids,
      select: {v.notice_id, v.version}
    )
    |> Repo.all()
    |> Map.new()
  end

  @doc "Record that `account_id` saw the window of `notice` at its current version (idempotent)."
  @spec mark_seen(Notice.t(), integer()) :: :ok
  def mark_seen(%Notice{id: id, version: version}, account_id) do
    now = DateTime.utc_now()

    Repo.insert_all(
      NoticeView,
      [%{notice_id: id, account_id: account_id, version: version, seen_at: now}],
      on_conflict: [set: [version: version, seen_at: now]],
      conflict_target: [:notice_id, :account_id]
    )

    :ok
  end
end
