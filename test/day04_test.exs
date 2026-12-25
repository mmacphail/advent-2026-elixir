defmodule Advent2026.Day04Test do
  use ExUnit.Case, async: true

  alias Advent2026.Day04

  @examples [
    {"rgbrgbrgbr", 3},
    {"?rv", 2},
    {"o??v???y", 5},
    {"??bg?v??", 4},
    {"??b?????", 1},
    {"???", 1}
  ]

  describe "part1/1" do
    for {barcode, minimum} <- @examples do
      test "#{barcode} needs #{minimum} printer instructions" do
        assert Day04.part1(unquote(barcode)) == unquote(minimum)
      end
    end

    test "sums the six example barcodes and ignores the trailing newline" do
      input = Enum.map_join(@examples, "\n", fn {barcode, _} -> barcode end)
      assert Day04.part1(input <> "\n") == 16
    end

    test "charges separately for identical barcodes" do
      assert Day04.part1("rororo\nrororo") == 4
    end

    test "requires the full sequence when every color is distinct" do
      assert Day04.part1("roygbv") == 6
    end

    test "a wildcard cannot hide conflicting colors in later repetitions" do
      assert Day04.part1("r???b") == 3
    end
  end

  test "part2 prints the six example barcodes as one continuous sequence" do
    input = Enum.map_join(@examples, "\n", fn {barcode, _} -> barcode end)
    assert Day04.part2(input <> "\n") == 29
  end
end
