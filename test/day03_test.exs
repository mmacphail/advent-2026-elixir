defmodule Advent2026.Day03Test do
  use ExUnit.Case, async: true

  alias Advent2026.Day03

  describe "part1/1" do
    test "counts a unit square away from the origin" do
      assert Day03.part1("....\n..##\n..##\n....") == 1
    end

    test "counts nested squares" do
      assert Day03.part1("#..#\n.##.\n.##.\n#..#") == 2
    end

    test "counts overlapping squares" do
      assert Day03.part1("#.#.\n.#.#\n#.#.\n.#.#") == 2
    end

    test "counts four small squares and their outer square" do
      assert Day03.part1("""
             #.#.#
             .....
             #.#.#
             .....
             #.#.#
             """) == 5
    end

    test "counts every size in a dense forest" do
      assert Day03.part1(String.duplicate("#####\n", 5)) == 30
    end

    test "excludes a rectangle with unequal sides" do
      assert Day03.part1("#.#\n#.#\n...") == 0
    end

    test "excludes a tilted square" do
      assert Day03.part1(".#.\n#.#\n.#.") == 0
    end

    test "requires all four corners" do
      assert Day03.part1("##\n#.") == 0
    end
  end

  describe "part2/1" do
    test "still counts a grid-aligned square exactly once" do
      assert Day03.part2("##\n##") == 1
    end

    test "counts the diamond excluded in part 1 exactly once" do
      assert Day03.part2(".#.\n#.#\n.#.") == 1
    end

    test "counts a square tilted by less than 45 degrees" do
      assert Day03.part2("""
             .#..
             ...#
             #...
             ..#.
             """) == 1
    end

    test "counts the opposite tilt away from the origin" do
      assert Day03.part2("""
             .....
             ...#.
             .#...
             ....#
             ..#..
             """) == 1
    end

    test "counts four unit squares, the outer square and a diamond" do
      assert Day03.part2("###\n###\n###") == 6
    end

    test "counts all sizes and rotations in a dense forest" do
      assert Day03.part2(String.duplicate("#####\n", 5)) == 50
    end

    test "excludes a rhombus without right angles" do
      assert Day03.part2("..#..\n#...#\n..#..") == 0
    end

    test "requires all four corners of a tilted square" do
      assert Day03.part2(".#.\n#.#\n...") == 0
    end
  end
end
