defmodule Day3.Part2 do
  def to_square({x1, y1}, {x2, y2}) do
    {dx, dy} = {x2 - x1, y2 - y1}
    [{x1 + dy, y1 - dx}, {x2 + dy, y2 - dx}]
  end

  defp do_count_squares_for(start, others, remaining_set) do
    Enum.count(others, fn p2 ->
      [p3, p4] = to_square(start, p2)
      MapSet.member?(remaining_set, p3) and MapSet.member?(remaining_set, p4)
    end)
  end

  defp do_count_all([], _remaining_set, acc), do: acc

  defp do_count_all([head | tail], remaining_set, acc) do
    next_set = MapSet.delete(remaining_set, head)
    do_count_all(tail, next_set, acc + do_count_squares_for(head, tail, next_set))
  end

  def count_square_forests(points) do
    do_count_all(points, MapSet.new(points), 0)
  end

  defp parse_row(row, line) do
    line
    |> String.graphemes()
    |> Enum.with_index()
    |> Enum.flat_map(fn {char, col} ->
      case char do
        "#" -> [{row, col}]
        _ -> []
      end
    end)
  end

  def parse(input) do
    input
    |> File.stream!()
    |> Stream.with_index()
    |> Enum.flat_map(fn {line, id} -> parse_row(id, line) end)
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
