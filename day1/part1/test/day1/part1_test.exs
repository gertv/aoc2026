defmodule Day1.Part1Test do
  use ExUnit.Case

  @sample_input Path.expand("../fixtures/sample_input.txt", __DIR__)

  test "computes the product of the top 3 most frequently occurring numbers" do
    assert Day1.Part1.top_frequent_product(@sample_input) == 186276
  end
end
