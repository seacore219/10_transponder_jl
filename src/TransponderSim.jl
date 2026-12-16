### Import random and statistics from Julia, KernelAbstractions for CPU and GPU, MLDataDevices for deciding whether arrays go to GPU or CPU
module TransponderSim
using KernelAbstractions #using = from
import MLDataDevices
using MLDataDevices: get_device, gpu_device, cpu_device, AbstractGPUDevice
import Random
using Random: AbstractRNG, Xoshiro
using Statistics: mean 

export AbstractDeviceCell, RFTransponder, RFStepper, NTronTransponder, NTronStepper, # to make these "using"
       loop_time_constant, resonance_frequency, quality_factor, phasor_equivalent,
       cell_state, cell_step, cell_output, cell_phasor, cell_simulate, cell_stepper,
       stepper_to, time_scaled,
       DeviceSheet, stencil_offsets, uniform_delays, n_links, sheet_input!, sheet_simulate,
       EventDrive, seed_drive, particle_drive, arrival_speed, front_anisotropy, link_lengths,
       DeviceReservoir, random_reservoir, reservoir_simulate, reservoir_input!, reservoir_bytes,
       in_degree, out_degree, delay_line_length,
       cpu_device, gpu_device

include("delay_line.jl")
include("devices.jl")
include("device_sheet.jl")
include("device_reservoir.jl")
end
