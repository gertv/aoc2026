defmodule Day7.Part1 do
  def parse_line(line) do
    cond do
      match = Regex.run(~r/(.*) is at (\d+),(\d+)/, line) ->
        [_, id, x, y] = match
        {id, {:at, String.to_integer(x), String.to_integer(y)}}

      match = Regex.run(~r/(.*) is ([+-]\d+),([+-]\d+) from (.*)/, line) ->
        [_, id, x, y, from] = match
        {id, {:from, from, String.to_integer(x), String.to_integer(y)}}

      match = Regex.run(~r/(.*) is between (.*) and (.*)/, line) ->
        [_, id, a, b] = match
        {id, {:between, a, b}}
    end
  end

  def calculate({:at, x, y}, []), do: {x, y}

  def calculate({:from, _, x1, y1}, [{x2, y2}]), do: {x1 + x2, y1 + y2}

  def calculate({:between, _, _}, [{x1, y1}, {x2, y2}]),
    do: {Integer.floor_div(x1 + x2, 2), Integer.floor_div(y1 + y2, 2)}

  def requirements({:at, _, _}), do: []

  def requirements({:from, from, _, _}), do: [from]

  def requirements({:between, a, b}), do: [a, b]

  defp do_solve_for(statements, resolved, [head | tail] = queue) do
    statement = Map.fetch!(statements, head)

    solvable =
      statement
      |> requirements()
      |> Enum.reduce({:ok, []}, fn requirement, acc ->
        case {Map.get(resolved, requirement), acc} do
          {nil, {:ok, _}} -> {:missing, [requirement]}
          {nil, {:missing, missing}} -> {:missing, [requirement | missing]}
          {value, {:ok, values}} -> {:ok, [value | values]}
          {_, {:missing, _}} -> acc
        end
      end)

    case solvable do
      {:ok, params} when tail == [] ->
        calculate(statement, params)

      {:ok, params} ->
        do_solve_for(statements, Map.put(resolved, head, calculate(statement, params)), tail)

      {:missing, missing} ->
        do_solve_for(statements, resolved, missing ++ queue)
    end
  end

  def solve_for(statements, item) do
    do_solve_for(statements, %{}, [item])
  end

  def parse(file) do
    file
    |> File.stream!()
    |> Enum.map(&String.trim/1)
    |> Enum.reject(&(String.length(&1) == 0))
    |> Enum.map(&parse_line/1)
    |> Map.new()
  end

  def solve(file) do
    file
    |> parse()
    |> solve_for("SHOVEL")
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
