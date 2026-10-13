defmodule BezgelorWorld.Notices do
  @moduledoc """
  Login notices in game (docs/design/login-notices.md): a few seconds after a player's login
  world entry, each active notice arrives as a ServerRealmBroadcast, a chat line, or the client's
  realm broadcast window for a window notice the account has not seen in its current version
  (`BezgelorProtocol.Notices.in_world/2`). The realm server sends the titles at character
  select (`BezgelorProtocol.Handler.RealmAuthHandler`).

  One process for the realm: it waits out the delay, so neither the connection nor the zone
  does any notice work, then reads the notices, sends them to the connection if it is still
  there and records the windows shown (idempotent). A logout before the delay sends nothing.

  The delay is there because the client's UI addons that show the line and the window
  (ChatLog, FloatTextPanel) load during the loading screen; a broadcast that arrives before
  they register is lost.

  Config (`config :bezgelor_world, :notices`): `enabled` (default true; off in tests),
  `delay_ms` (default 5000).
  """
  use GenServer

  alias BezgelorDb.Notices, as: Store
  alias BezgelorProtocol.{Connection, PacketWriter}
  alias BezgelorProtocol.Notices, as: Packets

  require Logger

  @default_delay_ms 5_000

  # ---------------------------------------------------------------------------
  # API
  # ---------------------------------------------------------------------------

  def start_link(opts \\ []), do: GenServer.start_link(__MODULE__, opts, name: Keyword.get(opts, :name, __MODULE__))

  @doc "A character logged in (not a teleport's re-entry): send the notices to `connection` after the delay."
  @spec login(integer(), integer(), pid()) :: :ok
  def login(account_id, character_id, connection) when is_pid(connection) do
    if enabled?() and Process.whereis(__MODULE__),
      do: GenServer.cast(__MODULE__, {:login, account_id, character_id, connection}),
      else: :ok
  end

  @doc "Send the notices to `connection` now (what the delayed login does). Returns what was sent."
  @spec deliver(integer(), integer(), pid()) :: [{integer(), :high | :low}]
  def deliver(account_id, character_id, connection) do
    Logger.metadata(account_id: account_id, character_id: character_id)
    notices = Store.active()
    plan = Packets.in_world(notices, Store.seen_versions(account_id, Enum.map(notices, & &1.id)))

    for {notice, tier} <- plan do
      send_packet(connection, Packets.broadcast(notice, tier))
      if tier == :high, do: Store.mark_seen(notice, account_id)
    end

    windows = Enum.count(plan, &match?({_, :high}, &1))

    if plan != [] do
      Logger.info("[Notices] sent #{length(plan)} login notices (#{windows} as a window) to character #{character_id}")
      :telemetry.execute([:bezgelor, :notices, :delivered], %{count: length(plan), windows: windows}, %{character_id: character_id})
    end

    Enum.map(plan, fn {n, tier} -> {n.id, tier} end)
  end

  @doc "Whether login notices are sent in game."
  def enabled?, do: Keyword.get(config(), :enabled, true)

  defp delay_ms, do: Keyword.get(config(), :delay_ms, @default_delay_ms)
  defp config, do: Application.get_env(:bezgelor_world, :notices, [])

  defp send_packet(pid, %module{} = packet) do
    {:ok, writer} = module.write(packet, PacketWriter.new())
    Connection.send_packet(pid, module.opcode(), PacketWriter.to_binary(writer))
  end

  # ---------------------------------------------------------------------------
  # Server
  # ---------------------------------------------------------------------------

  @impl true
  def init(_opts), do: {:ok, %{}}

  @impl true
  def handle_cast({:login, account_id, character_id, pid}, state) do
    Process.send_after(self(), {:deliver, account_id, character_id, pid}, delay_ms())
    {:noreply, state}
  end

  @impl true
  def handle_info({:deliver, account_id, character_id, pid}, state) do
    if Process.alive?(pid) do
      try do
        deliver(account_id, character_id, pid)
      rescue
        e -> Logger.warning("[Notices] login notices for character #{character_id} skipped: #{Exception.message(e)}")
      end
    else
      Logger.debug("[Notices] character #{character_id} left before the login notices")
    end

    {:noreply, state}
  end
end
