defmodule Day9.Part1 do
  def read(file) do
    file
    |> File.stream!()
    |> Enum.map(&String.trim/1)
    |> Enum.reject(&(String.length(&1) == 0))
    |> Enum.with_index(1)
    |> Enum.flat_map(fn {line, row} ->
      line
      |> String.graphemes()
      |> Enum.with_index(1)
      |> Enum.map(fn {letter, col} ->
        {{row, col}, letter}
      end)
    end)
    |> Map.new()
  end

  def siblings(map, {row, col}) do
    [{row - 1, col}, {row, col + 1}, {row + 1, col}, {row, col - 1}]
    |> Enum.map(&Map.get(map, &1))
  end

  defp connects("|", _), do: [:above, :below]
  defp connects("-", _), do: [:left, :right]
  defp connects("F", _), do: [:below, :right]
  defp connects("7", _), do: [:below, :left]
  defp connects("L", _), do: [:above, :right]
  defp connects("J", _), do: [:above, :left]
  defp connects(".", false), do: [:above, :right, :below, :left]
  defp connects(_, _), do: []

  defp can_connect([n, e, s, w], required) do
    [
      connects(n, required) |> Enum.filter(fn dir -> dir == :below end),
      connects(e, required) |> Enum.filter(fn dir -> dir == :left end),
      connects(s, required) |> Enum.filter(fn dir -> dir == :above end),
      connects(w, required) |> Enum.filter(fn dir -> dir == :right end)
    ]
    |> List.flatten()
  end

  defp can_connect(nesw) do
    required = can_connect(nesw, true)

    links =
      case required do
        [_, _] -> required
        _ -> required ++ can_connect(nesw, false)
      end

    links
    |> Enum.uniq()
    |> Enum.map(fn
      :above -> :below
      :below -> :above
      :left -> :right
      :right -> :left
    end)
    |> Enum.sort()
  end

  def find_connection(map, coordinates) do
    case map |> siblings(coordinates) |> can_connect() do
      [:below, :right] ->
        "F"

      [:below, :left] ->
        "7"

      [:above, :right] ->
        "L"

      [:above, :left] ->
        "J"

      [:above, :below] ->
        "|"

      [:left, :right] ->
        "-"

      _ ->
        Map.get(map, coordinates)
    end
  end

  def resolve(map) do
    next_map =
      Map.new(map, fn {coordinates, value} ->
        case value do
          "." ->
            {coordinates, find_connection(map, coordinates)}

          _ ->
            {coordinates, value}
        end
      end)

    if next_map == map, do: next_map, else: resolve(next_map)
  end

  def cost("|"), do: 2
  def cost("-"), do: 3
  def cost("F"), do: 5
  def cost("7"), do: 7
  def cost("L"), do: 11
  def cost("J"), do: 13

  def position_factor({row, col}) do
    1 + (row - 1) + (col - 1) * 1000
  end

  def total_cost(map) do
    map
    |> Enum.reduce(0, fn {coords, letter}, acc ->
      case letter do
        c when c in [".", "#"] ->
          acc

        _ ->
          acc + cost(letter) * position_factor(coords)
      end
    end)
  end

  def solve(file) do
    file
    |> read()
    |> resolve()
    |> total_cost()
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
