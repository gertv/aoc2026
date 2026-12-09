defmodule Day6.Part2 do
  @references %{"1" => {47, 30}, "2" => {29, 59}, "3" => {56, 35}}

  defp parse_line(line, map) do
    line
    |> String.split("-")
    |> then(fn [from, to] ->
      to
      |> String.split(",")
      |> Enum.map(fn item -> {from, item} end)
    end)
    |> Enum.reduce(map, fn {from, to}, acc ->
      acc
      |> Map.update(from, [to], fn list -> [to | list] |> Enum.uniq() end)
      |> Map.update(to, [from], fn list -> [from | list] |> Enum.uniq() end)
    end)
  end

  defp is_corner({_id, [_x, _y]}), do: true
  defp is_corner({_, _}), do: false

  def append_coordinates(coordinates, {id, _}) when is_map_key(coordinates, id), do: coordinates

  def append_coordinates(coordinates, {id, [_, _]}) when map_size(coordinates) == 0,
    do: %{id => {0, 0}}

  def append_coordinates(coordinates, {id, [_, _, _]}) when map_size(coordinates) == 1,
    do: Map.put(coordinates, id, {0, 1})

  def append_coordinates(coordinates, {id, [_, _, _]}) when map_size(coordinates) == 2,
    do: Map.put(coordinates, id, {1, 0})

  def append_coordinates(coordinates, {id, links}) do
    neighbors =
      links
      |> Enum.map(&Map.get(coordinates, &1))
      |> Enum.reject(&is_nil/1)

    case neighbors do
      [{0, i}] -> Map.put(coordinates, id, {0, i + 1})
      [{i, 0}] -> Map.put(coordinates, id, {i + 1, 0})
      [{x1, y1}, {x2, y2}] -> Map.put(coordinates, id, {max(x1, x2), max(y1, y2)})
    end
  end

  def to_coordinates(_square, coordinates, []), do: coordinates

  def to_coordinates(square, coordinates, [{_, links} = head | tail]) do
    next_coordinates = append_coordinates(coordinates, head)

    next_items =
      links
      |> Enum.reject(&Map.has_key?(next_coordinates, &1))
      |> Enum.map(fn id -> get_point_with_links(square, id) end)

    next_queue = (tail ++ next_items) |> Enum.uniq_by(fn {id, _} -> id end)

    to_coordinates(
      square,
      next_coordinates,
      next_queue
    )
  end

  def get_point_with_links(square, id), do: {id, square |> Map.get(id)}

  def to_all_coordinates(square) do
    square
    |> Enum.filter(&is_corner/1)
    |> Enum.flat_map(fn {_id, [left, right]} = corner ->
      [
        to_coordinates(square, %{}, [corner, square |> get_point_with_links(left)]),
        to_coordinates(square, %{}, [corner, square |> get_point_with_links(right)])
      ]
    end)
  end

  def parse(file) do
    file
    |> File.stream!()
    |> Enum.map(&String.trim/1)
    |> Enum.reject(fn str -> String.length(str) == 0 end)
    |> Enum.reduce(Map.new(), &parse_line/2)
  end

  def find_coordinate(coordinates, id), do: coordinates |> Map.get(id)

  def match(coordinates, references) do
    deltas =
      references
      |> Enum.map(fn {id, {x1, y1}} ->
        case Map.get(coordinates, id) do
          {x2, y2} -> {x1 - x2, y1 - y2}
        end
      end)
      |> Enum.uniq()

    case deltas do
      [{dx, dy}] -> {dx, dy}
      _ -> nil
    end
  end

  def match_and_transform(all_coordinates, references) do
    all_coordinates
    |> Enum.find_value(fn coordinates ->
      case match(coordinates, references) do
        {dx, dy} ->
          coordinates |> Enum.map(fn {id, {x, y}} -> {id, {x + dx, y + dy}} end) |> Map.new()

        nil ->
          false
      end
    end)
  end

  def solve(file, references, id) do
    file
    |> parse()
    |> to_all_coordinates()
    |> match_and_transform(references)
    |> find_coordinate(id)
  end

  def main([path]) do
    path
    |> solve(@references, "2026")
    |> then(&IO.puts("Result: #{inspect(&1)}"))
  end

  def main(_args) do
    IO.puts(:stderr, "Usage: mix run run.exs <path-to-file>")
    System.halt(1)
  end
end
