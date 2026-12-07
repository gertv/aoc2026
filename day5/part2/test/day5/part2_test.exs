defmodule Day5.Part2Test do
  use ExUnit.Case

  alias Day5.Part2

  @data_dir Path.expand("../data", __DIR__)

  test "append" do
    assert Part2.transform(0, {:append, 3}) == 3
    assert Part2.transform(3, {:append, 3}) == 33
    assert Part2.transform(3333, {:append, 3}) == 3333
  end

  test "multiply" do
    assert Part2.transform(0, {:multiply, 5}) == 0
    assert Part2.transform(5, {:multiply, 5}) == 25
    assert Part2.transform(2001, {:multiply, 5}) == 2001
  end

  test "divide" do
    assert Part2.transform(3, {:divide, 3}) == 1
    assert Part2.transform(10, {:divide, 3}) == 3
  end

  test "replace" do
    assert Part2.transform(0, {:replace, 0, 8}) == 8
    assert Part2.transform(101, {:replace, 1, 8}) == 808
  end

  test "octal" do
    assert Part2.transform(123, :octal) == 173
    assert Part2.transform(173, :octal) == 255
    assert Part2.transform(4097, :octal) == 4097
  end

  test "backspace" do
    assert Part2.transform(123, :backspace) == 12
    assert Part2.transform(1, :backspace) == 0
  end

  test "parse sample input" do
    file = Path.join(@data_dir, "sample.txt")

    assert Part2.parse(file) == [
             {:append, 9},
             {:multiply, 9},
             {:divide, 2},
             {:replace, 1, 9},
             :octal,
             :backspace
           ]
  end

  test "solves sample input" do
    file = Path.join(@data_dir, "sample.txt")
    assert Part2.solve(file) == 35_332_647
  end
end
