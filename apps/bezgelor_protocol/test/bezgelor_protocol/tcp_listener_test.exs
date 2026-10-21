defmodule BezgelorProtocol.TcpListenerTest do
  use ExUnit.Case
  @moduletag :no_client_data

  alias BezgelorProtocol.TcpListener

  @moduletag :capture_log

  describe "start_link/1" do
    test "starts TCP listener on specified port" do
      opts = [
        port: 0,  # Random available port
        handler: BezgelorProtocol.Connection,
        name: :test_listener
      ]

      {:ok, _pid} = TcpListener.start_link(opts)

      # Verify we can get the port
      port = TcpListener.get_port(:test_listener)
      assert is_integer(port)
      assert port > 0

      # Clean up
      TcpListener.stop(:test_listener)
    end
  end

  describe "child_spec/1" do
    # bez-jio: the listener was started under Ranch's own supervisor, so stopping the
    # application waited its full 5 s shutdown, killed it, and Ranch started it again.
    # (The world connection's logout on shutdown: BezgelorWorld.CleanStopTest.)
    test "stopping the supervisor closes the listener and its connections at once, for good" do
      spec =
        TcpListener.child_spec(
          port: 0,
          handler: BezgelorProtocol.Connection,
          handler_opts: [connection_type: :auth],
          name: :embedded_test_listener
        )

      {:ok, sup} = Supervisor.start_link([spec], strategy: :one_for_one)
      port = TcpListener.get_port(:embedded_test_listener)
      {:ok, socket} = :gen_tcp.connect(~c"localhost", port, [:binary, active: false])
      # ServerHello: the connection is up.
      {:ok, _hello} = :gen_tcp.recv(socket, 0, 5_000)

      started = System.monotonic_time(:millisecond)
      :ok = Supervisor.stop(sup)
      assert System.monotonic_time(:millisecond) - started < 2_000

      assert {:error, :closed} = :gen_tcp.recv(socket, 0, 1_000)

      # And the listener is gone for good, not restarted by Ranch.
      Process.sleep(100)
      assert {:error, :econnrefused} = :gen_tcp.connect(~c"localhost", port, [:binary])
    end
  end
end
