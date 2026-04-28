defmodule SimpleBar do
  @doc """
  Entry method for simple bar. Pass the total size of the items to process. The module always returns the object you pass it in order to make it pipe-able.

  ## Example
  iex> SimpleBar.start(:ok,100)
  :ok

  """
  @spec start(any, integer) :: any
  def start(item_to_return, total) do
    percent_done(0, total)
    |> bar
    |> IO.write()

    item_to_return
  end

  @doc """
  Increments the bar by a given amount and returns the item it is given.

  ## Example
  iex> SimpleBar.step(:ok, 10,100)
  :ok
  """
  @spec step(any, integer, integer) :: any
  def step(item_to_return, number_done, total) do
    percent_done(number_done, total)
    |> bar
    |> IO.write()

    item_to_return
  end

  @doc """
  Returns the percentage of completed items

  ## Example
  iex> SimpleBar.percent_done(1,10)
  10.0
  """
  @spec percent_done(integer(), integer()) :: float
  def percent_done(number_done, total) do
    (number_done / total * 100)
    |> Float.floor()
  end

  @bar_width 50

  @doc """
  Produces a fixed-width bar string. The bracket width is always #{@bar_width} characters;
  "=" fills from the left as percentage increases.

  iex> SimpleBar.bar(0.0)
  ~c"\r0.0% Done [                                                  ]"

  iex> SimpleBar.bar(100.0)
  ~c"\r100.0% Done [==================================================]"
  """
  @spec bar(float) :: charlist
  def bar(percentage) do
    filled = round(percentage / 100 * @bar_width)
    empty = @bar_width - filled
    ~c"\r#{percentage}% Done [#{String.duplicate("=", filled)}#{String.duplicate(" ", empty)}]"
  end
end
