defmodule Day8.Part2 do
  defp read_line(line, acc) do
    cond do
      match = Regex.run(~r/Seed: (.*)/, line) ->
        [_, seed] = match
        Map.put(acc, :seed, seed)

      match = Regex.run(~r/Password start: (\d+)/, line) ->
        [_, start] = match
        Map.put(acc, :start, String.to_integer(start) + 100_000_000_000_000)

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

  def do_solve(start, length, text, position, step) do
    if(position)
    [dropped, kept] = String.split_at(text, step)
    do_solve(i)
  end

  def solve(%{seed: seed, start: start, length: length}) do
    do_solve(start, length, seed, 0, 1)
  end

  def solve(file) do
    file
    |> read()
    |> solve()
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
