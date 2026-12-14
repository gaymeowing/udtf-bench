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

## Results

<!-- results:start -->
### macOS 26.7.3

| Workload | Config | Min time (s) | Median time (s) | Median peak RSS (MB) |
|---|---|---|---|---|
| hydrate | upstream | 2.39 | 2.59 | 158.2 |
| hydrate | reuse | 2.21 | 2.25 | 122.6 |
| hydrate | actual types | 1.83 | 1.88 | 106.8 |
| styling | upstream | 4.07 | 5.38 | 239.5 |
| styling | reuse | 3.55 | 4.39 | 195.0 |
| styling | actual types | 2.98 | 3.27 | 141.5 |
| utilities | upstream | 0.76 | 0.92 | 49.2 |
| utilities | reuse | 0.93 | 1.01 | 50.7 |
| utilities | actual types | 0.66 | 0.69 | 39.9 |
| big_arg | upstream | 1.19 | 1.40 | 1233.3 |
| big_arg | reuse | 0.88 | 1.00 | 74.5 |
| big_arg | actual types | 0.85 | 0.94 | 20.1 |
| documented | upstream | 0.69 | 0.84 | 752.1 |
| documented | reuse | 0.71 | 0.81 | 708.4 |
| documented | actual types | 0.49 | 0.53 | 254.7 |
| environment | upstream | 0.01 | 0.01 | 18.1 |
| environment | reuse | 0.01 | 0.01 | 15.6 |
| environment | actual types | 0.01 | 0.01 | 11.9 |
| getters | upstream | 0.20 | 0.22 | 270.5 |
| getters | reuse | 0.13 | 0.14 | 10.7 |
| getters | actual types | 0.14 | 0.15 | 10.5 |
| mutate_chain | upstream | 0.14 | 0.14 | 138.7 |
| mutate_chain | reuse | 0.14 | 0.14 | 130.9 |
| mutate_chain | actual types | 0.16 | 0.17 | 134.3 |
| mutate_tree | upstream | 1.26 | 1.55 | 1310.3 |
| mutate_tree | reuse | 1.11 | 1.32 | 1309.9 |
| mutate_tree | actual types | 0.26 | 0.32 | 34.1 |
| push | upstream | 3.72 | 4.99 | 3104.1 |
| push | reuse | 1.54 | 1.67 | 10.7 |
| push | actual types | 1.66 | 1.78 | 10.5 |
| repeated_unions | upstream | 0.04 | 0.04 | 76.2 |
| repeated_unions | reuse | 0.05 | 0.05 | 50.4 |
| repeated_unions | actual types | 0.09 | 0.09 | 105.1 |
| unique_singletons | upstream | 0.10 | 0.10 | 59.3 |
| unique_singletons | reuse | 0.24 | 0.25 | 129.2 |
| unique_singletons | actual types | 0.29 | 0.31 | 212.1 |
| unique_unions | upstream | 0.05 | 0.07 | 71.8 |
| unique_unions | reuse | 0.08 | 0.09 | 96.7 |
| unique_unions | actual types | 0.15 | 0.17 | 192.9 |

Ran with:

- **OS**: macOS 26.7.3 (arm64)
- **CPU**: Apple M1 (Virtual), 3 logical cores
- **Memory**: 7 GB
- **Compiler**: Apple Clang 21.0.0.21000101
- **Commits**:
  - actual types: [use-actual-types-instead-of-TypeFunctionTypes-in-user-defined-type-functions](https://github.com/gaymeowing/luau/tree/use-actual-types-instead-of-TypeFunctionTypes-in-user-defined-type-functions) at [`c5a2e4e1`](https://github.com/gaymeowing/luau/commit/c5a2e4e13b2913637cc3a674aa40093347f3da8e)
  - upstream: [0.748](https://github.com/luau-lang/luau/tree/0.748) at [`3d91c9d5`](https://github.com/luau-lang/luau/commit/3d91c9d5c280c95bfc4be63aac46012cf861d394)
  - reuse: [reuse-type-instance-userdatas](https://github.com/gaymeowing/luau/tree/reuse-type-instance-userdatas) at [`19c8db65`](https://github.com/gaymeowing/luau/commit/19c8db65511106ac703f849fb5fb381969ee0d66)

### Ubuntu 26.04.1 LTS

| Workload | Config | Min time (s) | Median time (s) | Median peak RSS (MB) |
|---|---|---|---|---|
| hydrate | upstream | 1.54 | 1.67 | 162.5 |
| hydrate | reuse | 1.37 | 1.40 | 120.3 |
| hydrate | actual types | 1.04 | 1.18 | 102.0 |
| styling | upstream | 3.36 | 3.42 | 263.1 |
| styling | reuse | 3.00 | 3.02 | 203.5 |
| styling | actual types | 2.11 | 2.14 | 137.5 |
| utilities | upstream | 0.69 | 0.71 | 48.8 |
| utilities | reuse | 0.86 | 0.86 | 50.2 |
| utilities | actual types | 0.53 | 0.55 | 38.1 |
| big_arg | upstream | 0.97 | 1.00 | 1457.7 |
| big_arg | reuse | 0.64 | 0.65 | 84.5 |
| big_arg | actual types | 0.72 | 0.75 | 22.7 |
| documented | upstream | 0.72 | 0.73 | 716.8 |
| documented | reuse | 0.74 | 0.78 | 717.0 |
| documented | actual types | 0.54 | 0.56 | 286.0 |
| environment | upstream | 0.00 | 0.01 | 22.4 |
| environment | reuse | 0.01 | 0.01 | 19.5 |
| environment | actual types | 0.00 | 0.00 | 15.0 |
| getters | upstream | 0.20 | 0.20 | 322.0 |
| getters | reuse | 0.10 | 0.10 | 14.3 |
| getters | actual types | 0.11 | 0.11 | 14.1 |
| mutate_chain | upstream | 0.12 | 0.13 | 137.6 |
| mutate_chain | reuse | 0.12 | 0.14 | 134.9 |
| mutate_chain | actual types | 0.14 | 0.16 | 144.7 |
| mutate_tree | upstream | 1.30 | 1.42 | 1340.1 |
| mutate_tree | reuse | 1.39 | 1.44 | 1340.5 |
| mutate_tree | actual types | 0.18 | 0.19 | 34.1 |
| push | upstream | 2.47 | 2.51 | 4024.8 |
| push | reuse | 1.24 | 1.27 | 14.1 |
| push | actual types | 1.28 | 1.30 | 14.1 |
| repeated_unions | upstream | 0.03 | 0.04 | 92.2 |
| repeated_unions | reuse | 0.03 | 0.04 | 53.9 |
| repeated_unions | actual types | 0.07 | 0.08 | 106.8 |
| unique_singletons | upstream | 0.06 | 0.07 | 77.8 |
| unique_singletons | reuse | 0.17 | 0.21 | 127.8 |
| unique_singletons | actual types | 0.18 | 0.24 | 234.3 |
| unique_unions | upstream | 0.04 | 0.04 | 83.7 |
| unique_unions | reuse | 0.05 | 0.06 | 100.8 |
| unique_unions | actual types | 0.10 | 0.10 | 204.0 |

Ran with:

- **OS**: Ubuntu 26.04.1 LTS (x86_64)
- **CPU**: AMD EPYC 9V45 96-Core Processor, 4 logical cores
- **Memory**: 16 GB
- **Compiler**: GCC 15.2.0
- **Commits**:
  - actual types: [use-actual-types-instead-of-TypeFunctionTypes-in-user-defined-type-functions](https://github.com/gaymeowing/luau/tree/use-actual-types-instead-of-TypeFunctionTypes-in-user-defined-type-functions) at [`c5a2e4e1`](https://github.com/gaymeowing/luau/commit/c5a2e4e13b2913637cc3a674aa40093347f3da8e)
  - upstream: [0.748](https://github.com/luau-lang/luau/tree/0.748) at [`3d91c9d5`](https://github.com/luau-lang/luau/commit/3d91c9d5c280c95bfc4be63aac46012cf861d394)
  - reuse: [reuse-type-instance-userdatas](https://github.com/gaymeowing/luau/tree/reuse-type-instance-userdatas) at [`19c8db65`](https://github.com/gaymeowing/luau/commit/19c8db65511106ac703f849fb5fb381969ee0d66)
<!-- results:end -->
