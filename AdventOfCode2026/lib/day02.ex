
defmodule Aoc2026.Day02 do
  @behaviour Aoc2026.Day
  @cycle_len 5

  defp idx(?r), do: 0
  defp idx(?o), do: 1
  defp idx(?y), do: 2
  defp idx(?g), do: 3
  defp idx(?b), do: 4
  defp idx(?v), do: 5

  defp distance(u, v) do
    case rem(idx(v) - idx(u) + @cycle_len, @cycle_len) do
      0 -> @cycle_len
      d -> d
    end
  end

  @impl true
  def parse(input) do
    # convert a string to a list of ASCII bytes
    for <<b <- (input |> String.trim)>>, do: b
  end

  @impl true
  def part1(input) do
    part1(input, 0)
  end

  defp part1([], acc), do: acc
  defp part1([_], acc), do: acc
  defp part1([x, y | rest], acc) do
    part1(rest, acc + distance(x, y))
  end

  @impl true
  def part2(input) do
    input
  end
end

