defmodule Day3.Part1 do
  defmodule Row do
    defstruct id: 0, trees: MapSet.new()
  end

  defp do_count_with_distance(set, distance) do
    Enum.count(set, &MapSet.member?(set, &1 + distance))
  end

  defp do_count_with_rows(last, first) do
    first.trees
    |> MapSet.intersection(last.trees)
    |> do_count_with_distance(last.id - first.id)
  end

  defp do_count_square_forests(_row, []) do
    0
  end

  defp do_count_square_forests(row, [head | tail] = remaining) do
    result =
      remaining
      |> Enum.map(&do_count_with_rows(&1, row))
      |> Enum.sum()

    result + do_count_square_forests(head, tail)
  end

  def count_square_forests([head | tail]), do: do_count_square_forests(head, tail)

  def parse_row(id, line) do
    %Row{
      id: id,
      trees:
        line
        |> String.graphemes()
        |> Enum.with_index()
        |> Enum.flat_map(fn {char, col} ->
          case char do
            "#" -> [col]
            _ -> []
          end
        end)
        |> MapSet.new()
    }
  end

  def parse(input) do
    input
    |> File.stream!()
    |> Stream.with_index()
    |> Enum.map(fn {line, id} -> parse_row(id, line) end)
  end

  def main([path]) do
    parse(path)
    |> count_square_forests()
    |> then(&IO.puts("Square forests: #{&1}"))
  end

  def main(_args) do
    IO.puts(:stderr, "Usage: mix run run.exs <path-to-file>")
    System.halt(1)
  end
end
