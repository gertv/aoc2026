defmodule Day8.Part2Test do
  use ExUnit.Case

  alias Day8.Part2

  @data_dir Path.expand("../data", __DIR__)

  test "read" do
    file = Path.join(@data_dir, "sample.txt")
    assert Part2.read(file) == %{seed: "abcde", start: 100_000_000_000_060, length: 8}
  end

  test "extend" do
    assert Part2.extend("abcde", 8) == "abcdeacb"
  end

  test "do solve" do
    assert Part2.solve(%{seed: "abcde", start: 60, length: 8}) == "dceacbed"
  end

  test "solves sample input" do
    file = Path.join(@data_dir, "sample.txt")
    # assert Part2.solve(file) == "edebcaac"
  end
end
