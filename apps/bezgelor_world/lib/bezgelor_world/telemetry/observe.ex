defmodule BezgelorWorld.Telemetry.Observe do
  @moduledoc """
  The few instrumentation helpers the hot paths call (foundation F9).

  Everything here is cheap on purpose: a span is two `:telemetry.execute/3`
  calls and one `System.monotonic_time/0`; a gauge read (`Process.info/2`)
  is a few hundred nanoseconds. Nothing allocates per packet.

  ## Events

  | Event | Measurements | Metadata |
  |---|---|---|
  | `[:bezgelor, :zone, :tick, :start / :stop / :exception]` | span: `system_time` / `duration` | start: `zone_id`, `instance_id`; stop: also `players`, `creatures`, `queue_len` |
  | `[:bezgelor, :zone, :creature_tick, :start / :stop / :exception]` | span | start: `zone_id`; stop: `casts` |

  The zone tick is the 250 ms `{:creature_tick, n}` message of
  `BezgelorWorld.Zone.Instance` (creature AI, auras, regeneration, scripts,
  loot): the whole handler is the "zone tick" span, and the creature AI step
  inside it (`Zone.Creatures.tick/4`) is the "creature tick" span.
  """

  @doc """
  Run a zone tick (`fun` returns the GenServer reply `{:noreply, state}`) inside
  the `[:bezgelor, :zone, :tick]` span. The stop event carries the zone's
  population and its message queue length, which the metrics store keeps.
  """
  @spec zone_tick(map(), (-> {:noreply, map()})) :: {:noreply, map()}
  def zone_tick(%{zone_id: zone_id, instance_id: instance_id}, fun) when is_function(fun, 0) do
    :telemetry.span([:bezgelor, :zone, :tick], %{zone_id: zone_id, instance_id: instance_id}, fn ->
      {:noreply, new_state} = reply = fun.()
      {reply, stop_metadata(new_state, zone_id, instance_id)}
    end)
  end

  @doc """
  Run the creature AI step of a tick (`fun` returns `{zone_creatures, casts}`)
  inside the `[:bezgelor, :zone, :creature_tick]` span.
  """
  @spec creature_tick(non_neg_integer(), (-> {term(), list()})) :: {term(), list()}
  def creature_tick(zone_id, fun) when is_function(fun, 0) do
    :telemetry.span([:bezgelor, :zone, :creature_tick], %{zone_id: zone_id}, fn ->
      {_zone_creatures, casts} = result = fun.()
      {result, %{zone_id: zone_id, casts: length(casts)}}
    end)
  end

  defp stop_metadata(state, zone_id, instance_id) do
    {:message_queue_len, queue_len} = Process.info(self(), :message_queue_len)

    %{
      zone_id: zone_id,
      instance_id: instance_id,
      players: player_count(state),
      creatures: creature_count(state),
      queue_len: queue_len
    }
  end

  defp player_count(%{players: %MapSet{} = players}), do: MapSet.size(players)
  defp player_count(_state), do: 0

  defp creature_count(%{zone_creatures: %{creatures: creatures}}) when is_map(creatures),
    do: map_size(creatures)

  defp creature_count(_state), do: 0
end
