defmodule Day4.Part1Test do
  use ExUnit.Case

  @data_dir Path.expand("../data", __DIR__)

  test "pattern matching" do
    assert Day4.Part1.matches(["r", "g", "b"], ["r", "g", "b"]) == {:ok, ["r", "g", "b"]}
    assert Day4.Part1.matches(["r", "g", "b"], ["?", "?", "?"]) == {:ok, ["r", "g", "b"]}
    assert Day4.Part1.matches(["?", "?", "?"], ["r", "g", "b"]) == {:ok, ["r", "g", "b"]}
    assert Day4.Part1.matches(["r", "?", "?"], ["?", "g", "?"]) == {:ok, ["r", "g", "?"]}
  end

  test "shortest pattern for line" do
    assert Day4.Part1.shortest_pattern("rgbrgbrgbr") == 3
    assert Day4.Part1.shortest_pattern("?rv") == 2
    assert Day4.Part1.shortest_pattern("o??v???y") == 5
    assert Day4.Part1.shortest_pattern("??bg?v??") == 4
    assert Day4.Part1.shortest_pattern("??b?????") == 1
    assert Day4.Part1.shortest_pattern("???") == 1
  end

  test "shortest pattern for file" do
    file = Path.join(@data_dir, "sample.txt")
    assert Day4.Part1.shortest_patterns(file) == 16
  end
end
