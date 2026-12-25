defmodule Advent2026.Day01Test do
  use ExUnit.Case, async: true

  alias Advent2026.Day01

  test "top_three keeps ID 1 over ID 4 in the example" do
    assert Day01.top_three([1, 2, 2, 3, 3, 3, 4]) == [{3, 3}, {2, 2}, {1, 1}]
  end

  test "ranks the three most frequent IDs and breaks ties by ascending ID" do
    ids = [8, 2, 5, 8, 1, 5, 8, 2, 5, 8]
    assert Day01.top_three(ids) == [{8, 4}, {5, 3}, {2, 2}]
    assert Day01.top_three([4, 3, 2, 1]) == [{1, 1}, {2, 1}, {3, 1}]
  end

  test "returns only available groups" do
    assert Day01.top_three([7, 7, 3]) == [{7, 2}, {3, 1}]
    assert Day01.top_three([]) == []
  end

  test "part 1 example" do
    assert Day01.part1("1\n2\n2\n3\n3\n3\n4\n") == [{3, 3}, {2, 2}, {1, 1}]
  end

  test "part 2 returns the three least frequent IDs, lowest ID first on ties" do
    assert Day01.part2("1\n2\n2\n3\n3\n3\n4\n") == [{1, 1}, {4, 1}, {2, 2}]
    assert Day01.part2([4, 3, 2, 1]) == [{1, 1}, {2, 1}, {3, 1}]
  end
end
