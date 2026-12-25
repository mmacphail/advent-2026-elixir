defmodule Advent2026.Day02 do
  @moduledoc "[Day 2: Fulminating Farmland](https://adventofcode.com/2026/day/2)"

  @cycle ~w(r o y g b v)

  @doc "Distance to the next waypoint of the requested color, even if already on that color."
  @spec distance(String.t(), String.t()) :: 1..6
  def distance(from, to) do
    current = Enum.find_index(@cycle, &(&1 == from))
    target = Enum.find_index(@cycle, &(&1 == to))

    if target > current do
      target - current
    else
      length(@cycle) - current + target
    end
  end

  @doc "Total distance traveled by the program, starting at red."
  @spec part1(String.t()) :: non_neg_integer()
  def part1(input) do
    {_color, total} =
      input
      |> String.trim()
      |> String.graphemes()
      |> Enum.reduce({"r", 0}, fn target, {current, total} ->
        {target, total + distance(current, target)}
      end)

    total
  end

  @doc "Maximum distance after reordering the instructions."
  @spec part2(String.t()) :: non_neg_integer()
  def part2(input) do
    input
    |> String.trim()
    |> String.graphemes()
    |> Enum.sort_by(&distance("r", &1), :desc)
    |> Enum.join()
    |> part1()
  end
end
