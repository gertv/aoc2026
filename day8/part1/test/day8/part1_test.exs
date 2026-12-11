defmodule Day8.Part1Test do
  use ExUnit.Case

  alias Day8.Part1

  @data_dir Path.expand("../data", __DIR__)

  test "read" do
    file = Path.join(@data_dir, "sample.txt")
    assert Part1.read(file) == %{seed: "abcde", start: 60, length: 8}
  end

  test "extend" do
    assert Part1.extend("abcde", 8) == "abcdeacb"
  end

  test "solves sample input" do
    file = Path.join(@data_dir, "sample.txt")
    assert Part1.solve(file) == "dceacbed"
  end
end
