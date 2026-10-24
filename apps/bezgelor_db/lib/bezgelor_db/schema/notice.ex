defmodule BezgelorDb.Schema.Notice do
  @moduledoc """
  A login notice: a short server message staff write in the portal and the game shows at login
  (`BezgelorDb.Notices`, docs/design/login-notices.md).

  * `status`: `draft` (never shown) or `published` (shown between `starts_at` and `ends_at`;
    either may be empty for "from now" or "until unpublished").
  * `delivery`: `chat` (a chat line at every login) or `window` (the client's realm broadcast
    window, once per account per `version`; a chat line at later logins).
  * `show_at_character_select`: the title is also one of the realm messages at character select.
  * `version` goes up when the title, body or link change, so a window notice is shown again.

  The text cannot contain `<`, `>` or `&`: the client puts it inside its own markup (the
  character select box uses `SetAML`, the broadcast window wraps it in a `<T>` tag), where those
  characters would break the line.
  """
  use Ecto.Schema
  import Ecto.Changeset

  @kinds ~w(release_notes reminder community other)
  @statuses ~w(draft published)
  @deliveries ~w(chat window)
  @max_title 100
  @max_body 1000
  @max_link 200
  @markup ~r/[<>&]/

  schema "notices" do
    field :title, :string
    field :body, :string, default: ""
    field :link, :string
    field :kind, :string, default: "other"
    field :status, :string, default: "draft"
    field :delivery, :string, default: "chat"
    field :show_at_character_select, :boolean, default: true
    field :position, :integer, default: 0
    field :starts_at, :utc_datetime_usec
    field :ends_at, :utc_datetime_usec
    field :version, :integer, default: 1
    field :updated_by_account_id, :integer
    # The server instance (realm) the notice is for; nil: every realm (docs/design/instances.md).
    field :realm_id, :integer

    timestamps(type: :utc_datetime_usec)
  end

  @type t :: %__MODULE__{}

  @fields ~w(title body link kind status delivery show_at_character_select position starts_at
             ends_at updated_by_account_id realm_id)a
  @text_fields ~w(title body link)a

  def kinds, do: @kinds
  def statuses, do: @statuses
  def deliveries, do: @deliveries
  def max_title, do: @max_title
  def max_body, do: @max_body

  @doc "Validate a new notice or an edit. Changing the title, body or link bumps `version`."
  @spec changeset(t(), map()) :: Ecto.Changeset.t()
  def changeset(%__MODULE__{} = notice, attrs) do
    notice
    |> cast(attrs, @fields, empty_values: [nil])
    |> update_change(:title, &trim/1)
    |> update_change(:body, &trim/1)
    |> update_change(:link, &blank_to_nil/1)
    |> put_default_body()
    |> validate_required([:title, :kind, :status, :delivery])
    |> validate_length(:title, min: 1, max: @max_title)
    |> validate_length(:body, max: @max_body)
    |> validate_length(:link, max: @max_link)
    |> validate_format(:link, ~r{^https?://\S+$}, message: "must be a web address starting with http:// or https://")
    |> validate_inclusion(:kind, @kinds)
    |> validate_inclusion(:status, @statuses)
    |> validate_inclusion(:delivery, @deliveries)
    |> validate_number(:position, greater_than_or_equal_to: 0, less_than: 1_000_000)
    |> validate_no_markup()
    |> validate_window()
    |> bump_version()
  end

  defp trim(nil), do: nil
  defp trim(s), do: String.trim(s)

  defp blank_to_nil(nil), do: nil

  defp blank_to_nil(s) do
    case String.trim(s) do
      "" -> nil
      t -> t
    end
  end

  defp put_default_body(cs) do
    if get_field(cs, :body) == nil, do: put_change(cs, :body, ""), else: cs
  end

  defp validate_no_markup(cs) do
    Enum.reduce(@text_fields, cs, fn field, cs ->
      validate_change(cs, field, fn ^field, value ->
        if is_binary(value) and Regex.match?(@markup, value),
          do: [{field, "cannot contain <, > or & (the game reads them as markup)"}],
          else: []
      end)
    end)
  end

  defp validate_window(cs) do
    starts = get_field(cs, :starts_at)
    ends = get_field(cs, :ends_at)

    if starts && ends && DateTime.compare(ends, starts) != :gt,
      do: add_error(cs, :ends_at, "must be after the start"),
      else: cs
  end

  defp bump_version(%Ecto.Changeset{data: %{id: nil}} = cs), do: cs

  defp bump_version(cs) do
    if Enum.any?(@text_fields, &Map.has_key?(cs.changes, &1)),
      do: put_change(cs, :version, (cs.data.version || 1) + 1),
      else: cs
  end

  @doc "Whether the notice is shown at `now`: published and inside its dates."
  @spec active?(t(), DateTime.t()) :: boolean()
  def active?(%__MODULE__{status: "published"} = n, %DateTime{} = now) do
    (is_nil(n.starts_at) or DateTime.compare(n.starts_at, now) != :gt) and
      (is_nil(n.ends_at) or DateTime.compare(n.ends_at, now) == :gt)
  end

  def active?(%__MODULE__{}, _now), do: false
end
