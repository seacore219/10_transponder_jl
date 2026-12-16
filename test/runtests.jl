using TransponderSim, Test, Statistics
const PhasorNetworks = TransponderSim   # the upstream tests name three internals as PhasorNetworks.x
using Random: Xoshiro
include("test_devices.jl"); include("test_device_sheet.jl"); include("test_device_reservoir.jl")
@testset "TransponderSim" begin
    device_tests(); device_sheet_tests(); device_reservoir_tests()
end
