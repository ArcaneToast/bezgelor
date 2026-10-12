defmodule Bezgelor.Events.Application do
  @moduledoc """
  Starts the stream on this node: the debug toggles, the rollup aggregator,
  the buffer and (unless switched off) the maintenance jobs. The counters
  the emitters use and the IP salt are set up before any child starts, so an
  emit during start-up is counted rather than lost silently.

  `:one_for_one`: a crashed buffer loses only what it held; emitters drop
  (and count) while it restarts.
  """

  use Application

  alias Bezgelor.Events.{AuditBridge, Buffer, Debug, Ip, Maintenance, Rollups}

  @impl true
  def start(_type, _args) do
    Buffer.init_counters()
    Ip.init()
    AuditBridge.attach()

    maintenance =
      if Application.get_env(:bezgelor_events, :maintenance, true), do: [Maintenance], else: []

    children = [Debug, Rollups, Buffer] ++ maintenance

    Supervisor.start_link(children, strategy: :one_for_one, name: Bezgelor.Events.Supervisor)
  end

  @impl true
  def prep_stop(state) do
    # Write what is held before the Repo goes away.
    Bezgelor.Events.flush()
    state
  catch
    _, _ -> state
  end
end
