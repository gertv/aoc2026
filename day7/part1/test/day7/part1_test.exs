defmodule Day7.Part1Test do
  use ExUnit.Case

  alias Day7.Part1

  @data_dir Path.expand("../data", __DIR__)

  test "parse line" do
    assert Part1.parse_line("A is at 10606,13707") == {"A", {:at, 10606, 13707}}
    assert Part1.parse_line("B is +17,-161 from A") == {"B", {:from, "A", 17, -161}}
    assert Part1.parse_line("D is between E and B") == {"D", {:between, "E", "B"}}
  end

  test "requirements" do
    assert Part1.requirements({:at, 10606, 13707}) == []
    assert Part1.requirements({:from, "A", 17, -161}) == ["A"]
    assert Part1.requirements({:between, "E", "B"}) == ["E", "B"]
  end

  test "calculate" do
    assert Part1.calculate({:at, 10606, 13707}, []) == {10606, 13707}
    assert Part1.calculate({:from, "A", 17, -161}, [{10606, 13707}]) == {10623, 13546}

    assert Part1.calculate({:between, "E", "B"}, [{10623, 13546}, {10379, 13888}]) ==
             {10501, 13717}
  end

  test "solves sample input" do
    file = Path.join(@data_dir, "sample.txt")
    assert Part1.solve(file) == {10185, 13797}
  end
end
