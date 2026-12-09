
defmodule Aoc2026Test.Day01 do
  alias Aoc2026.Day01
  use ExUnit.Case
  doctest Aoc2026.Day01

  @example """
  57
  57
  55
  57
  76
  78
  57
  45
  43
  78
  43
  76
  43
  78
  57
  45
  57
  76
  43
  43
  76
  """
  
  test "day 1: parse" do
    x = Day01.parse(@example)
    |> Enum.sort_by(&elem(&1, 1), :desc)

    expected = [{43, 5}, {45, 2}, {55, 1},
      {57, 6}, {76, 4}, {78, 3}]
    |> Enum.sort_by(&elem(&1, 1), :desc)
    assert x == expected
  end

  test "day 1: part 1" do
    x = Day01.parse(@example)
    |> Day01.part1
    assert x == 186_276
  end

  test "day 1: part 2" do  
    x = Day01.parse(@example)
    |> Day01.part2
    assert x == 193_050
  end

  test "day 1: solutions" do    
    x = File.read!("inputs/day01.txt") |> Day01.parse
    IO.inspect(x |> Day01.part1, label: "[Day01@Part1]")
    IO.inspect(x |> Day01.part2, label: "[Day01@Part2]")
  end
end
