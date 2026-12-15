defmodule Day10.Part1 do
  defp empty_line?(line), do: line |> String.trim() == ""
  defp non_empty_line?(line), do: not empty_line?(line)

  defp grid(input) do
    input
    |> Enum.with_index(1)
    |> Enum.flat_map(fn {line, row} ->
      line
      |> String.graphemes()
      |> Enum.with_index(1)
      |> Enum.map(fn {letter, col} -> {{row, col}, letter} end)
    end)
    |> Map.new()
  end

  defp grids([]), do: []
  defp grids([""]), do: []

  defp grids(input) do
    case input
         |> Enum.split_while(&non_empty_line?/1) do
      {head, tail} -> [grid(head) | grids(tail |> Enum.drop_while(&empty_line?/1))]
    end
  end

  def walkable(grid, {row, col}) do
    [{row + 1, col}, {row - 1, col}, {row, col - 1}, {row, col + 1}]
    |> Enum.filter(fn coord ->
      case Map.fetch(grid, coord) do
        {:ok, "."} -> true
        {:ok, "S"} -> true
        _ -> false
      end
    end)
  end

  defp do_route_for(grid, visited, coords, step) do
    done =
      coords |> Enum.map(&Map.get(grid, &1)) |> Enum.any?(fn letter -> letter == "S" end)

    if done do
      step
    else
      next_visited = coords |> Enum.reduce(visited, fn coord, acc -> MapSet.put(acc, coord) end)

      next_hops =
        coords
        |> Enum.flat_map(&walkable(grid, &1))
        |> Enum.reject(&MapSet.member?(next_visited, &1))
        |> Enum.uniq()

      do_route_for(grid, next_visited, next_hops, step + 1)
    end
  end

  def route_for(grid, start) do
    do_route_for(grid, MapSet.new(), [start], 0)
  end

  def routes(grid) do
    grid
    |> Enum.reduce(0, fn
      {coord, "@"}, acc -> acc + route_for(grid, coord)
      _, acc -> acc
    end)
  end

  def all_routes(grids) do
    grids
    |> Enum.reduce(1, fn grid, acc ->
      acc * routes(grid)
    end)
  end

  def read(file) do
    file
    |> File.stream!()
    |> Enum.map(&String.trim/1)
    |> grids()
  end

  def solve(file) do
    file
    |> read()
    |> all_routes()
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
