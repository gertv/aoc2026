defmodule Day8.Part1 do
  defp read_line(line, acc) do
    cond do
      match = Regex.run(~r/Seed: (.*)/, line) ->
        [_, seed] = match
        Map.put(acc, :seed, seed)

      match = Regex.run(~r/Password start: (\d+)/, line) ->
        [_, start] = match
        Map.put(acc, :start, String.to_integer(start))

      match = Regex.run(~r/Password length: (\d+)/, line) ->
        [_, length] = match
        Map.put(acc, :length, String.to_integer(length))

      true ->
        acc
    end
  end

  defp do_extend(input, length, step) do
    if String.length(input) >= length do
      input
    else
      append = String.slice(input, step - 1, step) |> String.reverse()
      do_extend(input <> append, length, step + 1)
    end
  end

  def extend(input, length) do
    do_extend(input, length, 1)
  end

  def read(file) do
    file
    |> File.stream!()
    |> Enum.map(&String.trim/1)
    |> Enum.reject(&(String.length(&1) == 0))
    |> Enum.reduce(%{}, &read_line/2)
  end

  defp do_solve(%{seed: seed, start: start, length: length}) do
    extend(seed, start + length)
    |> String.slice(start - 1, length)
  end

  def solve(file) do
    file
    |> read()
    |> do_solve()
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
