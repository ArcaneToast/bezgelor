defmodule BezgelorWorld.Zone.ClientSideInteractionsTest do
  @moduledoc """
  The client's CSIResponse codes and the time limits read from its ClientSideInteraction rows
  (docs/research/2026-10-11-npe.md, section 11).
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Store
  alias BezgelorWorld.Zone.ClientSideInteractions

  test "the answers: 3 started, 1 succeeded, 0 failed, 2 cancelled; never-sent codes fail" do
    assert ClientSideInteractions.answer(3) == :started
    assert ClientSideInteractions.answer(1) == :succeeded
    assert ClientSideInteractions.answer(0) == :failed
    assert ClientSideInteractions.answer(2) == :cancelled
    for code <- 4..7, do: assert(ClientSideInteractions.answer(code) == :failed)

    for answer <- [:started, :succeeded, :failed, :cancelled],
        do: assert(ClientSideInteractions.answer(ClientSideInteractions.code(answer)) == answer)
  end

  defp spell(id) do
    {:ok, spell} = Store.get(:spells, id)
    spell
  end

  test "a spell's row comes from its Spell4Base clientSideInteractionId" do
    # Construct the Moodie Fear Fetish: RapidTappingInverse, 3000 threshold, 20 s.
    assert %{id: 345, interactionType: 7, duration: 20_000} = ClientSideInteractions.row(spell(34_608))
    # A Departures Terminal: YesNo, 60 s.
    assert %{id: 356, interactionType: 4, duration: 60_000} = ClientSideInteractions.row(spell(34_680))
    # Not a CSI spell.
    assert ClientSideInteractions.row(%{id: 1, base_spell_id: 1}) == nil
  end

  test "the time limit after the start: the row's duration and a 2 s grace; none for Memory" do
    assert ClientSideInteractions.time_limit(spell(34_608)) == 22_000
    assert ClientSideInteractions.time_limit(spell(34_680)) == 62_000
    # A Memory window (ClientSideInteraction 383, interactionType 5): the client's limit skips it.
    assert %{interactionType: 5} = ClientSideInteractions.row(spell(36_197))
    assert ClientSideInteractions.time_limit(spell(36_197)) == nil
  end
end
