defmodule Day11.Part1 do
  defp empty_line?(line), do: line == ""

  defp parse_line_condition(line) do
    cond do
      match = Regex.run(~r/if acc < (-?\d+)/, line) ->
        [_, value] = match
        {:lt, String.to_integer(value)}

      match = Regex.run(~r/if acc > (-?\d+)/, line) ->
        [_, value] = match
        {:gt, String.to_integer(value)}

      true ->
        :always
    end
  end

  def parse_line(line) do
    cond do
      match = Regex.run(~r/acc = acc \+ (-?\d+)/, line) ->
        [_, value] = match
        {:add, String.to_integer(value), parse_line_condition(line)}

      match = Regex.run(~r/acc = (-?\d+) - acc/, line) ->
        [_, value] = match
        {:subtract, String.to_integer(value), parse_line_condition(line)}
    end
  end

  defp matches?(:always, _), do: true
  defp matches?({:lt, value}, acc), do: acc < value
  defp matches?({:gt, value}, acc), do: acc > value

  defp do_calculate({:add, value, _}, acc), do: acc + value
  defp do_calculate({:subtract, value, _}, acc), do: value - acc

  def calculate({_, _, condition} = instruction, acc) do
    if matches?(condition, acc), do: do_calculate(instruction, acc), else: acc
  end

  def read(file) do
    file
    |> File.stream!()
    |> Enum.map(&String.trim/1)
    |> Enum.reject(&empty_line?/1)
    |> Enum.map(&parse_line/1)
  end

  def solve(file) do
    file
    |> read()
    |> Enum.reduce(2026, &calculate/2)
  end

  def main([path]) do
    path
    |> solve()
    |> then(&IO.puts("Result: #{inspect(&1)}"))
  end

  def main(_args) do
    IO.puts(:stderr, "Usage: mix run run.exs <path-to-file>")
    System.halt(1)
  end
end
