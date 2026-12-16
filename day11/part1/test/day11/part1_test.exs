defmodule Day11.Part1Test do
  use ExUnit.Case

  alias Day11.Part1

  @data_dir Path.expand("../data", __DIR__)

  test "parse_line" do
    assert Part1.parse_line("acc = acc + 513") == {:add, 513, :always}
    assert Part1.parse_line("acc = acc + 48 if acc < 460") == {:add, 48, {:lt, 460}}
    assert Part1.parse_line("acc = 1538 - acc") == {:subtract, 1538, :always}
    assert Part1.parse_line("acc = 2109 - acc if acc > 1055") == {:subtract, 2109, {:gt, 1055}}
  end

  test "calculate" do
    assert Part1.calculate({:add, 48, {:lt, 460}}, 2026) == 2026
    assert Part1.calculate({:subtract, 1538, :always}, 2026) == -488
    assert Part1.calculate({:subtract, 2109, {:gt, 1055}}, -488) == -488
    assert Part1.calculate({:add, 513, :always}, -488) == 25
  end

  test "solves sample input" do
    file = Path.join(@data_dir, "sample.txt")
    assert Part1.solve(file) == 3545
  end
end
