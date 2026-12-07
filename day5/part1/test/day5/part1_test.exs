defmodule Day5.Part1Test do
  use ExUnit.Case

  alias Day5.Part1

  @data_dir Path.expand("../data", __DIR__)

  test "append" do
    assert Part1.transform(0, {:append, 3}) == 3
    assert Part1.transform(3, {:append, 3}) == 33
  end

  test "multiply" do
    assert Part1.transform(0, {:multiply, 5}) == 0
    assert Part1.transform(5, {:multiply, 5}) == 25
  end

  test "divide" do
    assert Part1.transform(3, {:divide, 3}) == 1
    assert Part1.transform(10, {:divide, 3}) == 3
  end

  test "replace" do
    assert Part1.transform(0, {:replace, 0, 8}) == 8
    assert Part1.transform(101, {:replace, 1, 8}) == 808
  end

  test "octal" do
    assert Part1.transform(123, :octal) == 173
    assert Part1.transform(173, :octal) == 255
  end

  test "backspace" do
    assert Part1.transform(123, :backspace) == 12
    assert Part1.transform(1, :backspace) == 0
  end

  test "all combinations" do
    assert Part1.all_combinations([:a, :b, :c], 2) == [
             [],
             [:a],
             [:b],
             [:c],
             [:a, :a],
             [:a, :b],
             [:a, :c],
             [:b, :a],
             [:b, :b],
             [:b, :c],
             [:c, :a],
             [:c, :b],
             [:c, :c]
           ]
  end

  test "apply transformations" do
    assert Part1.apply_transformations([{:append, 9}, {:multiply, 9}, :backspace]) == 8
  end

  test "parse sample input" do
    file = Path.join(@data_dir, "sample.txt")

    assert Part1.parse(file) == [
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
    assert Part1.solve(file) == 4268
  end
end
