items = Enum.to_list(1..20)
total = length(items)

SimpleBar.start(items, total)
|> Enum.each(fn i ->
  Process.sleep(100)
  SimpleBar.step(i, i, total)
end)

IO.puts("\nDone!")
