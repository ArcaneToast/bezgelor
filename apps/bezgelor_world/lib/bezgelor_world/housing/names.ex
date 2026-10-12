defmodule BezgelorWorld.Housing.Names do
  @moduledoc """
  Residence names (ClientHousingRenameProperty): the client's text filter rule
  for `UserText.HousingResidenceName` (NexusForever `UserText`, from the
  client's text filter constructor): 3 to 24 characters, no leading or
  trailing space and no consecutive spaces.
  """

  @min 3
  @max 24

  # ServerHousingResult InvalidResidenceName.
  @invalid 47

  @doc "`{:ok, name}` or `{:error, 47}` (InvalidResidenceName)."
  @spec validate(String.t()) :: {:ok, String.t()} | {:error, non_neg_integer()}
  def validate(name) when is_binary(name) do
    length = String.length(name)

    cond do
      length < @min or length > @max -> {:error, @invalid}
      String.trim(name) != name -> {:error, @invalid}
      String.contains?(name, "  ") -> {:error, @invalid}
      String.match?(name, ~r/[\x00-\x1F]/u) -> {:error, @invalid}
      true -> {:ok, name}
    end
  end

  def validate(_), do: {:error, @invalid}
end
