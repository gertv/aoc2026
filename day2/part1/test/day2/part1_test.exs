defmodule Day2.Part1Test do
  use ExUnit.Case

  test "calculate distance between two steps" do
    assert Day2.Part1.distance("r", "r") == 6
    assert Day2.Part1.distance("r", "o") == 1
    assert Day2.Part1.distance("r", "v") == 5
    assert Day2.Part1.distance("v", "r") == 1
  end

  test "total distance for program" do
    assert Day2.Part1.total_distance("roygbv" |> String.graphemes()) == 11
    assert Day2.Part1.total_distance("vbgyor" |> String.graphemes()) == 30
    assert Day2.Part1.total_distance("vvvvvv" |> String.graphemes()) == 35
  end
end
