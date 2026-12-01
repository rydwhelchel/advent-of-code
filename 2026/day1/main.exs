defmodule Day1 do
  def get_freq_map(input) do
    freq_map = %{}

    String.split(input, "\n")
    |> Enum.reduce(freq_map, fn
      "", freq_map ->
        freq_map

      x, freq_map ->
        case Map.fetch(freq_map, x) do
          {:ok, val} -> %{freq_map | x => val + 1}
          _ -> Map.put(freq_map, x, 1)
        end
    end)
  end

  def part1(input) do
    freq_map = get_freq_map(input)

    result = 1

    result =
      Map.to_list(freq_map)
      |> Enum.sort(&(elem(&1, 1) >= elem(&2, 1)))
      |> Enum.slice(0..2)
      |> Enum.reduce(result, fn x, acc ->
        case Integer.parse(elem(x, 0)) do
          # no error handling, we know the result will be fine
          {num, _} ->
            num * acc
        end
      end)

    result
  end

  def part2(input) do
    freq_map = get_freq_map(input)

    result = 1

    result =
      Map.to_list(freq_map)
      |> Enum.sort(&(elem(&1, 1) < elem(&2, 1)))
      |> Enum.slice(0..2)
      |> Enum.reduce(result, fn x, acc ->
        case Integer.parse(elem(x, 0)) do
          # no error handling, we know the result will be fine
          {num, _} ->
            num * acc
        end
      end)

    result
  end
end

case File.read("testinput") do
  {:ok, content} ->
    IO.puts("D1P1: Test result: #{Day1.part1(content)}")
    IO.puts("D1P2: Test result: #{Day1.part2(content)}")

  {:error, reason} ->
    IO.puts("Failed to read test file: #{:file.format_error(reason)}")
end

case File.read("input") do
  {:ok, content} ->
    IO.puts("D1P1: #{Day1.part1(content)}")
    IO.puts("D1P2: #{Day1.part2(content)}")

  {:error, reason} ->
    IO.puts("Failed to read file: #{:file.format_error(reason)}")
end
