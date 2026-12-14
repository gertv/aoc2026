defmodule Day9.Part1Test do
  use ExUnit.Case

  alias Day9.Part1

  @data_dir Path.expand("../data", __DIR__)

  @sample_file Path.join(@data_dir, "sample.txt")
  @sample_data Part1.read(@sample_file)

  test "siblings" do
    assert Part1.siblings(@sample_data, {1, 1}) == [nil, ".", ".", nil]
    assert Part1.siblings(@sample_data, {7, 4}) == [".", "L", ".", "7"]
    assert Part1.siblings(@sample_data, {5, 10}) == ["J", nil, "|", "-"]
  end

  test "deduce connection" do
    assert Part1.find_connection(@sample_data, {1, 1}) == "F"
    assert Part1.find_connection(@sample_data, {4, 5}) == "J"
    assert Part1.find_connection(@sample_data, {8, 3}) == "|"
  end

  test "resolve connections" do
    file = Path.join(@data_dir, "resolved.txt")
    expected = Part1.read(file)

    result = Part1.resolve(@sample_data)

    expected
    |> Enum.each(fn {key, value} ->
      assert {key, value} == {key, Map.get(result, key)}
    end)
  end

  test "position factor" do
    assert Part1.position_factor({1, 1}) == 1
    assert Part1.position_factor({26, 3}) == 2026
  end

  test "total_cost" do
    data = %{
      {1, 1} => "F",
      {1, 2} => "-",
      {1, 3} => "7",
      {2, 1} => "|",
      {2, 2} => "#",
      {2, 3} => "|",
      {3, 1} => "L",
      {3, 2} => "-",
      {3, 3} => "J"
    }

    assert Part1.total_cost(data) == 50104
  end

  test "read sample input" do
    assert @sample_data |> Map.fetch!({1, 1}) == "."
    assert @sample_data |> Map.fetch!({2, 2}) == "|"
    assert @sample_data |> Map.fetch!({5, 5}) == "#"
  end

  test "solves sample input" do
    file = Path.join(@data_dir, "sample.txt")
    assert Part1.solve(file) == 1_853_455
  end
end
