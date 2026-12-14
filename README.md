# udtf-bench

Benchmarks for Luau user-defined type functions, ran using the luau-lsp CLI on two Fluid workloads, a workload of documented types passed to
utility type functions that mutate their arguments, and some micro benchmarks.

Setup is done by running `setup.luau`, and benchmarks are run with `bench.luau`, which compares these luau-lsp builds:

- **upstream**: luau 0.748
- **reuse**: luau with `LuauUdtfReuseTypeUserdatas`, which reuses type userdatas but still serializes types
- **actual types**: luau with `LuauUdtfUseSolverTypes`, where type functions work on the solver's types

The scripts run with [lute](https://github.com/luau-lang/lute), which `rokit.toml` pins. To get it, install
[Rokit](https://github.com/rojo-rbx/rokit), then install the pinned tools from the repo's root:

```sh
rokit install
```

Building the luau-lsp binaries needs [CMake](https://cmake.org) and a C++17 compiler, and timing runs needs `/usr/bin/time`, which macOS
comes with and Linux has in the `time` package (e.g. `sudo apt-get install time`). Then set up and run the benchmarks:

```sh
lute run setup.luau
lute run bench.luau
```

Other configurations can be passed as `name=[binary][,luau-lsp args]`, e.g. `lute run bench.luau off=,--flag:LuauUdtfUseSolverTypes=false on=`.

## Results

<!-- results:start -->
| Workload | Config | Min time (s) | Median time (s) | Median peak RSS (MB) |
|---|---|---|---|---|
| hydrate | upstream | 1.01 | 1.01 | 158.2 |
| hydrate | reuse | 0.89 | 0.90 | 123.2 |
| hydrate | actual types | 0.77 | 0.78 | 107.1 |
| styling | upstream | 2.25 | 2.37 | 240.3 |
| styling | reuse | 2.13 | 2.16 | 196.1 |
| styling | actual types | 1.61 | 1.64 | 141.9 |
| utilities | upstream | 0.51 | 0.53 | 49.0 |
| utilities | reuse | 0.59 | 0.62 | 50.9 |
| utilities | actual types | 0.53 | 0.55 | 46.8 |
| big_arg | upstream | 0.68 | 0.68 | 1233.6 |
| big_arg | reuse | 0.50 | 0.50 | 74.9 |
| big_arg | actual types | 0.53 | 0.54 | 20.7 |
| documented | upstream | 0.38 | 0.38 | 752.6 |
| documented | reuse | 0.36 | 0.36 | 708.3 |
| documented | actual types | 0.21 | 0.21 | 500.0 |
| environment | upstream | 0.01 | 0.01 | 18.4 |
| environment | reuse | 0.00 | 0.00 | 15.9 |
| environment | actual types | 0.00 | 0.00 | 12.0 |
| getters | upstream | 0.13 | 0.13 | 270.7 |
| getters | reuse | 0.08 | 0.08 | 10.8 |
| getters | actual types | 0.09 | 0.09 | 10.7 |
| mutate_chain | upstream | 0.08 | 0.08 | 139.0 |
| mutate_chain | reuse | 0.08 | 0.08 | 131.3 |
| mutate_chain | actual types | 0.08 | 0.08 | 134.2 |
| mutate_tree | upstream | 0.56 | 0.56 | 1310.4 |
| mutate_tree | reuse | 0.56 | 0.56 | 1310.0 |
| mutate_tree | actual types | 0.48 | 0.48 | 1251.0 |
| push | upstream | 1.59 | 1.61 | 2765.3 |
| push | reuse | 1.00 | 1.02 | 10.8 |
| push | actual types | 1.05 | 1.06 | 10.8 |
| repeated_unions | upstream | 0.02 | 0.03 | 76.4 |
| repeated_unions | reuse | 0.03 | 0.03 | 50.4 |
| repeated_unions | actual types | 0.06 | 0.06 | 105.3 |
| unique_singletons | upstream | 0.06 | 0.06 | 59.5 |
| unique_singletons | reuse | 0.14 | 0.15 | 129.2 |
| unique_singletons | actual types | 0.14 | 0.17 | 213.2 |
| unique_unions | upstream | 0.02 | 0.02 | 72.0 |
| unique_unions | reuse | 0.05 | 0.05 | 96.7 |
| unique_unions | actual types | 0.08 | 0.08 | 193.0 |

Ran with:

- **OS**: macOS 27.3 (arm64)
- **CPU**: Apple M4, 10 logical cores
- **Memory**: 16 GB
- **Compiler**: Apple clang version 21.0.0 (clang-2100.4.1.1)
- **Configs**:
  - actual types: [use-actual-types-instead-of-TypeFunctionTypes-in-user-defined-type-functions](https://github.com/gaymeowing/luau/tree/use-actual-types-instead-of-TypeFunctionTypes-in-user-defined-type-functions) at [`958ccbcd`](https://github.com/gaymeowing/luau/commit/958ccbcd2121b357ea56a9ad87e716100f611e0b)
  - upstream: [0.748](https://github.com/luau-lang/luau/tree/0.748) at [`3d91c9d5`](https://github.com/luau-lang/luau/commit/3d91c9d5c280c95bfc4be63aac46012cf861d394)
  - reuse: [reuse-type-instance-userdatas](https://github.com/gaymeowing/luau/tree/reuse-type-instance-userdatas) at [`19c8db65`](https://github.com/gaymeowing/luau/commit/19c8db65511106ac703f849fb5fb381969ee0d66)
<!-- results:end -->
