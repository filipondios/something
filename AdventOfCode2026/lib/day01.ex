
defmodule Aoc2026.Day01 do
  @behaviour Aoc2026.Day

  @impl true
  def parse(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies
    |> Map.to_list
  end

  @impl true
  def part1(input) do
    input
    |> List.keysort(1, :desc)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {x, _}, acc -> acc * x end)
  end

  @impl true
  def part2(input) do
    input
    |> List.keysort(1)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {x, _}, acc -> acc * x end)
  end
end

