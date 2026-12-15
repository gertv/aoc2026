defmodule Day10.Part1Test do
  use ExUnit.Case

  alias Day10.Part1

  @data_dir Path.expand("../data", __DIR__)

  @grid1_file Path.join(@data_dir, "sample1.txt")
  @grid1 Part1.read(@grid1_file) |> List.first()

  test "grid 1 read" do
    assert Map.get(@grid1, {1, 1}) == "#"
    assert Map.get(@grid1, {2, 2}) == "@"
    assert Map.get(@grid1, {4, 4}) == "."
    assert Map.get(@grid1, {6, 6}) == "S"
  end

  test "grid 1 walkable neighbours" do
    assert Part1.walkable(@grid1, {2, 2}) == [{3, 2}]
    assert Part1.walkable(@grid1, {4, 2}) == [{5, 2}, {3, 2}, {4, 3}]
  end

  test "grid 1 route for robot 1" do
    assert Part1.route_for(@grid1, {2, 2}) == 8
  end

  test "solves sample input for grid 1" do
    assert Part1.routes(@grid1) == 28
  end

  test "solves sample input" do
    file = Path.join(@data_dir, "sample.txt")
    assert Part1.solve(file) == 48384
  end
end
