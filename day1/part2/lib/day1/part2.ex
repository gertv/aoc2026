defmodule Day1.Part2 do
  def top_frequent(path, top_n \\ 3) do
    path
    |> File.stream!()
    |> Stream.flat_map(&extract_number/1)
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_num, freq} -> freq end, :asc)
    |> Enum.take(top_n)
    |> Enum.map(fn {num, _freq} -> num end)
    |> tap(fn top -> IO.puts("Bottom #{top_n}: #{Enum.join(top, ", ")}") end)
  end

  def top_frequent_product(path, top_n \\ 3) do
    path
    |> top_frequent(top_n)
    |> Enum.product()
  end

  def extract_number(line) do
    case Integer.parse(String.trim(line)) do
      {num, ""} -> [num]
      _ -> []
    end
  end

  def main([path]) do
    path
    |> top_frequent_product()
    |> then(&IO.puts("Product: #{&1}"))
  end

  def main(_args) do
    IO.puts(:stderr, "Usage: mix run run.exs <path-to-file>")
    System.halt(1)
  end
end
