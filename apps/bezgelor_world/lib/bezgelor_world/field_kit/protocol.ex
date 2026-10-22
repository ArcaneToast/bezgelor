defmodule BezgelorWorld.FieldKit.Protocol do
  @moduledoc """
  The Field Kit protocol: one JSON object per ICComm message (docs/design/field-kit.md).

  Request (addon to server):

      {"v": 1, "id": 7, "op": "quest.setup", "args": {...}}

  Reply (server to addon), one per request, `re` is the request's `id`:

      {"v": 1, "re": 7, "ok": true, "data": {...}, "lines": ["...", ...]}
      {"v": 1, "re": 7, "ok": false, "error": {"code": "forbidden", "message": "...", ...}}

  Push (server to addon, unprompted):

      {"v": 1, "push": "bug.status", "data": {...}}

  Text is JSON in plain ASCII (characters beyond it as `\\u` escapes), both ways.

  `v` is the protocol version: this server speaks `versions/0`. A request of another version is
  answered with `unsupported_version` and the versions the server speaks, so a newer addon can
  fall back. `lines` are the plain-language lines the typed command shows for the same action.

  Error codes: `bad_request` (not JSON, not an object, a field missing or of the wrong type),
  `too_large`, `unsupported_version`, `unknown_op`, `forbidden` (with `permission`),
  `not_in_world`, `throttled`, `rate_limited` (with `retry_after`), `not_found`, `failed`.
  """

  @versions [1]
  @max_request_bytes 8_192
  @max_id 2_147_483_647

  @type request :: %{v: pos_integer(), id: non_neg_integer(), op: String.t(), args: map()}

  @doc "The protocol versions this server speaks."
  @spec versions() :: [pos_integer()]
  def versions, do: @versions

  @doc "The longest request accepted, in bytes."
  @spec max_request_bytes() :: pos_integer()
  def max_request_bytes, do: @max_request_bytes

  @doc """
  Read a request. `{:ok, request}`, or `{:error, id, code, message, extra}` with the request's id
  when it could be read (else nil), for `error/4`.
  """
  @spec decode(binary()) ::
          {:ok, request()} | {:error, integer() | nil, String.t(), String.t(), map()}
  def decode(text) when byte_size(text) > @max_request_bytes,
    do: {:error, nil, "too_large", "A request may be at most #{@max_request_bytes} bytes.", %{}}

  def decode(text) when is_binary(text) do
    with true <-
           String.valid?(text) ||
             {:error, nil, "bad_request", "The request is not UTF-8 text.", %{}},
         {:ok, %{} = map} <- json(text),
         {:ok, id} <- id(map),
         {:ok, v} <- version(map, id),
         {:ok, op} <- op(map, id),
         {:ok, args} <- args(map, id) do
      {:ok, %{v: v, id: id, op: op, args: args}}
    end
  end

  defp json(text) do
    case Jason.decode(text) do
      {:ok, %{} = map} -> {:ok, map}
      {:ok, _} -> {:error, nil, "bad_request", "The request is not a JSON object.", %{}}
      {:error, _} -> {:error, nil, "bad_request", "The request is not JSON.", %{}}
    end
  end

  defp id(%{"id" => id}) when is_integer(id) and id >= 0 and id <= @max_id, do: {:ok, id}
  defp id(_), do: {:error, nil, "bad_request", "The request has no id (a whole number).", %{}}

  defp version(%{"v" => v}, _id) when v in @versions, do: {:ok, v}

  defp version(%{"v" => v}, id) when is_integer(v),
    do:
      {:error, id, "unsupported_version",
       "This server speaks protocol #{Enum.join(@versions, ", ")}.", %{supported: @versions}}

  defp version(_map, id),
    do:
      {:error, id, "bad_request", "The request has no protocol version (v).",
       %{supported: @versions}}

  defp op(%{"op" => op}, _id) when is_binary(op) and op != "", do: {:ok, op}
  defp op(_map, id), do: {:error, id, "bad_request", "The request has no op.", %{}}

  defp args(%{"args" => %{} = args}, _id), do: {:ok, args}
  defp args(%{"args" => nil}, _id), do: {:ok, %{}}
  defp args(map, _id) when not is_map_key(map, "args"), do: {:ok, %{}}
  defp args(_map, id), do: {:error, id, "bad_request", "args must be an object.", %{}}

  @doc "A successful reply to request `id`."
  @spec ok(integer(), map(), [String.t()]) :: binary()
  def ok(id, data, lines \\ []), do: encode(%{v: 1, re: id, ok: true, data: data, lines: lines})

  @doc "An error reply to request `id` (nil when the request could not be read)."
  @spec error(integer() | nil, String.t(), String.t(), map()) :: binary()
  def error(id, code, message, extra \\ %{}),
    do:
      encode(%{v: 1, re: id, ok: false, error: Map.merge(extra, %{code: code, message: message})})

  @doc "An unprompted update."
  @spec push(String.t(), map()) :: binary()
  def push(event, data), do: encode(%{v: 1, push: event, data: data})

  # Plain ASCII: every character beyond it is a \u escape, so the client's narrow string carries
  # nothing it could misread.
  defp encode(map), do: Jason.encode!(map, escape: :unicode_safe)
end
