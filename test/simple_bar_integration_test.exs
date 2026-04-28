defmodule SimpleBar.IntegrationTest do
  use ExUnit.Case
  import ExUnit.CaptureIO

  @bar_width 50

  defp expected_bar(pct) do
    filled = round(pct / 100 * @bar_width)
    empty = @bar_width - filled
    "\r#{pct}% Done [#{String.duplicate("=", filled)}#{String.duplicate(" ", empty)}]"
  end

  test "start/2 writes 0% bar to stdout" do
    output = capture_io(fn -> SimpleBar.start(:ok, 100) end)
    assert output == expected_bar(0.0)
  end

  test "step/3 writes 50% bar to stdout" do
    output = capture_io(fn -> SimpleBar.step(:ok, 50, 100) end)
    assert output == expected_bar(50.0)
  end

  test "step/3 at 100% renders full bar" do
    output = capture_io(fn -> SimpleBar.step(:ok, 100, 100) end)
    assert output == expected_bar(100.0)
  end

  test "bar is always the same total width" do
    [0, 25, 50, 75, 100]
    |> Enum.each(fn pct ->
      output = capture_io(fn -> SimpleBar.step(:ok, pct, 100) end)
      # extract just the bracket content
      [_, inner] = Regex.run(~r/\[(.+)\]/, output)
      assert String.length(inner) == @bar_width
    end)
  end

  test "start/2 and step/3 return the passed item for pipelining" do
    capture_io(fn ->
      result =
        :my_data
        |> SimpleBar.start(10)
        |> SimpleBar.step(5, 10)
        |> SimpleBar.step(10, 10)

      assert result == :my_data
    end)
  end

  test "full sequence renders progressing bar output" do
    output =
      capture_io(fn ->
        SimpleBar.start(:pipeline, 10)
        SimpleBar.step(:pipeline, 5, 10)
        SimpleBar.step(:pipeline, 10, 10)
      end)

    assert output =~ "\r0.0% Done"
    assert output =~ "\r50.0% Done"
    assert output =~ "\r100.0% Done"
  end
end
