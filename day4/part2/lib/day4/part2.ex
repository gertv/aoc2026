defmodule Day4.Part2 do
  def matches(pattern, elem) do
    pattern
    |> Enum.zip(elem)
    |> Enum.reduce_while({:ok, []}, fn
      {"?", e}, {:ok, acc} -> {:cont, {:ok, [e | acc]}}
      {p, "?"}, {:ok, acc} -> {:cont, {:ok, [p | acc]}}
      {p, p}, {:ok, acc} -> {:cont, {:ok, [p | acc]}}
      _, _ -> {:halt, :error}
    end)
    |> then(fn
      {:ok, result} -> {:ok, Enum.reverse(result)}
      :error -> :error
    end)
  end

  defp has_pattern?(length, graphemes) do
    init = List.duplicate("?", length)

    graphemes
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
    graphemes = String.graphemes(line)
    Enum.find(1..length(graphemes), &has_pattern?(&1, graphemes))
  end

  def shortest_pattern_in_file(file) do
    file
    |> File.stream!()
    |> Enum.map_join(&String.trim/1)
    |> shortest_pattern()
  end

  def main([path]) do
    path
    |> shortest_pattern_in_file()
    |> then(&IO.puts("Shortest pattern: #{&1}"))
  end

  def main(_args) do
    IO.puts(:stderr, "Usage: mix run run.exs <path-to-file>")
    System.halt(1)
  end
end
