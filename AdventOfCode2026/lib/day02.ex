
defmodule Aoc2026.Day02 do
  @behaviour Aoc2026.Day
  @cycle_len 6

  defp idx(?r), do: 0
  defp idx(?o), do: 1
  defp idx(?y), do: 2
  defp idx(?g), do: 3
  defp idx(?b), do: 4
  defp idx(?v), do: 5

  @spec distance(integer(), integer()) :: integer()
  defp distance(u, v) do
    case rem(idx(v) - idx(u) + @cycle_len, @cycle_len) do
      0 -> @cycle_len
      d -> d
    end
  end

  defp walk(_, []), do: 0
  defp walk(x, [y | rest]) do    
    distance(x, y) + walk(y, rest)
  end

  @impl true
  def parse(input) do
    # convert a string to a list of ASCII bytes
    for <<b <- (input |> String.trim)>>, do: b
  end

  @impl true
  def part1(input) do
    walk(?r, input)
  end

  @impl true
  def part2(input) do
    input
  end
end

