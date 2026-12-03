defmodule Day3.Part2Test do
  use ExUnit.Case

  @data_dir Path.expand("../data", __DIR__)

  @examples [
    {"example1.txt", 1},
    {"example2.txt", 1},
    {"example3.txt", 1},
    {"example4.txt", 1},
    {"example5.txt", 6},
    {"example6.txt", 6},
    {"example7.txt", 5},
    {"example8.txt", 196}
  ]

  test "to_square" do
    assert Day3.Part2.to_square({0, 0}, {0, 4}) == [{4, 0}, {4, 4}]
    assert Day3.Part2.to_square({0, 1}, {1, 4}) == [{3, 0}, {4, 3}]
  end

  test "parse file" do
    result = Day3.Part2.parse(@data_dir |> Path.join("example1.txt"))
    assert result == [{0, 0}, {0, 4}, {4, 0}, {4, 4}]
  end

  for {filename, expected} <- @examples do
    test "#{filename} has #{expected} square forest(s)" do
      input = Day3.Part2.parse(@data_dir |> Path.join(unquote(filename)))
      assert Day3.Part2.count_square_forests(input) == unquote(expected)
    end
  end
end
