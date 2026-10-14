defmodule BezgelorWorld.Scripts.BayOfBetrayal.Technopathy do
  @moduledoc """
  The charge of the Bay of Betrayal's **Technopathy**, pure. A player drains an Eldan Pylon or Battery and is full for `full_ms`, then the charge runs out over
  `decay_ms` (Spell4 76190 "Drain Energies": nothing for 20 s, then a tick every second for 60 s); spending it controls a piece of Eldan tech or an
  augmented creature for as long as the charge would have lasted ([QT]: the second person re-controls a thumper "just before the first person's Charge
  dies"). The data is the `technopathy` block of the adventure (`tools/research/bay.py`). The state is `%{guid => filled_at}`.
  """

  @type charges :: %{non_neg_integer() => integer()}

  @doc "The player is full now."
  @spec fill(charges(), non_neg_integer(), integer()) :: charges()
  def fill(charges, guid, now), do: Map.put(charges, guid, now)

  @doc "How much charge is left in milliseconds (0 when the player has none)."
  @spec remaining_ms(charges(), non_neg_integer(), integer(), map()) :: non_neg_integer()
  def remaining_ms(charges, guid, now, cfg) do
    case Map.get(charges, guid) do
      nil -> 0
      filled_at -> max(cfg["full_ms"] + cfg["decay_ms"] - (now - filled_at), 0)
    end
  end

  @doc "Whether the player has any charge."
  @spec charged?(charges(), non_neg_integer(), integer(), map()) :: boolean()
  def charged?(charges, guid, now, cfg), do: remaining_ms(charges, guid, now, cfg) > 0

  @doc "The charge as a percent: 100 while full, then down to 0 over the decay."
  @spec level(charges(), non_neg_integer(), integer(), map()) :: float()
  def level(charges, guid, now, cfg) do
    left = remaining_ms(charges, guid, now, cfg)
    if left >= cfg["decay_ms"], do: 100.0, else: left * 100.0 / cfg["decay_ms"]
  end

  @doc """
  Spend the charge: `{:ok, duration_ms, charges}` (the control lasts as long as the charge would have) or `:empty`.
  """
  @spec spend(charges(), non_neg_integer(), integer(), map()) :: {:ok, pos_integer(), charges()} | :empty
  def spend(charges, guid, now, cfg) do
    case remaining_ms(charges, guid, now, cfg) do
      0 -> :empty
      ms -> {:ok, ms, Map.delete(charges, guid)}
    end
  end

  @doc "Charges that have run out are forgotten."
  @spec prune(charges(), integer(), map()) :: charges()
  def prune(charges, now, cfg), do: charges |> Enum.filter(fn {guid, _} -> charged?(charges, guid, now, cfg) end) |> Map.new()
end
