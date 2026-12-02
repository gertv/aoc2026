defmodule Day2.Part2Test do
  use ExUnit.Case

  test "calculate distance between two steps" do
    assert Day2.Part2.distance("r", "r") == 6
    assert Day2.Part2.distance("r", "o") == 1
    assert Day2.Part2.distance("r", "v") == 5
    assert Day2.Part2.distance("v", "r") == 1
  end

  test "maximum distance for program" do
    assert Day2.Part2.max_distance("vrvbvg" |> String.graphemes()) == 33
    assert Day2.Part2.max_distance("groovyyoyo" |> String.graphemes()) == 55
    assert Day2.Part2.max_distance("roygbvroygbvroygbv" |> String.graphemes()) == 103
  end

  test "distance by letter for program" do
    assert Day2.Part2.distance_by_letter("vrvbvg" |> String.graphemes()) == %{
             "b" => 0,
             "g" => 0,
             "r" => 6,
             "v" => 12
           }

    assert Day2.Part2.distance_by_letter("groovyyoyo" |> String.graphemes()) == %{
             "g" => 0,
             "o" => 18,
             "r" => 6,
             "v" => 0,
             "y" => 12
           }

    assert Day2.Part2.distance_by_letter("roygbvroygbvroygbv" |> String.graphemes()) == %{
             "b" => 12,
             "g" => 12,
             "o" => 12,
             "r" => 18,
             "v" => 12,
             "y" => 12
           }
  end
end
