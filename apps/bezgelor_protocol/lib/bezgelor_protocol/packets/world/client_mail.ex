defmodule BezgelorProtocol.Packets.World.ClientMail do
  @moduledoc """
  Readers for the client's mail messages, in the client's own layout (its pack
  functions, `docs/community/protocol/families/mail.md`; bit-packed, no byte
  alignment). `read(opcode, payload)` returns `{:ok, map}`.

  | Opcode | Message | Fields |
  |---|---|---|
  | 0x011E | ClientMailDelete | count u32, mail ids u64[count] |
  | 0x0122 | ClientMailOpen | count u32, mail ids u64[count] (marks them read) |
  | 0x0123 | ClientMailPayCod | mail id u64, mailbox unit id u32 |
  | 0x0124 | ClientMailReturn | mail id u64 |
  | 0x0125 | ClientMailTakeAllFromSelection | count u32, mail ids u64[count], mailbox unit id u32 |
  | 0x0126 | ClientMailTakeAttachment | mail id u64, attachment index u32, mailbox unit id u32 |
  | 0x0127 | ClientMailTakeCash | mail id u64, mailbox unit id u32 |
  | 0x0168 | ClientMailSend | name, realm, subject, message (wide strings), credits u64, cash on delivery u64, delivery speed 2 bits, mailbox unit id u32, item guids u64[10] |

  A list's count is limited to #{1_000} (an inbox is far smaller); more is an
  error, so a hostile count can't make the reader loop.
  """

  alias BezgelorProtocol.PacketReader

  @max_list 1_000
  @send_items 10

  @doc "How many item guid slots a ClientMailSend carries."
  def send_item_slots, do: @send_items

  @spec read(atom(), binary()) :: {:ok, map()} | {:error, term()}
  def read(opcode, payload), do: do_read(opcode, PacketReader.new(payload))

  defp do_read(op, r) when op in [:client_mail_delete, :client_mail_open] do
    with {:ok, ids, _r} <- read_id_list(r), do: {:ok, %{mail_ids: ids}}
  end

  defp do_read(:client_mail_pay_cod, r) do
    with {:ok, id, r} <- PacketReader.read_uint64(r),
         {:ok, unit, _r} <- PacketReader.read_uint32(r),
         do: {:ok, %{mail_id: id, mailbox_unit_id: unit}}
  end

  defp do_read(:client_mail_return, r) do
    with {:ok, id, _r} <- PacketReader.read_uint64(r), do: {:ok, %{mail_id: id}}
  end

  defp do_read(:client_mail_take_all_from_selection, r) do
    with {:ok, ids, r} <- read_id_list(r),
         {:ok, unit, _r} <- PacketReader.read_uint32(r),
         do: {:ok, %{mail_ids: ids, mailbox_unit_id: unit}}
  end

  defp do_read(:client_mail_take_attachment, r) do
    with {:ok, id, r} <- PacketReader.read_uint64(r),
         {:ok, index, r} <- PacketReader.read_uint32(r),
         {:ok, unit, _r} <- PacketReader.read_uint32(r),
         do: {:ok, %{mail_id: id, index: index, mailbox_unit_id: unit}}
  end

  defp do_read(:client_mail_take_cash, r) do
    with {:ok, id, r} <- PacketReader.read_uint64(r),
         {:ok, unit, _r} <- PacketReader.read_uint32(r),
         do: {:ok, %{mail_id: id, mailbox_unit_id: unit}}
  end

  defp do_read(:client_mail_send, r) do
    with {:ok, name, r} <- PacketReader.read_wide_string(r),
         {:ok, realm, r} <- PacketReader.read_wide_string(r),
         {:ok, subject, r} <- PacketReader.read_wide_string(r),
         {:ok, message, r} <- PacketReader.read_wide_string(r),
         {:ok, credits, r} <- PacketReader.read_uint64(r),
         {:ok, cod, r} <- PacketReader.read_uint64(r),
         {:ok, speed, r} <- PacketReader.read_bits(r, 2),
         {:ok, unit, r} <- PacketReader.read_uint32(r),
         {:ok, items, _r} <- read_items(r, @send_items, []) do
      {:ok,
       %{
         name: name,
         realm: realm,
         subject: subject,
         message: message,
         credits: credits,
         cash_on_delivery: cod,
         delivery_speed: speed,
         mailbox_unit_id: unit,
         # the non-empty slots, in order
         item_guids: Enum.reject(items, &(&1 == 0))
       }}
    end
  end

  defp do_read(op, _r), do: {:error, {:unknown_mail_message, op}}

  defp read_id_list(r) do
    with {:ok, count, r} <- PacketReader.read_uint32(r),
         true <- count <= @max_list || {:error, {:mail_list_too_long, count}} do
      read_ids(r, count, [])
    end
  end

  defp read_ids(r, 0, acc), do: {:ok, Enum.reverse(acc), r}

  defp read_ids(r, n, acc) do
    with {:ok, id, r} <- PacketReader.read_uint64(r), do: read_ids(r, n - 1, [id | acc])
  end

  defp read_items(r, 0, acc), do: {:ok, Enum.reverse(acc), r}

  defp read_items(r, n, acc) do
    with {:ok, guid, r} <- PacketReader.read_uint64(r), do: read_items(r, n - 1, [guid | acc])
  end
end
