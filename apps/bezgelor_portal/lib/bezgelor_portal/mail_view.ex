defmodule BezgelorPortal.MailView do
  @moduledoc """
  Presentation helpers shared by the mail pages (admin compose and log,
  a character's mailbox, the player's read-only mailbox).
  """

  alias BezgelorData
  alias BezgelorWorld.Mail.Rules

  @doc "An item as `Name (#id)`, or `Item #id` when the client tables don't have it."
  @spec item_label(integer()) :: String.t()
  def item_label(item_id) do
    with {:ok, %{name_text_id: text_id}} <- BezgelorData.get_item(item_id),
         {:ok, name} when is_binary(name) and name != "" <- BezgelorData.get_text(text_id) do
      "#{name} (##{item_id})"
    else
      _ -> "Item ##{item_id}"
    end
  rescue
    _ -> "Item ##{item_id}"
  end

  @doc "Attachments (`%{\"item_id\"=>, \"quantity\"=>}` maps or attachment structs) as `Name x3, ...`."
  @spec attachments_label([map()]) :: String.t()
  def attachments_label([]), do: "-"

  def attachments_label(list) do
    Enum.map_join(list, ", ", fn a ->
      {id, qty} = attachment_pair(a)
      "#{item_label(id)}#{if qty > 1, do: " x#{qty}", else: ""}"
    end)
  end

  defp attachment_pair(%{"item_id" => id, "quantity" => qty}), do: {id, qty}
  defp attachment_pair(%{item_id: id, quantity: qty}), do: {id, qty}

  @doc "Copper as `1g 25s 3c` (100 copper = 1 silver, 100 silver = 1 gold); `-` for none."
  @spec format_credits(integer() | nil) :: String.t()
  def format_credits(n) when is_integer(n) and n > 0 do
    gold = div(n, 10_000)
    silver = div(rem(n, 10_000), 100)
    copper = rem(n, 100)

    [{gold, "g"}, {silver, "s"}, {copper, "c"}]
    |> Enum.reject(fn {v, _} -> v == 0 end)
    |> Enum.map_join(" ", fn {v, unit} -> "#{v}#{unit}" end)
  end

  def format_credits(_), do: "-"

  @doc "Who a mail is from, as the player sees it."
  @spec sender_label(struct()) :: String.t()
  def sender_label(%{sender_type: 1, creature_id: id}), do: "NPC (creature #{id})"
  def sender_label(%{sender_name: name}) when is_binary(name) and name != "", do: name
  def sender_label(%{sender_id: id}), do: "Character ##{id}"

  @doc "`:delivered`, `:pending` (not arrived yet) or `:expired` for a stored mail."
  @spec status(struct(), DateTime.t()) :: :delivered | :pending | :expired
  def status(mail, now) do
    cond do
      Rules.expired?(mail, now) -> :expired
      not Rules.delivered?(mail, now) -> :pending
      true -> :delivered
    end
  end

  @doc "Time left before a mail expires, e.g. `29 days`, `5 hours`, `expired`, `never`."
  @spec expires_in(struct(), DateTime.t()) :: String.t()
  def expires_in(%{expires_at: nil}, _now), do: "never"

  def expires_in(mail, now) do
    seconds = DateTime.diff(mail.expires_at, now)

    cond do
      seconds <= 0 -> "expired"
      seconds >= 2 * 86_400 -> "#{div(seconds, 86_400)} days"
      seconds >= 3_600 -> "#{div(seconds, 3_600)} hours"
      true -> "#{max(div(seconds, 60), 1)} minutes"
    end
  end

  @doc "A date and time, UTC."
  def format_time(nil), do: "-"
  def format_time(%DateTime{} = dt), do: Calendar.strftime(dt, "%Y-%m-%d %H:%M")

  @doc """
  Parse attachment lines: one `item_id count` (or `item_id x count`, or just
  `item_id`) per line, comma-separated lines accepted. `{:ok, [{id, count}]}`
  or `{:error, message}`.
  """
  @spec parse_attachments(String.t()) ::
          {:ok, [{pos_integer(), pos_integer()}]} | {:error, String.t()}
  def parse_attachments(text) do
    text
    |> String.split(["\n", ","], trim: true)
    |> Enum.map(&String.trim/1)
    |> Enum.reject(&(&1 == ""))
    |> Enum.reduce_while({:ok, []}, fn line, {:ok, acc} ->
      case Regex.run(~r/^(\d+)(?:\s*[x×\s]\s*(\d+))?$/u, line) do
        [_, id] ->
          {:cont, {:ok, acc ++ [{String.to_integer(id), 1}]}}

        [_, id, count] ->
          add_counted(acc, id, count, line)

        _ ->
          {:halt,
           {:error, "Cannot read the attachment line #{inspect(line)}; use `item_id count`."}}
      end
    end)
  end

  defp add_counted(acc, id, count, line) do
    case String.to_integer(count) do
      0 -> {:halt, {:error, "Attachment #{inspect(line)} has a count of 0."}}
      n -> {:cont, {:ok, acc ++ [{String.to_integer(id), n}]}}
    end
  end

  @doc "Attachments as the text `parse_attachments/1` reads, one per line."
  @spec attachments_text([map()]) :: String.t()
  def attachments_text(list) do
    Enum.map_join(list, "\n", fn a ->
      {id, qty} = attachment_pair(a)
      "#{id} #{qty}"
    end)
  end

  @doc "Split a list of names (commas or new lines)."
  @spec parse_names(String.t()) :: [String.t()]
  def parse_names(text) do
    text
    |> String.split(["\n", ","], trim: true)
    |> Enum.map(&String.trim/1)
    |> Enum.reject(&(&1 == ""))
  end
end
