defmodule Advent2026.Day02Test do
  use ExUnit.Case, async: true

  alias Advent2026.Day02

  describe "distance/2" do
    test "moves forward to the requested color" do
      assert Day02.distance("r", "o") == 1
      assert Day02.distance("o", "b") == 3
      assert Day02.distance("b", "v") == 1
    end

    test "repeating a color requires a full cycle" do
      assert Day02.distance("r", "r") == 6
      assert Day02.distance("b", "b") == 6
    end

    test "wraps from violet back through red" do
      assert Day02.distance("v", "b") == 5
    end
  end

  describe "part1/1" do
    for {program, total} <- [{"obbvb", 16}, {"roygbv", 11}, {"vbgyor", 30}, {"vvvvvv", 35}] do
      test "#{program} travels #{total} steps" do
        assert Day02.part1(unquote(program)) == unquote(total)
      end
    end

    test "ignores the trailing newline in a puzzle input file" do
      assert Day02.part1("obbvb\n") == 16
    end
  end

  describe "part2/1" do
    for {program, maximum} <- [{"obbvb", 25}, {"roygbv", 31}, {"vbgyor", 31}, {"vvvvvv", 35}] do
      test "#{program} can travel at most #{maximum} steps after reordering" do
        assert Day02.part2(unquote(program)) == unquote(maximum)
      end
    end

    test "ignores the trailing newline in a puzzle input file" do
      assert Day02.part2("obbvb\n") == 25
    end
  end
end
