defmodule Advent2026.Day04 do
  @moduledoc "[Day 4: Perilous Pier](https://adventofcode.com/2026/day/4)"

  @doc "Total minimum number of printer instructions across all barcodes."
  @spec part1(String.t()) :: non_neg_integer()
  def part1(input) do
    input
    |> String.split()
    |> Enum.map(&shortest_cycle/1)
    |> Enum.sum()
  end

  @doc "Minimum instructions to print all barcodes as one continuous sequence."
  @spec part2(String.t()) :: pos_integer()
  def part2(input) do
    input
    |> String.split()
    |> Enum.join()
    |> shortest_cycle()
  end

  defp shortest_cycle(barcode) do
    colors = String.graphemes(barcode)

    known =
      colors
      |> Enum.with_index()
      |> Enum.reject(fn {color, _} -> color == "?" end)

    Enum.find(1..length(colors), &valid_cycle?(known, &1))
  end

  defp valid_cycle?(known, size) do
    known
    |> Enum.reduce_while(%{}, fn {color, index}, columns ->
      column = rem(index, size)

      case columns do
        %{^column => ^color} -> {:cont, columns}
        %{^column => _} -> {:halt, :conflict}
        _ -> {:cont, Map.put(columns, column, color)}
      end
    end)
    |> is_map()
  end
end
