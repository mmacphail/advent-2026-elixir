defmodule Advent2026.Day01 do
  def part1(input), do: top_three(input)
  def part2(input), do: top_three(input, :least)

  @doc "Returns up to three {id, count} pairs by frequency, lowest ID first on ties."
  def top_three(input, order \\ :most) do
    input
    |> parse_ids()
    |> Enum.frequencies()
    |> Enum.sort_by(fn {id, count} ->
      case order do
        :most -> {-count, id}
        :least -> {count, id}
      end
    end)
    |> Enum.take(3)
  end

  defp parse_ids(ids) when is_list(ids), do: ids

  defp parse_ids(input) when is_binary(input) do
    input
    |> String.split(~r/[,\s]+/, trim: true)
    |> Enum.map(&String.to_integer/1)
  end
end
