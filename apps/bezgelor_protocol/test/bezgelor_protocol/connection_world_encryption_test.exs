defmodule BezgelorProtocol.ConnectionWorldEncryptionTest do
  @moduledoc """
  On the world connection every server message must arrive inside
  ServerRealmEncrypted - the client drops anything else ("message from [id]
  without wrapper"). Handlers reply with plain `{:reply, ...}` tuples; the
  Connection must wrap them.
  """
  use ExUnit.Case
  @moduletag :no_client_data

  alias BezgelorCrypto.PacketCrypt
  alias BezgelorProtocol.{Connection, Framing, Opcode, PacketRegistry, TcpListener}

  @moduletag :capture_log

  # A client opcode no protocol handler uses.
  @test_opcode :client_housing_residence_privacy_level

  defmodule ReplyHandler do
    @behaviour BezgelorProtocol.Handler

    @impl true
    def handle(<<1>>, state), do: {:reply, :server_chat, <<1, 2, 3>>, state}

    def handle(<<2>>, state),
      do: {:reply_multi, [{:server_chat, <<4>>}, {:server_entity_destroy, <<5>>}], state}

    def handle(<<3>>, state), do: {:reply_encrypted, :server_chat, <<6>>, state}

    # Unknown result shape: logged and dropped, the connection stays up.
    def handle(<<4>>, state), do: {:reply, :server_chat, <<7>>, state, broadcast: :nearby}
  end

  setup do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: Connection,
        name: :test_world_encryption_listener,
        handler_opts: [connection_type: :world]
      )

    :ok = PacketRegistry.register(@test_opcode, ReplyHandler)

    on_exit(fn ->
      PacketRegistry.unregister(@test_opcode)
      TcpListener.stop(:test_world_encryption_listener)
    end)

    port = TcpListener.get_port(:test_world_encryption_listener)
    {:ok, socket} = :gen_tcp.connect(~c"localhost", port, [:binary, active: false])
    crypt = PacketCrypt.new(PacketCrypt.key_from_auth_build())

    {[{:server_hello, _}], buffer} = recv_world(socket, crypt, <<>>, 1)
    %{socket: socket, crypt: crypt, buffer: buffer}
  end

  test "a plain {:reply, ...} is sent inside ServerRealmEncrypted", ctx do
    send_plain(ctx.socket, <<1>>)
    assert {[{:server_chat, <<1, 2, 3>>}], _} = recv_world(ctx.socket, ctx.crypt, ctx.buffer, 1)
  end

  test "a {:reply, ...} to a ClientEncrypted packet is sent encrypted", ctx do
    send_encrypted(ctx.socket, ctx.crypt, <<1>>)
    assert {[{:server_chat, <<1, 2, 3>>}], _} = recv_world(ctx.socket, ctx.crypt, ctx.buffer, 1)
  end

  test "every packet of a {:reply_multi, ...} is sent encrypted", ctx do
    send_encrypted(ctx.socket, ctx.crypt, <<2>>)

    assert {[{:server_chat, <<4>>}, {:server_entity_destroy, <<5>>}], _} =
             recv_world(ctx.socket, ctx.crypt, ctx.buffer, 2)
  end

  test "{:reply_encrypted, ...} uses the world wrapper, not ServerAuthEncrypted", ctx do
    send_encrypted(ctx.socket, ctx.crypt, <<3>>)
    assert {[{:server_chat, <<6>>}], _} = recv_world(ctx.socket, ctx.crypt, ctx.buffer, 1)
  end

  test "an unexpected handler result doesn't kill the connection", ctx do
    send_encrypted(ctx.socket, ctx.crypt, <<4>>)
    send_encrypted(ctx.socket, ctx.crypt, <<1>>)
    assert {[{:server_chat, <<1, 2, 3>>}], _} = recv_world(ctx.socket, ctx.crypt, ctx.buffer, 1)
  end

  defp send_plain(socket, payload) do
    :ok = :gen_tcp.send(socket, Framing.frame_packet(Opcode.to_integer(@test_opcode), payload))
  end

  defp send_encrypted(socket, crypt, payload) do
    inner = <<Opcode.to_integer(@test_opcode)::little-16, payload::binary>>
    {:ok, encrypted} = PacketCrypt.encrypt(crypt, inner)
    wrapped = <<byte_size(encrypted) + 4::little-32, encrypted::binary>>
    :ok = :gen_tcp.send(socket, Framing.frame_packet(Opcode.to_integer(:client_encrypted), wrapped))
  end

  # Receive `count` server messages; fail on any frame not wrapped in ServerRealmEncrypted.
  defp recv_world(socket, crypt, buffer, count, acc \\ [])

  defp recv_world(_socket, _crypt, buffer, count, acc) when length(acc) >= count,
    do: {Enum.reverse(acc), buffer}

  defp recv_world(socket, crypt, buffer, count, acc) do
    {:ok, data} = :gen_tcp.recv(socket, 0, 5_000)
    {:ok, frames, rest} = Framing.parse_packets(buffer <> data)

    acc =
      Enum.reduce(frames, acc, fn {opcode, payload}, acc ->
        assert opcode == Opcode.to_integer(:server_realm_encrypted),
               "unwrapped world packet #{inspect(Opcode.from_integer(opcode))}"

        <<size::little-32, encrypted::binary>> = payload
        assert size == byte_size(encrypted) + 4
        {:ok, <<inner::little-16, inner_payload::binary>>} = PacketCrypt.decrypt(crypt, encrypted)
        {:ok, name} = Opcode.from_integer(inner)
        [{name, inner_payload} | acc]
      end)

    recv_world(socket, crypt, rest, count, acc)
  end
end
