defmodule Day5.Part2 do
  def safeguard(next, previous) do
    if next < 10000 do
      next
    else
      previous
    end
  end

  def transform(input, {:append, value}) do
    String.to_integer("#{input}#{value}") |> safeguard(input)
  end

  def transform(input, {:multiply, value}) do
    (input * value) |> safeguard(input)
  end

  def transform(input, {:divide, value}) do
    Integer.floor_div(input, value)
  end

  def transform(input, {:replace, from, to}) do
    Integer.to_string(input) |> String.replace("#{from}", "#{to}") |> String.to_integer()
  end

  def transform(input, :octal) do
    Integer.to_string(input, 8) |> String.to_integer() |> safeguard(input)
  end

  def transform(input, :backspace) do
    case input |> Integer.to_string() |> then(&String.slice(&1, 0, String.length(&1) - 1)) do
      "" -> 0
      value -> String.to_integer(value)
    end
  end

  def to_transformation(input) do
    cond do
      Regex.match?(~r/^\d+$/, input) ->
        {:append, String.to_integer(input)}

      Regex.match?(~r/^\*\d+$/, input) ->
        {:multiply, input |> String.trim_leading("*") |> String.to_integer()}

      Regex.match?(~r/^\/\d+$/, input) ->
        {:divide, input |> String.trim_leading("/") |> String.to_integer()}

      Regex.match?(~r/^\d+->\d+$/, input) ->
        [from, to] = input |> String.split("->") |> Enum.map(&String.to_integer/1)
        {:replace, from, to}

      input == "oct" ->
        :octal

      input == "bksp" ->
        :backspace
    end
  end

  def do_find_all_values(_transformations, visited, []), do: visited

  def do_find_all_values(transformations, visited, inputs) do
    outputs =
      inputs
      |> Enum.flat_map(fn input ->
        transformations
        |> Enum.map(&transform(input, &1))
      end)
      |> Enum.uniq()
      |> Enum.reject(&MapSet.member?(visited, &1))

    do_find_all_values(transformations, outputs |> Enum.into(visited), outputs)
  end

  def find_all_values(transformations) do
    do_find_all_values(transformations, MapSet.new([0]), [0])
  end

  def parse(file) do
    file
    |> File.read!()
    |> then(&Regex.scan(~r/\[(.*?)\]/, &1))
    |> Enum.map(fn [_, token] -> to_transformation(token) end)
  end

  def solve(file) do
    file
    |> parse()
    |> find_all_values()
    |> Enum.sum()
  end

  def main([path]) do
    path
    |> solve()
    |> then(&IO.puts("Result: #{&1}"))
  end

  def main(_args) do
    IO.puts(:stderr, "Usage: mix run run.exs <path-to-file>")
    System.halt(1)
  end
end
