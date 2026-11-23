# udtf-bench

Benchmarks for Luau user-defined type functions, run with the luau-lsp CLI: two real workloads built on Fluid, plus micro benchmarks.

## Submodules

- `luau-lsp` is a branch of luau-lsp whose `luau` submodule is the Luau branch being benchmarked,
  `use-actual-types-instead-of-TypeFunctionTypes-in-user-defined-type-functions`, which is behind `LuauUdtfUseSolverTypes`.
- `fluid` is the `merged` branch of Fluid, which merges the open Fluid PRs, including the instance type and style sheet type
  functions the workloads use.

To benchmark another Luau change, check it out in `luau-lsp/luau` and re-run `./setup.sh`.

## Setup

```sh
./setup.sh
```

This builds `luau-lsp/build/luau-lsp` and exports the `fluid` submodule into `work/fluid`, with 12 copies of each benchmark file from
`templates/`. Re-run it after changing either submodule or the templates.

## Running

```sh
./bench.sh off=,--flag:LuauUdtfUseSolverTypes=false on=,--flag:LuauUdtfUseSolverTypes=true
```

- Each config is `name=[binary][,luau-lsp args]`. The binary defaults to the submodule's build, and luau-lsp enables every Luau flag
  unless an argument says otherwise.
- `-n <runs>`: runs per config. Default 5, interleaved across configs.
- `-w "hydrate micro_name"`: only these workloads. The default is `hydrate`, `styling` and every `micro/*.luau`.
- The output is user time (min and median) and median peak RSS per workload and config.

## Files

- `templates/app_template.luau` is a Fluid hydrate app (the `hydrate` workload).
- `templates/sheet_template.luau` is a Fluid style sheet (the `styling` workload).
- `micro/`:
  - `getters.luau` and `push.luau` are getter and push heavy;
  - `big_arg.luau` passes a 3000-prop table to 200 calls, so it's serialization heavy;
  - `unique_singletons.luau`, `unique_unions.luau` and `repeated_unions.luau` measure construction and caching.

## Notes

- The Roblox definitions are luau-lsp's `scripts/globalTypes.d.luau`, so they match the luau-lsp revision.
- `hydrate` has 14 diagnostics, all in Fluid's own sources. `styling` has 5 more per sheet, since the sheet template was written against
  the style sheet types before they were merged with the other PRs. Both are the same with the flag on and off.
