defmodule Day6.Part2Test do
  use ExUnit.Case

  alias Day6.Part2

  @data_dir Path.expand("../data", __DIR__)
  @references %{"1" => {11, 20}, "2" => {10, 22}, "3" => {12, 20}}

  test "build grid" do
    steps =
      [
        {{4, [9, 1]}, %{4 => {0, 0}}},
        {{9, [4, 6, 2]}, %{4 => {0, 0}, 9 => {0, 1}}},
        {{1, [4, 9, 6]}, %{4 => {0, 0}, 9 => {0, 1}, 1 => {1, 0}}},
        {{2, [5, 6, 9]}, %{4 => {0, 0}, 9 => {0, 1}, 1 => {1, 0}, 2 => {0, 2}}},
        {{3, [1, 6, 8]}, %{4 => {0, 0}, 9 => {0, 1}, 1 => {1, 0}, 2 => {0, 2}, 3 => {2, 0}}},
        {{6, [1, 5, 8, 9]},
         %{4 => {0, 0}, 9 => {0, 1}, 1 => {1, 0}, 2 => {0, 2}, 3 => {2, 0}, 6 => {1, 1}}}
      ]

    steps
    |> Enum.reduce(%{}, fn {input, expected}, acc ->
      assert Part2.append_coordinates(acc, input) == expected
      expected
    end)
  end

  test "parse" do
    file = Path.join(@data_dir, "sample.txt")
    grid = Part2.parse(file)

    assert grid |> Enum.count() == 9
    assert grid |> Map.get("6") |> Enum.sort() == ["1", "5", "8", "9"]
  end

  test "solves sample input" do
    file = Path.join(@data_dir, "sample.txt")
    assert Part2.solve(file, @references, "7") == {12, 22}
  end
end
