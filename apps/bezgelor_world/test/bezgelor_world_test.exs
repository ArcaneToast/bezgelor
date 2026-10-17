defmodule BezgelorWorldTest do
  use ExUnit.Case
  @moduletag :no_client_data
  doctest BezgelorWorld

  test "greets the world" do
    assert BezgelorWorld.hello() == :world
  end
end
