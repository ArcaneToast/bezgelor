defmodule Bezgelor.Events.TestHelpers do
  @moduledoc """
  Helpers for tests that check what a flow emits.

  `subscribe/1` attaches a `:telemetry` handler for event names (atoms from
  the taxonomy) that forwards every emit, from any process, to the test as
  `{:event, name, attrs}`; it is detached when the test ends. Use
  `assert_receive {:event, :quest_completed, %{character_id: ^id}}`.

  For the written rows, `Bezgelor.Events.flush/0` then
  `Bezgelor.Events.Sink.Memory.events(character_id: id)` (the test sink).
  """

  import ExUnit.Callbacks, only: [on_exit: 1]

  alias Bezgelor.Events.Taxonomy

  @doc "Forward the named events to the calling test process."
  @spec subscribe([atom()]) :: :ok
  def subscribe(names) when is_list(names) do
    test = self()
    id = "events-test-#{inspect(test)}-#{System.unique_integer([:positive])}"
    by_event = Map.new(names, &{Taxonomy.telemetry_event(&1), &1})

    :telemetry.attach_many(
      id,
      Map.keys(by_event),
      fn event, _m, meta, _ -> send(test, {:event, Map.fetch!(by_event, event), meta}) end,
      nil
    )

    on_exit(fn -> :telemetry.detach(id) end)
    :ok
  end
end
