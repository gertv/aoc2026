defmodule Day6.Part1 do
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

  defp is_edge({_id, [_a, _b, _c, _d]}), do: []
  defp is_edge({id, _links}), do: [id]

  defp do_peel([{id, _links}]), do: id

  defp do_peel(nodes) do
    edges =
      nodes
      |> Enum.flat_map(&is_edge/1)

    nodes
    |> Enum.flat_map(fn {id, links} ->
      case edges |> Enum.member?(id) do
        true -> []
        false -> [{id, links |> Enum.reject(&Enum.member?(edges, &1))}]
      end
    end)
    |> do_peel()
  end

  def find_center(square) do
    square |> Map.to_list() |> do_peel()
  end

  def parse(file) do
    file
    |> File.stream!()
    |> Enum.map(&String.trim/1)
    |> Enum.reject(fn str -> String.length(str) == 0 end)
    |> Enum.reduce(Map.new(), &parse_line/2)
  end

  def solve(file) do
    file
    |> parse()
    |> find_center()
  end

  def main([path]) do
    path
    |> solve()
    |> then(&IO.puts("Result: #{&1}"))
  end

  def main(_args) do
    IO.puts(:stderr, "Usage: mix run run.exs <path-to-file>")
    System.halt(1)
  end
end
