defmodule Day3.Part1Test do
  use ExUnit.Case

  @data_dir Path.expand("../data", __DIR__)

  @examples [
    {"example1.txt", 1},
    {"example2.txt", 1},
    {"example3.txt", 1},
    {"example4.txt", 1},
    {"example5.txt", 2},
    {"example6.txt", 2},
    {"example7.txt", 2},
    {"example8.txt", 2},
    {"example9.txt", 5},
    {"example10.txt", 30}
  ]

  test "parse row" do
    assert Day3.Part1.parse_row(1, ".##.#") == %Day3.Part1.Row{
             id: 1,
             trees: MapSet.new([1, 2, 4])
           }
  end

  test "parse file" do
    result = Day3.Part1.parse(@data_dir |> Path.join("example1.txt"))
    assert result |> Enum.count() == 5

    assert result |> List.first() == %Day3.Part1.Row{
             id: 0,
             trees: MapSet.new([0, 4])
           }
  end

  for {filename, expected} <- @examples do
    test "#{filename} has #{expected} square forest(s)" do
      input = Day3.Part1.parse(@data_dir |> Path.join(unquote(filename)))
      assert Day3.Part1.count_square_forests(input) == unquote(expected)
    end
  end
end
