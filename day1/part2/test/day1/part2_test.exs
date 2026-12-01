defmodule Day1.Part2Test do
  use ExUnit.Case

  @sample_input Path.expand("../fixtures/sample_input.txt", __DIR__)

  test "computes the product of the top 3 least frequently occurring numbers" do
    assert Day1.Part2.top_frequent_product(@sample_input) == 193050
  end
end
