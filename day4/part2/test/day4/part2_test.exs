defmodule Day4.Part2Test do
  use ExUnit.Case

  alias Day4.Part2

  @data_dir Path.expand("../data", __DIR__)

  test "pattern matching" do
    assert Part2.matches(["r", "g", "b"], ["r", "g", "b"]) == {:ok, ["r", "g", "b"]}
    assert Part2.matches(["r", "g", "b"], ["?", "?", "?"]) == {:ok, ["r", "g", "b"]}
    assert Part2.matches(["?", "?", "?"], ["r", "g", "b"]) == {:ok, ["r", "g", "b"]}
    assert Part2.matches(["r", "?", "?"], ["?", "g", "?"]) == {:ok, ["r", "g", "?"]}
  end

  test "shortest pattern for line" do
    assert Part2.shortest_pattern("rgbrgbrgbr") == 3
    assert Part2.shortest_pattern("?rv") == 2
    assert Part2.shortest_pattern("o??v???y") == 5
    assert Part2.shortest_pattern("??bg?v??") == 4
    assert Part2.shortest_pattern("??b?????") == 1
    assert Part2.shortest_pattern("???") == 1
  end

  test "shortest pattern for file" do
    file = Path.join(@data_dir, "sample.txt")
    assert Part2.shortest_pattern_in_file(file) == 16
  end
end
