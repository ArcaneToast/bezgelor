defmodule Bezgelor.Events.Schema.Inet do
  @moduledoc "An `inet` column as `%Postgrex.INET{}` (cast from a string or tuple)."
  use Ecto.Type

  def type, do: :inet

  def cast(%Postgrex.INET{} = v), do: {:ok, v}

  def cast(v) do
    case Bezgelor.Events.Ip.parse(v) do
      nil -> :error
      tuple -> {:ok, %Postgrex.INET{address: tuple}}
    end
  end

  def dump(%Postgrex.INET{} = v), do: {:ok, v}
  def dump(_), do: :error

  def load(%Postgrex.INET{} = v), do: {:ok, v}
  def load(_), do: :error

  @doc "The address as a string."
  def to_string(%Postgrex.INET{address: a}), do: a |> :inet.ntoa() |> List.to_string()
  def to_string(_), do: nil
end
