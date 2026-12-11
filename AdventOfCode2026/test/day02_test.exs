
defmodule Aoc2026Test.Day02 do
  alias Aoc2026.Day02
  use ExUnit.Case
  doctest Aoc2026.Day02

  @example1 {"obbvb",  [?o,?b,?b,?v,?b],    16}
  @example2 {"roygbv", [?r,?o,?y,?g,?b,?v], 11}
  @example3 {"vbgyor", [?v,?b,?g,?y,?o,?r], 30}
  @example4 {"vvvvvv", [?v,?v,?v,?v,?v,?v], 35}
 
  test "day 2: parse" do
    assert Day02.parse(@example1 |> elem(0)) == @example1 |> elem(1)
    assert Day02.parse(@example2 |> elem(0)) == @example2 |> elem(1)
    assert Day02.parse(@example3 |> elem(0)) == @example3 |> elem(1)
    assert Day02.parse(@example4 |> elem(0)) == @example4 |> elem(1)
  end

  test "day 2: part 1" do
    assert Day02.part1(@example1 |> elem(1)) == @example1 |> elem(2)
    assert Day02.part1(@example2 |> elem(1)) == @example2 |> elem(2)
    assert Day02.part1(@example3 |> elem(1)) == @example3 |> elem(2)
    assert Day02.part1(@example4 |> elem(1)) == @example4 |> elem(2)
  end
  
  @example5 {"rybryb", [?r,?y,?b,?r,?y,?b], 32}
  @example6 {"vrvbvg", [?v,?r,?v,?b,?v,?g], 33}
  @example7 {"groovyyoyo", [?g,?r,?o,?o,?v,?y,?y,?o,?y,?o], 55}
  @example8 {"roygbvroygbvroygbv",
    [?r,?o,?y,?g,?b,?v,?r,?o,?y,?g,?b,?v,?r,?o,?y,?g,?b,?v], 103}

  test "day 2: part 2" do    
    assert Day02.part2(@example5 |> elem(1)) == @example5 |> elem(2)
    assert Day02.part2(@example6 |> elem(1)) == @example6 |> elem(2)
    assert Day02.part2(@example7 |> elem(1)) == @example7 |> elem(2)
    assert Day02.part2(@example8 |> elem(1)) == @example8 |> elem(2)
  end

  test "day 2: solutions" do    
    x = File.read!("inputs/day02.txt") |> Day02.parse
    IO.inspect(x |> Day02.part1, label: "[Day02@Part1]")
    IO.inspect(x |> Day02.part2, label: "[Day02@Part2]")
  end
end


