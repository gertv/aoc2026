defmodule Day4.Part1 do
  def matches(pattern, elem) do
    pattern
    |> Enum.zip(elem)
    |> Enum.reduce_while({:ok, []}, fn
      {"?", e}, {:ok, acc} -> {:cont, {:ok, acc ++ [e]}}
      {p, "?"}, {:ok, acc} -> {:cont, {:ok, acc ++ [p]}}
      {p, p}, {:ok, acc} -> {:cont, {:ok, acc ++ [p]}}
      _, _ -> {:halt, :error}
    end)
  end

  defp has_pattern?(length, line) do
    init = List.duplicate("?", length)

    line
    |> String.graphemes()
    |> Enum.chunk_every(length)
    |> Enum.reduce_while({:ok, init}, fn elem, {:ok, pattern} ->
      case matches(pattern, elem) do
        {:ok, result} -> {:cont, {:ok, result}}
        :error -> {:halt, :error}
      end
    end)
    |> then(&match?({:ok, _}, &1))
  end

  def shortest_pattern(""), do: 0

  def shortest_pattern(line) do
    1..String.length(line)
    |> Enum.find(&has_pattern?(&1, line))
  end

  def shortest_patterns(file) do
    file
    |> File.stream!()
    |> Enum.map(&String.trim/1)
    |> Enum.map(&shortest_pattern/1)
    |> Enum.sum()
  end

  def main([path]) do
    path
    |> shortest_patterns()
    |> then(&IO.puts("Shortest pattern: #{&1}"))
  end

  def main(_args) do
    IO.puts(:stderr, "Usage: mix run run.exs <path-to-file>")
    System.halt(1)
  end
end
