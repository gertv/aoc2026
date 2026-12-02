defmodule Day2.Part2 do
  @pattern "roygbv"
  @pattern_length String.length(@pattern)
  @indices @pattern |> String.graphemes() |> Enum.with_index() |> Map.new()
  @best_path ["r" | @pattern |> String.graphemes() |> Enum.drop(1) |> Enum.reverse()]

  def distance(from, to) do
    from_idx = Map.fetch!(@indices, from)
    to_idx = Map.fetch!(@indices, to)

    case to_idx - from_idx do
      diff when diff > 0 -> diff
      diff -> diff + @pattern_length
    end
  end

  def distance_by_letter(input) do
    input
    |> Enum.reduce(%{"r" => 0}, fn letter, acc ->
      acc |> Map.update(letter, 0, fn value -> value + @pattern_length end)
    end)
  end

  def connect_letters(input) do
    input
    |> Enum.sort_by(fn {key, _value} -> @best_path |> Enum.find_index(&(&1 == key)) end)
    |> Enum.chunk_every(2, 1)
    |> Enum.reduce(0, fn items, acc ->
      case items do
        [{from, length}, {to, _length}] -> acc + length + distance(from, to)
        [{_letter, last}] -> acc + last
      end
    end)
  end

  def max_distance(input) do
    input
    |> distance_by_letter()
    |> connect_letters()
  end

  def main([path]) do
    path
    |> File.stream!(1)
    |> Stream.filter(&Map.has_key?(@indices, &1))
    |> max_distance()
    |> then(&IO.puts("Max distance: #{&1}"))
  end

  def main(_args) do
    IO.puts(:stderr, "Usage: mix run run.exs <path-to-file>")
    System.halt(1)
  end
end
