# TransponderSim.jl

The nTron transponder simulation code from [PhasorNetworks.jl](https://github.com/wilkieolin/PhasorNetworks.jl)
(Wilkie Olin-Ammentorp, UChicago Argonne, MIT licence, see `LICENSE`), extracted with **no changes** to the code.

Source: branch `spcnc`, commit `f815cb1f29302fc0bab1737d9b467328cb78b0a8` (2026-11-17).

| File here | Upstream file | Contents |
|---|---|---|
| `src/devices.jl` | `src/devices.jl` (verbatim) | `NTronTransponder`, `RFTransponder`, their steppers, `cell_step`, `cell_simulate` |
| `src/device_reservoir.jl` | `src/device_reservoir.jl` (verbatim) | `DeviceReservoir`, `random_reservoir`, `reservoir_simulate` (KernelAbstractions gather kernel) |
| `src/device_sheet.jl` | `src/device_sheet.jl` (verbatim) | `DeviceSheet` (2-D lattice of cells) |
| `src/delay_line.jl` | `src/velocity_bank_hw.jl`, lines 284–317 (verbatim) | `delay_line_length` |
| `test/test_devices.jl`, `test/test_device_sheet.jl`, `test/test_device_reservoir.jl` | same names (verbatim) | upstream tests |

New files: `src/TransponderSim.jl` (module, includes and export list copied from upstream),
`Project.toml`, `test/runtests.jl` (which aliases `PhasorNetworks = TransponderSim` so the upstream tests run untouched),
this README.

Dependencies: KernelAbstractions, MLDataDevices, Random, Statistics.

## Use

```julia
using TransponderSim
cells = [NTronTransponder(Ib1 = 18 + 0.3rand(), Ib2 = 18.8, split = 0.6) for _ in 1:10]
r = random_reservoir(cells, 10; k_in = 3, delay = (1000, 6000), fanout = :split, dt = 5.0)
out = reservoir_simulate(r, 20_000; forced = ([1, 2], [500.0, 510.0]))   # 100 ns
```

GPU: `using CUDA` (or `LuxCUDA`) in your environment, then pass `device = gpu_device()` to `reservoir_simulate`.

## Tests

`julia --project=. -e 'using Pkg; Pkg.test()'`: 396/396 pass on CPU with Julia 1.12.7.
The upstream CPU/GPU parity test (`test/test_gpu.jl`, `device_reservoir_gpu_tests`) is not included and has not been run on this copy.
