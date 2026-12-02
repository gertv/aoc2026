defmodule Day2.Part1 do
  @pattern "roygbv"
  @pattern_length String.length(@pattern)
  @indices @pattern |> String.graphemes() |> Enum.with_index() |> Map.new()

  def distance(from, to) do
    from_idx = Map.fetch!(@indices, from)
    to_idx = Map.fetch!(@indices, to)

    case to_idx - from_idx do
      diff when diff > 0 -> diff
      diff -> diff + @pattern_length
    end
  end

  def total_distance(input) do
    Stream.concat(["r"], input)
    |> Stream.chunk_every(2, 1, :discard)
    |> Enum.map(fn [f, t] -> distance(f, t) end)
    |> Enum.sum()
  end

  def main([path]) do
    path
    |> File.stream!(1)
    |> Stream.filter(&Map.has_key?(@indices, &1))
    |> total_distance()
    |> then(&IO.puts("Total distance: #{&1}"))
  end

  def main(_args) do
    IO.puts(:stderr, "Usage: mix run run.exs <path-to-file>")
    System.halt(1)
  end
end
