# CLAUDE.md — SimpleBar

Read every session. No exceptions.

---

## Project Overview

SimpleBar = minimal Elixir CLI progress bar library. Single module (`SimpleBar`), no dependencies beyond `:logger`. Published on Hex.

**Core API:**
- `SimpleBar.start(item, total)` — write 0% bar, return `item`
- `SimpleBar.step(item, done, total)` — write current % bar, return `item`
- Both are pipe-friendly: `item |> SimpleBar.start(100) |> do_work() |> SimpleBar.step(1, 100)`

## Rendering

`bar(n)` produces `n+1` `=` characters (one initial + one per percent). Output format: `\r{pct}% Done [{chars}]`. The `\r` overwrites in-place on real terminals. `percent_done/2` always returns a float via `Float.floor/1`, so rendered percentages show as `0.0%`, `50.0%`, etc.

## Testing

No mocks, no DB. Two test files:

- `test/simple_bar_test.exs` — unit tests + doctests
- `test/simple_bar_integration_test.exs` — IO capture tests verifying actual terminal output

Use `ExUnit.CaptureIO` to test anything that calls `IO.write`. Assert on exact charlist output.

Run: `mix test`

## Release Checklist

1. Bump version in `mix.exs`
2. `mix format && mix compile --warnings-as-errors && mix test`
3. Commit + tag (`v{version}`)
4. `mix hex.publish` (requires hex auth)
