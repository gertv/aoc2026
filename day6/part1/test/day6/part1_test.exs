defmodule Day6.Part1Test do
  use ExUnit.Case

  alias Day6.Part1

  @data_dir Path.expand("../data", __DIR__)

  test "parse" do
    file = Path.join(@data_dir, "sample.txt")
    grid = Part1.parse(file)

    assert grid |> Enum.count() == 9
    assert grid |> Map.get("6") |> Enum.sort() == ["1", "5", "8", "9"]
  end

  test "solves sample input" do
    file = Path.join(@data_dir, "sample.txt")
    assert Part1.solve(file) == "6"
  end
end
