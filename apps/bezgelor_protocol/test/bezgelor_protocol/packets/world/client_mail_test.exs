defmodule BezgelorProtocol.Packets.World.ClientMailTest do
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.Packets.World.{ClientMail, ClientPlayerInfoRequest}
  alias BezgelorProtocol.{PacketReader, PacketWriter}

  # Bytes built the way the client's pack functions lay them out (bit-packed).
  defp bytes(fun), do: PacketWriter.new() |> fun.() |> PacketWriter.to_binary()

  defp id_list(ids) do
    fn w ->
      w = PacketWriter.write_uint32(w, length(ids))
      Enum.reduce(ids, w, &PacketWriter.write_uint64(&2, &1))
    end
  end

  describe "list messages (ClientMailDelete 0x011E, ClientMailOpen 0x0122)" do
    test "read a count and that many ids" do
      payload = bytes(id_list([5, 6, 0x1_0000_0001]))

      assert {:ok, %{mail_ids: [5, 6, 0x1_0000_0001]}} =
               ClientMail.read(:client_mail_delete, payload)

      assert {:ok, %{mail_ids: [5, 6, 0x1_0000_0001]}} =
               ClientMail.read(:client_mail_open, payload)
    end

    test "an empty list" do
      assert {:ok, %{mail_ids: []}} = ClientMail.read(:client_mail_open, bytes(id_list([])))
    end

    test "a truncated list is an error" do
      payload = bytes(id_list([5, 6]))
      assert {:error, _} = ClientMail.read(:client_mail_open, binary_part(payload, 0, 10))
    end

    test "an absurd count is refused" do
      payload = bytes(&PacketWriter.write_uint32(&1, 4_000_000_000))

      assert {:error, {:mail_list_too_long, 4_000_000_000}} =
               ClientMail.read(:client_mail_delete, payload)
    end
  end

  test "ClientMailPayCod (0x0123): mail id, mailbox unit" do
    payload =
      bytes(&(&1 |> PacketWriter.write_uint64(77) |> PacketWriter.write_uint32(0x2000_0010)))

    assert {:ok, %{mail_id: 77, mailbox_unit_id: 0x2000_0010}} =
             ClientMail.read(:client_mail_pay_cod, payload)

    assert {:error, _} = ClientMail.read(:client_mail_pay_cod, binary_part(payload, 0, 11))
  end

  test "ClientMailReturn (0x0124): mail id" do
    payload = bytes(&PacketWriter.write_uint64(&1, 123))
    assert {:ok, %{mail_id: 123}} = ClientMail.read(:client_mail_return, payload)
  end

  test "ClientMailTakeAllFromSelection (0x0125): ids, then the mailbox" do
    payload =
      bytes(fn w -> w |> id_list([1, 2]).() |> PacketWriter.write_uint32(99) end)

    assert {:ok, %{mail_ids: [1, 2], mailbox_unit_id: 99}} =
             ClientMail.read(:client_mail_take_all_from_selection, payload)
  end

  test "ClientMailTakeAttachment (0x0126): mail id, index, mailbox" do
    payload =
      bytes(fn w ->
        w
        |> PacketWriter.write_uint64(7)
        |> PacketWriter.write_uint32(3)
        |> PacketWriter.write_uint32(55)
      end)

    assert {:ok, %{mail_id: 7, index: 3, mailbox_unit_id: 55}} =
             ClientMail.read(:client_mail_take_attachment, payload)
  end

  test "ClientMailTakeCash (0x0127): mail id, mailbox" do
    payload = bytes(&(&1 |> PacketWriter.write_uint64(7) |> PacketWriter.write_uint32(55)))

    assert {:ok, %{mail_id: 7, mailbox_unit_id: 55}} =
             ClientMail.read(:client_mail_take_cash, payload)
  end

  describe "ClientMailSend (0x0168)" do
    defp send_payload(opts) do
      items = Keyword.get(opts, :items, [])
      items = items ++ List.duplicate(0, 10 - length(items))

      bytes(fn w ->
        w
        |> PacketWriter.write_wide_string(Keyword.get(opts, :name, "Robot"))
        |> PacketWriter.write_wide_string(Keyword.get(opts, :realm, "Bezgelor"))
        |> PacketWriter.write_wide_string(Keyword.get(opts, :subject, "Subject"))
        |> PacketWriter.write_wide_string(Keyword.get(opts, :message, "Body text"))
        |> PacketWriter.write_uint64(Keyword.get(opts, :credits, 0))
        |> PacketWriter.write_uint64(Keyword.get(opts, :cod, 0))
        |> PacketWriter.write_bits(Keyword.get(opts, :speed, 1), 2)
        |> PacketWriter.write_uint32(Keyword.get(opts, :unit, 0))
        |> then(fn w -> Enum.reduce(items, w, &PacketWriter.write_uint64(&2, &1)) end)
      end)
    end

    test "a text mail" do
      assert {:ok, m} = ClientMail.read(:client_mail_send, send_payload([]))

      assert %{
               name: "Robot",
               realm: "Bezgelor",
               subject: "Subject",
               message: "Body text",
               credits: 0,
               cash_on_delivery: 0,
               delivery_speed: 1,
               mailbox_unit_id: 0,
               item_guids: []
             } = m
    end

    test "credits, COD, speed, mailbox and items" do
      payload =
        send_payload(
          credits: 12_345,
          cod: 0,
          speed: 2,
          unit: 0x2000_0042,
          items: [9, 10, 11]
        )

      assert {:ok, m} = ClientMail.read(:client_mail_send, payload)
      assert m.credits == 12_345
      assert m.delivery_speed == 2
      assert m.mailbox_unit_id == 0x2000_0042
      assert m.item_guids == [9, 10, 11]
    end

    test "unicode and long text" do
      long = String.duplicate("é€ ", 100)

      assert {:ok, m} =
               ClientMail.read(:client_mail_send, send_payload(message: long, name: "Ünï"))

      assert m.message == long
      assert m.name == "Ünï"
    end

    test "all ten item slots are read, empty ones skipped" do
      assert {:ok, m} =
               ClientMail.read(
                 :client_mail_send,
                 send_payload(items: [1, 0, 3, 0, 0, 0, 0, 0, 0, 10])
               )

      assert m.item_guids == [1, 3, 10]
    end

    test "a truncated packet is an error" do
      payload = send_payload(items: [1])

      assert {:error, _} =
               ClientMail.read(:client_mail_send, binary_part(payload, 0, byte_size(payload) - 9))
    end
  end

  test "an unknown message is an error" do
    assert {:error, {:unknown_mail_message, :client_mail_nope}} =
             ClientMail.read(:client_mail_nope, <<>>)
  end

  describe "ClientPlayerInfoRequest (0x0597)" do
    test "type then identity" do
      payload =
        bytes(fn w ->
          w
          |> PacketWriter.write_bits(1, 4)
          |> PacketWriter.write_bits(1, 14)
          |> PacketWriter.write_uint64(4242)
        end)

      assert {:ok, %ClientPlayerInfoRequest{type: 1, realm_id: 1, id: 4242}, _} =
               ClientPlayerInfoRequest.read(PacketReader.new(payload))
    end
  end
end
