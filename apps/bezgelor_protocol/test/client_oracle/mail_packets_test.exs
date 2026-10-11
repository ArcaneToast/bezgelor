defmodule BezgelorProtocol.ClientOracle.MailPacketsTest do
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle

  alias BezgelorProtocol.Packets.World.{
    ServerMailAvailable,
    ServerMailItemDeprecation,
    ServerMailResult,
    ServerMailTakeAttachment,
    ServerMailUnavailable,
    ServerPlayerInfoBasicResponse
  }

  defp check(module, packet) do
    payload = ClientOracle.encode(module, packet)
    opcode = module.opcode()
    assert :ok = ClientOracle.accepts?(opcode, payload)

    assert {:error, _} =
             ClientOracle.accepts?(opcode, binary_part(payload, 0, byte_size(payload) - 1))
  end

  defp player_mail(id, extra \\ %{}) do
    Map.merge(
      %{
        mail_id: id,
        sender_type: 0,
        subject: "Hello there",
        message: "Here is the stuff I promised you.",
        from_creature_id: 0,
        currency_sent_amount: 0,
        cost_on_delivery_amount: 0,
        expiry_days: 29.5,
        flags: 0,
        sender: {1, 101},
        attachments: []
      },
      extra
    )
  end

  describe "ServerMailAvailable" do
    test "empty inbox", do: check(ServerMailAvailable, %ServerMailAvailable{new_mail: false})

    test "a text mail" do
      check(ServerMailAvailable, %ServerMailAvailable{new_mail: true, mails: [player_mail(1)]})
    end

    test "a mail with credits, COD, attachments and flags" do
      check(ServerMailAvailable, %ServerMailAvailable{
        new_mail: true,
        mails: [
          player_mail(7, %{
            currency_sent_amount: 123_456,
            flags: 0x0A,
            attachments: [
              %{item_id: 12_345, stack_count: 3, charges: 2},
              %{item_id: 1, stack_count: 1}
            ]
          }),
          player_mail(8, %{cost_on_delivery_amount: 5_000, attachments: [%{item_id: 99}]})
        ]
      })
    end

    test "system mail from a creature and from a GM, with localized text ids" do
      check(ServerMailAvailable, %ServerMailAvailable{
        new_mail: false,
        mails: [
          player_mail(2, %{
            sender_type: 1,
            from_creature_id: 12_345,
            sender: {0, 0},
            subject: "",
            message: "",
            subject_string_id: 5_000,
            body_string_id: 5_001
          }),
          player_mail(3, %{sender_type: 2, sender: {1, 0x4000_0000_0000_0001}})
        ]
      })
    end

    test "long text takes the 15-bit length form" do
      long = String.duplicate("Ünïcode text. ", 40)

      check(ServerMailAvailable, %ServerMailAvailable{
        new_mail: true,
        mails: [player_mail(4, %{subject: String.slice(long, 0, 140), message: long})]
      })
    end

    test "ten attachments" do
      attachments = for i <- 1..10, do: %{item_id: 1000 + i, stack_count: i}
      check(ServerMailAvailable, %ServerMailAvailable{mails: [player_mail(5, %{attachments: attachments})]})
    end
  end

  describe "the small mail messages" do
    for {action, name} <- [{1, "send"}, {2, "take cash"}, {3, "pay COD"}, {5, "delete"}] do
      test "ServerMailResult #{name}" do
        check(ServerMailResult, %ServerMailResult{action: unquote(action), mail_id: 42, result: :ok})
      end
    end

    test "ServerMailResult carries an error" do
      check(ServerMailResult, %ServerMailResult{
        action: 1,
        mail_id: 0,
        result: :mail_cannot_find_player
      })
    end

    test "ServerMailTakeAttachment" do
      check(ServerMailTakeAttachment, %ServerMailTakeAttachment{mail_id: 77, result: :ok, index: 2})

      check(ServerMailTakeAttachment, %ServerMailTakeAttachment{
        mail_id: 77,
        result: :item_inventory_full,
        index: 0
      })
    end

    test "ServerMailUnavailable", do: check(ServerMailUnavailable, %ServerMailUnavailable{mail_id: 9})

    test "ServerMailItemDeprecation" do
      check(ServerMailItemDeprecation, %ServerMailItemDeprecation{mail_ids: [1, 2, 3]})
      check(ServerMailItemDeprecation, %ServerMailItemDeprecation{mail_ids: [5]})
    end
  end

  # The client's decoded struct (hex of its in-memory layout), so values are
  # checked, not only the number of bits consumed.
  defp decoded(module, packet) do
    {:ok, %{struct: hex}} = ClientOracle.unpack(module.opcode(), ClientOracle.encode(module, packet))
    Base.decode16!(hex, case: :lower)
  end

  describe "the client decodes the values we send" do
    test "ServerMailResult" do
      assert <<3::little-32, _::32, 0x1122334455667788::little-64, 0x40::little-32, _::binary>> =
               decoded(ServerMailResult, %ServerMailResult{
                 action: 3,
                 mail_id: 0x1122334455667788,
                 result: :mail_busy
               })
    end

    test "ServerMailTakeAttachment" do
      assert <<0x1122334455667788::little-64, 0x42::little-32, 7::little-32>> =
               decoded(ServerMailTakeAttachment, %ServerMailTakeAttachment{
                 mail_id: 0x1122334455667788,
                 result: :mail_no_attachment,
                 index: 7
               })
    end

    test "ServerMailUnavailable" do
      assert <<0x1122334455667788::little-64>> =
               decoded(ServerMailUnavailable, %ServerMailUnavailable{mail_id: 0x1122334455667788})
    end
  end

  describe "ServerPlayerInfoBasicResponse (a mail sender's name)" do
    test "a character" do
      check(ServerPlayerInfoBasicResponse, %ServerPlayerInfoBasicResponse{
        realm_id: 1,
        id: 101,
        name: "Tester",
        faction: 167
      })
    end

    test "not found" do
      check(ServerPlayerInfoBasicResponse, %ServerPlayerInfoBasicResponse{
        result_code: 1,
        realm_id: 1,
        id: 999
      })
    end
  end

end
