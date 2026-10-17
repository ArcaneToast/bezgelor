defmodule BezgelorProtocol.Packets.World.ClientCheatTest do
  @moduledoc """
  ClientCheat (0x03E0), what the client's `/c` slash command sends: one wide string, the
  layout of the client's pack function (`0x14007ae80`, which jumps to the shared wide-string
  writer `0x140336040`; size function `0x14007ae30`: 1 + 7 bits of length up to 127
  characters, 1 + 15 above, then 16 bits a character).
  """
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.{PacketReader, PacketWriter}
  alias BezgelorProtocol.Packets.World.Chat.ClientCheat

  defp read(payload), do: ClientCheat.read(PacketReader.new(payload))

  test "the opcode is ClientCheat" do
    assert ClientCheat.opcode() == :client_cheat
    assert BezgelorProtocol.Opcode.to_integer(:client_cheat) == 0x03E0
  end

  test "reads the text as the client writes it (short length: flag 0, 7 bits)" do
    # "stuck": flag bit 0, length 5 in the next 7 bits -> 0x0A, then UTF-16LE.
    payload = <<0x0A>> <> :unicode.characters_to_binary("stuck", :utf8, {:utf16, :little})
    assert {:ok, %ClientCheat{message: "stuck"}, _} = read(payload)
  end

  test "reads a long line (flag 1, 15 bits of length)" do
    text = "teleport transmat " <> String.duplicate("Thayd ", 30)

    payload =
      PacketWriter.new() |> PacketWriter.write_wide_string(text) |> PacketWriter.to_binary()

    assert String.length(text) > 127
    assert {:ok, %ClientCheat{message: ^text}, _} = read(payload)
  end

  test "an empty /c arrives as an empty string" do
    assert {:ok, %ClientCheat{message: ""}, _} = read(<<0>>)
  end

  test "a cut-short payload is refused" do
    payload = <<0x0A>> <> :unicode.characters_to_binary("stu", :utf8, {:utf16, :little})
    assert {:error, _} = read(payload)
  end
end
