defmodule Advent2026.Day03 do
  @moduledoc "[Day 3: Foggy Forest](https://adventofcode.com/2026/day/3)"

  @doc "Counts grid-aligned squares with trees at all four corners."
  @spec part1(String.t()) :: non_neg_integer()
  def part1(input) do
    trees = parse_trees(input)
    columns = Enum.group_by(trees, fn {x, _} -> x end, fn {_, y} -> y end)

    # Each square has exactly one left edge.
    for {x, rows} <- columns,
        top <- rows,
        bottom <- rows,
        bottom > top,
        right = x + (bottom - top),
        MapSet.member?(trees, {right, top}),
        MapSet.member?(trees, {right, bottom}),
        reduce: 0 do
      count -> count + 1
    end
  end

  defp parse_trees(input) do
    rows = String.split(input, ~r/\R/, trim: true)

    for {row, y} <- Enum.with_index(rows),
        {"#", x} <- Enum.with_index(String.graphemes(row)),
        into: MapSet.new(),
        do: {x, y}
  end

  @doc "Counts squares of any orientation with trees at all four corners."
  @spec part2(String.t()) :: non_neg_integer()
  def part2(input) do
    trees = parse_trees(input)

    # Exactly one clockwise edge points right and either down or horizontally.
    for {ax, ay} <- trees,
        {bx, by} <- trees,
        dx = bx - ax,
        dx > 0,
        dy = by - ay,
        dy >= 0,
        MapSet.member?(trees, {ax - dy, ay + dx}),
        MapSet.member?(trees, {bx - dy, by + dx}),
        reduce: 0 do
      count -> count + 1
    end
  end
end
